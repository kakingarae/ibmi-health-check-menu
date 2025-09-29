# Sample Health Check Outputs

This document shows sample outputs from each health check program to help users understand what to expect.

## Main Menu Output

```
                    IBM i Health Check Menu

Type options, press Enter.

Opt  Description
---  -----------
 1   Performance Status Check
 2   Job Status Review  
 3   Disk Space Analysis
 4   Subsystem Status Check
 5   Message Queue Review
 6   Database Health Check
 7   Security Audit Review
 8   Network Status Check
 9   Backup Status Review

F3=Exit   F12=Cancel
Selection or command ===> _
```

## 1. Performance Status Check (CHKPERF) Sample Output

```
=== System Performance Health Check ===

System Status Overview:
 Current system pool size . . . . . :      2048.00 M
 Maximum jobs in system . . . . . . :         163
 Active jobs  . . . . . . . . . . . :          45
 Interactive jobs . . . . . . . . . :          12
 Elapsed time . . . . . . . . . . . :    12:34:56
 Restricted state . . . . . . . . . :           NO
 %CPU used  . . . . . . . . . . . . :         15.2
 %DB capability . . . . . . . . . . :         42.1

Active Jobs by Subsystem:
Job         User        Number  Status   Function        Type
QINTER      QSYS        123456  ACTIVE   PGM-QSYS/QTMCQ  BCH
QBASE       QSYS        123457  ACTIVE   PGM-QSYS/QTMSH  BCH
QCMN        QSYS        123458  ACTIVE   PGM-QSYS/QTMSU  BCH

System ASP Information:
 System ASP . . . . . . . . . . . . :           1
 %Used  . . . . . . . . . . . . . . :        67.5
 Total space  . . . . . . . . . . . :   140000.0 M
 Space available  . . . . . . . . . :    45500.0 M

Performance Status: NORMAL
CPU utilization within acceptable range.
Memory utilization within acceptable range.
Disk space utilization within acceptable range.

Press Enter to continue...
```

## 2. Job Status Review (CHKJOBS) Sample Output

```
=== Job Status Health Check ===

Checking critical subsystem jobs...

QINTER Subsystem Jobs:
Job         User        Number  Status   Function
QINTER      QSYS        123460  ACTIVE   PGM-QTMCQ
QTZRSC6I    QSYS        123461  ACTIVE   PGM-QTMCR

QBATCH Subsystem Jobs:
Job         User        Number  Status   Function
QBATCH      QSYS        123462  ACTIVE   PGM-QTMBT
SCPF        QSYS        123463  ACTIVE   PGM-QSCF

QCMN Subsystem Jobs:
Job         User        Number  Status   Function
QCMN        QSYS        123464  ACTIVE   PGM-QTMSU
QTFTP       QTCP        123465  ACTIVE   PGM-QTFTP

Jobs in MSGW Status:
(No jobs found in message wait status)

Router Jobs Status:
All routing entries have active router jobs.

Spooling Jobs Status:
QSPL        QSYS        123466  ACTIVE   PGM-QSPLMAINT
QSPLJOB     QSPLJOB     123467  ACTIVE   CMD-QCMD

Job Status Summary: HEALTHY
All critical subsystems have active jobs.
No jobs stuck in message wait status.
Spooling subsystem operating normally.

Press Enter to continue...
```

## 3. Disk Space Analysis (CHKDISK) Sample Output

```
=== Disk Space Health Check ===

System ASP (001) Status:
 Total size . . . . . . . . . . . . :   140000.0 M
 Available space  . . . . . . . . . :    45500.0 M
 % Used . . . . . . . . . . . . . . :        67.5
 Threshold  . . . . . . . . . . . . :        85.0
 Status . . . . . . . . . . . . . . :      NORMAL

User ASP Information:
ASP    Size(MB)    Available    %Used    Status
002     50000.0     35000.0     30.0     NORMAL
003     75000.0     25000.0     66.7     NORMAL

IFS Directory Space Usage:
Directory                Size(MB)    %Full
/                         2547.8      25.5
/tmp                       145.2       1.5
/opt                       567.4       5.7
/home                      234.1       2.3
/var                       123.7       1.2

Large Objects (>100MB):
Library    Object      Type    Size(MB)
PRODDATA   CUSFILE     *FILE    456.7
ARCHLIB    HSTLOG      *FILE    234.9
TEMPLIB    WORKFILE    *FILE    189.3

Disk Space Status: NORMAL
All ASPs below 85% threshold.
No critical space shortages detected.
Consider archiving large historical files.

Press Enter to continue...
```

## 4. Subsystem Status Check (CHKSBSD) Sample Output

```
=== Subsystem Status Health Check ===

Critical Subsystem Status:
Subsystem    Library    Status     Max Jobs    Active Jobs
QINTER       QSYS       ACTIVE         50           12
QBATCH       QSYS       ACTIVE        100            8
QCMN         QSYS       ACTIVE         25            6
QCTL         QSYS       ACTIVE          1            1
QSPL         QSYS       ACTIVE         10            3
QSYSWRK      QSYS       ACTIVE         15            4

Inactive Subsystems:
(No inactive critical subsystems found)

Subsystem Job Details:
QINTER - Interactive Processing
  Router jobs: 2 active
  Workstation entries: 25 configured
  Current sessions: 12

QBATCH - Batch Processing
  Job queues: 8 active
  Max degree of parallelism: 4
  Current batch jobs: 8

QCMN - Communications
  Communication devices: 12 active
  Network jobs: 6 running
  TCP/IP status: ACTIVE

Subsystem Health: EXCELLENT
All critical subsystems are active.
Job capacity within normal limits.
No subsystem conflicts detected.

Press Enter to continue...
```

## 5. Message Queue Review (CHKMSGQ) Sample Output

```
=== Message Queue Health Check ===

QSYSOPR Message Queue:
Total messages . . . . . . . . :        3
Inquiry messages . . . . . . . :        0
Informational messages . . . . :        2
Completion messages  . . . . . :        1

Recent Messages:
Time     Type    Message
14:32:15 INFO    Save operation completed successfully
14:28:43 INFO    Subsystem QINTER started
14:25:12 COMP    IPL completed normally

QSYSMSG Message Queue:
Total messages . . . . . . . . :        1
System notification messages  . :        1

History Log Summary (Last 24 hours):
Message Type         Count
Completion           45
Informational        23
Diagnostic           12
Inquiry              0
Escape               2

Critical Message Analysis:
(No critical inquiry messages requiring immediate attention)

User Profile Message Queues:
User        Queue Status    Unread Messages
QSECOFR     *BREAK         0
ADMIN       *BREAK         2
OPERATOR    *HOLD          1

Message Queue Status: NORMAL
No critical inquiry messages pending.
System operator queue manageable.
Consider reviewing user profile messages.

Press Enter to continue...
```

## 6. Database Health Check (CHKDB) Sample Output

```
=== Database Health Check ===

Database Server Jobs:
Job         User        Status      Function
QDFTJOBD    QUSER       ACTIVE      SQL processing
QZDASOINIT  QUSER       ACTIVE      Database initialization
QZDASOID2   QUSER       ACTIVE      Database server

SQL Performance Metrics:
 Active SQL connections . . . . . :         8
 Average response time (ms) . . . :      12.5
 SQL statements/second  . . . . . :       145
 Cache hit ratio  . . . . . . . . :      94.2%

Database Cross-Reference Status:
System cross-reference . . . . . :    CURRENT
Last updated . . . . . . . . . . : 2025-07-27
File dependencies  . . . . . . . :    TRACED

Large Database Files:
Library    File        Records     Size(MB)
CUSTDATA   CUSTOMER    1,245,678    567.8
INVDATA    INVENTORY     456,789    234.1
ORDDATA    ORDERS        123,456     89.7

Index Status:
File                 Indexes    Status
CUSTDATA/CUSTOMER         3      VALID
INVDATA/INVENTORY         2      VALID  
ORDDATA/ORDERS           4      VALID

Database Health: GOOD
All database server jobs active.
SQL performance within acceptable range.
No corrupted indexes detected.
Cross-reference information current.

Press Enter to continue...
```

## 7. Security Audit Review (CHKSEC) Sample Output

```
=== Security Audit Health Check ===

System Security Configuration:
Security level . . . . . . . . . :        40
Password level . . . . . . . . . :         3
System security audit . . . . . :      *NONE
User profile security  . . . . . :     *NONE

User Profile Analysis:
Total user profiles  . . . . . . :        47
Profiles with *ALLOBJ  . . . . . :         3
Profiles with *SECADM  . . . . . :         2
Profiles with *SAVSYS  . . . . . :         2
Disabled profiles  . . . . . . . :         5

Special Authority Assignments:
User        Special Authorities
QSECOFR     *ALLOBJ *SECADM *SAVSYS *JOBCTL *SPLCTL
ADMIN       *JOBCTL *SAVSYS
BACKUP      *SAVSYS

Recent Security Events (if auditing enabled):
(Security auditing is not currently enabled)

Password Policy Compliance:
 Minimum password length  . . . . :         6
 Password expiration days . . . . :        90
 Password reuse cycles  . . . . . :         8
 Invalid signon attempts  . . . . :         3

Object Authority Review:
System libraries (*PUBLIC authority):
QSYS        *USE *EXCLUDE
QGPL        *CHANGE
QTEMP       *ALL

Security Status: MODERATE
System security level appropriate for environment.
Consider enabling security auditing.
Review *PUBLIC authority on system objects.
Monitor special authority assignments.

Press Enter to continue...
```

## 8. Network Status Check (CHKNET) Sample Output

```
=== Network Status Health Check ===

TCP/IP Interface Status:
Interface    Status      IP Address        Subnet Mask
ETHLINE      ACTIVE      192.168.1.100     255.255.255.0
LOOPBACK     ACTIVE      127.0.0.1         255.0.0.0

Active Network Connections:
Local Address         Foreign Address       State
192.168.1.100:22     192.168.1.50:45678   ESTABLISHED
192.168.1.100:80     192.168.1.75:34567   ESTABLISHED
192.168.1.100:443    192.168.1.25:56789   ESTABLISHED

Routing Table:
Destination      Gateway          Interface
0.0.0.0          192.168.1.1      ETHLINE
127.0.0.0        127.0.0.1        LOOPBACK
192.168.1.0      192.168.1.100    ETHLINE

DNS Configuration:
Primary DNS server . . . . . . . : 192.168.1.1
Secondary DNS server . . . . . . : 8.8.8.8
Domain name  . . . . . . . . . . : company.local

Communication Device Status:
Device       Type        Status      Description
ETHLINE      *ETHERNETA  VARIED ON   Ethernet adapter
QTUNHTTPSVR  *IP         ACTIVE      HTTP server

Network Server Jobs:
Job         User        Function
QTMHHTP1    QTMHHTTP    HTTP server - admin
QTMHHTTP    QTMHHTTP    HTTP server
QTCP        QTCP        TCP/IP
QFTPD       QFTPD       FTP daemon

Network Status: OPERATIONAL
All network interfaces active.
TCP/IP services running normally.
DNS resolution configured.
No network connectivity issues detected.

Press Enter to continue...
```

## 9. Backup Status Review (CHKBKUP) Sample Output

```
=== Backup Status Health Check ===

Recent Save Operations:
Date        Time      Operation              Status
2025-07-28  02:00:15  SAVSYS DEV(TAP01)     COMPLETED
2025-07-27  02:00:12  SAVLIB MYLIBS         COMPLETED
2025-07-26  18:30:45  SAV OBJ('/home/*')    COMPLETED

Backup Device Status:
Device      Type        Status      Description
TAP01       *TAPE       ACTIVE      LTO-8 tape drive
OPT01       *OPTICAL    VARIED OFF  DVD writer

Save File Inventory:
Library    Save File     Created      Size(MB)
QGPL       SYSBACKUP    2025-07-28    1,234.5
QGPL       LIBBACKUP    2025-07-27      567.8
QTEMP      TEMPBKUP     2025-07-28       89.2

Scheduled Backup Jobs:
Job Name     Schedule              Status        Next Run
DAILYSAVE    Daily 02:00          ACTIVE        2025-07-29 02:00
WEEKLYFULL   Sunday 01:00         ACTIVE        2025-08-03 01:00
MONTHARCH    1st of month 03:00   ACTIVE        2025-08-01 03:00

Available Storage Space:
System ASP available . . . . . . : 45,500 MB
Backup target capacity . . . . . : 2,500,000 MB
Estimated backup size  . . . . . : 95,000 MB

BRMS Status:
BRMS is installed and active.
Media management: ENABLED
Backup policies: 3 active
Recovery procedures: DOCUMENTED

Backup Status: HEALTHY
Recent backups completed successfully.
Backup devices operational.
Sufficient storage space available.
Backup schedule actively maintained.
Recovery procedures documented.

Press Enter to continue...
```

## Error Conditions Examples

### Performance Check - High CPU Warning
```
=== System Performance Health Check ===

WARNING: High CPU utilization detected!
Current CPU usage: 87.3% (Threshold: 80.0%)

Recommendation: Review active jobs and consider:
- Identifying resource-intensive batch jobs
- Rescheduling non-critical processes
- Adding processing capacity

Active Jobs Using High CPU:
Job         User        %CPU    Function
BATCHJOB1   QBATCH      23.4    Data processing
BATCHJOB2   QBATCH      18.7    Report generation
SQLQUERY    ADMIN       15.2    Database query
```

### Disk Space Check - Critical Warning
```
=== Disk Space Health Check ===

CRITICAL: System ASP space critically low!
System ASP usage: 92.4% (Critical threshold: 90.0%)
Available space: 10,500 MB

IMMEDIATE ACTION REQUIRED:
1. Clear temporary files in QTEMP
2. Archive or delete old spool files  
3. Move non-critical data to user ASPs
4. Consider adding disk storage

Large Objects Consuming Space:
Library    Object      Size(MB)    Last Used
QTEMP      WORKFILE    2,345.6     Today
QSPL       SPLF001     1,567.8     2025-07-25
ARCHLIB    OLDDATA     1,234.5     2025-06-15
```

### Message Queue Check - Inquiry Messages
```
=== Message Queue Health Check ===

ATTENTION: Inquiry messages require response!

QSYSOPR Message Queue:
Inquiry messages requiring attention: 2

Message Details:
1. Time: 14:45:23
   From: QSYS/QJOBCTL  
   Text: Job BATCHJOB1/QBATCH/123456 cancelled due to time limit.
   Reply options: I=Ignore, C=Continue

2. Time: 14:52:17
   From: QSYS/QTAP01
   Text: Tape volume not mounted on device TAP01.
   Reply options: C=Continue, R=Retry, I=Ignore

ACTION REQUIRED: Respond to inquiry messages to prevent job delays.
```

These sample outputs provide users with a clear understanding of:
- Normal operational status displays
- Warning condition presentations  
- Critical error notifications
- Recommended actions for issues
- Data interpretation guidelines
