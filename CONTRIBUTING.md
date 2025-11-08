# Contributing to Android Security Toolkit

Thank you for your interest in contributing to the Android Security Toolkit! This document provides guidelines for contributing to this project.

## Code of Conduct

By participating in this project, you agree to:
- Be respectful and inclusive
- Focus on constructive criticism
- Accept feedback gracefully
- Put the community first

## How to Contribute

### Reporting Bugs

Before creating bug reports, please check existing issues. When creating a bug report, include:

- **Clear title and description**
- **Steps to reproduce**
- **Expected vs actual behavior**
- **Environment details** (OS, Android version, tool versions)
- **Screenshots** if applicable
- **Error logs** (sanitized of sensitive data)

### Suggesting Enhancements

Enhancement suggestions are welcome! Please provide:

- **Use case description**
- **Proposed solution**
- **Alternative solutions considered**
- **Additional context**

### Pull Requests

1. **Fork the repository**
2. **Create a feature branch**
   ```bash
   git checkout -b feature/YourFeatureName
   ```
3. **Make your changes**
   - Follow existing code style
   - Add comments for complex logic
   - Update documentation as needed
4. **Test your changes**
   - Ensure all scripts work correctly
   - Test on different Android versions if possible
5. **Commit with clear messages**
   ```bash
   git commit -m "feat: Add new security check for X"
   ```
6. **Push to your fork**
7. **Submit a Pull Request**

## Development Guidelines

### Code Style

- Use consistent indentation (4 spaces for shell scripts)
- Add error handling for all operations
- Include helpful error messages
- Comment complex operations
- Follow ShellCheck recommendations

### Security Considerations

- Never commit credentials or sensitive data
- Sanitize all user inputs
- Add ethical usage warnings where appropriate
- Follow secure coding practices

### Documentation

- Update README.md for new features
- Add inline comments for complex code
- Include usage examples
- Document any new dependencies

### Testing

Before submitting:

1. Test on clean environment
2. Verify no hardcoded paths
3. Check for credential leaks
4. Ensure ethical warnings are present
5. Test error handling

## Commit Message Format

We use conventional commits:

- `feat:` New feature
- `fix:` Bug fix
- `docs:` Documentation changes
- `style:` Code style changes
- `refactor:` Code refactoring
- `test:` Test additions/changes
- `chore:` Maintenance tasks

Example:
```
feat: Add SSL certificate validation check

- Implement cert chain verification
- Add reporting for weak certificates
- Include remediation suggestions
```

## What We're Looking For

- New security checks and validations
- Performance improvements
- Better error handling
- Documentation improvements
- Cross-platform compatibility
- Additional analysis techniques

## Questions?

Feel free to open an issue for:
- Clarification on contributing
- Discussion of new features
- General questions about the project

## Recognition

Contributors will be recognized in:
- Project documentation
- Release notes
- Contributors list

Thank you for helping improve Android security research tools!