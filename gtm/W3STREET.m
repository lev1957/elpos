W3STREET ; [ 16.08.21 11:15 ] [ 27.06.21 11:27 ] [ 13.09.17 19:36 ] 
 N (JB,CITY,FIND,%ARG,%W1LNG)
 I $G(CITY)=""!($G(FIND)="") Q
 I $G(COUNTRY)="" S COUNTRY=$$COUNTRY^W3PRM I COUNTRY="" S COUNTRY="IS"
 S FIND=$$CNWEB^%L1FRM(FIND)
 ;;S %W1LNG=$$GET^%W1PRM("LNG")
 S MUSTAZR=0
 I $G(CITY)?1N.N S CITY=$$INV^%L1FRM($G(@$$^W4GL("P1IR")@(CITY)))
 I $G(CITY)="" Q
 D GL
 I $G(@$$^W4GL("W3AZR")@(COUNTRY,CITY)) D
 .S MUSTAZR=1
 .S GL=$$^W4GL("W3AZS")_"(COUNTRY)"
 ;
 K ^[$$^W3MAIN]TMPST(JB)
 ;
 S CITY=$$SPA^%L1FRM($$CLEAR^%L1FRM(CITY))
 S FIND=$$SPA^%L1FRM($$CLEAR^%L1FRM(FIND))
 ;
 S ENG=0
 I $$ENG^W4FIND(FIND)!($$^%W1DIR="LTR") S FIND=$$FUNC^%UCASE(FIND),ENG=1
 ;
 D PUT^%W3DEB("W3STREET","CITY=CITY & FIND=FIND & %ARG=[%ARG")
 ;
 N CT,OK,CTE,CITYE
 S OK=0,CT="" F  S CT=$O(@GL@(CT)) Q:CT=""  D  Q:OK
 .S CTE=CT I ENG S CTE=$$FUNC^%UCASE(CT)
 .S CITYE=CITY I ENG S CITYE=$$FUNC^%UCASE(CITY)
 .I $TR(CITYE,"-"," ")=$TR(CTE,"-"," ") S OK=1 Q
 ;
 I 'OK Q
 ;
 N CITY S CITY=CT
 I $G(CITY)=""!($G(FIND)="") Q
 D PUT^%W3DEB("W3STREET","CT=CT")
 ;
 I $D(@GL@(CITY))<10 Q
 ;
 I MUSTAZR D  G VIEW ; -- HIPUS LEFI AZORIM
 .S ST=FIND_$J("",25-$L(FIND))
 .I ENG S ST=""
 .F  S ST=$O(@GL@(CITY,ST)) Q:ST=""  S STE=ST S:ENG STE=$$FUNC^%UCASE(ST) Q:(STE'[FIND)&'ENG  D
 ..I STE'[FIND Q
 ..D ADDTBL(A)
 ;
 D FIND(CITY,FIND)
 ;
VIEW ;
 W "<table id=""TblStr"" "
  I $$^W4SMALL W " border=""0"" cellspacing=""0"" cellpadding=""5"" "
  I $$DLV^W4DLVCSR W " cellpadding="""_$$^W4KF(5)_""" "
 W "width=""100%"" >",!
 ;
 F I=1:1 Q:'$D(^[$$^W3MAIN]TMPST(JB,I))  D
 .W "  <tr>"
 .W "   <td id=""tdid"_I_""" align="""_$S($$^%W1DIR="RTL":"right",1:"left")_""" >"
 .W "     <a href=""#"" onMouseDown=""ClickStreet("_I_")"" >"
 .          W $$H2U^%L1FRM($G(^[$$^W3MAIN]TMPST(JB,I)))
 .W "     </a>",!
 .I $$^W4SMALL W "<br/><hr>",!
 .W "   </td>"
 .W "  </tr>",!
 W "</table>",!
 Q
 ;
ADDTBL(ST) ;
 N IND,STREET
 I ST[":" S ST=$P(ST,":")
 S ST=$$SPA^%L1FRM(ST)
 I MUSTAZR S STREET=$$INVH^%L1FRM(ST)
 I 'MUSTAZR S STREET=ST
 S IND=$O(^[$$^W3MAIN]TMPST(JB,99999),-1)+1
 S ^[$$^W3MAIN]TMPST(JB,IND)=STREET
 Q
 ;
 ;
FIND(CITY,FIND) ;
 N ST,STE,IND,A,J,ER
 D GL
 S ST="",IND=0
 F  S ST=$O(@GL@(CITY,ST)) Q:ST=""  S STE=ST S:ENG STE=$$FUNC^%UCASE(ST) D
 .S A=$G(^(ST))
 .S ER=0
 .F J=1:1:$L(FIND," ") S FND=$P(FIND," ",J) D  Q:ER
 ..I (" "_STE)'[(" "_FND) S ER=1 Q
 .Q:ER
 .S IND=IND+1
 .S ^[$$^W3MAIN]TMPST(JB,IND)=A
 Q
 ;
GL ;
 S COUNTRY=$$COUNTRY^W3AZRIDK
 S GL="^[$$^W3MAIN]P1STREET(COUNTRY)"
 Q
 
 
 
 
 
 
 
