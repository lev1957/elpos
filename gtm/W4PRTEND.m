W4PRTEND ; [ 05.08.23 20:57 ] [ 10.06.23 18:05 ] [ 19.01.23 19:17 ] 
 N (JB,%ARG,%REM) S P1DZ=$$^W4DZ
 S JB=+$G(JB)
 D KILL^%W3DEB("W4PRTEND")
 D PUT^%W3DEB("W4PRTEND","%ARG=[%ARG")
 I $G(JB)="" W " JB number is not defined ! " Q
 ;
 W "<div id=""maindiv"" align=""center"" >",!
 ;
 N LD S LD=$O(@$$^W4GL("PRTEND")@(P1DZ),-1)
 ;
 I LD,'$G(@$$^W4PRM@("PRTENDLD")),'$D(@$$^W4GL("PRTEND")@(P1DZ)) D
 .D ^W4BTN("COPYFROMLASTDAY","CopyFromLastDay()")
 .W "<br><br>",!
 ;
 W "<table id=""TblPrt"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" "
 W " style=""background-color:white;color:black"" width="""_$S($$^W4TABLET=2:100,1:80)_"%"" "
 W ">",!
 W " <tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W " ;color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 W "  <th width=""8%"">"_$$^%W1DICT("NPP")_"</th>"
 W "  <th width=""12%"">"_$$^%W1DICT("ITEMCODE")_"</th>"
 W "  <th width=""30%"">"_$$^%W1DICT("ITEMNAME")_"</th>"
 W "  <th width=""30%"">"_$$^%W1DICT("ITEMSGROUP")_"</th>"
 W "  <th width=""20%"">"_$$^%W1DICT("ITRA")_"</th>"
 W " </tr>",!
 N N,NN,I
 D GLTMP
 K @GLTMP
 ;
 N I,N
 I $G(@$$^W4PRM@("PRTENDLD")),'$D(@$$^W4GL("PRTEND")@(P1DZ)) D
 .M @$$^W4GL("PRTEND")@(P1DZ)=@$$^W4PRM@("PRTENDLD")
 .I $G(@$$^W4PRM@("PRTENDLD"))["ZERO" D
 ..S N="" F  S N=$O(@$$^W4GL("PRTEND")@(P1DZ,N)) Q:N=""  D
 ...S ^(N)=0
 ;
 S N="" F I=1:1 S N=$O(@$$^W4GL("PRTEND")@(P1DZ,N)) Q:N=""  D
 .S @GLTMP@(N)=$G(@$$^W4GL("PRTEND")@(P1DZ,N))
 .S @GLTMP@(N,"I")=I
 ;
 S N="" S N=$O(@GLTMP@(N)) W "<tr id=""trid"_1_""">" W $$LINE("1;"_N) W "</tr>",!
 F I=2:1 S N=$O(@GLTMP@(N)) Q:N=""  W "<tr id=""trid"_I_""">" W $$LINE(I_";"_N) W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 ;
 I $$KBVRT^W4PRM D ^W4KBABCL
 Q
 ;
 ;
SAVEND(STAM) ;
 N N,PARHR,NOK
 D GLTMP
 S NOK=0
 ;
 ;;N N S N="" F  S N=$O(@GLTMP@(N)) Q:N=""  D  Q:NOK
 ;;.S VL=$G(@GLTMP@(N)) I '$D(^(N,"DEL")),VL'?1N.N S NOK=$G(@GLTMP@(N,"I"))
 ;;I NOK Q NOK
 ;
 N ELD S ELD=$G(@$$^W4PRM@("PRTENDLD"))
 K @$$^W4PRM@("PRTENDLD")
 S @$$^W4PRM@("PRTENDLD")=ELD
 ;
 N P1DZ S P1DZ=$$^W4DZ
 N N,I S N="",I=0 F  S N=$O(@GLTMP@(N)) Q:N=""  I '$D(^(N,"DEL")) S I=I+1
 D PUT^%W3DEB("W4PRTEND","I=I")
 K @$$^W4GL("PRTEND")@(P1DZ)
 ;
 N N S N="" F  S N=$O(@GLTMP@(N)) Q:N=""  D
 .S VL=$G(@GLTMP@(N))
 .I $D(@GLTMP@(N,"DEL")) Q
 .S @$$^W4GL("PRTEND")@(P1DZ,N)=VL
 .S @$$^W4GL("PRTENDA")@(P1DZ,N)=VL
 .S @$$^W4GL("PRTENDA")@(P1DZ,N,"MH")=$$MH^W4P(N)
 .
 .I $G(@$$^W4PRM@("PRTENDLD")) D
 ..S @$$^W4PRM@("PRTENDLD",N)=VL
 K @GLTMP
 ;
 Q 0
 ;
 ;
GLTMP S GLTMP=$$^W4MAIN("TMPEND")
 Q
 ;
 ;
LINE(PRM) ;
 N I,PAR S I=$P(PRM,";")
 S PAR=$P(PRM,";",2)
 N GLTMP D GLTMP
 N ST
 S ST=$$ST^W4PLMIN(I)
 ;S ST=""
 ;S ST=ST_" <td align=""center"" >"
 ; ;
 ;S ST=ST_"  <span style=""font-size:"_$$^W3FSZ_";color:green;cursor:pointer"" "
 ;S ST=ST_"   onClick=""NewLine('"_I_"')""> + "
 ; S ST=ST_"  </span><br />"
 ; S ST=ST_"  <span style=""color:red;cursor:pointer;font-size:"_$$^W3FSZ(18)_""""
 ; S ST=ST_"   onClick=""DeleteRow('"_I_"')"" > - </span>"
 ; S ST=ST_" </td>"
  ;
  S ST=ST_" <td style=""text-align:center"" width=""25%"">"
   S ST=ST_$$VVPRT(I_";"_PAR)
  S ST=ST_"  </td>"
  ;
  N PARNAME S PARNAME=$$SHEM^W4P(PAR)
  S ST=ST_"  <td "_$$^%W1ALIGN_" id=""itemnm"_I_""" >"
   S ST=ST_"&nbsp;&nbsp;"_$$H2U^%L1FRM(PARNAME)
  S ST=ST_"  </td>"
  ;
  N GR,GRNAME S GR=$$SUG^W4P(PAR),GRNAME=""
  I GR S GRNAME=$G(@$$^W4GL("PARSUG")@(GR))
  S ST=ST_"  <td "_$$^%W1ALIGN_" id=""gr"_I_""" >"
   S ST=ST_"&nbsp;&nbsp;"_GR_"&nbsp;&nbsp;"_$$H2U^%L1FRM(GRNAME)
  S ST=ST_"  </td>"
  ;
  S ST=ST_"  <td align=""center"" >"
   S ST=ST_"<input type=""text"" size=""4"" maxlength=""4"" id=""itra"_I_""" onClick=""this.select()"" "
   N ITRA S ITRA=""
   I $G(PAR) S ITRA=$G(@GLTMP@(PAR))
   S ST=ST_" value="""_ITRA_""" "
   S ST=ST_" onKeyUp=""SetItra('"_I_"',this)"" "
  S ST=ST_"  </td>"
 Q ST
 ;
 ;
SETPRT(PRM)
 D PUT^%W3DEB("W4PRTEND-SETPRT","PRM=PRM")
 N PAR,I,VL
 S PAR=$P(PRM,";")
 I PAR="" Q "CODENOTEXIST"
 S I=$P(PRM,";",2)
 S VL=$P(PRM,";",3)
 N GLTMP D GLTMP
 ;
 I $G(@GLTMP@(PAR,"I")),^("I")'=I Q "SAMECODE"
 I '$D(@$$^W4GL("PAR")@(PAR)) Q "CODENOTEXIST"
 N N S N="" F  S N=$O(@GLTMP@(N)) Q:N=""  D
 .I $G(^(N,"I"))=I,N'=PAR K @GLTMP@(N)
 S @GLTMP@(PAR)=VL
 S @GLTMP@(PAR,"I")=I
 N PAR1 S PAR1=$$SHEM^W4P(PAR)
 N GR,GR1 S GR1="",GR=$$SUG^W4P(PAR)
 I GR S GR1=$G(@$$^W4GL("PARSUG")@(GR))
 Q "OK~"_$$H2U^%L1FRM(PAR1)_"~"_$$H2U^%L1FRM(GR1)
 ;
SETITRA(PRM)
 D PUT^%W3DEB("W4PRTEND-SETITRA","PRM=PRM")
 N PAR,I,VL
 S PAR=$P(PRM,";")
 I PAR="" Q "CODENOTEXIST"
 S VL=$P(PRM,";",2)
 N GLTMP D GLTMP
 I '$D(@$$^W4GL("PAR")@(PAR)) Q "CODENOTEXIST"
 I VL'?1N.N Q "NUMBERONLY"
 S @GLTMP@(PAR)=VL
 Q "OK"
 ;
DELROW(PAR) ;
 Q:$G(PAR)=""
 N GLTMP D GLTMP
 I '$D(@GLTMP@(PAR,"DEL")) S @GLTMP@(PAR,"DEL")=1 Q
 K @GLTMP@(PAR,"DEL")
 Q
 ;
VVPRT(PRM) ;
 N I,VL,IDCD,IDNM
 S I=$P(PRM,";")
 S VL=$P(PRM,";",2)
 S IDCD="itemcd"_I
 S IDNM="itemnm"_I
 S PROC="SetPar(\'"_I_"\',\'"_IDCD_"\',\'"_IDNM_"\')"
 N FIND S FIND="Find('"_I_"','"_IDCD_"','"_IDNM_"','"_PROC_"')"
 N A
 S A="<input type=""text"" size=""12"" maxlength=""12"" "
 S A=A_"id=""itemcd"_I_""" "
 S A=A_"onChange="""_FIND_""" "
 S A=A_"onFocus='this.select()' "
 S A=A_"value="""_$G(VL)_""">&nbsp;"
 S A=A_"<img id=""filter"" src=""w3filter.jpg"" "
 S A=A_" onClick="""_FIND_""">"
 Q A
 ;
COPYLAST(STAM) ;
 N P1DZ S P1DZ=$$^W4DZ
 N LD S LD=$O(@$$^W4GL("PRTEND")@(P1DZ),-1) I LD="" Q 0
 M @$$^W4GL("PRTEND")@(P1DZ)=@$$^W4GL("PRTEND")@(LD)
 N N S N="" F  S N=$O(@$$^W4GL("PRTEND")@(P1DZ,N)) Q:N=""  D
 .S ^(N)=""
 Q 1
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
