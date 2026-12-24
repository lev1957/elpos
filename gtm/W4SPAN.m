W4SPAN(DIR,STYLE,TX,DOP) ; [ 12.02.17 12:40 ] [ 
 W "<span "
  I $L($G(DIR)) W " dir="""_DIR_""" "
  I $L($G(STYLE)) W "style="""_STYLE_""" "
  I $L($G(DOP)) W DOP
 W ">" 
  W $G(TX)
 W "</span>",!
 Q
 
