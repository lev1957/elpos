W4LHBVW ; [ 03.10.16 19:43 ] [ 01.10.16 15:22 ] [ 10.04.16 07:48 ] 
 N (JB,%ARG,%REM)
 N NOM S NOM=$G(%ARG("NOM"))
 I 'NOM S ER="INVALIDINVOICENUMBER" G MSGER
 S KLIN=$$^W4GL("KLIN")
 S NOM1=NOM
 I NOM>0,'$D(@KLIN@("H",NOM)) S ER="INVOICENOTEXIST" G MSGER
 I NOM<0,'$D(@KLIN@("TZ",-NOM)) S ER="INVOICENOTEXIST" G MSGER
 I NOM>0 S LK0=$G(^(NOM))
 I NOM<0 S LK0=$G(^(-NOM)),NOM1=-NOM
 ;
 I LK0'["+" Q
 S LKH=$P(LK0,"+")
 I $G(%ARG("PRINT")) D PUT^%W1PRM("PRINT",%ARG("PRINT"))
 ;
 I LKH="" S ER="INVOICENOTEXIST" G MSGER
 ;
 D GLHB
 I NOM<0 D
 .S GLHB=$$^W4GL("KLF")_"("""_LKH_""",""TZ"")"
 ;
 S A=$G(@GLHB@(NOM1))
 ;
 I A="" S ER="INVOICENOTEXIST" G MSGER
 ;
 I $$PRINT=2 D  G:ER'="OK" MSGER Q
 .I $$MAKOR(NOM) S @GLHB@(NOM1,"MKR")=$H
 .S ER=$$^W4PCLHB(NOM_";"_$$ORDLIST(LKH,NOM)_";"_$$ORDCONT(LKH,NOM))
 ;
 S DAT=$ZD($P(A,"\",8),"DD.MM.YY")
 ;
 D ^W4KOTHSB(NOM1,LKH,DAT,$S(NOM<0:"TZ",1:"HB"))
 ;
 D GETHSB(NOM1,LKH,DAT)
 ;
 D DAF1
 ;
 D DEFTEMPL K @TEMPL
 I $D(@GLHB@(NOM,"HZ")) M @TEMPL=@GLHB@(NOM,"HZ")
 E  D
 .N N,I,A S I=0
 .S N="" F  S N=$O(^KLIN("H",NOM,LKH,N)) Q:N=""  S A=$G(^(N)) D
 ..S I=I+1
 ..S @TEMPL@(I)=N_"\"_LKH_"\"_$$LKH^W4L(LKH)_"\"_$ZD($P(A,"\",2),"DD.MM.YY")_"\"_$P(A,"\",4)_"\"_$J($P(A,"\"),2,2)
 ;
 I $$ORDLIST(LKH,NOM) D DAF2
 ;
 ;
 W "<br/>"
 D DIVBUT
 W "<br><br><br><br>",!
 I $$PRINT D DIVSIGN
 ;
 ;;W "ORDCONT="_$$ORDCONT(LKH,NOM),! H 1
 ;
 I $$ORDCONT(LKH,NOM) D
 .N NP,ORD S NP=""
 .F  S NP=$O(@GLHB@(NOM,"HZ",NP)) Q:NP=""  D
 ..S ORD=$P($G(^(NP)),"\") Q:'ORD
 ..D PGBREAK
 ..D ^W4PCHBP(ORD,0)
 ;
 Q
 ;
MSGER ;
 W "<script>",!
 W "MsgA('"_ER_"');",!
 W " Back()",!
 W "</script>",!
 Q
 ;
KOTHSB(NOM,LKH,DAT) ;
 D KOTHSB^W4LHBNEW(NOM,LKH,DAT)
 Q
 ;
TD W "<td width=""30%"">"
 Q
 ;
DAF1 ;
 D DAF1^W4LHBNEW
 Q
 ;
DAF2 ;
 D DAF2^W4LHBNEW
 Q
 ;
DIVBUT ;
 W "<div id=""divbut"">"
 I $$MAILMKR D  Q
 . W "<input type=""button"" id=""printmail"" value="""_$$^%W1DICT("PRINT")_"""  onClick=""Print()"" style=""color:green"" >"
 . W "</div>",!
 ;
 I $$PRINT W "</div>" Q
 W "<br>",!
 ;
 D LISTCONT^W4LHBNEW
 W "<br>",!
 W "<table dir="""_$$^%W1DIR_""" width=""60%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   W "<td>"
     D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("PRINT"),"PrintAndBack('1')","color:green",",,,100")
   W "</td>"
   W "<td>&nbsp;</td>"
   ;W "<td>"
   ;  D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("PRINTWITHOUTDETAILS"),"PrintAndBack('0')","color:green",",,,180")
   ;W "</td>"
   ;W "<td>&nbsp;</td>"
   ;
   I $$CSR^W4LCBCR D
   .W "<td>"
   .  D ROUNDBUT^%W1JS("CSRPrint",$$^%W1DICT("CSRPRINT"),"PrintAndBack('3')","color:green",",,,180")
   .W "</td>"
   .I '$$^W4NOBACK D
   ..W "<td>&nbsp;</td>",!
   ;
   I '$$^W4NOBACK D
   .W "<td>"
   .  D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
   .W "</td>"
   ;
   W "<td>&nbsp;</td>"
   W "<td id=""mail"" >"
   W "</td>"
   ;
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
DIVSIGN ;
 W "<div id=""divsign"" >"
 W "<table dir="""_$$^%W1DIR_""">"
  W "<tr>"
   W "<td width=""16%"">&nbsp; </td>",!
   W "<td>"_$$^%W1DICT("SIGNATURE")_"&nbsp;&nbsp;________________</td>",!
   W "<td width=""54%"">&nbsp; </td>",!
  W "</tr>",!
 W "</table>"
 W "</div>",!
 Q
 ;
DEFTEMPL ;
 D DEFTEMPL^W4LHBNEW
 Q
 ;
GLHB D GLHB^W4LHBNEW
 Q
 ;
SUMHZ(NOM,LKH) ;
 N HZ,SUM
 S HZ="",SUM=0
 F  S HZ=$O(@KLIN@("H",NOM,LKH,HZ)) Q:HZ=""  S SUM=SUM+$G(^(HZ))
 Q SUM
 ;
 ;
GETHSB(NOM,LKH,DAT) ;
 N I,J,A,KLIN
 K CMNT,BFTAX,AFTAX
 S KLIN=$$^W4GL("KLIN")
 ;
 D ^W4HSBGET(NOM,"H")
 N J F J="IGUL","AHMAM","MAM","LMAM" D
 .S @J=$G(W4HSB(J))
 ;
 S SHUM=$G(W4HSB("TOT"))
 ;
 D GLHB
 S A=$G(@GLHB@(NOM))
 ;
 I '$D(@GLHB@(NOM,"HB")) D  Q
 .S SHUM=0,LMAM=0
 .S CMNT(0)=$P(A,"\",10)
 .S AFTAX(0)=$$SUMHZ(NOM,LKH)
 .S BFTAX(0)=$J(AFTAX(0)*100/(100+$$MAMD^W4L($$^%L1DC(DAT,3))),2,2)
 .;
 .S J=0 F I=11:1:13 S J=J+1,CMNT(J)=$P(A,"\",I)
 .S J=0 F I=14:2:18 S J=J+1,BFTAX(J)=$P(A,"\",I)
 .S J=0 F I=15:2:19 S J=J+1,AFTAX(J)=$P(A,"\",I)
 ;
 N K,B S K=0
 F I=1:1 Q:'$D(@GLHB@(NOM,"HB",I))  D
 .S B=$G(^(I))
 .I '$P(B,"\"),'$P(B,"\",3),$P(B,"\",2)="" Q
 .S CMNT(K)=$P(B,"\",2)
 .S BFTAX(K)=$P(B,"\")
 .S AFTAX(K)=$P(B,"\",3)
 .S K=K+1
 ;
 Q
 ;
PRINT(STAM)
 Q $G(%ARG("PRINT"))
 ;
PGBREAK ;
 W "<p style=""page-break-before:always"">",!
 Q
 ;
ORDLIST(LKH,NOM) ;
 I '$$PRINT Q 1
 N MKR S MKR=$$MAKOR(NOM)
 N ORDLIST S ORDLIST=$G(%ARG("ORDLIST"))
 I ORDLIST="" S ORDLIST=$$ORDLIST^W4L(LKH)
 I ORDLIST=1,'MKR Q 0
 Q ORDLIST
 ;
ORDCONT(LKH,NOM) ;
 I '$$PRINT Q ""
 N MKR S MKR=$$MAKOR(NOM)
 N ORDCONT S ORDCONT=$G(%ARG("ORDCONT"))
 I ORDCONT="" S ORDCONT=$$ORDCONT^W4L(LKH)
 I ORDCONT=1,'MKR Q 0
 Q ORDCONT
 ;
MAKOR(NOM) ;
 I '$G(NOM) Q 1
 I NOM>0 Q $$MAKOR^W4KOTHSB(+NOM,"HB")
 Q $$MAKOR^W4KOTHSB(-NOM,"TZ")
 ;
MAILMKR(STAM) ;
 Q $G(%ARG("MKRYD"))
 
 
 
 
 
 
 
 
