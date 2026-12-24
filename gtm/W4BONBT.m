W4BONBT ; [ 07.03.23 07:10 ] [ 20.12.22 20:31 ] [ 14.12.22 13:38 ] 
 N (JB,%ARG,%REM)
 S TMPRKZ=$$^W4MAIN("TMPRKZ")
 W "<table id=""TblCnc"" dir="""_$$^%W1DIR_""" width=""100%"" "
  W "class=""tblcnc"" cellpadding=""5px"" "
 W ">",!
  W "<tr>",!
   W "<td width=""10%"">"
    I $$GETP^%W1PRM("ARRBCK") D
    .D ARROWBACK
   W "</td>",! 
   ;
   W "<td width=""80%"">",!
    W "<table id=""TblKvzRkz"" dir="""_$$^%W1DIR_""" width=""100%"" "
     W "class=""tblcnc"" cellpadding=""5px"" "
    W ">",!
     S I=0,COLS=6
     W "<tr>"
     S N="" D TR(N) F  S N=$O(@TMPRKZ@(N)) Q:N=""  D TR(N)
    W "</table>",!
   W "</td>" 
   ;
   W "<td width=""10%"" id=""frw"" ",!
    I $$GETP^%W1PRM("ARRFRW") W $$^W4TOUCH_"='MoveOrds(1)'"
   W ">"
    W $$ARROWFWD
   W "</td>",!
  W "</tr>",!
 W "</table>",!
 Q
 ;
 ;
TR(N) ;
  N WDTB S WDTB=100
  I $G(N) D
  .N I1
  .N QN S QN=$G(@TMPRKZ@(N)) 
  .W "<td style=""width:"_(WDTB\COLS-3)_"%"" >"_$$H2U^%L1FRM($$SHEM(N))_"</td>"
  .W "<td style=""width:3%;border-left:2px grey dotted"">"_QN_"</td>"
  .S I=I+1
  .N N1 S N1=$O(@TMPRKZ@(N))
  .I '(I#COLS)!'N1 D
  ..I (I#COLS) F I1=I:1:COLS D
  ...W "<td style=""width:"_(WDTB\COLS)_"%"" >&nbsp;</td>"
  ..W "</tr>",! I N1 W "<tr>"
  ;
 Q
 ;
 ; 
SHEM(CD) ; 
 I $$KVZRKZ^W4BONNEW Q $G(@$$^W4GL("W4GRC")@(CD))
 Q $$SHEM^W4P(CD) 
 ;
TOPARROW()
 Q 0  ;10
 ;
ARROWBACK ; 
 N LEFT,TOP
 S LEFT=$$^W4WDSCR-60
 ;;I $$1024^W4WDSCR S LEFT=950
 W "<img src=""w4bonarrright.png"" "
  W "style=""position:absolute;top:"_$$TOPARROW_";left:"_LEFT_";z-index:100"" "
  W $$^W4TOUCH_"='MoveOrds(-1)'"
 W ">"
 N K S K=$$GETP^%W1PRM("ARRBCK") Q:'K
 W "<span style=""position:absolute;top:"_($$TOPARROW+10)_";left:"_(LEFT-30)_"px;zIndex:100;font-size:"_$$^W3FSZ(25)_""" >",!
  W K
 W "</span>",! 
 Q 
 ;
ARROWFWD() ; 
 N FRW S FRW=$$GETP^%W1PRM("ARRFRW") I 'FRW Q ""
 N ST 
 S ST="<img src=""w4bonarrleft.png"" "
 S ST=ST_"style=""position:absolute;top:"_$$TOPARROW_";left:0;z-Index:100"" "
 S ST=ST_">"
 S ST=ST_"<span style=""position:absolute;top:"_($$TOPARROW+10)_";left:80px;zIndex:100;font-size:"_$$^W3FSZ(25)_""" >"
 S ST=ST_FRW_" </span>"
 Q ST
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
