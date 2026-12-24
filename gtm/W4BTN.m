W4BTN(VL,PROC,COLOR,EV,SZ,PDN,WD) ; [ 18.12.25 17:03 ] [ 25.11.24 12:57 ] [ 18.02.24 14:57 ] 
 I '$G(SZ) S SZ=18-$$1024^W4WDSCR
 I '$G(PDN) S PDN=4
 W "<input type=""button"" class=""btnrnd"" "
  I $G(VL)="SUBMIT" W " id=""sbmbtn"" "
  N VL1
  D
  .I $G(VL)["&#" S VL1=VL Q
  .I $E(VL)="!" S VL1=$E(VL,2,200) Q
  .S VL1=$$^%W1DICT(VL)
  ;
  I $L($G(VL)) W " value="" "_VL1_" "" "
  I $$^W4TABLET=2 S PDN=7
  D
  .W " style="""
  .I $L($G(COLOR)) D
  ..N BGCOLOR I COLOR["<>" D
  ...S BGCOLOR=$P(COLOR,"<>")
  ...I $L(BGCOLOR) W "background-color:"_BGCOLOR_";"
  ...S COLOR=$P(COLOR,"<>",2) 
  ..W "color:"_COLOR_";"
  .I $G(WD) W "width:"_WD_"px;"
  .W "font-size:"_$$^W3FSZ(SZ)_";"
  .W $$FONTFM^W4CSS1_";"
  .W "padding:"_PDN_"px"
  .W """ "
  I $L($G(PROC)) W $$^W4TOUCH_"="""_PROC_""" "
  I $G(EV) W " onKeyPress=""OnKeyPress(event)"" "
 W "/>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
