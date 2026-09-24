cd ~/linux-learning-practice

cat > notes/permissions.md << 'EOF'
# Linux Permissions Notes

## Basic Permissions
- r = read (4)
- w = write (2)
- x = execute (1)

## Common Octal Values
- 755 -> rwxr-xr-x (scripts & programs)
- 644 -> rw-r--r-- (normal files)
- 600 -> rw------- (private files)

## Special Permissions
- setuid (4xxx) -> s in owner
- setgid (2xxx) -> s in group
- sticky bit (1xxx) -> t at the end

## Useful Commands
chmod 755 file
chmod u+x file
chmod user:group file
EOF

