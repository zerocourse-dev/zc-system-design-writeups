# frozen_string_literal: true

RSpec.describe DesignDocument do
  subject(:doc) { described_class.new("URL Shortener") }

  describe "#initialize" do
    it "stores the title" do
      expect(doc.sections[:title]).to eq("URL Shortener")
    end

    it "starts with empty sections" do
      expect(doc.sections[:requirements]).to eq({ functional: [], non_functional: [] })
    end
  end

  describe "#add_functional_requirements" do
    it "stores functional requirements" do
      doc.add_functional_requirements(["Create short URLs", "Redirect to long URLs"])
      expect(doc.sections[:requirements][:functional].length).to eq(2)
    end

    it "returns self for chaining" do
      result = doc.add_functional_requirements(["Req 1"])
      expect(result).to be(doc)
    end

    it "raises ArgumentError for empty list" do
      expect { doc.add_functional_requirements([]) }.to raise_error(ArgumentError)
    end
  end

  describe "#add_non_functional_requirements" do
    it "stores non-functional requirements" do
      doc.add_non_functional_requirements(["Low latency", "High availability"])
      expect(doc.sections[:requirements][:non_functional].length).to eq(2)
    end

    it "raises ArgumentError for empty list" do
      expect { doc.add_non_functional_requirements([]) }.to raise_error(ArgumentError)
    end
  end

  describe "#add_estimation" do
    it "stores estimation metrics" do
      doc.add_estimation({ "DAU" => "100M", "QPS" => "1K" })
      expect(doc.sections[:estimation]).to include("DAU" => "100M")
    end
  end

  describe "#add_api_endpoints" do
    it "stores endpoint definitions" do
      endpoints = [{ method: "POST", path: "/shorten", description: "Create short URL" }]
      doc.add_api_endpoints(endpoints)
      expect(doc.sections[:api_design].length).to eq(1)
    end
  end

  describe "#add_data_model" do
    it "stores table definitions" do
      doc.add_data_model({ "urls" => ["id", "short_code", "long_url"] })
      expect(doc.sections[:data_model]).to include("urls")
    end
  end

  describe "#add_architecture" do
    it "stores architecture components" do
      components = [{ name: "API Gateway", role: "Rate limiting", technology: "Nginx" }]
      doc.add_architecture(components)
      expect(doc.sections[:high_level_architecture].length).to eq(1)
    end
  end

  describe "#add_deep_dive" do
    it "stores deep dive topics" do
      doc.add_deep_dive("ID Generation", "Use Base62 encoding with counter")
      expect(doc.sections[:deep_dives].length).to eq(1)
      expect(doc.sections[:deep_dives].first[:topic]).to eq("ID Generation")
    end

    it "can add multiple deep dives" do
      doc.add_deep_dive("Topic 1", "Content 1")
      doc.add_deep_dive("Topic 2", "Content 2")
      expect(doc.sections[:deep_dives].length).to eq(2)
    end
  end

  describe "#add_bottlenecks" do
    it "stores bottlenecks with mitigations" do
      items = [{ issue: "Hot keys", mitigation: "Cache popular URLs" }]
      doc.add_bottlenecks(items)
      expect(doc.sections[:bottlenecks_and_tradeoffs].length).to eq(1)
    end
  end

  describe "#complete?" do
    it "returns false when sections are missing" do
      expect(doc.complete?).to be false
    end

    it "returns true when all sections are filled" do
      fill_document(doc)
      expect(doc.complete?).to be true
    end
  end

  describe "#missing_sections" do
    it "lists all missing sections for empty document" do
      missing = doc.missing_sections
      expect(missing).to include(:estimation, :api_design, :data_model)
    end

    it "returns empty array for complete document" do
      fill_document(doc)
      expect(doc.missing_sections).to be_empty
    end
  end

  describe "#to_markdown" do
    before { fill_document(doc) }

    it "includes the title as heading" do
      md = doc.to_markdown
      expect(md).to include("# URL Shortener")
    end

    it "includes functional requirements" do
      md = doc.to_markdown
      expect(md).to include("Create short URLs")
    end

    it "includes estimation metrics" do
      md = doc.to_markdown
      expect(md).to include("DAU")
    end

    it "includes API endpoints" do
      md = doc.to_markdown
      expect(md).to include("POST")
    end

    it "includes data model" do
      md = doc.to_markdown
      expect(md).to include("urls")
    end

    it "includes deep dives" do
      md = doc.to_markdown
      expect(md).to include("ID Generation")
    end

    it "includes bottlenecks" do
      md = doc.to_markdown
      expect(md).to include("Hot keys")
    end
  end

  def fill_document(doc)
    doc.add_functional_requirements(["Create short URLs"])
    doc.add_non_functional_requirements(["Low latency"])
    doc.add_estimation({ "DAU" => "100M" })
    doc.add_api_endpoints([{ method: "POST", path: "/shorten", description: "Create" }])
    doc.add_data_model({ "urls" => ["id", "short_code"] })
    doc.add_architecture([{ name: "API Gateway", role: "Routing", technology: "Nginx" }])
    doc.add_deep_dive("ID Generation", "Base62 encoding")
    doc.add_bottlenecks([{ issue: "Hot keys", mitigation: "Cache" }])
  end
end

RSpec.describe SystemDesignWriter do
  describe ".url_shortener_design" do
    it "returns a complete DesignDocument" do
      doc = described_class.url_shortener_design
      expect(doc).to be_a(DesignDocument)
      expect(doc.complete?).to be true
    end

    it "has the correct title" do
      doc = described_class.url_shortener_design
      expect(doc.sections[:title]).to eq("URL Shortener")
    end

    it "includes at least 3 functional requirements" do
      doc = described_class.url_shortener_design
      expect(doc.sections[:requirements][:functional].length).to be >= 3
    end

    it "includes estimation metrics" do
      doc = described_class.url_shortener_design
      expect(doc.sections[:estimation].keys.length).to be >= 3
    end

    it "includes API endpoints" do
      doc = described_class.url_shortener_design
      expect(doc.sections[:api_design].length).to be >= 2
    end
  end

  describe ".chat_system_design" do
    it "returns a complete DesignDocument" do
      doc = described_class.chat_system_design
      expect(doc).to be_a(DesignDocument)
      expect(doc.complete?).to be true
    end

    it "has the correct title" do
      doc = described_class.chat_system_design
      expect(doc.sections[:title]).to eq("Chat System")
    end

    it "includes WebSocket or real-time in architecture" do
      doc = described_class.chat_system_design
      components = doc.sections[:high_level_architecture].map { |c| c[:name].downcase + " " + c[:role].downcase }
      has_realtime = components.any? { |c| c.include?("websocket") || c.include?("real-time") || c.include?("real time") }
      expect(has_realtime).to be true
    end
  end

  describe ".notification_system_design" do
    it "returns a complete DesignDocument" do
      doc = described_class.notification_system_design
      expect(doc).to be_a(DesignDocument)
      expect(doc.complete?).to be true
    end

    it "has the correct title" do
      doc = described_class.notification_system_design
      expect(doc.sections[:title]).to eq("Notification System")
    end

    it "mentions multiple channels (push, email, SMS)" do
      doc = described_class.notification_system_design
      md = doc.to_markdown.downcase
      expect(md).to include("push")
      expect(md).to include("email")
    end
  end

  describe ".comparison_summary" do
    it "returns a hash with all three system names" do
      summary = described_class.comparison_summary
      expect(summary.keys).to contain_exactly("URL Shortener", "Chat System", "Notification System")
    end

    it "each entry includes component, endpoint, and table counts" do
      summary = described_class.comparison_summary
      summary.each_value do |info|
        expect(info).to include(:components, :endpoints, :tables)
        expect(info[:components]).to be > 0
        expect(info[:endpoints]).to be > 0
        expect(info[:tables]).to be > 0
      end
    end
  end
end
