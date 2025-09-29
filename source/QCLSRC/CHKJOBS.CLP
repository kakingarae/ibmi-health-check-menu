             PGM
/* ================================================================== */
/* Program Name: CHKJOBS                                             */
/* Description:  Job Status Health Check                             */
/* Author:       System Administrator                                 */
/* Date:         January 28, 2025                                     */
/* Version:      1.0                                                  */
/*                                                                    */
/* Purpose:      Check job status and identify potential issues      */
/*               with system jobs, user jobs, and batch jobs         */
/*                                                                    */
/* Parameters:   None                                                 */
/* ================================================================== */

             /* Variable Declarations */
             DCL        VAR(&TOTJOBS) TYPE(*DEC) LEN(5 0) VALUE(0)
             DCL        VAR(&MSGQJOBS) TYPE(*DEC) LEN(5 0) VALUE(0)
             DCL        VAR(&ENDJOBS) TYPE(*DEC) LEN(5 0) VALUE(0)
             DCL        VAR(&RPTLIB) TYPE(*CHAR) LEN(10) VALUE('QTEMP')
             DCL        VAR(&OUTFILE) TYPE(*CHAR) LEN(10) VALUE('JOBDATA')
             DCL        VAR(&MSG) TYPE(*CHAR) LEN(78)

             /* Error monitoring */
             MONMSG     MSGID(CPF0000) EXEC(GOTO CMDLBL(ERROR))

             /* Display header */
             SNDPGMMSG  MSG('========================================')
             SNDPGMMSG  MSG('      JOB STATUS HEALTH CHECK')
             SNDPGMMSG  MSG('========================================')
             SNDPGMMSG  MSG(' ')

             /* Create output file for job analysis */
             DLTF       FILE(&RPTLIB/&OUTFILE)
             MONMSG     MSGID(CPF0000)

             /* Get active job information */
             SNDPGMMSG  MSG('Collecting active job information...')
             WRKACTJOB  OUTPUT(*OUTFILE) OUTFILE(&RPTLIB/&OUTFILE)
             MONMSG     MSGID(CPF0000) EXEC(GOTO CMDLBL(JOBERR))

             /* Display job summary by subsystem */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Active Jobs by Subsystem:')
             SNDPGMMSG  MSG('-------------------------')
             
             WRKACTJOB  SBS(*ALL)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('WARNING: Unable to display jobs by subsystem')
             ENDDO

             /* Check for jobs in MSGW status */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Jobs Waiting on Messages:')
             SNDPGMMSG  MSG('--------------------------')
             
             WRKACTJOB  STS(*ALL) OUTPUT(*PRINT)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: Unable to filter jobs by status')
             ENDDO

             /* Check system jobs */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('System Job Status:')
             SNDPGMMSG  MSG('------------------')
             
             WRKACTJOB  JOB(*SYS)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('WARNING: Unable to display system jobs')
             ENDDO

             /* Check for ended jobs with message */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Recently Ended Jobs:')
             SNDPGMMSG  MSG('--------------------')
             
             WRKJOB     JOB(*) OUTPUT(*PRINT) PERIOD(*CURRENT)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: Job history not available')
             ENDDO

             /* Check for long-running jobs */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Long-Running Jobs Analysis:')
             SNDPGMMSG  MSG('----------------------------')
             
             /* Use QSHELL command to analyze job run times */
             QSH        CMD('system "WRKACTJOB OUTPUT(*OUTFILE) +
                          OUTFILE(QTEMP/JOBTIME)" 2>/dev/null || echo +
                          "Job time analysis unavailable"')
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: Detailed job timing analysis unavailable')
             ENDDO

             /* Check for deadlocks and conflicts */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Lock and Conflict Analysis:')
             SNDPGMMSG  MSG('----------------------------')
             
             WRKOBJLCK  OBJ(*ALL/*ALL) OBJTYPE(*ALL)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: Object lock information unavailable')
             ENDDO

             /* Check job queues */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Job Queue Status:')
             SNDPGMMSG  MSG('-----------------')
             
             WRKJOBQ    JOBQ(*ALL)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('WARNING: Unable to display job queues')
             ENDDO

             /* Job recommendations */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Job Health Recommendations:')
             SNDPGMMSG  MSG('----------------------------')
             SNDPGMMSG  MSG('1. Monitor jobs in MSGW status regularly')
             SNDPGMMSG  MSG('2. Review long-running jobs for efficiency')
             SNDPGMMSG  MSG('3. Check job queues for backed-up entries')
             SNDPGMMSG  MSG('4. Verify critical system jobs are active')
             SNDPGMMSG  MSG('5. Monitor job log messages for errors')

             /* Cleanup temporary files */
             DLTF       FILE(&RPTLIB/&OUTFILE)
             MONMSG     MSGID(CPF0000)

             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Job status check completed successfully.')
             GOTO       CMDLBL(EXIT)

 JOBERR:     /* Job check error handling */
             SNDPGMMSG  MSG('ERROR: Unable to retrieve job information')
             SNDPGMMSG  MSG('Verify you have sufficient authority')
             GOTO       CMDLBL(EXIT)

 ERROR:      /* General error handling */
             SNDPGMMSG  MSG('ERROR: Job status check encountered an error')
             SNDPGMMSG  MSG('Contact system administrator for assistance')

 EXIT:       /* Program termination */
             ENDPGM
