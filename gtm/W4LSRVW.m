W4LSRVW ; [ 31.01.14 14:41 ] [ 18.02.10 12:11 ] [ 06.02.10 19:59 ]
 N (JB,%ARG,%REM)
 D GLS
 I '$G(%ARG("NOM")) Q
 ;
 S NOM=%ARG("NOM")
 S DAT=$$DAT(NOM)
 S LKH=$$LKH(NOM)
 ;
 D KOTHSB(NOM,LKH,DAT,$$TEL2(NOM))
 ;
 D DAF
 ;
 I '$G(%ARG("PRINT")) W "<br />" D DIVBUT
 Q
 ;
KOTHSB(NOM,LKH,DAT,PELE) ;
 D ^W4KOTHSB(NOM,LKH,DAT,"SRVC",PELE)
 Q
 ;
TD W "<td width=""30%"">"
 Q
TDLTR W "<td dir=""LTR"" "_$$^%W1ALIGN
 Q
 ;
 ;
DAF ;
 ;-- INPUT CMNT(), BFTAX(), AFTAX() , LMAM (IF NOT NEW)
 N (JB,%ARG,LKH,DAT,NOM)
 ;
 W "<table id=""TblSrvCrd"" dir="""_$$^%W1DIR_""" width=""70%"" border=""1"" cellspacing=""0"">",!
  ;
 ;W "<tr><td width=""20%"">"_$$^%W1DICT("PELE")_"</td><td>"_$$TEL2(NOM)_"</td></tr>",!
 W "<tr><td width=""20%"">"_$$^%W1DICT("DEVICE")_"</td><td>"_$$H2U^%L1FRM($$DEV(NOM))_"</td></tr>",!
 W "<tr><td>"_$$^%W1DICT("MODEL")_"</td><td>"_$$MODEL(NOM)_"</td></tr>",!
 W "<tr><td>"_$$^%W1DICT("SERIAL")_"</td><td>"_$$SERIAL(NOM)_"</td></tr>",!
 W "<tr><td>"_$$^%W1DICT("ADDEVICE")_"</td><td>"_$$RKVH(NOM,1)_"</td></tr>",!
 W "<tr><td>"_$$^%W1DICT("ADDEVICE")_"</td><td>"_$$RKVH(NOM,2)_"</td></tr>",!
 W "<tr><td>"_$$^%W1DICT("ADDEVICE")_"</td><td>"_$$RKVH(NOM,3)_"</td></tr>",!
 W "<tr><td>"_$$^%W1DICT("WARRDOCNMB")_"</td><td>"_$$WARRDOC(NOM)_"</td></tr>",!
 W "<tr><td>"_$$^%W1DICT("WARRANTY")_"<input type=""radio"" name=""warrflag"" value=""1"" disabled=""disabled"" "_$S($$WARRFLAG(NOM):"checked=""checked""",1:"")_" >",!
 W "    <td>"_$$^%W1DICT("SERVICE")_"<input type=""radio"" name=""warrflag"" value=""0"" disabled=""disabled"" "_$S('$$WARRFLAG(NOM):"checked=""checked""",1:"")_" >",!
 W "<tr><td>"_$$^%W1DICT("MALFUNCTIONDESCR")_"</td><td>"_$$H2U^%L1FRM($$DESCR(NOM))_"</td></tr>",!
 W "</tr>",!
 W "</table>",!
 W "<br /><br />",!
 W "<table dir="""_$$^%W1DIR_""" style=""font-size:"_$$^W3FSZ(10)_""" width=""70%"" border=""0"" cellspacing=""0"">",!
 W " <tr>",!
 W "  <td "_$$^%W1ALIGN_" >"
 W "   "_$$^%W1DICT("SRVCOMMENT1",$G(@$$^W4PRM@("NOACCSUM")))
 W "  </td>"
 W " </tr>",!
 W " <tr>",!
 W "  <td "_$$^%W1ALIGN_" >"
 W "   "_$$^%W1DICT("SRVCOMMENT2",$G(@$$^W4PRM@("WARRPRD")))
 W "  </td>"
 W " </tr>",!
 W " <tr>",!
 W "  <td "_$$^%W1ALIGN_" >"
 W "   "_$$^%W1DICT("SRVCOMMENT3")
 W "  </td>"
 W " </tr>",!
 W "</table>",!
 W "<br /><br /><br /><br />",!
 W "<table dir="""_$$^%W1DIR_""" width=""70%"" border=""0"" cellspacing=""0"">",!
 W " <tr>",!
 W "  <td>"_$$^%W1DICT("CLIENTSIGN")_" _________________</td>",!
 W "  <td>&nbsp;</td>",!
 W "  <td>"_$$^%W1DICT("SERVICESIGN")_" _________________</td>",!
 W " <tr>",!
 W "</table>",!
 Q
 ;
DIVBUT ;
 W "<div id=""divbut"">",!
 W "<table dir="""_$$^%W1DIR_""" width=""30%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   W "<td>"
     D ROUNDBUT^%W1JS("Print",$$^%W1DICT("PRINT"),"Print('"_NOM_"')","color:black",",,,100")
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td>"
     D ROUNDBUT^%W1JS("Edit",$$^%W1DICT("EDIT"),"Edit('"_NOM_"')","color:darkblue",",,,100")
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td>"
     D ROUNDBUT^%W1JS("Delete",$$^%W1DICT("DELETE"),"Delete('"_NOM_"')","color:darkred",",,,180")
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td>"
     D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
   W "</td>"
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
GLS S GLS=$$^W4GL("SRVC")
 Q
 ;
DAT(NOM) ;
 N GLS D GLS
 Q $P($G(@GLS@(NOM)),"\",1)
 ;
LKH(NOM) ;
 I '$G(NOM) Q ""
 N GLS D GLS
 Q $P($G(@GLS@(NOM)),"\",2)
 ;
LKH1(NOM) ;
 I '$G(NOM) Q ""
 N GLS D GLS
 Q $P($G(@GLS@(NOM)),"\",3)
 ;
KTV(NOM) ;
 I '$G(NOM) Q ""
 N GLS D GLS
 Q $P($G(@GLS@(NOM)),"\",4)
 ;
TEL2(NOM) ;
 I '$G(NOM) Q ""
 N GLS D GLS
 Q $P($G(@GLS@(NOM)),"\",5)
 ;
DEV(NOM) ;
 I '$G(NOM) Q ""
 N GLS D GLS
 Q $P($G(@GLS@(NOM)),"\",6)
 ;
MODEL(NOM) ;
 I '$G(NOM) Q ""
 N GLS D GLS
 Q $P($G(@GLS@(NOM)),"\",7)
 ;
SERIAL(NOM) ;
 I '$G(NOM) Q ""
 N GLS D GLS
 Q $P($G(@GLS@(NOM)),"\",8)
 ;
DOP1(NOM)
 I '$G(NOM) Q ""
 N GLS D GLS
 Q $P($G(@GLS@(NOM)),"\",9)
 ;
DOP2(NOM)
 I '$G(NOM) Q ""
 N GLS D GLS
 Q $P($G(@GLS@(NOM)),"\",10)
 ;
DOP3(NOM)
 I '$G(NOM) Q ""
 N GLS D GLS
 Q $P($G(@GLS@(NOM)),"\",11)
 ;
WARRDOC(NOM)
 I '$G(NOM) Q ""
 N GLS D GLS
 Q $P($G(@GLS@(NOM)),"\",12)
 ;
WARRFLAG(NOM)
 I '$G(NOM) Q ""
 N GLS D GLS
 Q $P($G(@GLS@(NOM)),"\",13)
 ;
DESCR(NOM)
 I '$G(NOM) Q ""
 N GLS D GLS
 Q $$RPL^%L1FRM($P($G(@GLS@(NOM)),"\",14),"_","<BR>")
 ;
RKVH(NOM,N) ;
 N A,CMD S CMD="S A=$$H2U^%L1FRM($$DOP"_N_"(NOM))"
 X CMD I A="" Q "&nbsp;"
 Q A
