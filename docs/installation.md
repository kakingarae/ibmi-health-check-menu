# Installation Guide

## Prerequisites

- IBM i system with appropriate authority levels
- Access to create libraries and compile CL programs
- Authority to execute system commands (QSECOFR or equivalent)

## Installation Steps

### 1. Create Target Library

Create a library to store the compiled programs:

```
CRTLIB LIB(HEALTHCHK) TEXT('Health Check Menu System')
```

### 2. Upload Source Files

Transfer the source members to your IBM i system:

- Upload `HEALTHMNU.DSPF` to a source file with type QDDSSRC
- Upload all CL programs (*.CLP) to a source file with type QCLSRC

**Method 1: Using CPYFRMIMPF (Recommended)**

For display files (.DSPF):
```
CPYFRMIMPF FROMSTMF('/tmp/healthmnu.dspf') TOFILE(MYLIB/QDDSSRC) +
           TOMBR(HEALTHMNU) MBROPT(*REPLACE) RCDDLM(*LF)
```

For CL programs (.CLP):
```
CPYFRMIMPF FROMSTMF('/tmp/healthmnu.clp') TOFILE(MYLIB/QCLSRC) +
           TOMBR(HEALTHMNU) MBROPT(*REPLACE) RCDDLM(*LF)

CPYFRMIMPF FROMSTMF('/tmp/chkperf.clp') TOFILE(MYLIB/QCLSRC) +
           TOMBR(CHKPERF) MBROPT(*REPLACE) RCDDLM(*LF)

CPYFRMIMPF FROMSTMF('/tmp/chkjobs.clp') TOFILE(MYLIB/QCLSRC) +
           TOMBR(CHKJOBS) MBROPT(*REPLACE) RCDDLM(*LF)
```

**Method 2: Using CPYTOIMPF with Database File Target**

If copying to a database file (source physical file):
```
CPYFRMIMPF FROMSTMF('/tmp/healthmnu.dspf') TOFILE(MYLIB/QDDSSRC) +
           TOMBR(HEALTHMNU) MBROPT(*REPLACE) RCDDLM(*EOR)
```

**Method 3: Alternative Upload Methods**

Using FTP (if preferred):
```
FTP RMTSYS(your.system.com)
> binary
> put healthmnu.dspf 'MYLIB/QDDSSRC(HEALTHMNU)'
> put healthmnu.clp 'MYLIB/QCLSRC(HEALTHMNU)'
> quit
```

**Important Notes:**
- Use `RCDDLM(*LF)` for stream files
- Use `RCDDLM(*EOR)` for database files (source members)
- Ensure proper line ending format before upload
- Windows files may need `RCDDLM(*CRLF)` if not converted

### 3. Compile Display File

```
CRTDSPF FILE(HEALTHCHK/HEALTHMNU) SRCFILE(MYLIB/QDDSSRC) +
        SRCMBR(HEALTHMNU)
```

### 4. Compile CL Programs

Compile each CL program:

```
CRTCLPGM PGM(HEALTHCHK/HEALTHMNU) SRCFILE(MYLIB/QCLSRC) +
         SRCMBR(HEALTHMNU)

CRTCLPGM PGM(HEALTHCHK/CHKPERF) SRCFILE(MYLIB/QCLSRC) +
         SRCMBR(CHKPERF)

CRTCLPGM PGM(HEALTHCHK/CHKJOBS) SRCFILE(MYLIB/QCLSRC) +
         SRCMBR(CHKJOBS)

CRTCLPGM PGM(HEALTHCHK/CHKDISK) SRCFILE(MYLIB/QCLSRC) +
         SRCMBR(CHKDISK)

CRTCLPGM PGM(HEALTHCHK/CHKSBSD) SRCFILE(MYLIB/QCLSRC) +
         SRCMBR(CHKSBSD)

CRTCLPGM PGM(HEALTHCHK/CHKMSGQ) SRCFILE(MYLIB/QCLSRC) +
         SRCMBR(CHKMSGQ)

CRTCLPGM PGM(HEALTHCHK/CHKDB) SRCFILE(MYLIB/QCLSRC) +
         SRCMBR(CHKDB)

CRTCLPGM PGM(HEALTHCHK/CHKSEC) SRCFILE(MYLIB/QCLSRC) +
         SRCMBR(CHKSEC)

CRTCLPGM PGM(HEALTHCHK/CHKNET) SRCFILE(MYLIB/QCLSRC) +
         SRCMBR(CHKNET)

CRTCLPGM PGM(HEALTHCHK/CHKBKUP) SRCFILE(MYLIB/QCLSRC) +
         SRCMBR(CHKBKUP)
```

### 5. Set Library List

Add the HEALTHCHK library to your library list:

```
ADDLIBLE LIB(HEALTHCHK)
```

### 6. Test Installation

Run the main menu:

```
CALL HEALTHMNU
```

## Troubleshooting

### Common Issues

1. **RCDDLM Parameter Error**
   ```
   Error: The RCDDLM parameter for a stream file can only be *CR, *CRLF, *LF, or *LFCR
   ```
   
   **Solution:** Use the correct RCDDLM parameter for your file type:
   - For source members (database files): `RCDDLM(*EOR)`
   - For IFS stream files: `RCDDLM(*LF)`, `RCDDLM(*CRLF)`, `RCDDLM(*CR)`, or `RCDDLM(*LFCR)`
   
   **Correct Commands:**
   ```
   # For source members
   CPYFRMIMPF FROMSTMF('/tmp/healthmnu.dspf') TOFILE(MYLIB/QDDSSRC) +
              TOMBR(HEALTHMNU) MBROPT(*REPLACE) RCDDLM(*EOR)
   
   # For IFS files (use appropriate delimiter for your source)
   CPYFRMIMPF FROMSTMF('/tmp/healthmnu.dspf') TOSTMF('/qsys.lib/mylib.lib/qddssrc.file/healthmnu.mbr') +
              MBROPT(*REPLACE) RCDDLM(*LF)
   ```

2. **Authority Problems**
   - Ensure you have QSECOFR authority or equivalent
   - Some health checks require system operator authority

3. **Missing Objects**
   - Verify all source members were uploaded correctly
   - Check that library HEALTHCHK is in your library list

4. **Compilation Errors**
   - Review the job log for specific error messages
   - Ensure proper spacing and syntax in CL source

### Error Resolution

If you encounter compilation errors:

1. Use `DSPJOBLOG` to view detailed error messages
2. Check source member spacing and indentation
3. Verify all referenced objects exist
4. Ensure proper authority to system commands

### Line Ending Issues

If you're transferring files from Windows to IBM i:

1. **Convert line endings before upload:**
   ```
   # On Linux/Unix
   dos2unix filename.clp
   
   # Using sed
   sed -i 's/\r$//' filename.clp
   ```

2. **Use appropriate RCDDLM parameter:**
   - Windows files (CRLF): `RCDDLM(*CRLF)`
   - Unix/Linux files (LF): `RCDDLM(*LF)`
   - Mac files (CR): `RCDDLM(*CR)`

3. **Alternative: Create empty member first:**
   ```
   ADDPFM FILE(MYLIB/QDDSSRC) MBR(HEALTHMNU) SRCTYPE(DSPF)
   CPYFRMIMPF FROMSTMF('/tmp/healthmnu.dspf') TOFILE(MYLIB/QDDSSRC) +
              TOMBR(HEALTHMNU) MBROPT(*REPLACE) RCDDLM(*EOR)
   ```

### File System Error 3025

**Error Message:**
```
File system error occurred. Error number 3025.
Copy command ended because of error.
```

**Common Causes:**
1. **Missing TOMBR parameter** - You need to specify the target member name
2. **Invalid IFS path** - The source file path may not exist or be accessible
3. **Missing source file** - The file at the specified path doesn't exist
4. **Authority issues** - Insufficient access to source or target

**Solutions:**

**1. Add Missing TOMBR Parameter (Most Common Fix):**
```
CPYFRMIMPF FROMSTMF('/home/spu000033/qddssrc/healthmnu.dspf') +
           TOFILE(SUFI/QDDSSRC) TOMBR(HEALTHMNU) +
           MBROPT(*REPLACE) RCDDLM(*EOR)
```

**2. Verify Source File Exists:**
```
WRKLNK OBJ('/home/spu000033/qddssrc/*')
```

**3. Check Source File Content:**
```
EDTF STMF('/home/spu000033/qddssrc/healthmnu.dspf')
```

**4. Alternative: Create Member First, Then Copy:**
```
ADDPFM FILE(SUFI/QDDSSRC) MBR(HEALTHMNU) SRCTYPE(DSPF) +
       TEXT('Health Check Menu Display File')

CPYFRMIMPF FROMSTMF('/home/spu000033/qddssrc/healthmnu.dspf') +
           TOFILE(SUFI/QDDSSRC) TOMBR(HEALTHMNU) +
           MBROPT(*REPLACE) RCDDLM(*EOR)
```

**5. Check File Authority:**
```
WRKAUT OBJ('/home/spu000033/qddssrc/healthmnu.dspf') OBJTYPE(*STMF)
WRKAUT OBJ('/QSYS.LIB/SUFI.LIB/QDDSSRC.FILE') OBJTYPE(*FILE)
```

**6. Test with Simpler Command:**
```
CPYFRMIMPF FROMSTMF('/home/spu000033/qddssrc/healthmnu.dspf') +
           TOFILE(SUFI/QDDSSRC) TOMBR(HEALTHMNU) MBROPT(*ADD)
```

### Quick Fix for Your Specific Error

Based on your command, the most likely issue is the **missing TOMBR parameter**. Try this corrected command:

```
CPYFRMIMPF FROMSTMF('/home/spu000033/qddssrc/healthmnu.dspf') +
           TOFILE(SUFI/QDDSSRC) TOMBR(HEALTHMNU) +
           MBROPT(*REPLACE) RCDDLM(*EOR)
```

**Key changes:**
1. **Added `TOMBR(HEALTHMNU)`** - Specifies the target member name
2. **Changed to `RCDDLM(*EOR)`** - Correct for source members (not `*LF`)

### Step-by-Step Verification

**1. Verify source file exists:**
```
WRKLNK OBJ('/home/spu000033/qddssrc/healthmnu.dspf')
```

**2. Verify target source file exists:**
```
WRKOBJ OBJ(SUFI/QDDSSRC) OBJTYPE(*FILE)
```

**3. If target source file doesn't exist, create it:**
```
CRTSRCPF FILE(SUFI/QDDSSRC) RCDLEN(112) +
         TEXT('DDS Source Physical File')
```

**4. Then retry the copy:**
```
CPYFRMIMPF FROMSTMF('/home/spu000033/qddssrc/healthmnu.dspf') +
           TOFILE(SUFI/QDDSSRC) TOMBR(HEALTHMNU) +
           MBROPT(*REPLACE) RCDDLM(*EOR)
```

### Syntax Error: Missing Parentheses for Member Name

**Your Command (Incorrect):**
```
CPYFRMIMPF FROMSTMF('/home/spu000033/qddssrc/healthmnu.dspf') TOFILE(SUFI/QDDSSRC HEALTHMNU) MBROPT(*REPLACE) RCDDLM(*CRLF)
```

**Problems:**
1. **Missing parentheses** around member name - should be `(HEALTHMNU)` not space `HEALTHMNU`
2. **Wrong RCDDLM** - should be `*EOR` not `*CRLF` for source members

**Corrected Command:**
```
CPYFRMIMPF FROMSTMF('/home/spu000033/qddssrc/healthmnu.dspf') +
           TOFILE(SUFI/QDDSSRC(HEALTHMNU)) +
           MBROPT(*REPLACE) RCDDLM(*EOR)
```

**Key Syntax Rules:**
- Member name must be in **parentheses**: `LIBRARY/FILE(MEMBER)`
- No spaces between file and member name
- Use `RCDDLM(*EOR)` for source physical files
- Use `RCDDLM(*CRLF)` only for IFS stream files

**Additional Verification Steps:**

1. **Ensure source file exists and is accessible:**
   ```
   WRKLNK OBJ('/home/spu000033/qddssrc/healthmnu.dspf')
   ```

2. **Verify target source file exists:**
   ```
   WRKOBJ OBJ(SUFI/QDDSSRC) OBJTYPE(*FILE)
   ```

3. **If target doesn't exist, create it first:**
   ```
   CRTSRCPF FILE(SUFI/QDDSSRC) RCDLEN(112) TEXT('DDS Source')
   ```

4. **Alternative: Create member first, then copy:**
   ```
   ADDPFM FILE(SUFI/QDDSSRC) MBR(HEALTHMNU) SRCTYPE(DSPF) +
          TEXT('Health Check Menu Display File')
   
   CPYFRMIMPF FROMSTMF('/home/spu000033/qddssrc/healthmnu.dspf') +
              TOFILE(SUFI/QDDSSRC(HEALTHMNU)) +
              MBROPT(*REPLACE) RCDDLM(*EOR)
   ```

## Syntax Reference for CPYFRMIMPF

### Correct Syntax Patterns

**For Source Physical File Members:**
```
CPYFRMIMPF FROMSTMF('/path/to/file.ext') +
           TOFILE(LIBRARY/SRCFILE(MEMBER)) +
           MBROPT(*REPLACE) RCDDLM(*EOR)
```

**For IFS Stream Files:**
```
CPYFRMIMPF FROMSTMF('/path/to/source.ext') +
           TOSTMF('/path/to/target.ext') +
           MBROPT(*REPLACE) RCDDLM(*LF)
```

### Common Syntax Errors

❌ **Wrong: Space instead of parentheses**
```
TOFILE(SUFI/QDDSSRC HEALTHMNU)
```

✅ **Correct: Parentheses around member name**
```
TOFILE(SUFI/QDDSSRC(HEALTHMNU))
```

❌ **Wrong: RCDDLM for wrong target type**
```
TOFILE(SUFI/QDDSSRC(HEALTHMNU)) RCDDLM(*CRLF)  # Wrong for source members
```

✅ **Correct: RCDDLM for source members**
```
TOFILE(SUFI/QDDSSRC(HEALTHMNU)) RCDDLM(*EOR)   # Correct for source members
```
