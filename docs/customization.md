# Customization Guide

## Overview

The IBM i Health Check Menu system is designed to be easily customizable for your specific environment. This guide explains how to modify the programs to meet your organization's needs.

## Customizing the Main Menu

### Adding New Menu Options

To add a new health check option to the main menu:

1. **Modify the Display File** (`HEALTHMNU.DSPF`):
   ```
   A*%%EC
   A                                      DSPSIZ(24 80 *DS3)
   A                                      CA03(03 'Exit')
   A                                      CA12(12 'Cancel')
   A                                      PRINT
   A          R SFL                       SFL
   A*%%TS SD 20250728 152800 ADMIN       REL-V7R5M0  5770-WDS
   A            SFLOPTION    1A  B  8  2VALUES(' ' '1' '2' '3' '4' '5' '6' '7' '8' '9' 'X')
   A            SFLTEXT     78A  O  8  5DSPATR(UL)
   A          R SFLCTL                    SFLCTL(SFL)
   A*%%TS SD 20250728 152800 ADMIN       REL-V7R5M0  5770-WDS
   A                                      SFLSIZ(999)
   A                                      SFLPAG(14)
   A            MSG          78A  O 24  2DSPATR(BL)
   A          R HEADER
   A*%%TS SD 20250728 152800 ADMIN       REL-V7R5M0  5770-WDS
   A                            1 34'IBM i Health Check Menu'
   A                            3  2'Type options, press Enter.'
   A                            5  2'Opt  Description'
   A                            6  2'---  -----------'
   A                           22  2'F3=Exit   F12=Cancel'
   A                           23  2'Selection or command'
   A                           23 23'===> '
   A            SELECTION     10A  B 23 28DSPATR(UL)
   ```

2. **Update the CL Program** (`HEALTHMNU.CLP`):
   Add a new `SELECT` statement and call your new program:
   ```cl
   SELECT
       /* Existing options... */
       WHEN COND(&OPTION *EQ 'X') THEN(DO)
           CALL PGM(YOURCUSTOMPGM)
           MONMSG MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('Error running custom check') TOPGMQ(*EXT)
           ENDDO
       ENDSELECT
   ```

### Modifying Menu Text

Edit the display file to change menu option descriptions:
- Update the `SFLTEXT` values in the CL program
- Recompile both the display file and CL program

## Customizing Health Check Programs

### Performance Thresholds

Modify `CHKPERF.CLP` to set custom warning thresholds:

```cl
/* Custom threshold variables */
DCL VAR(&CPUTHRESH) TYPE(*DEC) LEN(3 0) VALUE(80)
DCL VAR(&MEMTHRESH) TYPE(*DEC) LEN(3 0) VALUE(85)
DCL VAR(&ASPTHRESH) TYPE(*DEC) LEN(3 0) VALUE(90)

/* Add threshold checking logic */
IF COND(&CPUUSED *GT &CPUTHRESH) THEN(DO)
    SNDPGMMSG MSG('WARNING: CPU usage exceeds ' *CAT %CHAR(&CPUTHRESH) *CAT '%') +
             TOPGMQ(*EXT) MSGTYPE(*INFO)
ENDDO
```

### Adding Custom Commands

To add custom IBM i commands to any health check:

```cl
/* Custom command example */
SNDPGMMSG MSG('Running custom system check...') +
         TOPGMQ(*EXT) MSGTYPE(*INFO)

YOURCUSTOMCMD PARM1(VALUE1) PARM2(VALUE2)
MONMSG MSGID(CPF0000) EXEC(DO)
    RCVMSG MSGTYPE(*EXCP) MSGDTA(&MSGDTA) MSGKEY(&MSGKEY)
    SNDPGMMSG MSG('Custom command failed: ' *CAT &MSGDTA) +
             TOPGMQ(*EXT) MSGTYPE(*ESCAPE)
ENDDO
```

### Environment-Specific Modifications

#### Development Environment
- Reduce thresholds for testing
- Add debug messages
- Include additional diagnostic information

#### Production Environment
- Set strict thresholds
- Enable logging to specific message queues
- Add notification mechanisms

## Adding Automated Scheduling

### Create Batch Versions

Create batch-friendly versions of health checks:

```cl
PGM PARM(&LOGLIB)

/* Batch version parameters */
DCL VAR(&LOGLIB) TYPE(*CHAR) LEN(10)
DCL VAR(&LOGFILE) TYPE(*CHAR) LEN(10) VALUE('HEALTHLOG')

/* Redirect output to log file */
OVRDBF FILE(QPRINT) TOFILE(&LOGLIB/&LOGFILE) MBR(*FIRST)

/* Run health check */
CALL PGM(CHKPERF)

/* Remove override */
DLTOVR FILE(QPRINT)

ENDPGM
```

### Schedule Regular Checks

Create job schedule entries:

```
ADDJOBSCDE JOB(DAILYHLTH) CMD(CALL PGM(MYLIB/BATCHHEALTH)) +
           FRQ(*DAILY) SCDTIME(060000) SCDDATE(*MONTHSTR) +
           JOBD(QBATCH) USER(QSYSOPR)
```

## Integration with Other Systems

### Email Notifications

Add email alerts for critical conditions:

```cl
/* Email notification for critical alerts */
IF COND(&CRITICAL *EQ '1') THEN(DO)
    SNDSMTPEMM RCP(('admin@company.com')) +
               SUBJECT('IBM i Health Check Alert') +
               NOTE('Critical condition detected on system')
ENDDO
```

### SNMP Integration

For environments with SNMP monitoring:

```cl
/* Send SNMP trap for critical conditions */
CHGSNMPA SYSCTC(*ON) SYSCNT(('admin@company.com'))
SNDSNMPMSG MSG('Health check alert: Critical condition')
```

### Log File Integration

Integrate with system logging:

```cl
/* Log to specific message queue */
SNDMSG MSG('Health check completed: ' *CAT &STATUS) +
       TOUSR(*SYSOPR) MSGTYPE(*INFO)

/* Log to IFS file */
CPYTOIMPF FROMFILE(QTEMP/HEALTHRPT) +
          TOSTMF('/logs/health/' *CAT &DATE *CAT '.log')
```

## Security Considerations

### User Authority Requirements

Different health checks require different authority levels:

- **Basic Checks**: `*USE` authority to system commands
- **Performance Checks**: `*JOBCTL` special authority
- **Security Audits**: `*AUDIT` and `*SECADM` special authority
- **Backup Checks**: `*SAVSYS` special authority

### Creating Restricted Versions

Create versions with limited authority requirements:

```cl
/* Check if user has required authority */
RTVUSRPRF USRPRF(*CURRENT) SPCAUT(&SPCAUT)
IF COND(&SPCAUT *NE '*JOBCTL') THEN(DO)
    SNDPGMMSG MSG('Insufficient authority for performance check') +
             TOPGMQ(*EXT) MSGTYPE(*ESCAPE)
    RETURN
ENDDO
```

## Error Handling Customization

### Enhanced Error Logging

Implement comprehensive error logging:

```cl
/* Enhanced error handling */
MONMSG MSGID(CPF0000) EXEC(DO)
    RCVMSG MSGTYPE(*EXCP) MSGDTA(&MSGDTA) MSGKEY(&MSGKEY) +
           MSGID(&MSGID) SEV(&SEV)
    
    /* Log detailed error information */
    SNDMSG MSG('Health check error: ' *CAT &MSGID *CAT ' ' +
              *CAT &MSGDTA) TOUSR(QSYSOPR)
    
    /* Continue with next check or exit */
    IF COND(&SEV *GT 30) THEN(DO)
        GOTO CMDLBL(ERROR_EXIT)
    ENDDO
ENDDO
```

### Custom Error Recovery

Implement automatic error recovery:

```cl
/* Retry mechanism */
DCL VAR(&RETRYCOUNT) TYPE(*DEC) LEN(2 0) VALUE(0)

RETRY_LOOP:
MONMSG MSGID(CPF0000) EXEC(DO)
    CHGVAR VAR(&RETRYCOUNT) VALUE(&RETRYCOUNT + 1)
    IF COND(&RETRYCOUNT *LT 3) THEN(DO)
        DLYJOB DLY(5)  /* Wait 5 seconds */
        GOTO CMDLBL(RETRY_LOOP)
    ENDDO
    /* Final failure handling */
    SNDPGMMSG MSG('Command failed after 3 retries') +
             TOPGMQ(*EXT) MSGTYPE(*ESCAPE)
ENDDO
```

## Performance Optimization

### Reducing Execution Time

For environments requiring faster execution:

```cl
/* Parallel execution of checks */
SBMJOB CMD(CALL PGM(CHKPERF)) JOB(PERFCHK) JOBD(QBATCH)
SBMJOB CMD(CALL PGM(CHKDISK)) JOB(DISKCHK) JOBD(QBATCH)
SBMJOB CMD(CALL PGM(CHKJOBS)) JOB(JOBCHK) JOBD(QBATCH)

/* Wait for completion */
WRKACTJOB JOB(*ALL) OUTPUT(*PRINT)
```

### Selective Checking

Implement conditional checks based on time or system load:

```cl
/* Skip intensive checks during business hours */
RTVSYSVAL SYSVAL(QTIME) RTNVAR(&SYSTIME)
IF COND(&SYSTIME *GE '080000' *AND &SYSTIME *LE '170000') THEN(DO)
    SNDPGMMSG MSG('Skipping intensive checks during business hours') +
             TOPGMQ(*EXT) MSGTYPE(*INFO)
    RETURN
ENDDO
```

## Testing Your Customizations

1. **Test in Development Environment**
   - Compile all modified programs
   - Test each menu option thoroughly
   - Verify error handling works correctly

2. **Validate Authority Requirements**
   - Test with different user profiles
   - Verify security restrictions work as expected

3. **Performance Testing**
   - Monitor execution time
   - Check system impact during execution
   - Validate parallel execution if implemented

4. **Integration Testing**
   - Test email notifications
   - Verify log file creation
   - Check scheduled job execution

## Deployment Checklist

- [ ] All source changes tested in development
- [ ] Compilation successful on target system
- [ ] Authority requirements documented
- [ ] User training materials updated
- [ ] Backup procedures tested
- [ ] Monitoring integration verified
- [ ] Documentation updated
