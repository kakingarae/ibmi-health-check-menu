# Health Check Reference

## Health Check Categories

### 1. Performance Monitoring (CHKPERF)

**Purpose**: Monitor system performance metrics including CPU usage, memory utilization, and active jobs.

**Commands Used**:
- `WRKSYSSTS` - Display system status
- `WRKACTJOB` - Work with active jobs
- `WRKSYSVAL` - Work with system values
- `DSPLOG` - Display system log entries

**Key Metrics**:
- Current processing unit used percentage
- Main storage utilization
- Number of active jobs
- System ASP usage
- Critical system values

**Thresholds to Monitor**:
- CPU usage > 80%
- Main storage > 90%
- Active jobs > system capacity
- ASP usage > 85%

### 2. Job Status Monitoring (CHKJOBS)

**Purpose**: Check status of critical system jobs and subsystems.

**Commands Used**:
- `WRKACTJOB` - Work with active jobs in critical subsystems
- `WRKSBS` - Work with subsystem descriptions
- `DSPJOBLOG` - Display job logs for critical jobs

**Key Areas**:
- QINTER subsystem jobs
- QBATCH subsystem jobs
- QCMN subsystem jobs
- System router jobs
- Spooling subsystem jobs

**Warning Signs**:
- Critical subsystems not active
- High number of jobs in MSGW status
- Router jobs not running
- Spooling problems

### 3. Disk Space Monitoring (CHKDISK)

**Purpose**: Monitor disk space usage across all ASPs and critical directories.

**Commands Used**:
- `WRKSYSSTS` - System ASP information
- `WRKASPSTS` - Work with ASP status
- `WRKOBJ` - Work with objects to check sizes
- `WRKLNK` - Check IFS directory sizes

**Key Metrics**:
- System ASP percentage used
- User ASP percentage used
- IFS space utilization
- Temporary storage usage
- Largest objects consuming space

**Critical Thresholds**:
- System ASP > 85%
- Any ASP > 90%
- IFS root directory > 80%
- QTEMP library size

### 4. Subsystem Status (CHKSBSD)

**Purpose**: Verify all critical subsystems are active and properly configured.

**Commands Used**:
- `WRKSBS` - Work with subsystem descriptions
- `WRKSBSJOB` - Work with subsystem jobs
- `DSPSBSD` - Display subsystem descriptions

**Critical Subsystems**:
- QINTER - Interactive jobs
- QBATCH - Batch processing
- QCMN - Communications
- QCTL - Controlling subsystem
- QSPL - Spooling
- QSYSWRK - System work

### 5. Message Queue Monitoring (CHKMSGQ)

**Purpose**: Check system message queues for critical messages and alerts.

**Commands Used**:
- `DSPMSG` - Display messages in critical queues
- `WRKMSGQ` - Work with message queues
- `WRKUSRPRF` - Check user profile message queues

**Key Message Queues**:
- QSYSOPR - System operator messages
- QSYSMSG - System messages
- QHST - History log messages
- User profile message queues

**Message Types to Monitor**:
- Inquiry messages requiring response
- Escape messages indicating errors
- Notify messages about system events

### 6. Database Health (CHKDB)

**Purpose**: Monitor database performance and integrity.

**Commands Used**:
- `WRKACTJOB` - Database server jobs
- `WRKSYSSTS` - Database performance metrics
- `DSPFD` - File descriptions and statistics

**Key Areas**:
- Database server job status
- SQL performance
- File access statistics
- Index maintenance status
- Database cross-reference files

### 7. Security Audit (CHKSEC)

**Purpose**: Review security settings and user activity.

**Commands Used**:
- `WRKSYSVAL` - Security-related system values
- `WRKUSRPRF` - User profile analysis
- `DSPAUDJRN` - Security audit journal
- `WRKOBJOWN` - Object ownership review

**Security Areas**:
- System security level
- User profile settings
- Special authority assignments
- Object authority changes
- Sign-on attempts and failures

### 8. Network Status (CHKNET)

**Purpose**: Monitor network interfaces and communication status.

**Commands Used**:
- `CFGTCP` - TCP/IP configuration
- `NETSTAT` - Network statistics
- `WRKCFGSTS` - Communication device status

**Network Components**:
- TCP/IP interface status
- Active network connections
- Routing table entries
- DNS configuration
- Communication device status

### 9. Backup Status (CHKBKUP)

**Purpose**: Verify backup operations and recovery readiness.

**Commands Used**:
- `DSPLOG` - Save operation history
- `WRKCFGSTS` - Backup device status
- `WRKOBJ` - Save file inventory
- `WRKJOBSCDE` - Scheduled backup jobs

**Backup Areas**:
- Recent save operations
- Backup device availability
- Save file management
- Backup job scheduling
- BRMS integration (if available)

## Interpreting Results

### Normal Operations
- All subsystems active
- CPU usage under 70%
- Disk space under 80%
- No critical messages in QSYSOPR
- Regular backup completions

### Warning Conditions
- CPU usage 70-85%
- Disk space 80-90%
- Minor subsystem issues
- Informational messages in queues
- Backup delays

### Critical Conditions
- CPU usage > 85%
- Disk space > 90%
- Critical subsystems down
- Inquiry messages requiring response
- Failed backup operations

## Recommended Actions

### Daily Checks
1. Run performance check (CHKPERF)
2. Review message queues (CHKMSGQ)
3. Check disk space (CHKDISK)
4. Verify backup status (CHKBKUP)

### Weekly Checks
1. Full subsystem review (CHKSBSD)
2. Job status analysis (CHKJOBS)
3. Database health check (CHKDB)
4. Network status review (CHKNET)

### Monthly Checks
1. Security audit (CHKSEC)
2. Complete system review
3. Trend analysis
4. Capacity planning review
