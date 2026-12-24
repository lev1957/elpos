W4SMALHD ; [ 12.11.24 18:50 ] [ 02.05.17 15:01 ] [ 01.05.17 21:01 ] 
 K MFUNC
 S NF=0
 ;
 S NF=NF+1
 S MFUNC(NF)="+"
 S MFUNC(NF,"BG")="white"
 S MFUNC(NF,"FG")="green"
 S MFUNC(NF,"TO")="Plus('+')"
 ;
 S NF=NF+1
 S MFUNC(NF)="-"
 S MFUNC(NF,"BG")="white"
 S MFUNC(NF,"FG")="red"
 S MFUNC(NF,"TO")="Plus('-')"
 ;
 ;D
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("COMMENT")
 .S MFUNC(NF,"TO")="Comment()"
 ;
 ;;D NOSELECT^%W1JS
 ;
 W "<table border=""0"" dir="""_$$^%W1DIR_""" style=""position:absolute;top:0;left:0;width:100%;height:100%"""
 W " class=""hdord"" "
 W " id=""TblSmallHd"""
 W ">",!
 ;
  W "<tr "
  W " >",!
 W "<td width=""72%"" rowspan=""2"" align="""_$S($$^%W1DIR="LTR":"left",1:"right")_""">",!
 ;
 I $$GET^%W1PRM("W4ABC")!$G(%ARG("NOFUNC")) D
 .W "&nbsp;</td>" K MFUNC
  ;
 W " <table width=""100%"" height=""100%"" padding=""0px"">",!
 W "  <tr>"
 ;
 D FUNC^W4SHEET("100%")
 ;
 W "  </tr></table></td>"
 D
 .W "<td "_$$PADDING_" width=""22%"">"
 .N NMB
 .S NMB=$$GET^%W1PRM("NMB")
 .W $$^%W1DICT("SHULHAN")
 .W "</td>"
 .W "<td "_$$^%W1ALIGN_">"_$$SHOWRKV^W4HD(NMB)_"</td>"
 W "<tr>",!
 D
 .W "<td "_$$PADDING_" >"
 .W $$^%W1DICT("GUESTS")
 .W "</td>"
 .N SOAD S SOAD=$$SOAD^W3HZMST(JB)
 .W "<td "_$$^%W1ALIGN_" id=""soadid"" >"_$$SHOWRKV^W4HD(SOAD,"E")_"</td>"
 W "</tr></table>",!
 Q
 ;
 ;
LASTST(STAM) ;
 N N,OK,PRM,ST S OK=0,ST=""
 S N=99999 F  S N=$O(@$$^W4TMPORD@(N),-1) Q:N=""  Q:$$NOMOD^W4HZORD(N)  D  Q:OK
 .S ST=$G(@$$^W4TMPORD@(N))
 .I $P(ST,"~")=0,$$ISNUM^%L1FRM($P(ST,"~",2)) S OK=1
 I 'OK Q "NOK"
 Q "LV0"_N_";"_N_";"_ST
 ;
QN(ZN) ;
 N N,ST S ST=$$LASTST
 I ST="NOK" Q ""
 S N=$P(ST,";",2) I N="" Q ""
 S ST=$P(ST,";",3,200)
 S @("VL="_+$P(ST,"~",5)_ZN)
 I VL<1 Q ""
 N CD S CD=$P(ST,"~",2)
 S $P(@$$^W4TMPORD@(N),"~",5)=VL
 S @$$^W4MAIN("TMPQN")@(CD,N)=VL
 N HIST S HIST=$$QNHIST^W4HZPRTN(CD)
 Q CD_";"_HIST
 ;
 ;
PADDING(STAM) ;
 Q " style=""padding-"_$S($$^%W1DIR="LTR":"left",1:"right")_":15px"" "
 
 
 
 
 
 
 
 
 
 
 
