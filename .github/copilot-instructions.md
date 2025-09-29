<!-- Use this file to provide workspace-specific custom instructions to Copilot. For more details, visit https://code.visualstudio.com/docs/copilot/copilot-customization#_use-a-githubcopilotinstructionsmd-file -->

# IBM i Development Instructions

This project contains IBM i CL (Control Language) programs and display files for system health monitoring.

## Development Guidelines

### CL Programming Standards
- Use structured programming techniques with proper indentation
- Include comprehensive error handling with MONMSG commands
- Use meaningful variable names with appropriate lengths (max 10 characters)
- Include program documentation headers with purpose, parameters, and author info
- Follow IBM i naming conventions (8.3 format for objects)

### Display File (DSPF) Standards
- Design user-friendly interfaces with clear navigation
- Use function keys consistently (F3=Exit, F12=Cancel, Enter=Select)
- Include appropriate field validation and error messaging
- Use colors and highlighting appropriately for readability

### File Organization
- Place source members in appropriate source files (QCLSRC for CL, QDDSSRC for display files)
- Use meaningful member names that reflect functionality
- Include source member text descriptions

### IBM i Specific Considerations
- Consider QSECOFR authority requirements for system commands
- Use appropriate library lists and qualified object names
- Include proper cleanup and resource management
- Test on different IBM i versions when possible

### Health Check Categories
- System performance monitoring (CPU, disk, memory)
- Job and subsystem status checks
- Library and object security verification
- Database integrity and performance
- Communication and network status
- Backup and recovery status

### Error Handling
- Implement comprehensive MONMSG commands for each CL command
- Provide meaningful error messages to users
- Log errors to appropriate system logs
- Include recovery procedures where applicable

When generating CL code, ensure:
- Proper DCL statements for all variables
- MONMSG commands after each critical operation
- Clear program flow with appropriate labels
- Consistent indentation and formatting
- Complete parameter validation
