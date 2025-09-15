# Contributing to markdown_to_mrkdwn

Thank you for your interest in contributing to markdown_to_mrkdwn! We welcome contributions from everyone.

## Development Setup

1. Fork the repository on GitHub
2. Clone your fork locally:
   ```bash
   git clone https://github.com/emp823/markdown_to_mrkdwn.git
   cd markdown_to_mrkdwn
   ```
3. Run the setup script:
   ```bash
   bin/setup
   ```

This will install dependencies and run the test suite to ensure everything is working.

## Development Workflow

### Running Tests

```bash
# Run all tests
bundle exec rake test

# Run tests with coverage
bundle exec rake test
open coverage/index.html
```

### Code Style

We use RuboCop to maintain consistent code style:

```bash
# Check code style
bundle exec rubocop

# Auto-fix violations where possible
bundle exec rubocop -a
```

### Interactive Development

Use the console for interactive development:

```bash
bin/console
```

This loads the gem and gives you an IRB session to experiment with the API.

## Making Changes

1. Create a feature branch:
   ```bash
   git checkout -b feature/your-feature-name
   ```
2. Make your changes
3. Add tests for new functionality
4. Ensure all tests pass: `bundle exec rake test`
5. Ensure code style passes: `bundle exec rubocop`
6. Update the CHANGELOG.md if needed
7. Commit your changes with a descriptive message
8. Push to your fork and create a pull request

## Code Guidelines

- Follow the existing code style
- Add tests for new functionality
- Update documentation as needed
- Keep commits focused and atomic
- Write clear commit messages

## Running Security Checks

```bash
bundle exec bundle-audit check --update
```

## Pull Request Process

1. Update the README.md if you're adding new features
2. Add an entry to CHANGELOG.md under "Unreleased"
3. Ensure CI passes (tests, style checks, security audit)
4. Request review from maintainers

## Questions?

Feel free to open an issue for questions about contributing or to discuss potential changes before implementing them.

Thank you for contributing!
