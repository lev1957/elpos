W4SPFIND(FIND,GLOB) ; [ 04.11.19 16:57 ] [ 08.11.09 08:20 ] [ 30.05.09 21:27 ] 
 N (JB,FIND,GLOB,%ARG)
 S FIND=$G(FIND)
 D PUT^%W3DEB("W4SPFIND","FIND=FIND")
 ;;I FIND="" Q
 S GLOB=$G(GLOB)
 S:$E(GLOB)="^" GLOB=$E(GLOB,2,20)
 S:GLOB="" GLOB="PAR"
 S GL=$$^W4GL(GLOB)
 ;
 K ^[$$^W3MAIN]TMPST(JB)
 I FIND'="" D
 .S FIND=$$SPA^%L1FRM($$CLEAR^%L1FRM(FIND))
 .S FIND=$$CNWEB^%L1FRM(FIND)
 .S FIND=$$INVH^%L1FRM(FIND)
 ;
 S ITEM=""
 I FIND="" D  G VIEW
 .F  S ITEM=$O(@GL@(ITEM)) Q:ITEM=""  D ADDTBL(ITEM)
 ;
 F  S ITEM=$O(@GL@(ITEM)) Q:ITEM=""  I (" "_$$SHEM(ITEM)_" ")[(FIND_" ")  D ADDTBL(ITEM)
 ;
VIEW ;
 W "<table dir="""_$$^%W1DIR_""" id=""TblSp"" width=""100%"" >",!
 S ITEM="" F  S ITEM=$O(^[$$^W3MAIN]TMPST(JB,ITEM))  Q:ITEM=""  D
 .W "  <tr>"
 . W "<td id=""tdid"_ITEM_""" align="""_$S($$^%W1DIR="RTL":"right",1:"left")_""" >"
 . W "<a href=""#"" onClick=""ClickItem('"_ITEM_"','"_$$H2U^%L1FRM($$SHEM(ITEM))_"')"" "
 .  I GLOB="NAME",'$$GET1^W4LEVPR(ITEM,"PAIL") W "style=""color:lightgrey"" "
 . W ">"
 .  W ITEM_" &nbsp; "_$$H2U^%L1FRM($$SHEM(ITEM))
 . W "</a>"
 . W "</td>",!
 . I GLOB="NAME" W "<td>"_$$H2U^%L1FRM($$KVZ1^W4LEVPR(ITEM))_"</td>"
 . W "</tr>",!
 W "</table>",!
 Q
ADDTBL(ITEM) ;
 S ^[$$^W3MAIN]TMPST(JB,ITEM)=""
 Q
SHEM(ITEM) ;
 N A S A=$G(@GL@(ITEM))
 I $G(GLOB)="NAME" S A=$G(@GL@(ITEM,1))
 S A=$P(A,"**")
 S A=$P(A,"\")
 Q A
 
 
 
 
 
 
