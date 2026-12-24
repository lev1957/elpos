%L5K ; [ 23.11.06 18:22 ] [ 29.05.03 11:38 ] [ 05/03/98  7:25 PM ]
          W #
          N Y,YES D ^%L1C
          W !?20,"UCI: ",$$^%L1ZU(0),!
          W !," KILL GLOBALS "_%CLI_" ^SCR,^SHP,^TABLs,^rep "_%CCL_" ? (Y/N) <N> " R Y S YES=(Y="Y"!(Y="y")!(Y="F")!(Y="k"))
          W " - ",$S(YES:"YES",1:"NO") Q:'YES
          K ^SCR,^SHP,^TABLs,^rep D ^%L1GI
          Q
