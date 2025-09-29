# IBM i System Health Menu

A comprehensive CL program suite for IBM i system health monitoring and diagnostics.

## Overview

The **IBM i System Health Menu** provides a menu-driven interface for performing common system health checks on IBM i (AS/400) systems. This toolkit is designed for system administrators and operators to quickly assess system status and identify potential issues.

## Features

### Main Menu System
- **Interactive Menu Interface** - User-friendly display file with function key support
- **Error Handling** - Comprehensive error monitoring and recovery
- **Message Display** - Real-time status and error messages
- **Navigation** - F3=Exit, F12=Cancel, Enter=Select

### Health Check Modules

1. **System Performance Check (CHKPERF)**
   - CPU utilization monitoring
   - Memory usage analysis
   - Active job counting
   - Performance recommendations

2. **Job Status Check (CHKJOBS)**
   - Active job analysis by subsystem
   - Jobs waiting on messages (MSGW)
   - Long-running job identification
   - Job queue status

3. **Disk Space Check (CHKDISK)**
   - System ASP utilization
   - User ASP monitoring
   - IFS disk usage
   - Large object identification
   - Journal receiver space

4. **Subsystem Status Check (CHKSBSD)**
   - Critical subsystem verification
   - Autostart job monitoring
   - Workstation entry status
   - Emergency startup procedures

5. **Message Queue Check (CHKMSGQ)**
   - System operator queue monitoring
   - Critical message analysis
   - Break message handling
   - Reply-required message alerts

6. **Database Status Check (CHKDB)**
   - Database file integrity
   - Journal status verification
   - SQL performance monitoring
   - Index maintenance

7. **Security Audit Check (CHKSEC)**
   - User profile validation
   - Authority verification
   - Security audit log review
   - Password policy compliance

8. **Network Status Check (CHKNET)**
   - TCP/IP interface status
   - Communication line monitoring
   - Network job verification
   - Connection diagnostics

9. **Backup Status Check (CHKBKUP)**
   - Save operation verification
   - Media status checking
   - Backup schedule compliance
   - Recovery point validation

## Installation

### Prerequisites
- IBM i V7R1 or higher
- QSECOFR or equivalent authority for system commands
- Library for program objects (recommended: HEALTHLIB)

### Setup Steps

1. **Create Library**
   ```
   CRTLIB LIB(HEALTHLIB) TEXT('System Health Check Programs')
   ```

2. **Create Source Files**
   ```
   CRTSRCPF FILE(HEALTHLIB/QCLSRC) RCDLEN(112)
   CRTSRCPF FILE(HEALTHLIB/QDDSSRC) RCDLEN(112)
   ```

3. **Copy Source Members**
   - Copy all `.CLP` files to `HEALTHLIB/QCLSRC`
   - Copy all `.DSPF` files to `HEALTHLIB/QDDSSRC`

4. **Compile Display File**
   ```
   CRTDSPF FILE(HEALTHLIB/HEALTHMNU) SRCFILE(HEALTHLIB/QDDSSRC)
   ```

5. **Compile CL Programs**
   ```
   CRTCLPGM PGM(HEALTHLIB/HEALTHMNU) SRCFILE(HEALTHLIB/QCLSRC)
   CRTCLPGM PGM(HEALTHLIB/CHKPERF) SRCFILE(HEALTHLIB/QCLSRC)
   CRTCLPGM PGM(HEALTHLIB/CHKJOBS) SRCFILE(HEALTHLIB/QCLSRC)
   CRTCLPGM PGM(HEALTHLIB/CHKDISK) SRCFILE(HEALTHLIB/QCLSRC)
   CRTCLPGM PGM(HEALTHLIB/CHKSBSD) SRCFILE(HEALTHLIB/QCLSRC)
   CRTCLPGM PGM(HEALTHLIB/CHKMSGQ) SRCFILE(HEALTHLIB/QCLSRC)
   ```

6. **Add to Library List**
   ```
   ADDLIBLE LIB(HEALTHLIB) POSITION(*FIRST)
   ```

## Usage

### Starting the Menu
```
CALL HEALTHLIB/HEALTHMNU
```

### Menu Options
- **1** - System Performance Check
- **2** - Job Status Check  
- **3** - Disk Space Check
- **4** - Subsystem Status Check
- **5** - Message Queue Check
- **6** - Database Status Check
- **7** - Security Audit Check
- **8** - Network Status Check
- **9** - Backup Status Check

### Function Keys
- **F3** - Exit program
- **F12** - Cancel current operation
- **Enter** - Execute selected option

## Customization

### Modifying Check Parameters
Edit the CL programs to adjust:
- Warning thresholds
- Critical limits  
- Report formats
- Additional checks

### Adding New Checks
1. Create new CL program in QCLSRC
2. Add menu option to HEALTHMNU.CLP
3. Update display file if needed
4. Recompile programs

### Library Configuration
Change the `&PGMLIB` variable in HEALTHMNU.CLP to use different library:
```cl
DCL VAR(&PGMLIB) TYPE(*CHAR) LEN(10) VALUE('YOURLIBRARY')
```

## Troubleshooting

### Common Issues

**Authority Problems**
- Ensure user has *ALLOBJ or specific authorities
- Check program adopt authority if needed
- Verify library authorities

**Display File Not Found**
- Verify HEALTHMNU display file is compiled
- Check library list includes program library
- Confirm file authorities

**Program Not Found**
- Verify all CL programs are compiled
- Check library list configuration
- Confirm object authorities

### Error Messages
- **CPF0000** - General program error, check job log
- **CPF1010** - Subsystem not active
- **CPF1124** - Authority insufficient

## Security Considerations

### Required Authorities
- **\*ALLOBJ** - For full system monitoring
- **\*JOBCTL** - For job management commands
- **\*SPLCTL** - For spool file operations
- **\*SAVSYS** - For backup operations

### Sensitive Operations
- System performance monitoring
- Security audit functions
- User profile validation
- Authority checking

## Maintenance

### Regular Updates
- Review and update warning thresholds
- Add new system-specific checks
- Update documentation
- Test after system upgrades

### Monitoring Recommendations
- Run daily performance checks
- Weekly comprehensive review
- Monthly security audits
- Quarterly system optimization

## Support

### Documentation
- IBM i Knowledge Center
- Redbooks for system administration
- Local system administrator procedures

### Logging
- All operations logged to job log
- Critical issues sent to QSYSOPR
- Detailed reports available in spool files

## Version History

- **1.0** - Initial release with core health checks
- Menu-driven interface
- Comprehensive error handling
- Multi-module architecture

## License

This software is provided as-is for educational and operational use. Modify and distribute according to your organization's policies.

## Contributing

Contributions welcome for:
- Additional health check modules
- Enhanced error handling
- Performance improvements
- Documentation updates

## Project Structure

```
IBM i Menu/
├── source/
│   ├── QCLSRC/              # CL program source members
│   │   ├── HEALTHMNU.CLP    # Main menu program
│   │   ├── CHKPERF.CLP      # Performance monitoring
│   │   ├── CHKJOBS.CLP      # Job status analysis
│   │   ├── CHKDISK.CLP      # Disk space monitoring
│   │   ├── CHKSBSD.CLP      # Subsystem status check
│   │   ├── CHKMSGQ.CLP      # Message queue monitoring
│   │   ├── CHKDB.CLP        # Database health check
│   │   ├── CHKSEC.CLP       # Security audit
│   │   ├── CHKNET.CLP       # Network status check
│   │   └── CHKBKUP.CLP      # Backup status review
│   └── QDDSSRC/             # Display file source members
│       └── HEALTHMNU.DSPF   # Main menu display file
├── scripts/                 # Deployment and utility scripts
│   ├── compile_all.sh       # Linux/IBM i compilation script
│   └── deploy_windows.bat   # Windows deployment script
├── docs/                    # Documentation
│   ├── installation.md     # Installation guide
│   ├── health-check-reference.md  # Health check details
│   ├── customization.md     # Customization guide
│   └── sample-outputs.md    # Sample outputs and examples
├── .vscode/                 # VS Code workspace configuration
│   └── tasks.json          # Build and deployment tasks
├── .github/                 # GitHub and Copilot configuration
│   └── copilot-instructions.md  # IBM i CL coding standards
├── README.md               # This file
└── PROJECT-SUMMARY.md      # Complete project overview
```

## Detailed Documentation

For comprehensive information about installation, usage, and customization:

- **[Installation Guide](docs/installation.md)** - Complete setup instructions with troubleshooting
- **[Health Check Reference](docs/health-check-reference.md)** - Detailed explanation of each health check module
- **[Customization Guide](docs/customization.md)** - How to modify and extend the system
- **[Sample Outputs](docs/sample-outputs.md)** - Examples of normal and error conditions
- **[Project Summary](PROJECT-SUMMARY.md)** - Complete project overview and technical details

## Development Environment

This project includes VS Code integration with:
- **Tasks configuration** for building and deploying
- **Copilot instructions** for IBM i CL programming standards
- **Source organization** following IBM i conventions
- **Cross-platform deployment** scripts

### VS Code Tasks
- `Build: Compile All Programs` - Compile all CL programs and display files
- `Deploy: Upload Sources` - Deploy sources to IBM i system
- `View: Display Source Structure` - Show project organization
