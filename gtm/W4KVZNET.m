W4KVZNET ; [ 14.11.24 19:42 ] [ 01.08.23 11:33 ] [ 13.06.23 16:58 ] 
 N (JB,%ARG,%REM)
 I '$D(JB) W " JB number is not defined ! " Q
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 S MSDR=$G(%ARG("MSDR"))
 I 'MSDR W " MSDR parameter is not defined ! " Q
 D MMRKZ^W4MRKG(MSDR)
 ;
 S N="" F I=1:1 S N=$O(MMRKZ(N)) Q:N=""  
 S MAX=I+1
 ;
 S %ARG("MSD")=$O(MMRKZ(""))
 S MSD=%ARG("MSD")
 I MSD="" W " MSDR array is empty ! " Q
 D PUT^%W1PRM("MSDNET",MSD)
 ;
 S W3PRTPC=""
 S PG=0,I=0
 ;
 S LCOD=8,RSIZE=10
 ;
 W "<div align=""center"" >",!
 ;
 I $$PRINT D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
 I $$SNDMAIL!$$PRINT G BODY
 ;
 D DIVBUT
 ;
 D DIVSEND
 ;
 W "<br />" D VOSC
 ;
 ;
BODY ;
 S BORD=0
 ;
 W "<div style=""height:80%;overflow-y:scroll"">",!
 W "<table id=""TblPrt"" dir="""_$$^%W1DIR_""" border="""_BORD_""" cellspacing=""0"" width=""100%"">" D VOSC
 ;
 W "<thead style=""position:sticky;top:0;z-index:10"">",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:white;font-size:"_$$^W3FSZ($S($G(MAX)>15:10,1:11))_";font-weight:bold"
 W """ >"
  W "<th width=""5%"">"_$$^%W1DICT("GROUPCODE")_"</th>"
  W "<th width=""12%"">"_$$^%W1DICT("GROUPNAME")_"</th>"
  S N="" F  S N=$O(MMRKZ(N)) Q:N=""  D
  .S MRKZ1=MMRKZ(N)
  .W "<th>"
  . W N_" "_$$H2U^%L1FRM(MRKZ1)
  .W "</th>",!
 W "</tr>" D VOSC
 W "</thead>",!
 ;
 S KV="" F  S KV=$O(@$$^W4GL("PARSUG")@(KV)) Q:KV=""  D
 .D STR(KV)
 .W "<tr><td colspan="""_MAX_"""><hr></td></tr>" D VOSC
 ;
 W "</table>",!
 W "</div>",!
 W "</div>",!
 Q
 ;
 ;
SHEM(KV) ;
 I $G(KV)="" Q ""
 Q $G(@$$^W4GL("PARSUG")@(KV))
 ;
KVZNET(STAM) ;
 Q "^|$$^W3MAIN|W4KVZNET"
 ;
 ;
STR(KV) ;
 W "<tr style=""font-size:"_$$^W3FSZ(12)_""" id=""tr"_KV_""" >"
 W " <td id=""cd"_KV_""">"
  W "<input type=""checkbox"" id=""pail"_KV_""" "
    W $S($$PAILALL(KV):"checked=""checked""",1:"")
    W " onClick=""ClearAll('"_KV_"')"" "
  W " />"
  W "&nbsp;"_KV_"&nbsp;"
 W "</td>"
 ;
 W " <td align=""center"">"
  W $$H2U^%L1FRM($$SHEM(KV))
 W "</td>"
 ;
 N N S N="" F  S N=$O(MMRKZ(N)) Q:N=""  D
 .W "<td id=""td"_N_"-"_KV_""" >"
 . W "<input type=""checkbox"" id=""act"_N_"-"_KV_""" "_$S($$PAIL(N,KV):"checked=""checked""",1:"")_" onClick=""ChangeAct(this)"" />"
 .W "</td>",!
 ;
 W "</tr>" D VOSC
 Q
 ;
 ;
CLOSETBL ;
 W "</table>",!
 Q
 ;
OPTION(VL,KV) ;
 Q "<option value="""_VL_""" "_$S(VL=KV&$L(KV):"selected=""selected""",1:"")_" >"
 ;
VOSC ;
 I '$$SNDMAIL W !
 Q
 ;
SNDMAIL(STAM) ;
 I $G(%ARG("SNDMAIL")) Q 1
 Q 0
 ;
PRINT(STAM) ;
 I $G(%ARG("PRINT")) Q 1
 Q 0
 ;
INIT ;
 N N,N1
 K @$$^W4MAIN("TMPMA")
 S MSDR=$G(%ARG("MSDR"))
 I 'MSDR W " MSDR parameter is not defined ! " Q
 D MMRKZ^W4MRKG(MSDR)
 N MSDF S MSDF=$O(MMRKZ("")) Q:MSDF=""
 ;
 N UCI S UCI=$G(^|$$^W3MAIN|UCI(MSDF))
 ;
 N N S N="" F  S N=$O(MMRKZ(N)) Q:N=""  D
 .I $L(UCI) D
 ..S N1="" F  S N1=$O(^|UCI|PARSUG(N1)) Q:N1=""  D
 ...N ACT S ACT=$P($G(^|UCI|W3SUG(N1)),"\") S:ACT="" ACT=1
 ...S $P(@$$^W4MAIN("TMPMA")@(N,N1),"\",2)=ACT
 .
 .M @$$^W4MAIN("TMPMA")@(N)=@$$KVZNET@(N)
 Q
 ;
 ;
SVACT(PRM) ;
 N SNIF,KV,ACT
 S SNIF=$P(PRM,";") I SNIF="" Q "NOSNIF"
 S KV=$P(PRM,";",2) I KV="" Q "NOKV"
 S ACT=$P(PRM,";",3)
 S $P(@$$^W4MAIN("TMPMA")@(SNIF,KV),"\",2)=+ACT
 Q 1
 ;
 ;
SAVE(MSDR) ;
 N N,N1,MH
 D MMRKZ^W4MRKG(MSDR)
 N UCI,MSDF
 S MSDF=$O(^[$$^W3MAIN]W3MSDR(MSDR,""))
 S UCI=$G(^[$$^W3MAIN]UCI(+MSDF))
 ;
 N N,II S N="" F II=1:1 S N=$O(MMRKZ(N)) Q:N=""  D
 .M ^[$$^W3MAIN]W4KVZNETO(N)=@$$KVZNET@(N)
 .S N1="" F  S N1=$O(@$$^W4MAIN("TMPMA")@(N,N1)) Q:N1=""  D
 ..N A,A0 S A=$G(^(N1))
 ..S A0=$G(@$$KVZNET@(N,N1))
 ..I $P(A,"\")'="" S $P(A0,"\")=$P(A,"\")
 ..I $P(A,"\",2)'="" S $P(A0,"\",2)=$P(A,"\",2)
 ..M @$$KVZNET@(N,N1)=@$$^W4MAIN("TMPMA")@(N,N1)
 ..S @$$KVZNET@(N,N1)=A0
 ..;;I II=1,UCI'="",$P(A,"\",2)?1N D
 ...S ^|UCI|W3SUG(N1)=$P(A,"\",2)
 .
 .S N1="" F  S N1=$O(@$$KVZNET@(N,N1)) Q:N1=""  D
 ..I $P($G(@$$KVZNET@(N,N1)),"\",2)="" S $P(^(N1),"\",2)=1
 ;
 K @$$^W4MAIN("TMPMA")
 Q
 ;
 ;
PAIL(SNIF,KV) ;
 N PAIL
 S PAIL=$P($G(@$$KVZNET@(SNIF,KV)),"\",2)
 I PAIL="" S PAIL=1
 Q PAIL
 ;
PAILALL(KV) ;
 N PAIL,P,OK S PAIL=0
 N SNIF S SNIF="" F  S SNIF=$O(MMRKZ(SNIF)) Q:SNIF=""  I SNIF'=99999 D
 .S P=$$PAIL(SNIF,KV) I P S PAIL=1 
 Q PAIL
 ;
DIVBUT ;
 W "<div id=""divbut"" "_$$INV^%W1ALIGN_" >"
 W "JB="_JB,!
 W "<br />" D VOSC
 W "<table dir="""_$$^%W1DIR_""" width=""90%"" border=""0"" cellspacing=""0"">" D VOSC
  W "<tr>"
   ;
   ;;W "<td width=""11%"""_$$^%W1ALIGN_" >"
   ;; W $$^%W1DICT("ALLBRANCH")
   ;; W "<input type=""checkbox"" id=""allbr"" checked=""checked"" onClick=""AllBranch()"" >"
   ;;W "</td>" D VOSC
   ;
   W " <td>"
    D ROUNDBUT^%W1JS("Save",$$^%W1DICT("SAVE"),"Save()","color:blue",",,,100")
   W "</td>"
   W "<td>&nbsp;</td>"
   W " <td>"
    D ROUNDBUT^%W1JS("Print",$$^%W1DICT("PRINT"),"Print()","color:green",",,,100")
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td>"
    D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
   W " </td>"
   W "<td>"
    D ROUNDBUT^%W1JS("ToItems",$$^%W1DICT("TOITEMS"),"ToItems()","color:blue",",,,150")
   W " </td>"
  W "</tr>" D VOSC
 W "</table>",!
 W "</div>" D VOSC
 Q
 ;
SID(STAM) ;
 Q $G(%ARG("SID"))
 ;
 ;
DIVSEND ; 
 Q
 N N,MRKZ1
 ;
 W "<table dir="""_$$^%W1DIR_""">",!
  W "<tr>",!
 S N="" F  S N=$O(MMRKZ(N)) Q:N=""  D
 .S MRKZ1=MMRKZ(N)
 .W "<td>"
 . W $$H2U^%L1FRM(MRKZ1)_"&nbsp;"
 . W "<input type=""checkbox"" name=""chkmsd"" id=""chk"_N_""" checked=""checked"" >" 
 .W "</td>"
 .W "<td>&nbsp;</td>"
 ; 
 ;;W "<td width=""18%"">&nbsp;</td>"
 ;
 W "<td>"
  D ROUNDBUT^%W1JS("Send",$$^%W1DICT("SEND"),"Send()","background-color:darkgreen;color:white;font-weight:bold",",,,100")
 W "</td>"
 ;
 W "</tr>"
 W "</table>",!
 Q
 ;
 ;
SENDS(PRM) ;
 ;;S ^AA("W4KVZNET-SENDS","PRM")=PRM
 N MSD,MSDR
 S MSDR=$P(PRM,";")
 I MSDR="" Q "NOMSDR"
 ;
 N DIR S DIR="/tmp/"
 N UCI,MSDF
 S MSDF=$O(^[$$^W3MAIN]W3MSDR(MSDR,""))
 S UCI=$G(^[$$^W3MAIN]UCI(+MSDF))
 I UCI="" Q "UCINOTFOUND"
 
 N I F I=2:1:$L(PRM,";") D 
 .S MSD=$P(PRM,";",I) 
 .S FL=DIR_"w4it4web."_MSDR_"-"_MSD
 .C FL:(DELETE)
 .O FL:(WRITE:NEWVERSION) U FL
 .D WRITEFLGR^W3ANSIT(UCI,MSD) ;
 .C FL
 ;
 Q 1 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
