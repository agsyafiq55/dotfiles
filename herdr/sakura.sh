#!/bin/sh
# Shows a sakura tree in the middle of the terminal until a key is pressed.
old=$(stty -g)
trap 'stty "$old"; printf "\033[?25h"' EXIT
trap 'exit' INT TERM HUP
size=$(stty size)
stty -icanon -echo
printf '\033[?25l\033[2J\033[H'

awk -v rows="${size% *}" -v cols="${size#* }" '
  { line[NR] = $0; if (length($0) > width) width = length($0) }
  END {
    for (i = 0; i < int((rows - NR) / 2); i++) print ""
    pad = int((cols - width) / 2); if (pad < 0) pad = 0
    for (n = 1; n <= NR; n++) {
      printf "%*s", pad, ""
      for (i = 1; i <= length(line[n]); i++) {
        c = substr(line[n], i, 1)
        # Red for blossoms and petals, grey for wood and ground.
        printf "\033[%sm%s", (index("@&%*.,", c) ? 31 : 90), c
      }
      print "\033[0m"
    }
  }' <<'TREE'
              .   @@&@@
           @@&@@@%@@@@&@@@      .
     .   @@@@%@@&@@@@@&@@@%@@
      @@&@@@@@@@%@@@&@@@@@@@&@@
     @@@%@@\@@&@@@@@@%@@/@@@%@@@
    @@&@@@@@\@@@%@@&@@@/@@@@@&@@   .
     @@@@&@__\@@\@@/@@/__@@%@@@
  .    @@%@@ \_\\ | //_/ @@&@@
         *      \\|//      *
     .        .  |||   .
          *      |||         .
   .             |||     *
        .       /|||\  .
  _______*_____/_|||_\____*________
TREE

dd bs=1 count=1 >/dev/null 2>&1
