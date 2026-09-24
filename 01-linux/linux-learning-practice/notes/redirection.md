cat > ~/linux-learning-practice/notes/redirection.md << 'EOF'
# Linux Redirection Notes

## Basic Operators
- >     → Redirect output (overwrite)
- >>    → Redirect output (append)
- 2>    → Redirect errors
- &>    → Redirect both output and errors
- <     → Redirect input
- |     → Pipeline

## Useful Examples
ls > file.txt
ls /nofile 2> error.txt
ls /nofile &> all.txt
command1 | command2 | command3

## Hide errors
command 2> /dev/null
EOF
