             PGM
/* ================================================================== */
/* Program Name: HEALTHMNU                                           */
/* Description:  IBM i System Health Check Menu                      */
/* Author:       System Administrator                                 */
/* Date:         January 28, 2025                                     */
/* Version:      1.0                                                  */
/*                                                                    */
/* Purpose:      Main menu program for IBM i health monitoring       */
/*               Provides access to various system health checks     */
/*                                                                    */
/* Parameters:   None                                                 */
/* ================================================================== */

             /* Variable Declarations */
             DCL        VAR(&OPTION) TYPE(*CHAR) LEN(1)
             DCL        VAR(&MSG) TYPE(*CHAR) LEN(78)
             DCL        VAR(&MSGID) TYPE(*CHAR) LEN(7)
             DCL        VAR(&MSGDTA) TYPE(*CHAR) LEN(100)
             DCL        VAR(&PGMLIB) TYPE(*CHAR) LEN(10) VALUE('HEALTHLIB')
             DCL        VAR(&USERLIB) TYPE(*CHAR) LEN(10)
             DCL        VAR(&CURLIB) TYPE(*CHAR) LEN(10)

             /* Error monitoring setup */
             MONMSG     MSGID(CPF0000) EXEC(GOTO CMDLBL(ERROR))

             /* Initialize variables */
             CHGVAR     VAR(&MSG) VALUE(' ')
             
             /* Get current library settings */
             RTVJOBA    CURLIB(&CURLIB)
             RTVJOBA    USRLIBL(&USERLIB)

 DISPLAY:    /* Display menu screen */
             DSPF       FILE(HEALTHMNU)
             MONMSG     MSGID(CPF0000) EXEC(GOTO CMDLBL(ERROR))

             /* Clear previous messages */
             CHGVAR     VAR(&MSG) VALUE(' ')

             /* Check for function keys */
             IF         COND(&IN03 *EQ '1') THEN(GOTO CMDLBL(EXIT))
             IF         COND(&IN12 *EQ '1') THEN(GOTO CMDLBL(EXIT))

             /* Process selected option */
             SELECT
             
             WHEN       COND(&OPTION *EQ '1') DO
                        CHGVAR VAR(&MSG) VALUE('System Performance Check - Starting...')
                        CALL PGM(&PGMLIB/CHKPERF)
                        MONMSG MSGID(CPF0000) EXEC(DO)
                          CHGVAR VAR(&MSG) VALUE('ERROR: Performance check failed')
                        ENDDO
             ENDDO

             WHEN       COND(&OPTION *EQ '2') DO
                        CHGVAR VAR(&MSG) VALUE('Job Status Check - Starting...')
                        CALL PGM(&PGMLIB/CHKJOBS)
                        MONMSG MSGID(CPF0000) EXEC(DO)
                          CHGVAR VAR(&MSG) VALUE('ERROR: Job status check failed')
                        ENDDO
             ENDDO

             WHEN       COND(&OPTION *EQ '3') DO
                        CHGVAR VAR(&MSG) VALUE('Disk Space Check - Starting...')
                        CALL PGM(&PGMLIB/CHKDISK)
                        MONMSG MSGID(CPF0000) EXEC(DO)
                          CHGVAR VAR(&MSG) VALUE('ERROR: Disk space check failed')
                        ENDDO
             ENDDO

             WHEN       COND(&OPTION *EQ '4') DO
                        CHGVAR VAR(&MSG) VALUE('Subsystem Status Check - Starting...')
                        CALL PGM(&PGMLIB/CHKSBSD)
                        MONMSG MSGID(CPF0000) EXEC(DO)
                          CHGVAR VAR(&MSG) VALUE('ERROR: Subsystem check failed')
                        ENDDO
             ENDDO

             WHEN       COND(&OPTION *EQ '5') DO
                        CHGVAR VAR(&MSG) VALUE('Message Queue Check - Starting...')
                        CALL PGM(&PGMLIB/CHKMSGQ)
                        MONMSG MSGID(CPF0000) EXEC(DO)
                          CHGVAR VAR(&MSG) VALUE('ERROR: Message queue check failed')
                        ENDDO
             ENDDO

             WHEN       COND(&OPTION *EQ '6') DO
                        CHGVAR VAR(&MSG) VALUE('Database Status Check - Starting...')
                        CALL PGM(&PGMLIB/CHKDB)
                        MONMSG MSGID(CPF0000) EXEC(DO)
                          CHGVAR VAR(&MSG) VALUE('ERROR: Database check failed')
                        ENDDO
             ENDDO

             WHEN       COND(&OPTION *EQ '7') DO
                        CHGVAR VAR(&MSG) VALUE('Security Audit Check - Starting...')
                        CALL PGM(&PGMLIB/CHKSEC)
                        MONMSG MSGID(CPF0000) EXEC(DO)
                          CHGVAR VAR(&MSG) VALUE('ERROR: Security check failed')
                        ENDDO
             ENDDO

             WHEN       COND(&OPTION *EQ '8') DO
                        CHGVAR VAR(&MSG) VALUE('Network Status Check - Starting...')
                        CALL PGM(&PGMLIB/CHKNET)
                        MONMSG MSGID(CPF0000) EXEC(DO)
                          CHGVAR VAR(&MSG) VALUE('ERROR: Network check failed')
                        ENDDO
             ENDDO

             WHEN       COND(&OPTION *EQ '9') DO
                        CHGVAR VAR(&MSG) VALUE('Backup Status Check - Starting...')
                        CALL PGM(&PGMLIB/CHKBKUP)
                        MONMSG MSGID(CPF0000) EXEC(DO)
                          CHGVAR VAR(&MSG) VALUE('ERROR: Backup check failed')
                        ENDDO
             ENDDO

             OTHERWISE  DO
                        IF COND(&OPTION *NE ' ') THEN(DO)
                          CHGVAR VAR(&MSG) VALUE('Invalid option selected')
                        ENDDO
             ENDDO

             ENDSELECT

             /* Reset option field and redisplay */
             CHGVAR     VAR(&OPTION) VALUE(' ')
             GOTO       CMDLBL(DISPLAY)

 ERROR:      /* Error handling routine */
             RCVMSG     RMV(*NO) MSGTYPE(*EXCP) MSG(&MSGDTA) MSGID(&MSGID)
             CHGVAR     VAR(&MSG) VALUE('ERROR ' *CAT &MSGID *CAT ': ' *CAT +
                          %SST(&MSGDTA 1 50))
             GOTO       CMDLBL(DISPLAY)

 EXIT:       /* Program termination */
             ENDPGM
