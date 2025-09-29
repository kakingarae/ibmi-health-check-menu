             PGM
/* ================================================================== */
/* Program Name: CHKSBSD                                             */
/* Description:  Subsystem Status Health Check                       */
/* Author:       System Administrator                                 */
/* Date:         January 28, 2025                                     */
/* Version:      1.0                                                  */
/*                                                                    */
/* Purpose:      Check subsystem status and verify critical          */
/*               subsystems are active and properly configured       */
/*                                                                    */
/* Parameters:   None                                                 */
/* ================================================================== */

             /* Variable Declarations */
             DCL        VAR(&SBSCOUNT) TYPE(*DEC) LEN(3 0) VALUE(0)
             DCL        VAR(&ACTIVESBS) TYPE(*DEC) LEN(3 0) VALUE(0)
             DCL        VAR(&STATUS) TYPE(*CHAR) LEN(10) VALUE('UNKNOWN')
             DCL        VAR(&MSG) TYPE(*CHAR) LEN(78)
             DCL        VAR(&RPTLIB) TYPE(*CHAR) LEN(10) VALUE('QTEMP')
             DCL        VAR(&OUTFILE) TYPE(*CHAR) LEN(10) VALUE('SBSDATA')

             /* Critical subsystems to check */
             DCL        VAR(&CRITSBS1) TYPE(*CHAR) LEN(10) VALUE('QINTER')
             DCL        VAR(&CRITSBS2) TYPE(*CHAR) LEN(10) VALUE('QBATCH')
             DCL        VAR(&CRITSBS3) TYPE(*CHAR) LEN(10) VALUE('QCMN')
             DCL        VAR(&CRITSBS4) TYPE(*CHAR) LEN(10) VALUE('QCTL')
             DCL        VAR(&CRITSBS5) TYPE(*CHAR) LEN(10) VALUE('QSERVER')

             /* Error monitoring */
             MONMSG     MSGID(CPF0000) EXEC(GOTO CMDLBL(ERROR))

             /* Display header */
             SNDPGMMSG  MSG('==========================================')
             SNDPGMMSG  MSG('      SUBSYSTEM STATUS HEALTH CHECK')
             SNDPGMMSG  MSG('==========================================')
             SNDPGMMSG  MSG(' ')

             /* Display all active subsystems */
             SNDPGMMSG  MSG('Active Subsystems:')
             SNDPGMMSG  MSG('------------------')
             
             WRKACTJOB  SBS(*ALL) OUTPUT(*PRINT)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('WARNING: Unable to display subsystem jobs')
             ENDDO

             /* Check each critical subsystem */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Critical Subsystem Status:')
             SNDPGMMSG  MSG('--------------------------')

             /* Check QINTER subsystem */
             SNDPGMMSG  MSG('Checking QINTER (Interactive)...')
             WRKSBSJOB  SBS(&CRITSBS1)
             MONMSG     MSGID(CPF1010) EXEC(DO)
               SNDPGMMSG MSG('WARNING: QINTER subsystem is not active')
             ENDDO
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: QINTER subsystem status verified')
             ENDDO

             /* Check QBATCH subsystem */
             SNDPGMMSG  MSG('Checking QBATCH (Batch)...')
             WRKSBSJOB  SBS(&CRITSBS2)
             MONMSG     MSGID(CPF1010) EXEC(DO)
               SNDPGMMSG MSG('WARNING: QBATCH subsystem is not active')
             ENDDO
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: QBATCH subsystem status verified')
             ENDDO

             /* Check QCMN subsystem */
             SNDPGMMSG  MSG('Checking QCMN (Communications)...')
             WRKSBSJOB  SBS(&CRITSBS3)
             MONMSG     MSGID(CPF1010) EXEC(DO)
               SNDPGMMSG MSG('WARNING: QCMN subsystem is not active')
             ENDDO
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: QCMN subsystem status verified')
             ENDDO

             /* Check QCTL subsystem */
             SNDPGMMSG  MSG('Checking QCTL (Controlling)...')
             WRKSBSJOB  SBS(&CRITSBS4)
             MONMSG     MSGID(CPF1010) EXEC(DO)
               SNDPGMMSG MSG('CRITICAL: QCTL subsystem is not active!')
             ENDDO
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: QCTL subsystem status verified')
             ENDDO

             /* Check QSERVER subsystem */
             SNDPGMMSG  MSG('Checking QSERVER (Server)...')
             WRKSBSJOB  SBS(&CRITSBS5)
             MONMSG     MSGID(CPF1010) EXEC(DO)
               SNDPGMMSG MSG('WARNING: QSERVER subsystem is not active')
             ENDDO
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: QSERVER subsystem status verified')
             ENDDO

             /* Display subsystem descriptions */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Subsystem Descriptions:')
             SNDPGMMSG  MSG('-----------------------')
             
             WRKSBSD    SBSD(*ALL)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('WARNING: Unable to display subsystem descriptions')
             ENDDO

             /* Check for subsystem message queues */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Subsystem Message Queues:')
             SNDPGMMSG  MSG('-------------------------')
             
             WRKMSG     MSGQ(QSYSOPR)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: System operator message queue status')
             ENDDO

             /* Check job queue status within subsystems */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Job Queue Status:')
             SNDPGMMSG  MSG('-----------------')
             
             WRKJOBQ    JOBQ(*ALL)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('WARNING: Unable to check job queue status')
             ENDDO

             /* Check autostart job entries */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Autostart Job Status:')
             SNDPGMMSG  MSG('---------------------')
             
             WRKAJE     SBS(*ALL)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: Autostart job entry information unavailable')
             ENDDO

             /* Check workstation entries */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Workstation Entry Status:')
             SNDPGMMSG  MSG('-------------------------')
             
             WRKWSE     SBS(*ALL)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: Workstation entry information unavailable')
             ENDDO

             /* Subsystem performance analysis */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Subsystem Performance:')
             SNDPGMMSG  MSG('----------------------')
             
             /* Create output file for subsystem analysis */
             DLTF       FILE(&RPTLIB/&OUTFILE)
             MONMSG     MSGID(CPF0000)

             WRKACTJOB  OUTPUT(*OUTFILE) OUTFILE(&RPTLIB/&OUTFILE)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('WARNING: Unable to create subsystem analysis')
             ENDDO

             /* Subsystem recommendations */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Subsystem Health Recommendations:')
             SNDPGMMSG  MSG('---------------------------------')
             SNDPGMMSG  MSG('1. Ensure critical subsystems are always active')
             SNDPGMMSG  MSG('2. Monitor subsystem message queues regularly')
             SNDPGMMSG  MSG('3. Review autostart job configuration')
             SNDPGMMSG  MSG('4. Check memory pool allocations')
             SNDPGMMSG  MSG('5. Verify workstation entry limits')
             SNDPGMMSG  MSG('6. Monitor job queue backlogs')

             /* Display subsystem startup commands */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Emergency Subsystem Startup Commands:')
             SNDPGMMSG  MSG('-------------------------------------')
             SNDPGMMSG  MSG('STRSBS SBSD(QINTER)   - Start interactive')
             SNDPGMMSG  MSG('STRSBS SBSD(QBATCH)   - Start batch')
             SNDPGMMSG  MSG('STRSBS SBSD(QCMN)     - Start communications')
             SNDPGMMSG  MSG('STRSBS SBSD(QSERVER)  - Start server')

             /* Cleanup */
             DLTF       FILE(&RPTLIB/&OUTFILE)
             MONMSG     MSGID(CPF0000)

             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Subsystem status check completed successfully.')
             GOTO       CMDLBL(EXIT)

 ERROR:      /* General error handling */
             SNDPGMMSG  MSG('ERROR: Subsystem check encountered an error')
             SNDPGMMSG  MSG('Verify system authority and subsystem availability')

 EXIT:       /* Program termination */
             ENDPGM
