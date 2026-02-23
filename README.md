# System Design Writeup Collection

A ZeroCourse project for Course 10.3: System Design Case Studies (Week 9).

## What You'll Build

Implement a `DesignDocument` class for creating structured system design writeups, then use it to build complete design documents for three classic systems: URL Shortener, Chat System, and Notification System.

## Key Classes

### DesignDocument
| Method | Description |
|--------|-------------|
| `initialize(title)` | Create document with title |
| `add_functional_requirements(reqs)` | Add what the system must do |
| `add_non_functional_requirements(reqs)` | Add quality attributes |
| `add_estimation(metrics)` | Add back-of-envelope numbers |
| `add_api_endpoints(endpoints)` | Add API definitions |
| `add_data_model(tables)` | Add database schema |
| `add_architecture(components)` | Add system components |
| `add_deep_dive(topic, content)` | Add detailed topic analysis |
| `add_bottlenecks(items)` | Add bottlenecks and tradeoffs |
| `complete?` | Check if all sections filled |
| `missing_sections` | List empty sections |
| `to_markdown` | Export as formatted markdown |

### SystemDesignWriter (module)
| Method | Description |
|--------|-------------|
| `.url_shortener_design` | Complete URL Shortener writeup |
| `.chat_system_design` | Complete Chat System writeup |
| `.notification_system_design` | Complete Notification System writeup |
| `.comparison_summary` | Compare all three systems |

## Required Sections

Every design document must include:
1. **Requirements** — functional + non-functional
2. **Estimation** — DAU, QPS, storage, bandwidth
3. **API Design** — endpoints with methods and descriptions
4. **Data Model** — tables/collections with fields
5. **High-Level Architecture** — components, roles, technologies
6. **Deep Dives** — detailed analysis of key challenges
7. **Bottlenecks & Tradeoffs** — issues and mitigations

## Getting Started

1. Install dependencies:
   ```bash
   bundle install
   ```

2. Run the tests (they will all fail initially):
   ```bash
   bundle exec rspec
   ```

3. Open `lib/system_design_writer.rb` and implement each method.

4. Run the tests again to check your progress.

## Tips

- Start with `DesignDocument` — it's the shared building block.
- All `add_*` methods return `self` for method chaining.
- `complete?` checks that every required section has content.
- For the three design methods, think about what makes each system unique: URL shortener needs ID generation, chat needs WebSockets, notifications need multi-channel delivery.
- Use real numbers in estimations (DAU, QPS, storage).

## Running Tests

```bash
bundle exec rspec                              # Run all tests
bundle exec rspec --format doc                 # Verbose output
bundle exec rspec spec/ -e "url_shortener"     # Run only URL shortener tests
```
