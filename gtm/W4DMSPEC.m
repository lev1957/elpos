W4DMSPEC ; [ 12.11.24 18:40 ] [ 19.06.22 09:33 ] [ 23.04.18 13:48 ] 
 N (JB,%ARG,%REM) S P1DZ=$$^W4DZ
 S JB=+$G(JB)
 D KILL^%W3DEB("W4DMSPEC")
 D PUT^%W3DEB("W4DMSPEC","%ARG=[%ARG")
 I $G(JB)="" W " JB number is not defined ! " Q
 ;
 W "<div id=""maindiv"" align=""center"" >",!
 ;
 W "<table id=""TblDms"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" "
 W " style=""background-color:white;color:black"" width="""_$S($$^W4TABLET=2:100,1:80)_"%"" "
 W ">",!
 W " <tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W " ;color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 W "  <th width=""8%"">"_$$^%W1DICT("NPP")_"</th>"
 W "  <th width=""12%"">"_$$^%W1DICT("CUSTCODE")_"</th>"
 W "  <th width=""30%"">"_$$^%W1DICT("CUSTOMNAME")_"</th>"
 W "  <th width=""20%"">"_$$^%W1DICT("DLVPAY")_"</th>"
 W " </tr>",!
 N N,NN,I
 D GLTMP
 K @GLTMP
 ;
 N I,N
 S N="" F I=1:1 S N=$O(@$$^W4GL("W4DMSPEC")@(N)) Q:N=""  D
 .S @GLTMP@(N)=$G(@$$^W4GL("W4DMSPEC")@(N))
 .S @GLTMP@(N,"I")=I
 ;
 S N=$O(@GLTMP@(""))
 W "<tr id=""trid"_1_""">" W $$LINE("1;"_N) W "</tr>",!
 ;
 F I=2:1 S N=$O(@GLTMP@(N)) Q:N=""  D
 .W "<tr id=""trid"_I_""">" W $$LINE(I_";"_N) W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
SAVEND(STAM) ;
 N N,PARHR,NOK
 D GLTMP
 S NOK=0
 ;
 N N S N="" F  S N=$O(@GLTMP@(N)) Q:N=""  D  Q:NOK
 .S VL=$G(@GLTMP@(N)) I '$D(^(N,"DEL")),'$$ISNUM^%L1FRM(VL) S NOK=$G(@GLTMP@(N,"I"))
 I NOK Q NOK
 ;
 K @$$^W4GL("W4DMSPEC")
 ;
 N N S N="" F  S N=$O(@GLTMP@(N)) Q:N=""  D
 .S VL=$G(@GLTMP@(N))
 .I $D(@GLTMP@(N,"DEL")) Q
 .S @$$^W4GL("W4DMSPEC")@(N)=VL
 ;
 K @GLTMP
 ;
 Q 0
 ;
 ;
GLTMP S GLTMP=$$^W4MAIN("TMP")
 Q
 ;
 ;
LINE(PRM) ;
 N I,LKH S I=$P(PRM,";")
 S LKH=$P(PRM,";",2)
 N GLTMP D GLTMP
 N ST
 S ST=""
 S ST=ST_" <td align=""center"" >"
  ;
 S ST=ST_"  <span style=""font-size:"_$$^W3FSZ_";color:green;cursor:pointer"" "
 S ST=ST_"   onClick=""NewLine('"_I_"')""> + "
  S ST=ST_"  </span><br />"
  S ST=ST_"  <span style=""color:red;cursor:pointer;font-size:"_$$^W3FSZ(18)_""""
  S ST=ST_"   onClick=""DeleteRow('"_I_"')"" > - </span>"
  S ST=ST_" </td>"
  ;
  S ST=ST_" <td style=""text-align:center"" width=""25%"">"
   S ST=ST_$$VVLKH(I_";"_LKH)
  S ST=ST_"  </td>"
  ;
  N LKHAME S LKHNAME=$$LKH^W4L(LKH)
  S ST=ST_"  <td "_$$^%W1ALIGN_" id=""lkhnm"_I_""" >"
   S ST=ST_"&nbsp;&nbsp;"_$$H2U^%L1FRM(LKHNAME)
  S ST=ST_"  </td>"
  ;
  S ST=ST_"  <td align=""center"" >"
   S ST=ST_"<input type=""text"" size=""4"" maxlength=""4"" id=""dms"_I_""" onClick=""this.select()"" "
   N DMS S DMS=""
   I $G(LKH) S DMS=$G(@GLTMP@(LKH))
   S ST=ST_" value="""_DMS_""" "
   S ST=ST_" onKeyUp=""SetDms('lkh"_I_"',this)"" "
  S ST=ST_"  </td>"
 Q ST
 ;
 ;
SETLKH(PRM)
 D PUT^%W3DEB("W4DMSPEC-SETLKH","PRM=PRM")
 N LKH,I,VL
 S LKH=$P(PRM,";")
 I LKH="" Q "CODENOTEXIST"
 S I=$P(PRM,";",2)
 S VL=$P(PRM,";",3)
 N GLTMP D GLTMP
 ;
 I $G(@GLTMP@(LKH,"I")),^("I")'=I Q "SAMECODE"
 I '$D(@$$^W4GL("LKH")@(LKH)) Q "CODENOTEXIST"
 N N S N="" F  S N=$O(@GLTMP@(N)) Q:N=""  D
 .I $G(^(N,"I"))=I,N'=LKH K @GLTMP@(N)
 S @GLTMP@(LKH)=VL
 S @GLTMP@(LKH,"I")=I
 N LKH1 S LKH1=$$LKH^W4L(LKH)
 Q "OK~"_$$H2U^%L1FRM(LKH1)
 ;
SETDMS(PRM)
 D PUT^%W3DEB("W4DMSPEC-SETDMS","PRM=PRM")
 N LKH,I,VL
 S LKH=$P(PRM,";")
 I LKH="" Q "CODENOTEXIST"
 S VL=$P(PRM,";",2)
 N GLTMP D GLTMP
 I '$D(@$$^W4GL("LKH")@(LKH)) Q "CODENOTEXIST"
 I '$$ISNUM^%L1FRM(VL) Q "NUMBERONLY"
 S @GLTMP@(LKH)=VL
 Q "OK"
 ;
DELROW(LKH) ;
 Q:$G(LKH)=""
 N GLTMP D GLTMP
 I '$D(@GLTMP@(LKH,"DEL")) S @GLTMP@(LKH,"DEL")=1 Q
 K @GLTMP@(LKH,"DEL")
 Q
 ;
VVLKH(PRM) ;
 N I,VL,IDCD,IDNM
 S I=$P(PRM,";")
 S VL=$P(PRM,";",2)
 S IDCD="lkh"_I
 S IDNM="lkhnm"_I
 S PROC="SetCust(\'"_I_"\',\'"_IDCD_"\',\'"_IDNM_"\')"
 N FIND S FIND="Find('"_I_"','"_IDCD_"','"_IDNM_"','"_PROC_"')"
 N A
 S A="<input type=""text"" size=""12"" maxlength=""12"" "
 S A=A_"id=""lkh"_I_""" "
 S A=A_"onChange="""_FIND_""" "
 S A=A_"value="""_$G(VL)_""">&nbsp;"
 S A=A_"<img id=""filter"" src=""w3filter.jpg"" "
 S A=A_" onClick="""_FIND_""">"
 Q A
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
