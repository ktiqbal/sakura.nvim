" sakura.vim - A low-contrast pink colorscheme for Vim
" Ported from sakura.nvim (https://github.com/ktiqbal/sakura.nvim)
" Supports dark and light backgrounds, true-color and 256-color terminals.

highlight clear
if exists('syntax_on')
  syntax reset
endif
let g:colors_name = 'sakura'

" ── Palette ──────────────────────────────────────────────────────────────────

if &background ==# 'dark'
  let s:bg0    = ['#191719', 234]
  let s:bg1    = ['#252326', 235]
  let s:bg2    = ['#2f2b30', 236]
  let s:bg3    = ['#5a525b', 240]
  let s:vs0    = ['#362e35', 236]
  let s:vs1    = ['#221f21', 234]
  let s:fg0    = ['#d6c1c5', 251]
  let s:fg1    = ['#c5a3a9', 181]
  let s:fg8    = ['#b1989c', 247]
  let s:fg9    = ['#967e82', 102]
  let s:er0    = ['#c5505e', 167]
  let s:er9    = ['#551e25', 52 ]
  let s:yl0    = ['#b0886f', 137]
  let s:yl8    = ['#574235', 238]
  let s:yl9    = ['#3d2d23', 236]
  let s:sr0    = ['#bc8ec6', 140]
  let s:sr1    = ['#a372ad', 133]
  let s:sr9    = ['#3e2942', 237]
  let s:gr0    = ['#759886', 102]
  let s:gr9    = ['#25332c', 236]
  let s:gb0    = ['#878fb9', 103]
  let s:gb1    = ['#6a74a6', 67 ]
  let s:gb9    = ['#2a2f48', 237]
  let s:gp0    = ['#9e97d0', 140]
  let s:gp1    = ['#847db5', 103]
  let s:gp9    = ['#312b51', 237]
  let s:sa0    = ['#c58ea7', 175]
  let s:sa1    = ['#b46e90', 132]
  let s:sa2    = ['#8e5c73', 95 ]
  let s:pi0    = ['#a289a1', 139]
  let s:pi1    = ['#786577', 243]
else
  let s:bg0    = ['#e4e2e4', 254]
  let s:bg1    = ['#d9d6da', 188]
  let s:bg2    = ['#cfcad0', 252]
  let s:bg3    = ['#a198a4', 247]
  let s:vs0    = ['#c4b4c3', 250]
  let s:vs1    = ['#d6d3d6', 188]
  let s:fg0    = ['#6f474f', 240]
  let s:fg1    = ['#7e525b', 95 ]
  let s:fg8    = ['#816368', 95 ]
  let s:fg9    = ['#887175', 243]
  let s:er0    = ['#b14754', 131]
  let s:er9    = ['#d79ca1', 181]
  let s:yl0    = ['#85644d', 95 ]
  let s:yl8    = ['#d4a07e', 180]
  let s:yl9    = ['#dbb096', 180]
  let s:sr0    = ['#8c5796', 96 ]
  let s:sr1    = ['#9c61a7', 133]
  let s:sr9    = ['#a372ad', 133]
  let s:gr0    = ['#557063', 241]
  let s:gr9    = ['#8bb49f', 109]
  let s:gb0    = ['#5e6899', 60 ]
  let s:gb1    = ['#6a74a6', 67 ]
  let s:gb9    = ['#7881b0', 103]
  let s:gp0    = ['#6b5fb1', 61 ]
  let s:gp1    = ['#776fad', 97 ]
  let s:gp9    = ['#847eaf', 103]
  let s:sa0    = ['#a96084', 132]
  let s:sa1    = ['#b46e90', 132]
  let s:sa2    = ['#b8819a', 138]
  let s:pi0    = ['#7c627b', 96 ]
  let s:pi1    = ['#867085', 96 ]
endif

" ── Highlight helpers ────────────────────────────────────────────────────────

" s:hi(group, fg, bg, gui)
"   fg / bg : palette entry [guicolor, ctermcolor] or '' for NONE
"   gui     : string like 'bold', 'italic', 'bold,italic', 'underline', or ''
function! s:hi(group, fg, bg, gui) abort
  let cmd = 'highlight ' . a:group
  if type(a:fg) == v:t_list
    let cmd .= ' guifg='   . a:fg[0] . ' ctermfg=' . a:fg[1]
  else
    let cmd .= ' guifg=NONE ctermfg=NONE'
  endif
  if type(a:bg) == v:t_list
    let cmd .= ' guibg='   . a:bg[0] . ' ctermbg=' . a:bg[1]
  else
    let cmd .= ' guibg=NONE ctermbg=NONE'
  endif
  let attrs = empty(a:gui) ? 'NONE' : a:gui
  let cmd .= ' gui=' . attrs . ' cterm=' . attrs
  execute cmd
endfunction

" s:sp(group, color) — set guisp (spell / diagnostic underline color)
function! s:sp(group, color) abort
  execute 'highlight ' . a:group . ' guisp=' . a:color[0]
endfunction

" ── UI groups ────────────────────────────────────────────────────────────────

call s:hi('Normal',        s:fg0, s:bg0, '')
call s:hi('NormalNC',      s:fg0, s:bg0, '')
call s:hi('ColorColumn',   '',    s:bg2, '')
call s:hi('Conceal',       s:fg0, s:bg0, '')
call s:hi('Cursor',        s:bg0, s:fg0, '')
call s:hi('CursorColumn',  '',    s:bg2, '')
call s:hi('CursorLine',    '',    s:bg2, '')
call s:hi('CursorLineNr',  s:fg1, '',    'bold,italic')
call s:hi('LineNr',        s:bg3, '',    '')
call s:hi('LineNrAbove',   s:bg3, '',    '')
call s:hi('LineNrBelow',   s:bg3, '',    '')
call s:hi('SignColumn',    s:bg3, '',    '')
call s:hi('FoldColumn',    s:bg3, '',    '')
call s:hi('Folded',        '',    s:bg2, '')
call s:hi('VertSplit',     s:fg1, '',    '')
call s:hi('WinSeparator',  s:sa0, '',    '')
call s:hi('StatusLine',    '',    s:bg2, '')
call s:hi('StatusLineNC',  '',    s:bg2, '')
call s:hi('Visual',        '',    s:vs0, '')
call s:hi('VisualNOS',     '',    s:vs0, '')
call s:hi('Search',        s:bg0, s:sr1, '')
call s:hi('CurSearch',     s:bg0, s:sr0, '')
call s:hi('IncSearch',     s:bg0, s:sr0, '')
call s:hi('Substitute',    s:sr0, s:sr9, '')
call s:hi('Pmenu',         s:fg0, s:bg3, '')
call s:hi('PmenuSel',      s:bg0, s:pi0, '')
call s:hi('PmenuSbar',     '',    s:bg3, '')
call s:hi('PmenuThumb',    '',    s:bg3, '')
call s:hi('NormalFloat',   s:fg0, s:bg1, '')
call s:hi('FloatBorder',   s:fg1, '',    '')
call s:hi('FloatTitle',    s:fg0, '',    'bold')
call s:hi('DiffAdd',       '',    s:gr9, '')
call s:hi('DiffChange',    '',    s:yl9, '')
call s:hi('DiffDelete',    '',    s:er9, '')
call s:hi('DiffText',      '',    s:yl8, '')
call s:hi('ErrorMsg',      s:er0, '',    '')
call s:hi('WarningMsg',    s:yl0, '',    '')
call s:hi('ModeMsg',       s:pi0, '',    '')
call s:hi('MsgArea',       s:pi0, '',    '')
call s:hi('MoreMsg',       s:pi0, '',    '')
call s:hi('Question',      s:fg0, '',    '')
call s:hi('QuickFixLine',  s:fg0, '',    '')
call s:hi('Directory',     '',    '',    'bold')
call s:hi('Title',         s:fg0, '',    'bold')
call s:hi('Underlined',    '',    '',    'underline')
call s:hi('Error',         s:vs1, s:er0, '')
call s:hi('WildMenu',      s:bg0, s:pi0, '')

call s:hi('SpellBad',   '', '', 'undercurl') | call s:sp('SpellBad',   s:er0)
call s:hi('SpellCap',   '', '', 'undercurl') | call s:sp('SpellCap',   s:yl0)
call s:hi('SpellLocal', '', '', 'undercurl') | call s:sp('SpellLocal', s:gr0)
call s:hi('SpellRare',  '', '', 'undercurl') | call s:sp('SpellRare',  s:sr0)

" ── Syntax groups ─────────────────────────────────────────────────────────────

call s:hi('Comment',        s:bg3, '', 'italic')
call s:hi('Constant',       s:gp1, '', '')
call s:hi('String',         s:gb0, '', 'italic')
call s:hi('Character',      s:gb1, '', 'italic')
call s:hi('Number',         s:gp0, '', '')
call s:hi('Boolean',        s:gp1, '', 'bold')
call s:hi('Float',          s:gp0, '', '')
call s:hi('Identifier',     s:fg0, '', '')
call s:hi('Function',       s:fg9, '', '')
call s:hi('Statement',      s:pi1, '', '')
call s:hi('Conditional',    s:pi0, '', '')
call s:hi('Repeat',         s:pi1, '', '')
call s:hi('Label',          s:pi1, '', 'bold')
call s:hi('Operator',       s:sa2, '', '')
call s:hi('Keyword',        s:pi0, '', '')
call s:hi('Exception',      s:pi1, '', 'bold')
call s:hi('PreProc',        s:pi0, '', 'bold')
call s:hi('Include',        s:pi0, '', 'bold')
call s:hi('Define',         s:pi1, '', '')
call s:hi('Macro',          s:pi0, '', 'bold')
call s:hi('PreCondit',      s:pi0, '', 'bold')
call s:hi('Type',           s:sa0, '', 'bold,italic')
call s:hi('StorageClass',   s:sa1, '', '')
call s:hi('Structure',      s:sa0, '', 'bold,italic')
call s:hi('Typedef',        s:sa1, '', '')
call s:hi('Special',        s:gp1, '', '')
call s:hi('SpecialChar',    s:gp1, '', '')
call s:hi('Tag',            s:gp1, '', '')
call s:hi('Delimiter',      s:fg8, '', '')
call s:hi('SpecialComment', s:gb0, '', 'italic')
call s:hi('Debug',          s:gb0, '', 'italic')

" ── LSP Diagnostics ───────────────────────────────────────────────────────────

call s:hi('DiagnosticError',            s:er0, '', '')
call s:hi('DiagnosticWarn',             s:yl0, '', '')
call s:hi('DiagnosticInfo',             s:gb0, '', '')
call s:hi('DiagnosticHint',             s:pi0, '', '')
call s:hi('DiagnosticOk',               s:gr0, '', '')
call s:hi('DiagnosticVirtualTextError', s:er0, '', '')
call s:hi('DiagnosticVirtualTextWarn',  s:yl0, '', '')
call s:hi('DiagnosticVirtualTextInfo',  s:gb0, '', '')
call s:hi('DiagnosticVirtualTextHint',  s:pi0, '', '')
call s:hi('DiagnosticVirtualTextOk',    s:gr0, '', '')

call s:hi('DiagnosticUnderlineError', '', '', 'undercurl') | call s:sp('DiagnosticUnderlineError', s:er0)
call s:hi('DiagnosticUnderlineWarn',  '', '', 'undercurl') | call s:sp('DiagnosticUnderlineWarn',  s:yl0)
call s:hi('DiagnosticUnderlineInfo',  '', '', 'undercurl') | call s:sp('DiagnosticUnderlineInfo',  s:gb0)
call s:hi('DiagnosticUnderlineHint',  '', '', 'undercurl') | call s:sp('DiagnosticUnderlineHint',  s:pi0)
call s:hi('DiagnosticUnderlineOk',    '', '', 'undercurl') | call s:sp('DiagnosticUnderlineOk',    s:gr0)

" ── Git / diff signs ──────────────────────────────────────────────────────────

call s:hi('Added',   s:gr0, '', '')
call s:hi('Changed', s:yl0, '', '')
call s:hi('Removed', s:er0, '', '')

call s:hi('GitSignsAdd',          s:gr0, '', '')
call s:hi('GitSignsChange',       s:yl0, '', '')
call s:hi('GitSignsChangedelete', s:sr0, '', '')
call s:hi('GitSignsDelete',       s:er0, '', '')

" ── Plugin: Todo Comments ─────────────────────────────────────────────────────

call s:hi('TodoBgNOTE', s:bg0, s:pi0, 'bold')
call s:hi('TodoBgTODO', s:bg0, s:sa0, 'bold')
call s:hi('TodoBgPERF', s:bg0, s:gr0, 'bold')
call s:hi('TodoBgHACK', s:bg0, s:gb0, 'bold')
call s:hi('TodoBgWARN', s:bg0, s:er0, 'bold')
call s:hi('TodoBgFIX',  s:bg0, s:yl0, 'bold')
call s:hi('TodoFgNOTE', s:pi0, '', 'bold')
call s:hi('TodoFgTODO', s:sa0, '', 'bold')
call s:hi('TodoFgPERF', s:gr0, '', 'bold')
call s:hi('TodoFgHACK', s:gb0, '', 'bold')
call s:hi('TodoFgWARN', s:er0, '', 'bold')
call s:hi('TodoFgFIX',  s:yl0, '', 'bold')

" ── Plugin: Rainbow Delimiters / matchparen ───────────────────────────────────

call s:hi('RainbowDelimiterRed',    s:fg9, '', '')
call s:hi('RainbowDelimiterYellow', s:fg8, '', '')
call s:hi('RainbowDelimiterBlue',   s:sa0, '', '')
call s:hi('RainbowDelimiterGreen',  s:pi0, '', '')
call s:hi('RainbowDelimiterOrange', s:sr0, '', '')
call s:hi('RainbowDelimiterViolet', s:sr1, '', '')
call s:hi('RainbowDelimiterCyan',   s:fg1, '', '')

" ── Plugin: Telescope ─────────────────────────────────────────────────────────

call s:hi('TelescopeSelection', '', s:bg2, '')
call s:hi('TelescopeTitle',     s:sa0, '', 'bold')
call s:hi('TelescopeMatching',  s:sr0, '', '')

" ── Plugin: NvimTree / NERDTree ───────────────────────────────────────────────

call s:hi('NvimTreeNormal',     s:fg0, s:vs1, '')
call s:hi('NvimTreeFolderIcon', s:pi0, '',    '')
call s:hi('NERDTreeDir',        s:pi0, '',    'bold')
call s:hi('NERDTreeDirSlash',   s:pi0, '',    '')
call s:hi('NERDTreeFile',       s:fg0, '',    '')

" ── Plugin: Indent-blankline ──────────────────────────────────────────────────

call s:hi('IblScope',  s:sa0, '', '')
call s:hi('IblIndent', s:pi1, '', '')

" ── Plugin: Leap ──────────────────────────────────────────────────────────────

call s:hi('LeapLabel', s:bg0, s:sa1, 'bold')

