# shellcheck shell=bash disable=SC2034
# "slim" theme — pared-down tmux-powerline.
# If changes made here does not take effect, then try to re-create the tmux session to force reload.
#
# 256-colour only: this runs in macOS Terminal.app, which has no truecolor. Colours below are picked
# for the 256-colour cube, not approximated into it. Do not introduce hex values here.

if tp_patched_font_in_use; then
	# Powerline private-use glyphs U+E0B0..U+E0B3, as raw UTF-8 bytes so this file stays
	# copy-paste safe through editors that strip private-use codepoints.
	TMUX_POWERLINE_SEPARATOR_LEFT_BOLD=$'\xee\x82\xb2'
	TMUX_POWERLINE_SEPARATOR_LEFT_THIN=$'\xee\x82\xb3'
	TMUX_POWERLINE_SEPARATOR_RIGHT_BOLD=$'\xee\x82\xb0'
	TMUX_POWERLINE_SEPARATOR_RIGHT_THIN=$'\xee\x82\xb1'
else
	TMUX_POWERLINE_SEPARATOR_LEFT_BOLD="◀"
	TMUX_POWERLINE_SEPARATOR_LEFT_THIN="❮"
	TMUX_POWERLINE_SEPARATOR_RIGHT_BOLD="▶"
	TMUX_POWERLINE_SEPARATOR_RIGHT_THIN="❯"
fi

# Palette
tp_bg=235          # bar background
tp_surface=237     # segment surface
tp_surface_alt=239 # segment surface, one step up
tp_text=252
tp_text_muted=245
tp_dim=240
tp_indigo=61       # the one accent: session + current window
tp_blue=110
tp_green=108
tp_peach=215
tp_maroon=174

TMUX_POWERLINE_DEFAULT_BACKGROUND_COLOR=${TMUX_POWERLINE_DEFAULT_BACKGROUND_COLOR:-$tp_bg}
TMUX_POWERLINE_DEFAULT_FOREGROUND_COLOR=${TMUX_POWERLINE_DEFAULT_FOREGROUND_COLOR:-$tp_text}

TMUX_POWERLINE_DEFAULT_LEFTSIDE_SEPARATOR=${TMUX_POWERLINE_DEFAULT_LEFTSIDE_SEPARATOR:-$TMUX_POWERLINE_SEPARATOR_RIGHT_BOLD}
TMUX_POWERLINE_DEFAULT_RIGHTSIDE_SEPARATOR=${TMUX_POWERLINE_DEFAULT_RIGHTSIDE_SEPARATOR:-$TMUX_POWERLINE_SEPARATOR_LEFT_BOLD}

# Window list: the active window is the only saturated thing in the middle of the bar.
if [ -z "$TMUX_POWERLINE_WINDOW_STATUS_CURRENT" ]; then
	TMUX_POWERLINE_WINDOW_STATUS_CURRENT=(
		"#[fg=${tp_indigo},bg=${tp_bg}]"
		"$TMUX_POWERLINE_DEFAULT_LEFTSIDE_SEPARATOR"
		"#[fg=253,bg=${tp_indigo}]"
		" #I#F "
		"$TMUX_POWERLINE_SEPARATOR_RIGHT_THIN"
		" #W "
		"#[fg=${tp_indigo},bg=${tp_bg}]"
		"$TMUX_POWERLINE_DEFAULT_LEFTSIDE_SEPARATOR"
	)
fi

if [ -z "$TMUX_POWERLINE_WINDOW_STATUS_STYLE" ]; then
	TMUX_POWERLINE_WINDOW_STATUS_STYLE=(
		"fg=${tp_text_muted},bg=${tp_bg}"
	)
fi

if [ -z "$TMUX_POWERLINE_WINDOW_STATUS_FORMAT" ]; then
	TMUX_POWERLINE_WINDOW_STATUS_FORMAT=(
		"#[fg=${tp_text_muted},bg=${tp_bg}]"
		"  #I#{?window_flags,#F, } "
		"$TMUX_POWERLINE_SEPARATOR_RIGHT_THIN"
		" #W "
	)
fi

# Format: segment_name [background_color] [foreground_color] [non_default_separator] ...
# See themes/default.sh in the plugin repo for the full option list.

# Left = "which tmux".
if [ -z "$TMUX_POWERLINE_LEFT_STATUS_SEGMENTS" ]; then
	TMUX_POWERLINE_LEFT_STATUS_SEGMENTS=(
		"mode_indicator ${tp_surface} ${tp_text_muted}"
		"tmux_session_info ${tp_indigo} 253"
	)
fi

# Right = "which code". Thin separators inside the git group, bold between groups.
if [ -z "$TMUX_POWERLINE_RIGHT_STATUS_SEGMENTS" ]; then
	TMUX_POWERLINE_RIGHT_STATUS_SEGMENTS=(
		"pwd ${tp_surface_alt} ${tp_text}"
		"vcs_branch ${tp_surface} ${tp_green}"
		"vcs_compare ${tp_surface} ${tp_blue} ${TMUX_POWERLINE_SEPARATOR_LEFT_THIN}"
		# vcs_modified deliberately omitted: it runs `git ls-files --modified` over the whole tree
		"vcs_staged ${tp_surface} ${tp_maroon} ${TMUX_POWERLINE_SEPARATOR_LEFT_THIN}"
		"battery 236 ${tp_text_muted}"
		"time ${tp_bg} 250"
	)
fi
