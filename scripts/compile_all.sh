#!/bin/bash
# ================================================================
# IBM i Health Menu - Compilation Script
# ================================================================
# This script compiles all CL programs and display files for the
# IBM i System Health Menu toolkit.
#
# Usage: ./compile_all.sh [library_name]
# Default library: HEALTHLIB
# ================================================================

# Set library name (default: HEALTHLIB)
LIB=${1:-HEALTHLIB}

echo "============================================="
echo "IBM i Health Menu - Compilation Script"
echo "Library: $LIB"
echo "============================================="

# Check if library exists, create if not
echo "Checking library $LIB..."
system "CHKOBJ OBJ($LIB) OBJTYPE(*LIB)" 2>/dev/null
if [ $? -ne 0 ]; then
    echo "Creating library $LIB..."
    system "CRTLIB LIB($LIB) TEXT('System Health Check Programs')"
    if [ $? -ne 0 ]; then
        echo "ERROR: Failed to create library $LIB"
        exit 1
    fi
fi

# Create source physical files if they don't exist
echo "Creating source files..."
system "CHKOBJ OBJ($LIB/QCLSRC) OBJTYPE(*FILE)" 2>/dev/null
if [ $? -ne 0 ]; then
    echo "Creating QCLSRC..."
    system "CRTSRCPF FILE($LIB/QCLSRC) RCDLEN(112) TEXT('CL Source Members')"
fi

system "CHKOBJ OBJ($LIB/QDDSSRC) OBJTYPE(*FILE)" 2>/dev/null
if [ $? -ne 0 ]; then
    echo "Creating QDDSSRC..."
    system "CRTSRCPF FILE($LIB/QDDSSRC) RCDLEN(112) TEXT('DDS Source Members')"
fi

# Copy source members (assuming they are in current directory structure)
echo "Copying source members..."

# Copy CL source members
if [ -d "source/QCLSRC" ]; then
    for file in source/QCLSRC/*.CLP; do
        if [ -f "$file" ]; then
            member=$(basename "$file" .CLP)
            echo "Copying $member to $LIB/QCLSRC..."
            system "CPYFRMSTMF FROMSTMF('$PWD/$file') TOMBR('/QSYS.LIB/$LIB.LIB/QCLSRC.FILE/$member.MBR') MBROPT(*REPLACE)"
        fi
    done
fi

# Copy DDS source members  
if [ -d "source/QDDSSRC" ]; then
    for file in source/QDDSSRC/*.DSPF; do
        if [ -f "$file" ]; then
            member=$(basename "$file" .DSPF)
            echo "Copying $member to $LIB/QDDSSRC..."
            system "CPYFRMSTMF FROMSTMF('$PWD/$file') TOMBR('/QSYS.LIB/$LIB.LIB/QDDSSRC.FILE/$member.MBR') MBROPT(*REPLACE)"
        fi
    done
fi

# Compile display files
echo "Compiling display files..."
display_files=("HEALTHMNU")

for dspf in "${display_files[@]}"; do
    echo "Compiling display file $dspf..."
    system "CRTDSPF FILE($LIB/$dspf) SRCFILE($LIB/QDDSSRC) SRCMBR($dspf)"
    if [ $? -eq 0 ]; then
        echo "SUCCESS: $dspf compiled"
    else
        echo "ERROR: Failed to compile $dspf"
    fi
done

# Compile CL programs
echo "Compiling CL programs..."
cl_programs=("HEALTHMNU" "CHKPERF" "CHKJOBS" "CHKDISK" "CHKSBSD" "CHKMSGQ" "CHKDB" "CHKSEC" "CHKNET" "CHKBKUP")

for pgm in "${cl_programs[@]}"; do
    echo "Compiling CL program $pgm..."
    system "CRTCLPGM PGM($LIB/$pgm) SRCFILE($LIB/QCLSRC) SRCMBR($pgm)"
    if [ $? -eq 0 ]; then
        echo "SUCCESS: $pgm compiled"
    else
        echo "WARNING: Failed to compile $pgm (source may not exist yet)"
    fi
done

# Set object authorities
echo "Setting object authorities..."
system "GRTOBJAUT OBJ($LIB/*ALL) OBJTYPE(*PGM) USER(*PUBLIC) AUT(*USE)"
system "GRTOBJAUT OBJ($LIB/*ALL) OBJTYPE(*FILE) USER(*PUBLIC) AUT(*USE)"

# Create command for easy access
echo "Creating command HEALTHMNU..."
system "CRTCMD CMD($LIB/HEALTHMNU) PGM($LIB/HEALTHMNU) TEXT('IBM i System Health Menu')" 2>/dev/null

echo "============================================="
echo "Compilation completed!"
echo "============================================="
echo "To run the health menu:"
echo "  CALL $LIB/HEALTHMNU"
echo "  or"
echo "  $LIB/HEALTHMNU (if command created successfully)"
echo ""
echo "Add library to library list:"
echo "  ADDLIBLE LIB($LIB) POSITION(*FIRST)"
echo "============================================="
# Sample IBM i upload commands
echo "Sample commands for uploading to IBM i:"
echo ""
echo "1. Create source files first:"
echo "CRTSRCPF FILE($TARGET_LIB/QCLSRC) RCDLEN(112)"
echo "CRTSRCPF FILE($TARGET_LIB/QDDSSRC) RCDLEN(112)"
echo ""
echo "2. Upload display file:"
echo "CPYFRMIMPF FROMSTMF('/tmp/healthmnu.dspf') TOFILE($TARGET_LIB/QDDSSRC(HEALTHMNU)) MBROPT(*REPLACE) RCDDLM(*EOR)"
echo ""
echo "3. Upload CL programs:"
echo "CPYFRMIMPF FROMSTMF('/tmp/healthmnu.clp') TOFILE($TARGET_LIB/QCLSRC(HEALTHMNU)) MBROPT(*REPLACE) RCDDLM(*EOR)"
echo "CPYFRMIMPF FROMSTMF('/tmp/chkperf.clp') TOFILE($TARGET_LIB/QCLSRC(CHKPERF)) MBROPT(*REPLACE) RCDDLM(*EOR)"
echo "CPYFRMIMPF FROMSTMF('/tmp/chkjobs.clp') TOFILE($TARGET_LIB/QCLSRC(CHKJOBS)) MBROPT(*REPLACE) RCDDLM(*EOR)"
echo "CPYFRMIMPF FROMSTMF('/tmp/chkdisk.clp') TOFILE($TARGET_LIB/QCLSRC(CHKDISK)) MBROPT(*REPLACE) RCDDLM(*EOR)"
echo "CPYFRMIMPF FROMSTMF('/tmp/chksbsd.clp') TOFILE($TARGET_LIB/QCLSRC(CHKSBSD)) MBROPT(*REPLACE) RCDDLM(*EOR)"
echo "CPYFRMIMPF FROMSTMF('/tmp/chkmsgq.clp') TOFILE($TARGET_LIB/QCLSRC(CHKMSGQ)) MBROPT(*REPLACE) RCDDLM(*EOR)"
echo "CPYFRMIMPF FROMSTMF('/tmp/chkdb.clp') TOFILE($TARGET_LIB/QCLSRC(CHKDB)) MBROPT(*REPLACE) RCDDLM(*EOR)"
echo "CPYFRMIMPF FROMSTMF('/tmp/chksec.clp') TOFILE($TARGET_LIB/QCLSRC(CHKSEC)) MBROPT(*REPLACE) RCDDLM(*EOR)"
echo "CPYFRMIMPF FROMSTMF('/tmp/chknet.clp') TOFILE($TARGET_LIB/QCLSRC(CHKNET)) MBROPT(*REPLACE) RCDDLM(*EOR)"
echo "CPYFRMIMPF FROMSTMF('/tmp/chkbkup.clp') TOFILE($TARGET_LIB/QCLSRC(CHKBKUP)) MBROPT(*REPLACE) RCDDLM(*EOR)"
echo ""
echo "Note: Use RCDDLM(*EOR) for source members, RCDDLM(*LF) for IFS stream files"
echo ""
