W4FIND(FIND,GL,SUPER) ; [ 17.08.25 12:57 ] [ 20.03.25 12:15 ] [ 28.01.25 12:53 ] 
 N (JB,FIND,%ARG,%REM,GL,SUPER)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 S PRTN=$$^%W1JB
 ;
 S TMPPAR=$$^W4MAIN("TMPPAR") K @TMPPAR
 I $$USMLPAR(GL),$G(@$$^W4GL("W3PRM")@("NOVWOLD")) D
 .N TMPOLD S TMPOLD=$$^W4MAIN("TMPOLD") K @TMPOLD
 .S @TMPOLD=$ZD($H,"DD.MM.YY 24:60")_"\"_$$^W4MYDVN
 .N DT S DT="" F  S DT=$O(@$$^W4GL("W4MLY")@(DT)) Q:DT=""  D
 ..N PAR S PAR="" F  S PAR=$O(@$$^W4GL("W4MLY")@(DT,PAR)) Q:PAR=""  D
 ...S @TMPPAR@(PAR,DT)=""
 ;
BG S FIND=$G(FIND),GLB=""
 S FIND=$$CNWEB^%L1FRM(FIND)
 ;;S ^AA("W4FIND","FIND")=FIND
 I $G(GL)="" W "GL is not defined !",! Q
 ;
 I $E(FIND,$L(FIND))="=" S FIND=$E(FIND,1,$L(FIND)-1)
 I $E(FIND)="=" S FIND=$E(FIND,2,$L(FIND))
 ;;S ^AA("W4FIND","FIND1")=FIND
 ;
 I GL["^|M|" S GLB="^|$$^W3MAIN|"_$P(GL,"|",3) G SUP
 S:$E(GL)="^" GL=$E(GL,2,20)
 S:GL["|" GL=$P(GL,"|",3)
 S:GL["]" GL=$P(GL,"]",2)
 ;
 I $G(%ARG("MSDR")) D
 .I $G(%ARG("MSD")) Q
 .N MSD S MSD=$O(^|$$^W3MAIN|W3MSDR(%ARG("MSDR"),"")) I MSD S %ARG("MSD")=MSD
 ;
 I GL="LKH",$$ONLINE^W4DLVCSR S GL="LKHA"
 ;
 I GL'="MDP",GL'="LKH" S GLB=$$^W4GL(GL)
 ;
SUP I $G(SUPER) D
 .D CRSUG^W4HZTFR
 .K @$$^W4MAIN("TMPIT")
 .N N,N1,PARCAT S PARCAT=$$^W4MAIN("PARCAT")
 .;;F I=1:1:120 Q:$D(@PARCAT)=11&$G(@PARCAT)  H 1
 .S N="" F  S N=$O(@PARCAT@(N)) Q:N=""  D
 ..S N1="" F  S N1=$O(@PARCAT@(N,N1)) Q:N1=""  D
 ...S @$$^W4MAIN("TMPIT")@(N1)=$$SHEM^W4P(N1)
 .S GLB=$$^W4MAIN("TMPIT")
M ;
 I GL="LKH" D
 .N GL D GL^W3L S GLB=GL
 ;
 I GL="MDP" S GLB=$$^W4PRM_"(""MDP"")"
 ;
 S TMPST=$$^W4MAIN("TMPST")
 K @TMPST
 ;
 S ENG=0
 I $$ENG(FIND)!($$^%W1DIR="LTR") S ENG=1
 ;
 I FIND'="" D
 .S FIND=$$SPA^%L1FRM($$CLEAR^%L1FRM(FIND))
 .I ENG S FIND=$$FUNC^%UCASE(FIND) Q
 ;
 S ITEM=""
 I GL="LKH"!(GL="LKHA") S ITEM=999
 N LKHR S LKHR=$$GETP^%W1PRM("LKHR")
 ;
 N FIND1 S FIND1=$TR(FIND,"-","")
 ;
 N GLEZLI S GLEZLI=$$^W4GL("P1EZLI")
 I GL="LKH",$$^W4DLVCSR,FIND1?1N.N,$D(@GLEZLI@(FIND1))>9,'$G(%ARG("MAIN")) D  G VIEW
 .D ADDTBL(FIND1)
 .N N S N="" F  S N=$O(@GLEZLI@(FIND1,N)) Q:N=""  D
 ..D ADDTBL(N)
 ;
 I GL="LKH",$$^W4DLVCSR,FIND1?1N.N,'$D(@$$^W4GL("LKH")@(FIND1))!$$CLOSED^W4L(FIND1),$D(@$$^W4GL("KLLKTH")@(FIND1))>9 D  G VIEW
 .N N S N="" F  S N=$O(@$$^W4GL("KLLKTH")@(FIND1,N)) Q:N=""  D
 ..D ADDTBL(N)
 ;
 I FIND?1N.N,$D(@GLB@(FIND)) D ADDTBL(FIND) I $$SUPER^W3PRM G VIEW
 I FIND?1U.U."-".N,$D(@GLB@(FIND)) D ADDTBL(FIND)
 ;
 I FIND?.P,FIND'="`" D  G VIEW
 .F J=1:1:1999 S ITEM=$O(@GLB@(ITEM)) Q:ITEM=""  D ADDTBL(ITEM)
 ;
 F  S ITEM=$O(@GLB@(ITEM)) Q:ITEM=""  D
 .I FIND?1U.U."-",$E(ITEM,1,$L(FIND))=FIND D ADDTBL(ITEM) Q
 .N NAME S NAME=$$NAME(ITEM)
 .I ENG,$$^%W1DIR="LTR" S NAME=$$FUNC^%UCASE(NAME)
 .I ENG,(" "_NAME_" ")[(" "_FIND) D ADDTBL(ITEM) Q
 .;;I (" "_NAME_" ")[(FIND_" ") D ADDTBL(ITEM) Q
 .I $$SRCH^W1SRCH(NAME,FIND) D ADDTBL(ITEM) Q
 .N NAME1 S NAME1=NAME
 .I NAME["ee" S NAME1=$$RPL^%L1FRM(NAME1,"ee","e")
 .N FIND1 S FIND1=FIND
 .I FIND["ee" S FIND1=$$RPL^%L1FRM(FIND1,"ee","e")
 .I $$SRCH^W1SRCH(NAME1,FIND1) D ADDTBL(ITEM) Q
 ;
 I $D(@TMPST)<10,FIND["-" S FIND=$TR(FIND,"-","") G BG
 ;
 I $$USMLPAR(GL),$G(%ARG("SORT"))!$G(@$$^W4PRM@("SORTITRA")) D
 .N TMPST1 S TMPST1=$$^W4MAIN("TMPST1") K @TMPST1
 .N ITEM S ITEM="" F  S ITEM=$O(@TMPST@(ITEM)) Q:ITEM=""  D
 ..I $G(%ARG("SORT"))=2!$G(@$$^W4PRM@("SORTITRA")) D
 ...N IT S IT=1000000-$$^W4GETMLY(ITEM) 
 ...S IT=$J(IT,10,0)
 ...S ^AA("W4FIND",ITEM,"IT")=IT
 ...N ITM S ITM=ITEM I ITM'["_" S ITM=IT_"_"_ITEM
 ...I $D(@TMPST@(ITEM))#2 S @TMPST1@(ITM)=@TMPST@(ITEM)
 .
 .K @TMPST
 .M @TMPST=@TMPST1
 .K @TMPST1
 ;
VIEW ;
 W "<div "_$$^%W1ALIGN_" >",!
 D CLOSE
 W "<br>",!
 W "</div>",!
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 I $G(%ARG("HD"))'="" D
 .W "<span style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold"
 .W ";"_$$FONTFM^W3CSS
 .W """>"
 .W $$^%W1DICT(%ARG("HD"))
 .W "</span>",!
 .W "<br>",!
 ;
 W "<table id=""TblStr"" width=""100%"" dir="""_$$^%W1DIR_""" "
  I $$^W4TABLET,$G(%ARG("PADDING"))<5 S %ARG("PADDING")=5
  I $G(%ARG("PADDING")) W " cellpadding="""_$$^W4KF($G(%ARG("PADDING")))_""" "
  W " style="""
  I $G(%ARG("FSZ")) W "font-size:"_$$^W3FSZ(%ARG("FSZ"))
  I '$G(%ARG("FSZ")) W "font-size:"_$$^W3FSZ(12)
  W """"
 W ">",!
 ;
 N ITEM,ITEM1,ITM
 S ITM="" F  S ITM=$O(@TMPST@(ITM))  Q:ITM=""  D
 .S ITEM=ITM I ITM["_" S ITEM=$P(ITM,"_",$L(ITM,"_"))
 .Q:ITEM=""
 .S ITEM1=$$NAME(ITEM) Q:ITEM1=""
 .W "<tr "
 . W " onMouseOver=""this.style.backgroundColor='lightgrey'"" "
 . W " onMouseOut=""this.style.backgroundColor='white'"" "
 .W ">"
 .W "<td id=""tdid"_ITEM_""" "_$$^%W1ALIGN_" onClick=""ClickItem('"_ITEM_"','"_$$CLWEB^%L1FRM($$H2U^%L1FRM(ITEM1))_"')"""
 .W " dir="""_$$^%W1DIR_""""
 .N COLOR S COLOR="blue"
 .I $L($G(%ARG("COLOR"))) S COLOR=%ARG("COLOR")
 .I GL="LKH",$$MAINCUST^W4L(ITEM) S COLOR="brown"
 .I GL="LKH",$$CLOSED(ITEM) S COLOR="red"
 .W " style=""cursor:pointer;color:"_COLOR
 .I GL="LKH",$$ISCR^W4L(ITEM) W ";font-weight:bold"
 .I $G(%ARG("NOUNDRL"))="" W ";text-decoration:underline"
 .W """>"
 .W ITEM_" &nbsp; "_$$H2U^%L1FRM(ITEM1)
 .W "</td>"
 .
 .I GL="LKH" D
 ..W "<td "
 ..I $$CLOSED(ITEM) D
 ... W "style=""color:red"" >"_$$^%W1DICT("CUSTCLOSED")
 ..I $$MAZAV^W4L(ITEM)'<1 W ">&nbsp;"
 ..W "</td>",!
 ..I $G(%ARG("NOADDR")) Q
 ..W "<td>"
 .. W $$H2U^%L1FRM($$KTVM^W4L(ITEM))
 ..W "</td>"
 .
 .I GL="PAR" D
 ..N MH S MH=$$MH^W4P(ITEM) I $$INP S MH=$$MHAL^W4P(ITEM)
 ..W "<td "_$$^%W1ALIGN_" >"_$J(MH,2,2)_"</td>"
 .
 .I $$USMLPAR(GL) D
 ..N MH S MH=0
 ..D
 ...I $$ONEGLPAR^W3PRM S MHCSR=$$MH^W4P(ITEM)
 ...I $$GETP^%W1PRM("SPK") D  I MH Q
 ....S MH=$G(@$$^W4GL("MLSPKMH")@($$GETP^%W1PRM("SPK"),ITEM))
 ...S MH=$$MHAL^W4MLPRT(ITEM)
 ..
 ..W "<td width=""10%"">[ "_$$^W4GETMLY(ITEM)_" ]</td>"
 ..I '$$NOVWMHAL^W3PRM!(GL="PAR") D
 ...W "<td "_$$^%W1ALIGN_" "
 ...I $$ONEGLPAR^W3PRM W "style=""font-weight:bold"" "
 ...W ">"_$J(MH,2,2)_"</td>"
 ..
 ..I $$ONEGLPAR^W3PRM W "<td "_$$^%W1ALIGN_" >"_$J(MHCSR,2,2)_"</td>"
 ..
 .
 .I $E(GL,1,3)="LKH",$G(%ARG("ITRA")) D
 ..W "<td "_$$^%W1ALIGN_" >"_$J($$ITRA^W4L(ITEM),2,2)_"</td>"
 .
 .W "</tr>",!
 W "</table>",!
 W "</div>",!
 ;
 D CLOSE
 K @$$^W4MAIN("TMPIT")
 Q
 ;
 ;
ADDTBL(ITEM) ;
 I $G(LKHR),GL="LKH",$D(@$$^W4GL("P1EZLI")@(LKHR,ITEM)) Q
 I '$$USL(ITEM) Q
 S @TMPST@(ITEM)=""
 Q
 ;
ENG(TXT) ;
 N OK S OK=1
 N J F J=1:1:$L(TXT) I $A(TXT,J)<32!($A(TXT,J)>90) S OK=0 Q
 Q OK
 ;
NAME(ITEM) ;
 N ST,NAME
 I GL="PAR" D  Q NAME
 .S NAME=$$SHEM^W4P(ITEM)
 ;
 I GL="MDP" Q $P($G(@GLB@(ITEM,1)),"\",4)
 ;
 I GL="B1CLUB" Q $P($G(@GLB@(ITEM,1)),"\",3)
 ;
 I GL="PARSHA" D  Q ST
 .S ST=$$MHPNAME^W3MHPSHA(ITEM)
 .S ST=ST_" "_$$^%W1DICT("FROM")_" "_$$^%W1DICT("DAY"_$$MEYOM^W3MHPSHA(ITEM))
 .S ST=ST_" "_$$^%W1DICT("TO")_" "_$$^%W1DICT("DAY"_$$ADYOM^W3MHPSHA(ITEM))
 .S ST=ST_" "_$$^%W1DICT("FROM")_" "_$$MESHAA^W3MHPSHA(ITEM)
 .S ST=ST_" "_$$^%W1DICT("TO")_" "_$$ADSHAA^W3MHPSHA(ITEM)
 ;
 S NAME=$G(@GLB@(ITEM))
 S NAME=$TR(NAME,"-"," ") ; -- 07/02/17
 I GL'="NAME" Q NAME
 ;
 Q $G(@GLB@(ITEM,1))
 ;
USL(ITEM) ;
 I GL["NAME",$G(%ARG("PAIL")),'$$GET1^W4LEVPR(ITEM,"PAIL") Q 0
 I GL["LKH",$G(%ARG("MAIN"))=1,$G(@$$^W4GL("P1EZL")@(ITEM)) Q 0
 I GL["LKH",$G(%ARG("MAIN"))=2,'$D(@$$^W4GL("P1EZLI")@(ITEM)) Q 0
 I $G(%ARG("GL"))="PAR",$L(ITEM),'$$^W4PRTVW(ITEM),'$G(%ARG("VWALL")) Q 0
 N OK S OK=1
 I $$USMLPAR(GL),$G(@$$^W4GL("W3PRM")@("NOVWOLD")) D  Q OK
 .N LAST S LAST=$O(@$$^W4MAIN("TMPPAR")@(ITEM,99999),-1)
 .I $H-LAST>365 S OK=0 S @$$^W4MAIN("TMPOLD")@(ITEM)=LAST
 Q 1
 ;
INP(STAM) ;
 I $G(%ARG("INP")) Q 1
 I $$INP^W4DOC Q 1
 I $G(%ARG("GL"))="MLPAR" Q 1
 Q 0
 ;
CLOSE ;
 D ROUNDBUT^%W1JS("close",$$^%W1DICT("CLOSE"),"Close()","color:red","wh,22")
 Q
 ;
SORTBYMLY ;
 D ROUNDBUT^%W1JS("sortbymly",$$^%W1DICT("SORTBYMLY"),"SortByMly()","color:blue","wh,22")
 Q
 ;
CLOSED(LK) ;
 Q $$CLOSED^W4L(LK)
 ;
LK(FIND,GL) ;
 I GL="LKH",$$^W4ISCDLK(FIND) Q 1
 Q 0
 ;
USMLPAR(GL) ;
 I GL="MLPAR" Q 1
 I $$NEWMLY^W3PRM,GL="PAR",$$ONEGLPAR^W3PRM Q 1
 Q 0 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
