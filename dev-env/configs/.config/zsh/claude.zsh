# Claude Code accounts: each config dir keeps its own login.
# claude-m: company Anthropic account, claude-p: personal Anthropic account.
# claude-p leaves CLAUDE_CONFIG_DIR unset: setting it, even to ~/.claude, uses a different login.
alias claude-m='CLAUDE_CONFIG_DIR="$HOME/.claude-m" claude'
alias claude-p='env -u CLAUDE_CONFIG_DIR claude'
