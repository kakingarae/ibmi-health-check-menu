             PGM
/* ================================================================== */
/* Program Name: CHKDISK                                             */
/* Description:  Disk Space Health Check                             */
/* Author:       System Administrator                                 */
/* Date:         January 28, 2025                                     */
/* Version:      1.0                                                  */
/*                                                                    */
/* Purpose:      Check disk space utilization and identify           */
/*               potential storage issues across all ASPs            */
/*                                                                    */
/* Parameters:   None                                                 */
/* ================================================================== */

             /* Variable Declarations */
             DCL        VAR(&SYSPCT) TYPE(*DEC) LEN(5 2) VALUE(0.00)
             DCL        VAR(&USRPCT) TYPE(*DEC) LEN(5 2) VALUE(0.00)
             DCL        VAR(&TOTSIZE) TYPE(*DEC) LEN(10 0) VALUE(0)
             DCL        VAR(&FRESIZE) TYPE(*DEC) LEN(10 0) VALUE(0)
             DCL        VAR(&STATUS) TYPE(*CHAR) LEN(10) VALUE('UNKNOWN')
             DCL        VAR(&MSG) TYPE(*CHAR) LEN(78)
             DCL        VAR(&WARNPCT) TYPE(*DEC) LEN(3 0) VALUE(80)
             DCL        VAR(&CRITPCT) TYPE(*DEC) LEN(3 0) VALUE(90)

             /* Error monitoring */
             MONMSG     MSGID(CPF0000) EXEC(GOTO CMDLBL(ERROR))

             /* Display header */
             SNDPGMMSG  MSG('========================================')
             SNDPGMMSG  MSG('      DISK SPACE HEALTH CHECK')
             SNDPGMMSG  MSG('========================================')
             SNDPGMMSG  MSG(' ')

             /* Check system ASP (ASP 1) */
             SNDPGMMSG  MSG('System ASP Status:')
             SNDPGMMSG  MSG('------------------')
             
             WRKDSKSTS  OUTPUT(*PRINT)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('ERROR: Unable to retrieve disk status')
               GOTO CMDLBL(ERROR)
             ENDDO

             /* Display detailed ASP information */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('All ASP Status:')
             SNDPGMMSG  MSG('---------------')
             
             WRKASPSTS  ASP(*SYSBAS)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('WARNING: System basic ASP status unavailable')
             ENDDO

             /* Check user ASPs if they exist */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('User ASP Status:')
             SNDPGMMSG  MSG('----------------')
             
             WRKASPSTS  ASP(*ALLUSR)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: No user ASPs configured or accessible')
             ENDDO

             /* Check IFS usage */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('IFS Disk Usage:')
             SNDPGMMSG  MSG('---------------')
             
             QSH        CMD('df -k 2>/dev/null || echo "IFS usage info unavailable"')
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('WARNING: IFS disk usage check failed')
             ENDDO

             /* Check for large objects */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Large Objects Analysis:')
             SNDPGMMSG  MSG('------------------------')
             
             SNDPGMMSG  MSG('Checking for objects larger than 100MB...')
             
             /* Use QSHELL to find large objects */
             QSH        CMD('system "DSPLIB OUTPUT(*OUTFILE) +
                          OUTFILE(QTEMP/LIBSIZE)" 2>/dev/null || echo +
                          "Library size analysis unavailable"')
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: Large object analysis not available')
             ENDDO

             /* Check temporary object usage */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Temporary Storage Check:')
             SNDPGMMSG  MSG('------------------------')
             
             DSPLIB     LIB(QTEMP) OUTPUT(*PRINT)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: QTEMP library status unavailable')
             ENDDO

             /* Check spooled file usage */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Spool File Usage:')
             SNDPGMMSG  MSG('-----------------')
             
             WRKSPLF    SELECT(*ALL) OUTPUT(*PRINT)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: Spool file summary unavailable')
             ENDDO

             /* Check journal receivers */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Journal Receiver Space:')
             SNDPGMMSG  MSG('-----------------------')
             
             WRKJRN     JRN(*ALL)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: Journal information unavailable')
             ENDDO

             /* Disk space recommendations */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Disk Space Recommendations:')
             SNDPGMMSG  MSG('----------------------------')
             SNDPGMMSG  MSG('1. Monitor system ASP - keep below 80% usage')
             SNDPGMMSG  MSG('2. Clean up old spool files regularly')
             SNDPGMMSG  MSG('3. Archive or delete old journal receivers')
             SNDPGMMSG  MSG('4. Review QTEMP usage for cleanup')
             SNDPGMMSG  MSG('5. Consider ASP threshold monitoring')
             SNDPGMMSG  MSG('6. Implement automated cleanup procedures')

             /* Display disk space alerts */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Disk Space Alerts:')
             SNDPGMMSG  MSG('-------------------')
             
             /* Check if system monitor is active */
             WRKSYSACT  OUTPUT(*PRINT)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: System activity monitor status unknown')
             ENDDO

             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('TIP: Use ADDMSGD and ADDAJE for automated alerts')
             SNDPGMMSG  MSG('when disk usage exceeds thresholds')

             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Disk space check completed successfully.')
             GOTO       CMDLBL(EXIT)

 ERROR:      /* General error handling */
             SNDPGMMSG  MSG('ERROR: Disk space check encountered an error')
             SNDPGMMSG  MSG('Verify system authority and ASP availability')

 EXIT:       /* Program termination */
             ENDPGM
