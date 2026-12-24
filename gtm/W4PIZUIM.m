W4PIZUIM(HZM) ; [ 06.01.18 12:00 ] [ 24.10.17 22:18 ] [ 29.06.17 13:51 ] 
 N (JB,%ARG,HZM)
 Q:HZM<1
 W "<div dir="""_$$^%W1DIR_""" align=""center"" style="""_$$FONTFM^W3CSS_""">",!
  W "<br>"
  W "<p style=""font-size:"_$$^W3FSZ(14)_""" >" 
   W $$^%W1DICT("MAKORPIZUIM")_" : "_$$^%W1DICT("ORDER")_" "_$$VW(HZM)
   W "&nbsp;&nbsp;"
   W $$^%W1DICT("FROM")_" "_$$DATK^W4HZMST(HZM)
  W "</p>",!
  ;
  W "<p style=""font-size:"_$$^W3FSZ(12)_""" >" 
   N NMB S NMB=$$NMB^W4HZMST(HZM)
   W $$^%W1DICT("CUSTOMER")_" "_$$VW(NMB)
   W $$SPACE
   W $$VW($$LKH^W4L(NMB),"H")
   W "<br><br>",!
   W $$^%W1DICT("MAZMIN")_" "_$$VW($$MAZMIN^W4HZMST(HZM),"H")
   W $$SPACE
   W $$^%W1DICT("PELE")_" "_$$VW($$PELE^W4HZMST(HZM))
  W "</p>",!
  ;
  W "<table cellpadding=""10"" >",!
   W "<tr>"
    W "<td>"_$$^%W1DICT("COMPENSREASON")_"</td>"
    W "<td>"
     W "<input type=""text"" id=""siba"" size=""55"" "
     W " value="""_$$H2U^%L1FRM($$COMPENSREASON^W4HZMST(HZM))_""" "
     I $$NOMOD(HZM) D CLOSE
     W ">"
    W "</td>",!
   W "</tr>",!
   ;
   W "<tr>"
    W "<td>"_$$^%W1DICT("COMPENSCONTENT")_"</td>"
    W "<td>"
     W "<textarea id=""pizuim"" cols=""50"" rows=""5"" "
      I $$NOMOD(HZM) D CLOSE
     W ">"
     W $$H2U^%L1FRM($TR($$PIZUIM^W4HZMST(HZM),"_",$C(10)))
     W "</textarea>",!
    W "</td>",!
   W "</tr>",!
   ;
   W "<tr>"
   D
    .I $$NOMOD D  Q
    ..W "<td>"_$$^%W1DICT("ACTIVEUPTO")_"</td>"
    ..W "<td>"_$$VW($$COMPENSUPTO^W4HZMST(HZM))_"</td>"
    .
    .S SM=$H-$$^%L1DC($$DATK^W4HZMST(HZM),3) 
    .S %W1DAT("CLND")="2;180;"_SM
    .S AD=$$COMPENSUPTO^W4HZMST(HZM)
    .I 'AD S AD=$ZD($H+30,"DD.MM.YY")
    .D ^%W1DAT("dat",AD,$$^%W1DICT("ACTIVEUPTO"))
    ;
   W "</tr>",!
   ;
  W "</table>",!
  ;
  W "<br><br>",!
  ; 
  I $$MIMUSH D  G END
  .I '$$GETP^%W1PRM("MIMUSHPZM") D
  ..N SOURCEORD S SOURCEORD=HZM
  ..D ^W4BTN("MIMUSHPIZUIM","MimushPizuim('"_SOURCEORD_"')","green")
  ..W $$SPACE 
  .
  .I $$WASMIMUSH D
  ..N ORD S ORD=$$GETP^%W1PRM("HZM") I $$^W4CLOSE(ORD) Q
  ..N SOURCEORD S SOURCEORD=HZM
  ..D ^W4BTN("DELMIMUSHPIZUIM","DelMimushPizuim('"_SOURCEORD_"')","brown")
  ..W $$SPACE 
  .D ^W4BCK
  ;
  I '$$CLOSECOMP(HZM) D ^W4SBMBCK("Submit('"_HZM_"')")
END  Q
  ;
  ;
CLOSECOMP(HZM) ;
 Q $$COMPENSORD^W4HZMST(HZM)
 ;
MIMUSH(STAM) ;
 Q +$G(%ARG("MIMUSH"))
 ;
CLOSE ;
 W " disabled=""disabled"" "
 Q
 ;
VW(TX,PR) ;
 N ST
 S ST="<span style=""font-weight:bold"">"
 D
 .I $G(PR)="H" S TX=$$H2U^%L1FRM(TX) Q
 .I $G(PR)="N" S TX=$J(TX,2,2) Q
 S ST=ST_TX_"</span>"
 Q ST 
 ;
SPACE(ZN)
 I '$G(ZN) S ZN=5
 Q $$NBSP^%L1FRM(ZN)
 ;
SAVE(PRM) ; 
 N (JB,%ARG,PRM) 
 S ORD=$P(PRM,"~") I ORD<1 Q 0
 S PIZUIM=$$INVH^%L1FRM($$CNWEB^%L1FRM($P(PRM,"~",2)))
 S SIBA=$$INVH^%L1FRM($$CNWEB^%L1FRM($P(PRM,"~",3)))
 S DAT=$P(PRM,"~",4) 
 S @$$^W4ORD@(ORD,"PIZUIM")=PIZUIM
 S @$$^W4ORD@(ORD,"PIZUIM","SIBA")=SIBA
 S @$$^W4ORD@(ORD,"PIZUIM","AD")=DAT
 S IND=$$INDPZM(ORD)
 S @$$^W4GL("W4PIZUIM")@(IND,ORD)=$H_"\"_DAT
 Q 1
 ;
INDPZM(ORD) ; 
 N NMB,PELE,MAZMIN
 S NMB=$$NMB^W4HZMST(ORD)
 S PELE=$$PELE^W4HZMST(ORD)
 I PELE?.P S PELE=NMB
 S MAZMIN=$$SPA^%L1FRM($$MAZMIN^W4HZMST(ORD))
 S NMB=$TR(NMB,"- ","")
 S PELE=$TR(PELE,"- ","")
 Q $$ENG^%L1FRM(NMB,10)_$$ENG^%L1FRM(PELE,10)_MAZMIN
 ;
 ;
SETMIMUSH(ORD) ;-- ORD - SOURCE ORDER
 N TMPORD S TMPORD=$$^W4TMPORD
 N LAST S LAST=$O(@TMPORD@(99999),-1)
 N CD S CD=$$PIZUIM^W4PRM I CD="" Q "NOCOMPENSCODE"
 N PIZUIM S PIZUIM=$$PIZUIM^W4HZMST(ORD) 
 I PIZUIM="" Q "NOCONTCOMPENS"
 N NEW S NEW=LAST+1
 S @TMPORD@(NEW)="0~"_CD_"~"_$$TV^%W1DICT($$^%W1LNG,"ADDCOMPENSATION",ORD)_"~0~1~"
 S @TMPORD@(NEW+1)="1~"_CD_"-C~"_$TR(PIZUIM,"_",$C(10))
 S @TMPORD@("MIMUSHPZM")=ORD
 D PUT^%W1PRM("MIMUSHPZM",ORD)
 Q 1 
 ;
 ;
DELMIMUSH(ORD) ; -- ORD - SOURCE ORDER , HZM - CURRENT
 N TMPORD S TMPORD=$$^W4TMPORD
 N LAST S LAST=$O(@TMPORD@(99999),-1)
 N CD S CD=$$PIZUIM^W4PRM I CD="" Q "NOCOMPENSCODE"
 ;
 N I F I=1:1 Q:'$D(@TMPORD@(I))  D
 .I $$LVST^W3HZMST(JB,I)=0,$$CDST^W3HZMST(JB,I)=CD D
 ..D DEL^%L1GSEQ(TMPORD,I)
 ..I $$LVST^W3HZMST(JB,I) D DEL^%L1GSEQ(TMPORD,I)
 ;
 K @TMPORD@("MIMUSHPZM")
 D KILL^%W1PRM("MIMUSHPZM")
 ;
 N HZM S HZM=$$GETP^%W1PRM("HZM") ; --- HZM - CURRENT ORDER
 I HZM'<1,'$$^W4CLOSE(HZM) D
 .N IND S IND=$$INDPZM^W4PIZUIM(ORD) Q:IND=""
 .S $P(@$$^W4GL("W4PIZUIM")@(IND,ORD),"\",3)=""
 .K @$$^W4ORD@(HZM,"MIMUSHPZM")
 .K @$$^W4ORD@(ORD,"PIZUIM","ORD")
 Q 1 
 ;
 ;
NOMOD(STAM) ; 
 I $$MIMUSH Q 1
 I $$CLOSECOMP(HZM) Q 1
 Q 0
 ;
WASMIMUSH(STAM) ; 
 I $$GETP^%W1PRM("MIMUSHPZM") Q 1
 I $D(@$$^W4TMPORD@("MIMUSHPZM")) Q 1
 Q 0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
