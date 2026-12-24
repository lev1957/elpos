W4SEL ; [ 06.04.20 04:11 ] [ 05.04.20 23:51 ] [ 
 N (JB,%ARG,W4SEL)
 S WD="10%"
 S MAXL=0
 S ID=W4SEL("ID")
 S N="" F  S N=$O(W4SEL("OPT",N)) Q:N=""  D
 .I $L($G(W4SEL("OPT",N)))>MAXL S MAXL=$L($G(W4SEL("OPT",N)))
 ; 
 ;;I $D(W4SEL("WD")) S WD=W4SEL("WD")
 S WD=(MAXL*10)_"px"
 W "<table dir="""_$$^%W1DIR_""" width="""_WD_""" border=""0"">"
 W "<tr>"
   W "<td width=""95%"" >"
    W "<input type=""text"" id="""_ID_"-tx"" "
     W " size="""_MAXL_""""
     W " style=""width:100%;font-size:"_$$^W3FSZ(12)_""" "
     W "value="""_$G(W4SEL("OPT",W4SEL))_""" "
    W " />"
   W "</td>"
   W "<td>"
    W "<img src=""w4vniz.png"" style=""height:25px;width:25px"" "
     W " onClick=""W4SELClickImg('"_ID_"')"" "
    W "/>" 
   W "</td>"
  W "</tr>",!
  W "<tr>"
   W "<td style=""display:none"">"
    W "<input type=""text"" id="""_ID_""" "
     W "value="""_$G(W4SEL)_""" "
    W " />"
   W "</td>"
  W "</tr>",!
  ;
  W "<tr>"
   W "<td colspan=""2"">"
    W "<div id="""_ID_"-div"" style=""border:1px solid;display:none"">"
    W "<table id="""_ID_"-tb"" width=""100%"">",!
     S N="" F  S N=$O(W4SEL("OPT",N)) Q:N=""  I N'="0" D
      .W "<tr onClick=""W4SELClickOpt('"_ID_"','"_N_"')"" "
      .W " onMouseOver=""this.style.backgroundColor='#EAEAEA'"" "
      .W " onMouseOut=""this.style.backgroundColor='white'"" "
      . S STYLETR=$G(W4SEL("OPT",N,"TR"))
      . I STYLETR'="" W "style="""_STYLETR_""" "
      .W ">"
       .W "<td "
       . W "id="""_ID_"-"_N_""" "
       . S STYLETD=""
       . I $D(W4SEL("OPT",N,"TD")) S STYLETD=W4SEL("OPT",N,"TD")
       . I N=W4SEL S STYLETD=STYLETD_";border:1px solid"
       . I STYLETD'="" W "style="""_STYLETD_""" "
       .W ">"
       . W $G(W4SEL("OPT",N))
       .W "</td>"
      .W "</tr>",! 
    W "</table>",!  
    W "</div>",!
   W "</td>"
  W "</tr>",!
 W "</table>",!
 Q
 ;
TV ;
 S W4SEL=2
 S W4SEL("ID")="sel"
 S W4SEL("OPT",1)="AAA aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
 S W4SEL("OPT",2)="BBBB"
 S W4SEL("OPT",3)="CCC"
 F I=4:1:100 S W4SEL("OPT",I)=I
 S W4SEL("WD")="25%"
 G W4SEL
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
