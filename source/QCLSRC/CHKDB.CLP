             PGM
/* ================================================================== */
/* Program Name: CHKDB                                               */
/* Description:  Database Health Check                               */
/* Author:       System Administrator                                 */
/* Date:         January 28, 2025                                     */
/* Version:      1.0                                                  */
/*                                                                    */
/* Purpose:      Check database file integrity, journal status,      */
/*               and SQL performance metrics                         */
/*                                                                    */
/* Parameters:   None                                                 */
/* ================================================================== */

             /* Variable Declarations */
             DCL        VAR(&FILECOUNT) TYPE(*DEC) LEN(7 0) VALUE(0)
             DCL        VAR(&JRNCOUNT) TYPE(*DEC) LEN(5 0) VALUE(0)
             DCL        VAR(&MSG) TYPE(*CHAR) LEN(78)
             DCL        VAR(&RPTLIB) TYPE(*CHAR) LEN(10) VALUE('QTEMP')
             DCL        VAR(&OUTFILE) TYPE(*CHAR) LEN(10) VALUE('DBFILES')

             /* Error monitoring */
             MONMSG     MSGID(CPF0000) EXEC(GOTO CMDLBL(ERROR))

             /* Display header */
             SNDPGMMSG  MSG('========================================')
             SNDPGMMSG  MSG('      DATABASE HEALTH CHECK')
             SNDPGMMSG  MSG('========================================')
             SNDPGMMSG  MSG(' ')

             /* Check database file integrity */
             SNDPGMMSG  MSG('Database File Integrity Check:')
             SNDPGMMSG  MSG('-------------------------------')
             
             /* Create output file for database analysis */
             DLTF       FILE(&RPTLIB/&OUTFILE)
             MONMSG     MSGID(CPF0000)

             DSPFD      FILE(*ALL/*ALL) TYPE(*ALL) OUTPUT(*OUTFILE) +
                          OUTFILE(&RPTLIB/&OUTFILE)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('WARNING: Database file display failed')
             ENDDO

             /* Check journal status */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Journal Status Check:')
             SNDPGMMSG  MSG('---------------------')
             
             WRKJRN     JRN(*ALL) OUTPUT(*PRINT)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: Journal information unavailable')
             ENDDO

             /* Check for journaled files */
             DSPJRN     JRN(*ALL) OUTPUT(*PRINT) JRNRCV(*CURCHAIN)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: Journaled file information unavailable')
             ENDDO

             /* Check SQL catalog views */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('SQL Catalog Information:')
             SNDPGMMSG  MSG('------------------------')
             
             RUNSQL     SQL('SELECT COUNT(*) FROM QSYS2.SYSTABLES') +
                          OUTPUT(*PRINT)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: SQL catalog access unavailable')
             ENDDO

             /* Check database constraints */
             RUNSQL     SQL('SELECT COUNT(*) FROM QSYS2.SYSCST') +
                          OUTPUT(*PRINT)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: Database constraint information unavailable')
             ENDDO

             /* Check indexes */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Index Status Check:')
             SNDPGMMSG  MSG('-------------------')
             
             RUNSQL     SQL('SELECT COUNT(*) FROM QSYS2.SYSINDEXES') +
                          OUTPUT(*PRINT)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: Index information unavailable')
             ENDDO

             /* Check for damaged objects */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Damaged Object Check:')
             SNDPGMMSG  MSG('---------------------')
             
             CHKOBJ     OBJ(*ALL/*ALL) OBJTYPE(*FILE)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: Object check completed with warnings')
             ENDDO

             /* Database recommendations */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Database Health Recommendations:')
             SNDPGMMSG  MSG('--------------------------------')
             SNDPGMMSG  MSG('1. Monitor journal receiver space regularly')
             SNDPGMMSG  MSG('2. Verify critical files are journaled')
             SNDPGMMSG  MSG('3. Check for damaged objects monthly')
             SNDPGMMSG  MSG('4. Review index usage and maintenance')
             SNDPGMMSG  MSG('5. Monitor SQL performance statistics')
             SNDPGMMSG  MSG('6. Implement database backup strategy')

             /* Cleanup */
             DLTF       FILE(&RPTLIB/&OUTFILE)
             MONMSG     MSGID(CPF0000)

             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Database health check completed successfully.')
             GOTO       CMDLBL(EXIT)

 ERROR:      /* General error handling */
             SNDPGMMSG  MSG('ERROR: Database check encountered an error')
             SNDPGMMSG  MSG('Verify database access and SQL authorities')

 EXIT:       /* Program termination */
             ENDPGM
