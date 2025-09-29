# RCDDLM Parameter Quick Reference

## Error Message
```
The RCDDLM parameter for a stream file can only be *CR, *CRLF, *LF, or *LFCR 
and for a data base file the RCDDLM parameter can be *EOR or a valid value
```

## Solution

The RCDDLM (Record Delimiter) parameter value depends on your **target file type**:

### For Source Members (Database Files)
**Use: `RCDDLM(*EOR)`**

```
CPYFRMIMPF FROMSTMF('/tmp/healthmnu.dspf') TOFILE(MYLIB/QDDSSRC) +
           TOMBR(HEALTHMNU) MBROPT(*REPLACE) RCDDLM(*EOR)
```

### For IFS Stream Files  
**Use: `RCDDLM(*LF)`, `RCDDLM(*CRLF)`, `RCDDLM(*CR)`, or `RCDDLM(*LFCR)`**

```
CPYFRMIMPF FROMSTMF('/tmp/healthmnu.dspf') +
           TOSTMF('/qsys.lib/mylib.lib/qddssrc.file/healthmnu.mbr') +
           MBROPT(*REPLACE) RCDDLM(*LF)
```

## Complete Upload Commands

### Step 1: Create Source Files
```
CRTSRCPF FILE(HEALTHCHK/QCLSRC) RCDLEN(112)
CRTSRCPF FILE(HEALTHCHK/QDDSSRC) RCDLEN(112)
```

### Step 2: Upload Display File
```
CPYFRMIMPF FROMSTMF('/tmp/healthmnu.dspf') TOFILE(HEALTHCHK/QDDSSRC) +
           TOMBR(HEALTHMNU) MBROPT(*REPLACE) RCDDLM(*EOR)
```

### Step 3: Upload CL Programs
```
CPYFRMIMPF FROMSTMF('/tmp/healthmnu.clp') TOFILE(HEALTHCHK/QCLSRC) +
           TOMBR(HEALTHMNU) MBROPT(*REPLACE) RCDDLM(*EOR)

CPYFRMIMPF FROMSTMF('/tmp/chkperf.clp') TOFILE(HEALTHCHK/QCLSRC) +
           TOMBR(CHKPERF) MBROPT(*REPLACE) RCDDLM(*EOR)

CPYFRMIMPF FROMSTMF('/tmp/chkjobs.clp') TOFILE(HEALTHCHK/QCLSRC) +
           TOMBR(CHKJOBS) MBROPT(*REPLACE) RCDDLM(*EOR)

CPYFRMIMPF FROMSTMF('/tmp/chkdisk.clp') TOFILE(HEALTHCHK/QCLSRC) +
           TOMBR(CHKDISK) MBROPT(*REPLACE) RCDDLM(*EOR)

CPYFRMIMPF FROMSTMF('/tmp/chksbsd.clp') TOFILE(HEALTHCHK/QCLSRC) +
           TOMBR(CHKSBSD) MBROPT(*REPLACE) RCDDLM(*EOR)

CPYFRMIMPF FROMSTMF('/tmp/chkmsgq.clp') TOFILE(HEALTHCHK/QCLSRC) +
           TOMBR(CHKMSGQ) MBROPT(*REPLACE) RCDDLM(*EOR)

CPYFRMIMPF FROMSTMF('/tmp/chkdb.clp') TOFILE(HEALTHCHK/QCLSRC) +
           TOMBR(CHKDB) MBROPT(*REPLACE) RCDDLM(*EOR)

CPYFRMIMPF FROMSTMF('/tmp/chksec.clp') TOFILE(HEALTHCHK/QCLSRC) +
           TOMBR(CHKSEC) MBROPT(*REPLACE) RCDDLM(*EOR)

CPYFRMIMPF FROMSTMF('/tmp/chknet.clp') TOFILE(HEALTHCHK/QCLSRC) +
           TOMBR(CHKNET) MBROPT(*REPLACE) RCDDLM(*EOR)

CPYFRMIMPF FROMSTMF('/tmp/chkbkup.clp') TOFILE(HEALTHCHK/QCLSRC) +
           TOMBR(CHKBKUP) MBROPT(*REPLACE) RCDDLM(*EOR)
```

## Alternative Methods

### Method 1: Create Empty Members First
```
ADDPFM FILE(HEALTHCHK/QDDSSRC) MBR(HEALTHMNU) SRCTYPE(DSPF)
ADDPFM FILE(HEALTHCHK/QCLSRC) MBR(HEALTHMNU) SRCTYPE(CLP)

CPYFRMIMPF FROMSTMF('/tmp/healthmnu.dspf') TOFILE(HEALTHCHK/QDDSSRC) +
           TOMBR(HEALTHMNU) MBROPT(*REPLACE) RCDDLM(*EOR)
```

### Method 2: Using FTP
```
FTP RMTSYS(your.ibmi.system)
> binary
> put healthmnu.dspf 'HEALTHCHK/QDDSSRC(HEALTHMNU)'
> put healthmnu.clp 'HEALTHCHK/QCLSRC(HEALTHMNU)'
> quit
```

### Method 3: Using CPYTOIMPF (Reverse Direction)
```
# First create the member, then copy
ADDPFM FILE(HEALTHCHK/QDDSSRC) MBR(HEALTHMNU) SRCTYPE(DSPF)
CPYFRMIMPF FROMSTMF('/tmp/healthmnu.dspf') TOFILE(HEALTHCHK/QDDSSRC) +
           TOMBR(HEALTHMNU) MBROPT(*REPLACE) RCDDLM(*EOR)
```

## Line Ending Conversion

If your source files come from Windows, you may need to convert line endings:

### On Linux/Unix
```bash
dos2unix *.clp *.dspf
```

### Using sed
```bash
sed -i 's/\r$//' *.clp *.dspf
```

### Using RCDDLM for Different Platforms
- **Windows files (CRLF)**: `RCDDLM(*CRLF)` for stream files
- **Unix/Linux files (LF)**: `RCDDLM(*LF)` for stream files  
- **Old Mac files (CR)**: `RCDDLM(*CR)` for stream files
- **Source members**: Always use `RCDDLM(*EOR)` regardless of platform

## Key Points to Remember

1. **Target determines parameter**: Use `*EOR` for source members, line endings for stream files
2. **Source members are database files**: They always need `RCDDLM(*EOR)`
3. **IFS files are stream files**: They need specific line ending delimiters
4. **Create source files first**: Use `CRTSRCPF` before uploading members
5. **Check authority**: Ensure you have proper library and file authority

## Testing Your Upload

After uploading, verify the source was copied correctly:

```
WRKMBRPDM FILE(HEALTHCHK/QDDSSRC)
WRKMBRPDM FILE(HEALTHCHK/QCLSRC)
```

Look for:
- Correct member names
- Appropriate source types (DSPF, CLP)
- Non-zero record counts
- Recent change dates

## File System Error 3025

### Error Message
```
File system error occurred. Error number 3025.
Copy command ended because of error.
```

### Most Common Cause: Missing TOMBR Parameter

**Problem Command:**
```
CPYFRMIMPF FROMSTMF('/home/spu000033/qddssrc/healthmnu.dspf') +
           TOFILE(SUFI/QDDSSRC) MBROPT(*REPLACE) RCDDLM(*LF)
```

**Fixed Command:**
```
CPYFRMIMPF FROMSTMF('/home/spu000033/qddssrc/healthmnu.dspf') +
           TOFILE(SUFI/QDDSSRC(HEALTHMNU)) +
           MBROPT(*REPLACE) RCDDLM(*EOR)
```

**Key Fixes:**
1. **Specify member in TOFILE: `SUFI/QDDSSRC(HEALTHMNU)`** - Member name in parentheses
2. **Removed invalid `TOMBR` parameter** - Not valid for CPYFRMIMPF
3. **Use `RCDDLM(*EOR)` for source members** - Correct for database files

## TOMBR Parameter Error

**Error Message:**
```
Keyword TOMBR not valid for this command.
```

**Problem:** The `TOMBR` parameter is not valid for `CPYFRMIMPF`. 

**Solution:** Specify the member name in the `TOFILE` parameter using parentheses:

**Wrong:**
```
CPYFRMIMPF FROMSTMF('/path/file.clp') TOFILE(LIB/QCLSRC) TOMBR(MEMBER)
```

**Correct:**
```
CPYFRMIMPF FROMSTMF('/path/file.clp') TOFILE(LIB/QCLSRC(MEMBER)) MBROPT(*REPLACE) RCDDLM(*EOR)
```

### Troubleshooting Steps

1. **Verify source file exists:**
   ```
   WRKLNK OBJ('/home/spu000033/qddssrc/healthmnu.dspf')
   ```

2. **Check target source file:**
   ```
   WRKOBJ OBJ(SUFI/QDDSSRC) OBJTYPE(*FILE)
   ```

3. **Create target if missing:**
   ```
   CRTSRCPF FILE(SUFI/QDDSSRC) RCDLEN(112)
   ```

4. **Verify authority:**
   ```
   WRKAUT OBJ('/home/spu000033/qddssrc/healthmnu.dspf') OBJTYPE(*STMF)
   ```

## Common Syntax Errors

### Missing Parentheses Around Member Name

**Error Pattern:**
```
TOFILE(LIBRARY/SRCFILE MEMBER)  # Wrong - space instead of parentheses
```

**Correct Pattern:**
```
TOFILE(LIBRARY/SRCFILE(MEMBER))  # Correct - parentheses around member
```

**Example Error:**
```
CPYFRMIMPF FROMSTMF('/home/spu000033/qddssrc/healthmnu.dspf') +
           TOFILE(SUFI/QDDSSRC HEALTHMNU) +     # ❌ Missing parentheses
           MBROPT(*REPLACE) RCDDLM(*CRLF)       # ❌ Wrong RCDDLM
```

**Corrected Command:**
```
CPYFRMIMPF FROMSTMF('/home/spu000033/qddssrc/healthmnu.dspf') +
           TOFILE(SUFI/QDDSSRC(HEALTHMNU)) +   # ✅ Parentheses added
           MBROPT(*REPLACE) RCDDLM(*EOR)        # ✅ Correct RCDDLM
```

### RCDDLM Parameter Summary

| Target Type | RCDDLM Parameter | Example |
|-------------|------------------|---------|
| Source Physical File | `*EOR` | `TOFILE(LIB/QCLSRC(MEMBER))` |
| IFS Stream File | `*LF`, `*CRLF`, `*CR`, `*LFCR` | `TOSTMF('/tmp/file.txt')` |
| Database File | `*EOR` | `TOFILE(LIB/DATAFILE)` |
