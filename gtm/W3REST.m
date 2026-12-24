W3REST ; [ 06.08.25 12:47 ] [ 31.08.17 07:21 ] [ 05.11.15 11:33 ] 
 N (JB,MSDR,FIND,%ARG)
 ;;I $G(MSDR)="" Q
 S %W1LNG=$$GET^%W1PRM("LNG")
 S GL="^[$$^W3MAIN]W3MSD"
 K ^[$$^W3MAIN]TMPST(JB)
 ;
 S FIND=$$INVH^%L1FRM($$SPA^%L1FRM($$CLEAR^%L1FRM(FIND)))
 D PUT^%W3DEB("W3REST","MSDR=MSDR & FIND=FIND & %ARG=[%ARG")
 ;
 N RS,OK S OK=0,RS="" F  S RS=$O(@GL@(RS)) Q:RS=""  D
 .S ST=$G(^(RS)) Q:ST=""
 .I $L($G(MSDR)),'$G(^[$$^W3MAIN]W3MSDR(MSDR,RS)) Q
 .I $L(FIND),ST'[FIND Q
 .D ADDTBL(RS,ST)
 ;
VIEW ;
 W "<table id=""TblStr"" width=""100%"" >",!
 N RS S RS="" F  S RS=$O(^[$$^W3MAIN]TMPST(JB,RS)) Q:RS=""  D
 .N A S A=$G(^(RS))
 .W "  <tr><td id=""tdid"_RS_""" "_$$^%W1ALIGN_""" dir="""_$$^%W1DIR_""">"
 . W "<a href=""#"" onClick=""ClickRest("_RS_")"" >"
 .  N CD S CD=$P(A," ")
 .  W CD_" "_$$NBSP^%L1FRM(2)
 .  W $$H2U^%L1FRM($P(A," ",2,200))
 . W "</a>"
 . N CDUSA S CDUSA=$$CODUSA^W3R(RS)
 . I CDUSA W " <span style=""color:grey;font-size:"_$$^W3FSZ(9)_"""> [ "_CDUSA_" ] <span>"
 .W "</td></tr>",!
 W "</table>",!
 Q
 ;
ADDTBL(RS,ST) ;
 S ^[$$^W3MAIN]TMPST(JB,RS)=$J(RS,5)_" "_@GL@(RS)
 Q
 
 
 
 
 
 
 
 
 
