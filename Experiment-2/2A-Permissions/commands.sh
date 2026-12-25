echo "===== EXPERIMENT 2A: FILE PERMISSIONS ====="

# Create a sample file
echo "Permission demonstration" > access.txt

# Display initial permissions
echo "Initial permissions:"
ls -l access.txt

# Change permissions using symbolic mode
echo "Changing permissions using symbolic mode:"
chmod u=rw,g=r,o= access.txt
ls -l access.txt

# Change permissions using octal mode
echo "Changing permissions to 640:"
chmod 640 access.txt
ls -l access.txt

# Add execute permission for owner
echo "Adding execute permission:"
chmod u+x access.txt
ls -l access.txt

# Remove write permission from group and others
echo "Removing group and others write permission:"
chmod go-w access.txt
ls -l access.txt

# Set final permission to 600
echo "Setting final permission to 600:"
chmod 600 access.txt
ls -l access.txt

# Display user and group information
echo "===== OWNERSHIP ====="
id

# Change file ownership to current user and group
chown "$(id -un):$(id -gn)" access.txt
ls -l access.txt

# Demonstrate umask 022
echo "===== UMASK 022 ====="
(
    umask 022
    mkdir -p mask022
    touch mask022/new.txt
    ls -ld mask022
    ls -l mask022/new.txt
)

# Demonstrate umask 077
echo "===== UMASK 077 ====="
(
    umask 077
    mkdir -p mask077
    touch mask077/new.txt
    ls -ld mask077
    ls -l mask077/new.txt
)

echo "===== EXPERIMENT 2A COMPLETED ====="
