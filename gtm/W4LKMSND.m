W4LKMSND ; [ 08.04.16 14:19 ] [ 29.09.15 10:38 ] [ 30.09.13 10:31 ] 
 D ^%W1ARG
 D ^%L1TS
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",!
 W "<br><br>"
 W "<table width=""85%"" cellpadding=""10"" border=""0"" style=""padding:10px;border:ridge;2px"" dir="""_$$^%W1DIR_""">",!
   W "<tr>"
     W "<td>" W $$^%W1DICT("FROMGROUP") W "</td><td>" D SELGR("MEKVZ") W "</td>"
     W "<td>" W $$^%W1DICT("TOGROUP") W "</td><td>" D SELGR("ADKVZ") W "</td>"
   W "</tr>"
   W "<tr>"
     W "<td>" W $$^%W1DICT("FROMCUSTOM") W "</td><td>" D LKH("MELKH") W "</td>"
     W "<td>" W $$^%W1DICT("UNTILCUSTOM") W "</td><td>" D LKH("ADLKH") W "</td>"
   W "</tr>"
 W " </table>",!
 W "<br><br>"
 W "<table width=""65%"" cellpadding=""10"" border=""0"" dir="""_$$^%W1DIR_""">",!
 W "<tr>"
 W " <td width=""20%"" >"
 W "  "_$$^%W1DICT("HDENG")
 W " </td>"
 W " <td>"
 W "  <input id=""hdmsg"" type=""text"" size=""56"" maxlength=""70"" "
 I $$SND W " readonly=""readonly"" "
 W "value="""_$G(%ARG("HDMSG"))_""" "
 I '$$SND W " onKeyUp=""EnglishOnly(event,'hdmsg')"" "
 W " >",!
 W " </td>"
 W "</tr>"
 W "<tr>"
 W " <td valign=""top"" >"
 W "  "_$$^%W1DICT("CONTENT")
 W " </td>"
 W "<td>"
 W " <textarea id=""msg"" cols=""50"" rows=""5"" "
  I $$SND W " readonly=""readonly"" "
  W ">"
  S MSGTO=$$RPL^%L1FRM($G(%ARG("MSG")),"<BR>",$C(10))
  S MSGTO=$$H2U^%L1FRM($$INVH^%L1FRM(MSGTO))
  ;
  ;S HDMSG=$TR($$INVH^%L1FRM($G(%ARG("HDMSG"))),TS0,TS1)
  ;S HDMSG=$TR(HDMSG,TSS,TS1)
  I $$SND D
  .I $L(MSGTO)>2 D PUT^%W1PRM("LKMSND",MSGTO)
  .I $L(HDMSG) D PUT^%W1PRM("LKMSNDHD",HDMSG)
  W MSGTO
 W " </textarea>",!
 W "</td>"
 W "</tr>",!
 W "</table>",!
 ;
 I $$SND D
 .N H S H=+$H
 .N NP S NP=$O(@$$^W4GL("W4LKMSND")@(H,99999),-1)+1
 .D PUT^%W1PRM("W4LKMSNDH",H)
 .D PUT^%W1PRM("W4LKMSNDNP",NP)
 .S @$$^W4GL("W4LKMSND")@(H,NP)=HDMSG_"\"_MSGTO_"\"_$ZD($H,"24:60")_"\"_MEKVZ_"\"_ADKVZ_"\"_MELKH_"\"_ADLKH
 .N OK S OK="OK"
 .N GL D GL^W4L
 .W "<br><br><br>",!
 .W "<table width=""90%"" id=""TblSnd"" dir="""_$$^%W1DIR_""" >",!
 .W "<tr>"
 . W "<th width=""15%"">"_$$^%W1DICT("CUSTOMNUMBER")_"</th>"
 . W "<th width=""35%"">"_$$^%W1DICT("CUSTOMNAME")_"</th>"
 . W "<th width=""45%"">"_$$^%W1DICT("EMAIL")_"</th>"
 . W "<th>"_$$^%W1DICT("STATUS")_"</th>"
 .W "</tr>",!
 .
 .N N,KVZ,EMAIL
 .S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 ..S KVZ=$$SUGL^W4L(N)
 ..I KVZ<MEKVZ!(KVZ>ADKVZ) Q
 ..I $G(MELKH)!$G(ADLKH),$TR(N,"-","")<$TR(MELKH,"-","")!($TR(N,"-","")>$TR(ADLKH,"-","")) Q
 ..S EMAIL=$$EMAIL^W4L(N) I EMAIL=""!(EMAIL'["@")!(EMAIL'[".")!($F(EMAIL,".")<$F(EMAIL,"@")) Q
 ..W "<tr id=""tr"_N_""" >"
 ..W " <td>"_N_"</td>"
 ..N LKH1 S LKH1=$$LKH^W4L(N)
 ..W " <td>"_$$H2U^%L1FRM(LKH1)_"</td>"
 ..W " <td id=""email"_N_""">"_EMAIL_"</td>"
 ..W " <td id=""status"_N_""" align=""center""></td>"
 ..W "</tr>",!
 ..S @$$^W4GL("W4LKMSND")@(H,NP,N)=LKH1_"\"_EMAIL
 .W "</table>",!
 W "</div>",!
 Q
 ;
 ;
SELGR(PRM) ;
 N N
 I $$SND D  Q
 .I $G(@PRM)="" Q
 .W @PRM_" "_$$H2U^%L1FRM($G(@$$^W4GL("SUGL")@(@PRM)))
 ;
 W "<select id="""_PRM_""" >",!
 S N="" F  S N=$O(@$$^W4GL("SUGL")@(N)) Q:N=""  D
 .W "<option value="""_N_""">"
 . W N_" "_$$H2U^%L1FRM($G(@$$^W4GL("SUGL")@(N)))
 .W "</option>",!
 W "</select>",!
 Q
 ;
LKH(PRM)
 N LKH1
 I $$SND D  Q
 .I $TR($G(@PRM),"-","")="" Q
 .S LKH1=$G(@$$^W4GL("LKH")@(@PRM))
 .I LKH1="" S LKH1=$G(@$$^W4GL("LKH")@($TR(@PRM,"-","")))
 .W @PRM_" "_$$H2U^%L1FRM(LKH1)
 ;
 W "<input type=""text"" id="""_PRM_"""  maxlength=""14"" size=""14"" "
  W " onClick=""this.select()"" "
  W "onChange=""Find('"_PRM_"','"_PRM_"1','LKH')"" >",!
    W "&nbsp;<img id=""filter"" src=""w3filter.jpg"" "
    W "onClick=""Find('"_PRM_"','"_PRM_"1','LKH')"" >",!
     W "  &nbsp;",!
 ;
 W "<input type=""text"" id="""_PRM_"1"" size=""24"" readonly=""readonly"" >"
 Q
 ;
NM(PRM) ;
 N LKH1 S LKH1=$$LKH^W4L(PRM)
 I LKH1'="" Q $$CLWEB^%L1FRM($$H2U^%L1FRM(LKH1))
 S PRM=$$^W4CDLK(PRM)
 S LKH1=$$LKH^W4L(PRM)
 I LKH1'="" Q $$CLWEB^%L1FRM($$H2U^%L1FRM(LKH1))
 Q "PUSTO"
 ;
SND(STAM) ;
 Q $G(%ARG("SEND"))
 ;
CMD(TO) ;
 N LKH S LKH=$P(TO,";")
 S TO=$P(TO,";",2)
 N MSGBODY,HD
 S MSGBODY=$$GETP^%W1PRM("LKMSND")
 S HD=$$GETP^%W1PRM("LKMSNDHD")
 I HD="" S HD="Message"
 N RES S RES=$$^W4MAIL(MSGBODY,HD,TO)
 N H S H=+$$GETP^%W1PRM("W4LKMSNDH")
 N NP S NP=+$$GETP^%W1PRM("W4LKMSNDNP")
 I H,NP,LKH D
 .S $P(@$$^W4GL("W4LKMSND")@(H,NP,LKH),"\",3)=RES
 Q RES
 
