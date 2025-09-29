             /* ================================================ */
             /* Program: CHKNET - Network Status Health Check   */
             /* Purpose: Check network interfaces, TCP/IP, and  */
             /*          communication status                   */
             /* Author:  System Administrator                   */
             /* Date:    2025-07-28                            */
             /* ================================================ */

             PGM

             /* Variable declarations */
             DCL VAR(&MSGDTA) TYPE(*CHAR) LEN(512)
             DCL VAR(&MSGKEY) TYPE(*CHAR) LEN(4)
             DCL VAR(&OPTION) TYPE(*CHAR) LEN(1)
             DCL VAR(&CMD) TYPE(*CHAR) LEN(1000)

             /* Display header */
             SNDPGMMSG MSG('=== Network Status Health Check ===') +
                      TOPGMQ(*EXT) MSGTYPE(*INFO)

             /* Check TCP/IP interface status */
             SNDPGMMSG MSG('Checking TCP/IP interface status...') +
                      TOPGMQ(*EXT) MSGTYPE(*INFO)

             MONMSG MSGID(CPF0000) EXEC(DO)
                RCVMSG MSGTYPE(*EXCP) MSGDTA(&MSGDTA) MSGKEY(&MSGKEY)
                SNDPGMMSG MSG('Error checking TCP/IP interfaces: ' *CAT &MSGDTA) +
                         TOPGMQ(*EXT) MSGTYPE(*ESCAPE)
             ENDDO

             /* Display network interface configuration */
             CFGTCP OPTION(*WRKCFGSTS) CFGTYPE(*INTNETADR)
             MONMSG MSGID(CPF0000) EXEC(DO)
                SNDPGMMSG MSG('Warning: Could not display network interfaces') +
                         TOPGMQ(*EXT) MSGTYPE(*INFO)
             ENDDO

             /* Check active network connections */
             SNDPGMMSG MSG('Checking active network connections...') +
                      TOPGMQ(*EXT) MSGTYPE(*INFO)

             NETSTAT OPTION(*CNN)
             MONMSG MSGID(CPF0000) EXEC(DO)
                SNDPGMMSG MSG('Warning: Could not display network connections') +
                         TOPGMQ(*EXT) MSGTYPE(*INFO)
             ENDDO

             /* Check routing table */
             SNDPGMMSG MSG('Checking routing table...') +
                      TOPGMQ(*EXT) MSGTYPE(*INFO)

             NETSTAT OPTION(*RTE)
             MONMSG MSGID(CPF0000) EXEC(DO)
                SNDPGMMSG MSG('Warning: Could not display routing table') +
                         TOPGMQ(*EXT) MSGTYPE(*INFO)
             ENDDO

             /* Check DNS configuration */
             SNDPGMMSG MSG('Checking DNS configuration...') +
                      TOPGMQ(*EXT) MSGTYPE(*INFO)

             CFGTCP OPTION(*DSP) CFGTYPE(*DNS)
             MONMSG MSGID(CPF0000) EXEC(DO)
                SNDPGMMSG MSG('Warning: Could not display DNS configuration') +
                         TOPGMQ(*EXT) MSGTYPE(*INFO)
             ENDDO

             /* Check communication status */
             SNDPGMMSG MSG('Checking communication status...') +
                      TOPGMQ(*EXT) MSGTYPE(*INFO)

             WRKCFGSTS CFGTYPE(*DEV) CFGD(*CMN)
             MONMSG MSGID(CPF0000) EXEC(DO)
                SNDPGMMSG MSG('Warning: Could not display communication devices') +
                         TOPGMQ(*EXT) MSGTYPE(*INFO)
             ENDDO

             /* Check network server jobs */
             SNDPGMMSG MSG('Checking network server jobs...') +
                      TOPGMQ(*EXT) MSGTYPE(*INFO)

             WRKACTJOB SBS(QCMN) JOB(*ALL)
             MONMSG MSGID(CPF0000) EXEC(DO)
                SNDPGMMSG MSG('Warning: Could not display communication jobs') +
                         TOPGMQ(*EXT) MSGTYPE(*INFO)
             ENDDO

             /* Display completion message */
             SNDPGMMSG MSG('Network health check completed.') +
                      TOPGMQ(*EXT) MSGTYPE(*COMP)

             SNDPGMMSG MSG('Press Enter to continue...') +
                      TOPGMQ(*EXT) MSGTYPE(*INFO)

             /* Wait for user input */
             RCVMSG MSGTYPE(*INFO) RMV(*YES)

             ENDPGM
