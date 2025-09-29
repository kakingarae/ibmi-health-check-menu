             PGM
/* ================================================================== */
/* Program Name: CHKMSGQ                                             */
/* Description:  Message Queue Health Check                          */
/* Author:       System Administrator                                 */
/* Date:         January 28, 2025                                     */
/* Version:      1.0                                                  */
/*                                                                    */
/* Purpose:      Check system and user message queues for            */
/*               critical messages and queue status                  */
/*                                                                    */
/* Parameters:   None                                                 */
/* ================================================================== */

             /* Variable Declarations */
             DCL        VAR(&MSGCOUNT) TYPE(*DEC) LEN(5 0) VALUE(0)
             DCL        VAR(&CRITCOUNT) TYPE(*DEC) LEN(5 0) VALUE(0)
             DCL        VAR(&MSG) TYPE(*CHAR) LEN(78)
             DCL        VAR(&MSGQ1) TYPE(*CHAR) LEN(10) VALUE('QSYSOPR')
             DCL        VAR(&MSGQ2) TYPE(*CHAR) LEN(10) VALUE('QSYS')
             DCL        VAR(&MSGQ3) TYPE(*CHAR) LEN(10) VALUE('QHST')

             /* Error monitoring */
             MONMSG     MSGID(CPF0000) EXEC(GOTO CMDLBL(ERROR))

             /* Display header */
             SNDPGMMSG  MSG('==========================================')
             SNDPGMMSG  MSG('      MESSAGE QUEUE HEALTH CHECK')
             SNDPGMMSG  MSG('==========================================')
             SNDPGMMSG  MSG(' ')

             /* Check system operator message queue */
             SNDPGMMSG  MSG('System Operator Message Queue (QSYSOPR):')
             SNDPGMMSG  MSG('----------------------------------------')
             
             DSPMSG     MSGQ(&MSGQ1) OUTPUT(*PRINT) MSGTYPE(*ALL)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('WARNING: Unable to display QSYSOPR messages')
             ENDDO

             /* Check system message queue */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('System Message Queue (QSYS):')
             SNDPGMMSG  MSG('-----------------------------')
             
             DSPMSG     MSGQ(QSYS/&MSGQ2) OUTPUT(*PRINT) MSGTYPE(*ALL)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: QSYS message queue status unknown')
             ENDDO

             /* Check history log */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('History Log Messages:')
             SNDPGMMSG  MSG('---------------------')
             
             DSPLOG     OUTPUT(*PRINT) PERIOD(*TODAY)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('WARNING: Unable to display history log')
             ENDDO

             /* Check for critical message types */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Critical Message Analysis:')
             SNDPGMMSG  MSG('--------------------------')
             
             /* Check for CPF messages in history */
             DSPLOG     OUTPUT(*PRINT) MSGID(CPF*) PERIOD(*TODAY)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: No CPF messages found for today')
             ENDDO

             /* Check for MCH messages (machine check) */
             DSPLOG     OUTPUT(*PRINT) MSGID(MCH*) PERIOD(*TODAY)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: No MCH messages found for today')
             ENDDO

             /* Check for RNX messages (runtime exceptions) */
             DSPLOG     OUTPUT(*PRINT) MSGID(RNX*) PERIOD(*TODAY)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: No RNX messages found for today')
             ENDDO

             /* Check job log for current session */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Current Job Log Analysis:')
             SNDPGMMSG  MSG('-------------------------')
             
             DSPJOBLOG  OUTPUT(*PRINT)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: Job log display unavailable')
             ENDDO

             /* Check message queue attributes */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Message Queue Attributes:')
             SNDPGMMSG  MSG('-------------------------')
             
             WRKMSGQ    MSGQ(&MSGQ1)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('WARNING: Unable to check QSYSOPR attributes')
             ENDDO

             /* Check for break messages */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Break Message Status:')
             SNDPGMMSG  MSG('---------------------')
             
             DSPMSG     MSGQ(&MSGQ1) MSGTYPE(*BREAK)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: No break messages pending')
             ENDDO

             /* Check reply required messages */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Reply Required Messages:')
             SNDPGMMSG  MSG('------------------------')
             
             DSPMSG     MSGQ(&MSGQ1) MSGTYPE(*INQ)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: No inquiry messages pending')
             ENDDO

             /* User message queue checks */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('User Message Queue Summary:')
             SNDPGMMSG  MSG('---------------------------')
             
             WRKMSGQ    MSGQ(*ALL)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: User message queue summary unavailable')
             ENDDO

             /* Message queue recommendations */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Message Queue Recommendations:')
             SNDPGMMSG  MSG('------------------------------')
             SNDPGMMSG  MSG('1. Monitor QSYSOPR regularly for system alerts')
             SNDPGMMSG  MSG('2. Respond to inquiry messages promptly')
             SNDPGMMSG  MSG('3. Clear old messages to prevent queue overflow')
             SNDPGMMSG  MSG('4. Set up automated message monitoring')
             SNDPGMMSG  MSG('5. Review critical message filters')
             SNDPGMMSG  MSG('6. Configure break message handling')

             /* Display common message IDs to watch */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Critical Message IDs to Monitor:')
             SNDPGMMSG  MSG('--------------------------------')
             SNDPGMMSG  MSG('CPF1124 - Job ended abnormally')
             SNDPGMMSG  MSG('CPF1241 - Receive data queue is damaged')
             SNDPGMMSG  MSG('CPI1125 - Job start request cancelled')
             SNDPGMMSG  MSG('CPF9999 - Function check')
             SNDPGMMSG  MSG('MCH1202 - Decimal data error')
             SNDPGMMSG  MSG('RNX0100 - Array index not valid')

             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Message queue check completed successfully.')
             GOTO       CMDLBL(EXIT)

 ERROR:      /* General error handling */
             SNDPGMMSG  MSG('ERROR: Message queue check encountered an error')
             SNDPGMMSG  MSG('Verify message queue authority and availability')

 EXIT:       /* Program termination */
             ENDPGM
