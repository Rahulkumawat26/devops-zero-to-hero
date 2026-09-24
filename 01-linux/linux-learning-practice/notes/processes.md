cat > ~/linux-learning-practice/notes/processes.md << 'EOF'
# Linux Processes Notes

## Important Commands
- ps aux                  → Show all processes
- ps aux | grep name      → Find specific process
- top                     → Live process monitor
- kill PID                → Terminate process
- kill -9 PID             → Force kill
- killall name            → Kill by name

## Job Control
- command &               → Run in background
- jobs                    → List background jobs
- fg %1                   → Bring to foreground
- bg %1                   → Send to background
- Ctrl + C                → Interrupt process
- Ctrl + Z                → Pause process

## Common Signals
- 15 (TERM) → Normal terminate
- 9  (KILL) → Force kill
- 2  (INT)  → Same as Ctrl+C
EOF
