# frozen_string_literal: true

# System Design Writeup Collection
#
# Build structured system design documents for three classic systems:
# URL Shortener, Chat System, and Notification System. Each writeup
# follows a standard template with requirements, estimation, API design,
# data model, high-level architecture, and deep dives.
#
# Hint: Start with DesignDocument (the shared structure), then implement
# url_shortener_design, chat_system_design, and notification_system_design.

class DesignDocument
  REQUIRED_SECTIONS = %i[
    title requirements estimation api_design data_model
    high_level_architecture deep_dives bottlenecks_and_tradeoffs
  ].freeze

  attr_reader :sections

  # Initialize a new design document.
  #
  # @param title [String] system name (e.g., "URL Shortener")
  def initialize(title)
    raise NotImplementedError, "Implement initialize"
  end

  # Add functional requirements (what the system must do).
  #
  # @param requirements [Array<String>] list of functional requirements
  # @return [self]
  # @raise [ArgumentError] if requirements is empty
  #
  # Example:
  #   doc.add_functional_requirements([
  #     "Users can create short URLs from long URLs",
  #     "Short URLs redirect to original URLs"
  #   ])
  def add_functional_requirements(requirements)
    raise NotImplementedError, "Implement add_functional_requirements"
  end

  # Add non-functional requirements (quality attributes).
  #
  # @param requirements [Array<String>] list of non-functional requirements
  # @return [self]
  # @raise [ArgumentError] if requirements is empty
  def add_non_functional_requirements(requirements)
    raise NotImplementedError, "Implement add_non_functional_requirements"
  end

  # Add back-of-envelope estimation.
  #
  # @param metrics [Hash] metric name => value/description
  # @return [self]
  #
  # Example:
  #   doc.add_estimation({
  #     "DAU" => "100M",
  #     "Write QPS" => "1,160",
  #     "Storage/year" => "36 TB"
  #   })
  def add_estimation(metrics)
    raise NotImplementedError, "Implement add_estimation"
  end

  # Add API endpoint definitions.
  #
  # @param endpoints [Array<Hash>] each with :method, :path, :description
  # @return [self]
  def add_api_endpoints(endpoints)
    raise NotImplementedError, "Implement add_api_endpoints"
  end

  # Add data model (tables/collections with their fields).
  #
  # @param tables [Hash] table name => Array of field descriptions
  # @return [self]
  #
  # Example:
  #   doc.add_data_model({
  #     "urls" => ["id (PK)", "short_code (unique index)", "long_url", "created_at"],
  #     "analytics" => ["id (PK)", "short_code (FK)", "ip", "timestamp"]
  #   })
  def add_data_model(tables)
    raise NotImplementedError, "Implement add_data_model"
  end

  # Add high-level architecture components.
  #
  # @param components [Array<Hash>] each with :name, :role, :technology
  # @return [self]
  def add_architecture(components)
    raise NotImplementedError, "Implement add_architecture"
  end

  # Add a deep dive section on a specific topic.
  #
  # @param topic [String] topic name
  # @param content [String] detailed explanation
  # @return [self]
  def add_deep_dive(topic, content)
    raise NotImplementedError, "Implement add_deep_dive"
  end

  # Add bottlenecks and tradeoffs discussion.
  #
  # @param items [Array<Hash>] each with :issue, :mitigation
  # @return [self]
  def add_bottlenecks(items)
    raise NotImplementedError, "Implement add_bottlenecks"
  end

  # Check whether all required sections have been filled in.
  #
  # @return [Boolean]
  def complete?
    raise NotImplementedError, "Implement complete?"
  end

  # Return list of section names that are still empty.
  #
  # @return [Array<Symbol>]
  def missing_sections
    raise NotImplementedError, "Implement missing_sections"
  end

  # Export the design document as a formatted markdown string.
  #
  # @return [String]
  def to_markdown
    raise NotImplementedError, "Implement to_markdown"
  end
end

# Factory module for creating pre-structured design documents.
module SystemDesignWriter
  # Build a complete URL Shortener design document.
  #
  # @return [DesignDocument] fully populated document
  def self.url_shortener_design
    raise NotImplementedError, "Implement url_shortener_design"
  end

  # Build a complete Chat System design document.
  #
  # @return [DesignDocument] fully populated document
  def self.chat_system_design
    raise NotImplementedError, "Implement chat_system_design"
  end

  # Build a complete Notification System design document.
  #
  # @return [DesignDocument] fully populated document
  def self.notification_system_design
    raise NotImplementedError, "Implement notification_system_design"
  end

  # Return a comparison summary of all three systems.
  #
  # @return [Hash] system name => { components:, endpoints:, tables: }
  def self.comparison_summary
    raise NotImplementedError, "Implement comparison_summary"
  end
end
