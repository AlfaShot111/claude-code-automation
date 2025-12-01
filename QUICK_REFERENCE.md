# Quick Reference: Claude Code Automation

## Installation Checklist

- [ ] Verify prerequisites: bash, tmux, expect, claude-code
- [ ] Create directory: `~/projects/0_tools/claude_automation/`
- [ ] Copy all files to directory
- [ ] Set executable permissions: `chmod +x *.sh`
- [ ] Update paths if not using default location
- [ ] Add projects to PROJECTS array
- [ ] Add loader to ~/.bashrc
- [ ] Check syntax: `bash -n ~/.bashrc`
- [ ] Reload: `source ~/.bashrc`
- [ ] Test: `cchelp`, `ccl`, `ccla`

## Essential Commands

### Navigation
```bash
pm              # cd to process-monitoring
tg              # cd to TG_integration
ca              # cd to claude_automation
```

### Launch Claude (Current Directory)
```bash
ccode           # Normal mode
ccoder          # Resume mode (--resume)
ccodep          # Prime mode (auto /prime)
```

### Launch in Tmux (Current Directory)
```bash
tccode          # Tmux + normal
tccoder         # Tmux + resume
tccodep         # Tmux + prime
```

### Launch in Specific Project
```bash
ccode_pm        # Normal in PM
ccoder_tg       # Resume in TG
ccodep_yt       # Prime in YT
tccode_ca       # Tmux + normal in CA
tccodep_pm      # Tmux + prime in PM
```

### Multiple Projects
```bash
tccode_pm_tg            # 2 windows
tccodep_pm_tg_vk        # 3 windows with prime
auto_open pm tg vk      # 3 separate sessions
```

### Session Management
```bash
ccl             # Interactive launcher (create new)
ccla            # Session manager (attach/delete)
tls             # List sessions
ta SESSION      # Attach to session
tk SESSION      # Kill session
tcall           # Cycle through all sessions
```

### Inside Tmux
```
Ctrl+B D        # Detach (session continues)
Ctrl+B S        # List sessions
Ctrl+B W        # List windows
Ctrl+B 0,1,2... # Switch windows
Ctrl+B [        # Scroll mode (Q to exit)
```

## Common Issues & Fixes

| Problem | Solution |
|---------|----------|
| `command not found` | `source ~/.bashrc` |
| `.bashrc: syntax error` | Check for duplicate sections, verify if/fi pairs |
| `ccodep` loops infinitely | Update to v3.6+ (use `interact` not `exp_continue`) |
| Right-click creates panes | Add `unbind-key -T root MouseDown3Pane` to ~/.tmux.conf |
| Ctrl+Shift+C doesn't work | Use mouse selection (browser limitation) |
| Path not found | Update all paths in scripts with correct username/location |

## File Locations

```
~/projects/0_tools/claude_automation/
├── claude_shortcuts.sh     # Main library (source this)
├── launcher.sh             # ccl command
├── attach_session.sh       # ccla command
├── auto_open_sessions.sh   # auto_open function
├── commands.txt            # Help text
└── README.md               # Documentation
```

## Adding New Project

1. Edit `claude_shortcuts.sh`
2. Add to PROJECTS array: `["_code"]="path/to/project"`
3. Add to FOLDER_PROJECTS: `"code"`
4. Reload: `source ~/.bashrc`
5. Test: `code && pwd`

## Testing After Install

```bash
# 1. Basic
cchelp

# 2. Navigation
pm && pwd

# 3. Launch menu
ccl
# Press 'q' to quit

# 4. Session manager
ccla
# Press 'q' to quit

# 5. Create test session
cd ~/
tccode

# 6. Detach
# Press: Ctrl+B D

# 7. List sessions
tls

# 8. Cleanup
tk <session-name>
```

## Configuration Paths to Update

If not using default paths, update these files:

**claude_shortcuts.sh:**
- Line ~171: Project base path
- Line ~457: auto_open script path
- Line ~461: launcher.sh path
- Line ~464: attach_session.sh path
- Line ~472: commands.txt path
- Line ~481: commands.txt path

**launcher.sh:**
- Line 8: claude_shortcuts.sh source path

**attach_session.sh:**
- Line 91: launcher.sh path

**auto_open_sessions.sh:**
- Line 8: claude_shortcuts.sh source path
- Line 30: Project base path

**~/.bashrc:**
- Loader section: claude_shortcuts.sh path

## Resources

- Full Guide: `/home/alfashot111/projects/0_tools/claude_automation/template/AGENT_SETUP_GUIDE.md`
- Documentation: `/home/alfashot111/projects/0_tools/claude_automation/README.md`
- Help: `cchelp` command
- Update Help: `cchelp_update`

---

**Version:** 1.0 | **Date:** 2025-12-01
