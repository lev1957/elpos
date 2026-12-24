W4KFM ; [ 21.10.26 10:17 ] [ 21.07.25 05:10 ] [ 17.07.25 03:06 ] 
 N (JB,%ARG,%REM) S P1DZ=$$^W4DZ
 D KILL^%W1PRM("GLOB")
 I $G(%ARG("GLOB"))'="" D PUT^%W1PRM("GLOB",%ARG("GLOB"))
 S JB=+$G(JB)
 D KILL^%W3DEB("W4KFM")
 D PUT^%W3DEB("W4KFM","%ARG=[%ARG")
 I $G(JB)="" W " JB number is not defined ! " Q
 ;
 D CREX
 ;
 W "<div "_$$^%W1ALIGN_" dir="""_$$^%W1DIR_""">",!
    W " <img id=""imgsrc"" src=""w4find.png"" onClick=""SearchText()"" "
    W " style=""margin-right:"_$$^W4KF(60)_"px;cursor:pointer;width:"_$$^W4KF(25)_"px;height:"_$$^W4KF(25)_"px"" />"
 W "</div>",!
 ;
 W "<div id=""maindiv"" dir="""_$$^%W1DIR_""" align=""center"" >",!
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
 W "  <th width=""20%"">"_$$^%W1DICT("QNUNITS")_"</th>"
 W " </tr>",!
 N N,NN,I
 D GLTMP
 K @GLTMP
 ;
 N I,N
 ;
 S N="" F I=1:1 S N=$O(@$$GLOB@(N)) Q:N=""  D
 .S @GLTMP@(N)=$G(@$$GLOB@(N))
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
 N N,I S N="",I=0 F  S N=$O(@GLTMP@(N)) Q:N=""  I '$D(^(N,"DEL")) S I=I+1
 K @$$GLOB
 ;
 N N S N="" F  S N=$O(@GLTMP@(N)) Q:N=""  D
 .S VL=$G(@GLTMP@(N))
 .I $D(@GLTMP@(N,"DEL")) Q
 .S @$$GLOB@(N)=VL
 .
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
 N ST,STEX
 S ST=$$ST^W4PLMIN(I)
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
  N QNUN S QNUN=""
   I $G(PAR) S QNUN=$G(@GLTMP@(PAR))
   S ST=ST_" value="""_QNUN_""" "
   S ST=ST_" onKeyUp=""SetQnUn('"_I_"',this)"" "
  S ST=ST_"  </td>"
 Q ST
 ;
 ;
SETPRT(PRM)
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
SETQNUN(PRM)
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
GLOB() ; 
 N GL S GL=$$GETP^%W1PRM("GLOB")
 I GL'="" Q $$^W4GL(GL) 
 Q $$^W4GL("W4KFM") 
 ;
 ;
DIVEXC
 S FLCSV=$$FLCSV("W")
 W "<a href="""_FLCSV_"""><img src=""w3excel.png"" > "_FL_".csv</a>",!
 Q
 ;
CREX ; 
 N LNG S LNG=$$^%W1LNG
 S FLEX=$$FLCSV("L")
 ;
 O FLEX:(NEWVERSION:WRITE)
 U FLEX
 N HD S HD=""
 S HD=HD_$$RKV($$TV^%W1DICT(LNG,"ITEMCODE"))
 S HD=HD_$$RKV($$TV^%W1DICT(LNG,"ITEMNAME"))
 S HD=HD_$$RKV($$TV^%W1DICT(LNG,"ITEMSGROUP"))
 S HD=HD_$$RKV($$TV^%W1DICT(LNG,"QNUNITS"))
 W HD,!
 ;
 N STEX
 N N S N="" F  S N=$O(@$$GLOB@(N)) Q:N=""  D
 .N VL S VL=$G(^(N))
 .S STEX=$$RKV(N)
 .S STEX=STEX_$$RKV($$SHEM^W4P(N))
 .S STEX=STEX_$$RKV($$SUG^W4P(N)_" "_$$SUG1^W4P(N)) 
 .S STEX=STEX_$$RKV(VL)
 .W STEX,! 
 ; 
 C FLEX
 Q
 ;
 ; 
RKV(VL) 
 Q $$RKV^%W1PCEX(VL) 
 ;
FLCSV(PR) ;
 Q $$FLCSV^W3HZGLK(PR)
 
 
 
 
 
 
 
 
