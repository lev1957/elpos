W4FASTGR ; [ 05.08.23 18:46 ] [ 10.05.22 13:47 ] [ 10.08.21 12:36 ] 
 N (JB,%ARG,SRCH)
 I '$D(JB) W " JB number is not defined ! " Q
 D PUT^%W3DEB("W4FASTGR","%ARG=[%ARG")
 D GL
 ;
 W "<div align=""center"" >",!
 ;
 W "<span style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ_""" >"
  W $$KOT
 W "</span>",!
 ;
 W "<table id=""TblFastGr"" dir="""_$$^%W1DIR_""" border=""1"" "
 W " cellspacing=""0"" width=""100%"" "
 W " style=""background-color:white;color:black"" "
 W ">",!
 ;
  W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
  W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
  W " >"
  W " <th width=""20%"">"_$$^%W1DICT("GROUPCODE")_"</th>"
  W " <th width=""40%"">"_$$^%W1DICT("GROUPNAME")_"</th>"
  W " <th width=""20%"">"_$$^%W1DICT("SIGN")_"</th>"
  W "</tr>",!
 ;
 N N,I
 S N="",I=0 F  S N=$O(@GL@(N)) Q:N=""  I $$^W4VWGR(N) D
 .W "<tr id=""trfast"_N_""" "
 .W ">" S I=I+1
 .
 .W "<td id=""cd"_N_""">&nbsp;"_N_"&nbsp;</td>"
 .
 .W "<td align=""center"">&nbsp;"
 . W $$H2U^%L1FRM($G(@$$^W4GL("PARSUG")@(N)))
 .W "&nbsp;</td>"
 .
 .N ID,PROC S ID="chfast"_N
 .S PROC="OnClickTbl('"_N_"','TblFastGr','trfast','chfast')"
 .D ^W4TDCHBX(ID,PROC)
 .
 .W "</tr>",!
 W "</div>",!
 Q
 ;
 ;
GL S GL=$$^W4MAIN("TMPGR")
 S GLOB=$$^W4GL("W4FASTGR")
 I $$GETP^%W1PRM("GLOB")'="" S GLOB=$$^W4GL($$GETP^%W1PRM("GLOB"))
 Q
 ;
SAVE(PRM) ;
 N CD,NM,MH,DESC,GR,SHOW
 D GL
 L +@GLOB:1
 K @GLOB
 M @GLOB=@GL
 L -@GLOB
 Q
 ;
MVGR2FAST(PRM) ;
 S PRM=$$CLEAR^%L1FRM(PRM)
 D GL
 S PRM=$E(PRM,1,$L(PRM)-1)
 N I,N,K S K=0 S N="" F I=1:1 S N=$O(@GL@(N)) Q:N=""  I $$^W4VWGR(N) S K=K+1
 N SAH S SAH=K+$L(PRM,";")-1
 D COLXY^W4HZTFR
 I SAH>COLX Q "FASTGRMAX;"_COLX
 N OK S OK=0
 I PRM="" Q 0
 N I,CD F I=1:1:$L(PRM,";") D
 .S CD=$P(PRM,";",I) Q:CD=""
 .S @GL@(CD)=""
 .S OK=1
 Q OK
 ;
MVFAST2GR(PRM) ;
 S PRM=$$CLEAR^%L1FRM(PRM)
 D GL
 S PRM=$E(PRM,1,$L(PRM)-1)
 N OK S OK=0
 I PRM="" Q 0
 N I,CD F I=1:1:$L(PRM,";") D
 .S CD=$P(PRM,";",I) Q:CD=""
 .K @GL@(CD)
 .S OK=1
 Q OK
 ;
 ;
GR2TMP ;
 D GL
 L +@GL:1
 K @GL
 M @GL=@GLOB
 L -@GL
 Q
 ;
INIT ;
 D KILL^%W1PRM("GLOB")
 I $G(%ARG("GLOB"))'="" D PUT^%W1PRM("GLOB",GLOB)
 I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))
 S MSD=$$GETP^%W1PRM("MSD") D ^W3CSS
 D GR2TMP
 Q
 ;
KOT(STAM) ;
 Q $$^%W1DICT("FASTGROUPSLIST")
 ;
STYLE(N) ;
 Q " style=""background-color:"_$$BGCOLOR(N)_""" "
 ;
BGCOLOR(N) ;
 I '$$^W4VWGR(N) Q "pink"
 Q "white"
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
