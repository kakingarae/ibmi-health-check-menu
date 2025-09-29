             /* ================================================ */
             /* Program: CHKBKUP - Backup Status Health Check   */
             /* Purpose: Check backup status, save operations,  */
             /*          and recovery readiness                 */
             /* Author:  System Administrator                   */
             /* Date:    2025-07-28                            */
             /* ================================================ */

             PGM

             /* Variable declarations */
             DCL VAR(&MSGDTA) TYPE(*CHAR) LEN(512)
             DCL VAR(&MSGKEY) TYPE(*CHAR) LEN(4)
             DCL VAR(&OPTION) TYPE(*CHAR) LEN(1)
             DCL VAR(&SAVFLIB) TYPE(*CHAR) LEN(10) VALUE('QGPL')

             /* Display header */
             SNDPGMMSG MSG('=== Backup Status Health Check ===') +
                      TOPGMQ(*EXT) MSGTYPE(*INFO)

             /* Check recent save operations from history log */
             SNDPGMMSG MSG('Checking recent save operations...') +
                      TOPGMQ(*EXT) MSGTYPE(*INFO)

             DSPLOG OPTION(*HIST) MSGID(CPC3722 CPC3703 CPC3704) +
                   PERIOD((0700000000) (*AVAIL))
             MONMSG MSGID(CPF0000) EXEC(DO)
                SNDPGMMSG MSG('Warning: Could not display save operation history') +
                         TOPGMQ(*EXT) MSGTYPE(*INFO)
             ENDDO

             /* Check backup device status */
             SNDPGMMSG MSG('Checking backup device configuration...') +
                      TOPGMQ(*EXT) MSGTYPE(*INFO)

             WRKCFGSTS CFGTYPE(*DEV) CFGD(*TAP)
             MONMSG MSGID(CPF0000) EXEC(DO)
                SNDPGMMSG MSG('Info: No tape devices configured') +
                         TOPGMQ(*EXT) MSGTYPE(*INFO)
             ENDDO

             WRKCFGSTS CFGTYPE(*DEV) CFGD(*OPT)
             MONMSG MSGID(CPF0000) EXEC(DO)
                SNDPGMMSG MSG('Info: No optical devices configured') +
                         TOPGMQ(*EXT) MSGTYPE(*INFO)
             ENDDO

             /* Check save file status in common libraries */
             SNDPGMMSG MSG('Checking save files in common libraries...') +
                      TOPGMQ(*EXT) MSGTYPE(*INFO)

             WRKOBJ OBJ(QGPL/*) OBJTYPE(*SAVF)
             MONMSG MSGID(CPF0000) EXEC(DO)
                SNDPGMMSG MSG('Info: No save files found in QGPL') +
                         TOPGMQ(*EXT) MSGTYPE(*INFO)
             ENDDO

             WRKOBJ OBJ(QTEMP/*) OBJTYPE(*SAVF)
             MONMSG MSGID(CPF0000) EXEC(DO)
                SNDPGMMSG MSG('Info: No save files found in QTEMP') +
                         TOPGMQ(*EXT) MSGTYPE(*INFO)
             ENDDO

             /* Check system backup jobs */
             SNDPGMMSG MSG('Checking backup-related jobs...') +
                      TOPGMQ(*EXT) MSGTYPE(*INFO)

             WRKACTJOB JOB(QSAVE*) OPTION(*ALL)
             MONMSG MSGID(CPF0000) EXEC(DO)
                SNDPGMMSG MSG('Info: No active save jobs found') +
                         TOPGMQ(*EXT) MSGTYPE(*INFO)
             ENDDO

             /* Check for scheduled backup jobs */
             SNDPGMMSG MSG('Checking job schedule entries...') +
                      TOPGMQ(*EXT) MSGTYPE(*INFO)

             WRKJOBSCDE
             MONMSG MSGID(CPF0000) EXEC(DO)
                SNDPGMMSG MSG('Warning: Could not display job schedule') +
                         TOPGMQ(*EXT) MSGTYPE(*INFO)
             ENDDO

             /* Check disk space for backup operations */
             SNDPGMMSG MSG('Checking available disk space...') +
                      TOPGMQ(*EXT) MSGTYPE(*INFO)

             WRKSYSSTS OPTION(*POOL)
             MONMSG MSGID(CPF0000) EXEC(DO)
                SNDPGMMSG MSG('Warning: Could not display system storage') +
                         TOPGMQ(*EXT) MSGTYPE(*INFO)
             ENDDO

             /* Check IFS backup considerations */
             SNDPGMMSG MSG('Checking IFS space usage...') +
                      TOPGMQ(*EXT) MSGTYPE(*INFO)

             WRKLNK OBJ('/') DSPOPT(*SIZE)
             MONMSG MSGID(CPF0000) EXEC(DO)
                SNDPGMMSG MSG('Warning: Could not display IFS usage') +
                         TOPGMQ(*EXT) MSGTYPE(*INFO)
             ENDDO

             /* Check BRMS if available */
             SNDPGMMSG MSG('Checking for BRMS (Backup Recovery Media Services)...') +
                      TOPGMQ(*EXT) MSGTYPE(*INFO)

             CHKOBJ OBJ(QBRM/QBRMSRV) OBJTYPE(*PGM)
             MONMSG MSGID(CPF9801) EXEC(DO)
                SNDPGMMSG MSG('Info: BRMS not installed or not available') +
                         TOPGMQ(*EXT) MSGTYPE(*INFO)
                GOTO CMDLBL(NOBRMSCHK)
             ENDDO

             /* If BRMS is available, show status */
             WRKMEDBRM
             MONMSG MSGID(CPF0000) EXEC(DO)
                SNDPGMMSG MSG('Warning: Could not access BRMS media information') +
                         TOPGMQ(*EXT) MSGTYPE(*INFO)
             ENDDO

             NOBRMSCHK:

             /* Display completion message */
             SNDPGMMSG MSG('Backup status health check completed.') +
                      TOPGMQ(*EXT) MSGTYPE(*COMP)

             SNDPGMMSG MSG('Review backup procedures and schedules regularly.') +
                      TOPGMQ(*EXT) MSGTYPE(*INFO)

             SNDPGMMSG MSG('Press Enter to continue...') +
                      TOPGMQ(*EXT) MSGTYPE(*INFO)

             /* Wait for user input */
             RCVMSG MSGTYPE(*INFO) RMV(*YES)

             ENDPGM
