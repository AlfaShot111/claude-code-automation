# Changelog

All notable changes to this project will be documented in this file.

## [4.0.0] - Template Version

### Added
- Universal template version for public distribution
- Environment variables for path configuration
- Interactive installer script
- Example configuration file with multiple use cases
- Comprehensive README with installation guide
- VS Code integration examples
- .bashrc snippet for easy setup

### Changed
- Removed hardcoded paths (no more /home/alfashot111/)
- Made all project paths configurable
- Universal PROJECTS_BASE variable
- Self-contained script directory detection
- Improved help text for template users

### Removed
- Personal project configurations
- Hardcoded user-specific paths
- Private project references

## [3.7.0] - Production Version

### Added
- Interactive launcher (ccl)
- Session manager (ccla)
- Project organization by folders
- claude_automation project support
- Circular menu in session manager
- Delete all detached sessions feature

### Changed
- Help organized by project folders
- 13 projects supported
- Improved UX in both launchers

## [3.6.0] - Prime Fix

### Fixed
- Infinite loop in ccodep command
- exp_continue causing repeated /prime sends

### Changed
- Replaced exp_continue with interact
- Improved expect script handling

## [3.5.0] - Prime Automation

### Added
- ccodep command with expect
- tccodep with tmux automation
- Automatic /prime sending on startup

## [3.0.0] - Multi-Session Support

### Added
- Multiple project sessions (tccode_proj1_proj2_proj3)
- auto_open command for bulk session creation
- tcall for cycling through sessions
- tcstatus and tclist for session info

## [2.0.0] - Smart Commands

### Added
- Dynamic command handler
- Project-specific shortcuts (ccode_project)
- Tmux project shortcuts (tccode_project)

## [1.0.0] - Initial Release

### Added
- Basic Claude shortcuts (ccode, ccoder)
- Tmux integration (tccode, tccoder)
- Project navigation aliases
- Help system
