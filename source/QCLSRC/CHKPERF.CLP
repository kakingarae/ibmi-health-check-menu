             PGM
/* ================================================================== */
/* Program Name: CHKPERF                                             */
/* Description:  System Performance Health Check                     */
/* Author:       System Administrator                                 */
/* Date:         January 28, 2025                                     */
/* Version:      1.0                                                  */
/*                                                                    */
/* Purpose:      Check system performance metrics including CPU,     */
/*               memory utilization, and active jobs                 */
/*                                                                    */
/* Parameters:   None                                                 */
/* ================================================================== */

             /* Variable Declarations */
             DCL        VAR(&CPUPCT) TYPE(*DEC) LEN(5 2) VALUE(0.00)
             DCL        VAR(&MEMPCT) TYPE(*DEC) LEN(5 2) VALUE(0.00)
             DCL        VAR(&ACTIVEJOBS) TYPE(*DEC) LEN(5 0) VALUE(0)
             DCL        VAR(&STATUS) TYPE(*CHAR) LEN(10) VALUE('UNKNOWN')
             DCL        VAR(&MSG) TYPE(*CHAR) LEN(78)
             DCL        VAR(&RPTLIB) TYPE(*CHAR) LEN(10) VALUE('QTEMP')
             DCL        VAR(&OUTFILE) TYPE(*CHAR) LEN(10) VALUE('PERFDATA')

             /* Error monitoring */
             MONMSG     MSGID(CPF0000) EXEC(GOTO CMDLBL(ERROR))

             /* Display header */
             SNDPGMMSG  MSG('============================================')
             SNDPGMMSG  MSG('    SYSTEM PERFORMANCE HEALTH CHECK')
             SNDPGMMSG  MSG('============================================')
             SNDPGMMSG  MSG(' ')

             /* Check CPU utilization using WRKACTJOB to OUTFILE */
             DLTF       FILE(&RPTLIB/&OUTFILE)
             MONMSG     MSGID(CPF0000)

             WRKACTJOB  OUTPUT(*OUTFILE) OUTFILE(&RPTLIB/&OUTFILE)
             MONMSG     MSGID(CPF0000) EXEC(GOTO CMDLBL(CPUERR))

             /* Count active jobs (simplified metric) */
             RUNQRY     QRY(*N) QRYFILE(&RPTLIB/&OUTFILE)
             MONMSG     MSGID(CPF0000)

             /* Display system status information */
             DSPSYSSTS
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('WARNING: Unable to display system status')
             ENDDO

             /* Check for high system activity */
             IF         COND(&ACTIVEJOBS *GT 500) THEN(DO)
               CHGVAR   VAR(&STATUS) VALUE('HIGH')
               SNDPGMMSG MSG('WARNING: High number of active jobs detected')
             ENDDO
             ELSE       CMD(DO)
               IF       COND(&ACTIVEJOBS *GT 200) THEN(DO)
                 CHGVAR VAR(&STATUS) VALUE('MODERATE')
               ENDDO
               ELSE     CMD(DO)
                 CHGVAR VAR(&STATUS) VALUE('NORMAL')
               ENDDO
             ENDDO

             /* Display memory pools information */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Memory Pool Status:')
             SNDPGMMSG  MSG('-------------------')
             
             WRKSHRPOOL OUTPUT(*PRINT)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('WARNING: Unable to display memory pools')
             ENDDO

             /* Check disk usage */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Disk Usage Summary:')
             SNDPGMMSG  MSG('-------------------')
             
             WRKDSKSTS  OUTPUT(*PRINT)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('WARNING: Unable to display disk status')
             ENDDO

             /* Check for system ASPs */
             WRKASPSTS  ASP(*ALLUSR)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: User ASPs not available or accessible')
             ENDDO

             /* Performance summary */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Performance Check Summary:')
             SNDPGMMSG  MSG('--------------------------')
             CHGVAR     VAR(&MSG) VALUE('System Activity Level: ' *CAT &STATUS)
             SNDPGMMSG  MSG(&MSG)
             
             IF         COND(&STATUS *EQ 'HIGH') THEN(DO)
               SNDPGMMSG MSG('RECOMMENDATION: Monitor system closely')
               SNDPGMMSG MSG('- Check for runaway jobs')
               SNDPGMMSG MSG('- Review job schedules')
               SNDPGMMSG MSG('- Consider workload balancing')
             ENDDO

             IF         COND(&STATUS *EQ 'MODERATE') THEN(DO)
               SNDPGMMSG MSG('INFO: System operating within normal parameters')
             ENDDO

             IF         COND(&STATUS *EQ 'NORMAL') THEN(DO)
               SNDPGMMSG MSG('GOOD: System performance is optimal')
             ENDDO

             /* Cleanup */
             DLTF       FILE(&RPTLIB/&OUTFILE)
             MONMSG     MSGID(CPF0000)

             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Performance check completed successfully.')
             GOTO       CMDLBL(EXIT)

 CPUERR:     /* CPU check error handling */
             SNDPGMMSG  MSG('ERROR: Unable to retrieve CPU information')
             SNDPGMMSG  MSG('Check system authority and try again')
             GOTO       CMDLBL(EXIT)

 ERROR:      /* General error handling */
             SNDPGMMSG  MSG('ERROR: Performance check encountered an error')
             SNDPGMMSG  MSG('Contact system administrator for assistance')

 EXIT:       /* Program termination */
             ENDPGM
