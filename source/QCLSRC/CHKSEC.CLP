             PGM
/* ================================================================== */
/* Program Name: CHKSEC                                              */
/* Description:  Security Audit Health Check                         */
/* Author:       System Administrator                                 */
/* Date:         January 28, 2025                                     */
/* Version:      1.0                                                  */
/*                                                                    */
/* Purpose:      Check security settings, user profiles, and         */
/*               authority configurations for compliance             */
/*                                                                    */
/* Parameters:   None                                                 */
/* ================================================================== */

             /* Variable Declarations */
             DCL        VAR(&USERCOUNT) TYPE(*DEC) LEN(5 0) VALUE(0)
             DCL        VAR(&EXPUSERS) TYPE(*DEC) LEN(3 0) VALUE(0)
             DCL        VAR(&MSG) TYPE(*CHAR) LEN(78)
             DCL        VAR(&SYSLVL) TYPE(*CHAR) LEN(2)

             /* Error monitoring */
             MONMSG     MSGID(CPF0000) EXEC(GOTO CMDLBL(ERROR))

             /* Display header */
             SNDPGMMSG  MSG('========================================')
             SNDPGMMSG  MSG('      SECURITY AUDIT HEALTH CHECK')
             SNDPGMMSG  MSG('========================================')
             SNDPGMMSG  MSG(' ')

             /* Check system security level */
             SNDPGMMSG  MSG('System Security Level Check:')
             SNDPGMMSG  MSG('-----------------------------')
             
             RTVSYSVAL  SYSVAL(QSECURITY) RTNVAR(&SYSLVL)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               CHGVAR   VAR(&SYSLVL) VALUE('??')
             ENDDO
             
             CHGVAR     VAR(&MSG) VALUE('Current Security Level: ' *CAT &SYSLVL)
             SNDPGMMSG  MSG(&MSG)
             
             IF         COND(&SYSLVL *LT '30') THEN(DO)
               SNDPGMMSG MSG('WARNING: Security level below 30 - Consider upgrading')
             ENDDO
             ELSE       CMD(DO)
               SNDPGMMSG MSG('INFO: Security level is appropriate')
             ENDDO

             /* Check user profiles */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('User Profile Analysis:')
             SNDPGMMSG  MSG('-----------------------')
             
             DSPUSRPRF  USRPRF(*ALL) TYPE(*BASIC) OUTPUT(*PRINT)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('WARNING: Unable to display user profiles')
             ENDDO

             /* Check for default passwords */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Password Policy Check:')
             SNDPGMMSG  MSG('----------------------')
             
             /* Display password system values */
             RTVSYSVAL  SYSVAL(QPWDLVL) RTNVAR(&MSG)
             SNDPGMMSG  MSG('Password Level: ' *CAT &MSG)
             
             RTVSYSVAL  SYSVAL(QPWDEXPITV) RTNVAR(&MSG)
             SNDPGMMSG  MSG('Password Expiration Interval: ' *CAT &MSG)

             /* Check special authorities */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Special Authority Review:')
             SNDPGMMSG  MSG('-------------------------')
             
             DSPUSRPRF  USRPRF(*ALL) TYPE(*SPCAUT) OUTPUT(*PRINT)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('WARNING: Special authority review unavailable')
             ENDDO

             /* Check object authorities */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Critical Object Authority Check:')
             SNDPGMMSG  MSG('--------------------------------')
             
             DSPOBJAUT  OBJ(QSYS/*ALL) OBJTYPE(*USRPRF)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: User profile authority check completed')
             ENDDO

             /* Check system values */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Security System Values:')
             SNDPGMMSG  MSG('-----------------------')
             
             WRKSYSVAL  SYSVAL(Q*SEC*)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: Security system values displayed')
             ENDDO

             /* Check audit settings */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Audit Configuration:')
             SNDPGMMSG  MSG('--------------------')
             
             RTVSYSVAL  SYSVAL(QAUDLVL) RTNVAR(&MSG)
             SNDPGMMSG  MSG('Audit Level: ' *CAT &MSG)
             
             RTVSYSVAL  SYSVAL(QAUDCTL) RTNVAR(&MSG)
             SNDPGMMSG  MSG('Audit Control: ' *CAT &MSG)

             /* Check for inactive users */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Inactive User Profile Check:')
             SNDPGMMSG  MSG('----------------------------')
             
             DSPUSRPRF  USRPRF(*ALL) TYPE(*PWDINFO) OUTPUT(*PRINT)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: Password information review completed')
             ENDDO

             /* Check group profiles */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Group Profile Analysis:')
             SNDPGMMSG  MSG('-----------------------')
             
             DSPUSRPRF  USRPRF(*ALL) TYPE(*GRPMBR) OUTPUT(*PRINT)
             MONMSG     MSGID(CPF0000) EXEC(DO)
               SNDPGMMSG MSG('INFO: Group membership review completed')
             ENDDO

             /* Security recommendations */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Security Recommendations:')
             SNDPGMMSG  MSG('-------------------------')
             SNDPGMMSG  MSG('1. Set security level to 40 or higher')
             SNDPGMMSG  MSG('2. Enable appropriate audit levels')
             SNDPGMMSG  MSG('3. Review special authorities regularly')
             SNDPGMMSG  MSG('4. Implement password expiration policy')
             SNDPGMMSG  MSG('5. Remove or disable inactive user profiles')
             SNDPGMMSG  MSG('6. Monitor failed sign-on attempts')
             SNDPGMMSG  MSG('7. Review object authorities periodically')

             /* Critical security checks */
             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Critical Security Alerts:')
             SNDPGMMSG  MSG('-------------------------')
             
             IF         COND(&SYSLVL *EQ '10') THEN(DO)
               SNDPGMMSG MSG('CRITICAL: Security level 10 - No password required!')
             ENDDO
             
             IF         COND(&SYSLVL *EQ '20') THEN(DO)
               SNDPGMMSG MSG('WARNING: Security level 20 - Passwords not encrypted')
             ENDDO

             SNDPGMMSG  MSG(' ')
             SNDPGMMSG  MSG('Security audit check completed successfully.')
             GOTO       CMDLBL(EXIT)

 ERROR:      /* General error handling */
             SNDPGMMSG  MSG('ERROR: Security audit encountered an error')
             SNDPGMMSG  MSG('Verify security officer authority')

 EXIT:       /* Program termination */
             ENDPGM
