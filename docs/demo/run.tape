# The terminal demo in the README. To re-record, from the repository root
# with `rhylthyme` installed (brew install vhs ffmpeg):
#
#   vhs docs/demo/run.tape
#   ffmpeg -y -i /tmp/rhylthyme-run.gif -vf "fps=5,split[a][b];[a]palettegen=max_colors=32:stats_mode=full[p];[b][p]paletteuse=dither=none:diff_mode=rectangle" docs/demo/run.gif
#
# The second step keeps the GIF under the 500 KB pre-commit limit.
#
# At --time-scale 600 the 3h10m party plays in about 20 seconds. The piñata
# is an indefinite step: it runs until someone marks it done ("c").

Output "/tmp/rhylthyme-run.gif"

Require rhylthyme

Set Shell "bash"
Set FontSize 14
Set Width 1280
Set Height 600
Set Padding 20
Set TypingSpeed 30ms
Set Theme "Catppuccin Mocha"

Hide
Type "export PS1='$ ' && clear"
Enter
Show

Sleep 500ms
Type "rhylthyme run examples/recipe/birthday-party.json --time-scale 600 --no-record"
Sleep 600ms
Enter
Sleep 2s

# Start the afternoon.
Type "s"
Sleep 16.5s

# The piñata breaks: select it and mark it done.
Down 4
Sleep 800ms
Type "c"
Sleep 4s

Type "q"
Sleep 1s
