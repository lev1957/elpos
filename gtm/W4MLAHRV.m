W4MLAHRV ; [ 14.03.23 15:50 ] [ 02.12.21 10:37 ] [ 17.09.19 05:57 ] 
 N (JB,%ARG)
 S JB=+$G(JB)
 S SRCH=$G(%ARG("SRCH"))
 S SRCH="",%ARG("CDKV")=""
 D KILL^%W3DEB("W3PMDP")
 D PUT^%W3DEB("W3PRMDP","%ARG=[%ARG")
 I $G(JB)="" W " JB number is not defined ! " Q
 ;
 W "<div id=""maindiv"" align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 S GL=$$GL
 I GL["PARSUG" D
 .D SORTSUG^W4SPIDK("")
 .W "<br><br>"
 ;
 ;
 W "<table id=""TblKvz"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" style=""background-color:white;color:black"" width=""60%"">",!
 ;
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 S NMCD="GROUPCODE"
 S NMNM="GROUPNAME"
 ;
 W "<th width=""10%"">"_$$^%W1DICT(NMCD)_"</th>"
 W "<th width=""70%"">"_$$^%W1DICT(NMNM)_"</th>"
 W "<th width=""20%"">"_$$^%W1DICT("PROFITPERCENT")_"</th>"
 W "</tr>",!
 ;
 N N,NN,I
 N GLOBT
 ;
 S GLOBT=$$CRGLOBT^W4SPIDK(GL)
 D PUT^%W1PRM("GLOBT",GLOBT)
 ;
 N I S I=0
 ;
 S N0="" F  S N0=$O(@GLOBT@(N0)) Q:N0=""  D
 .S N=N0
 .I $G(%ARG("SORT"))=2!($G(%ARG("SORT"))=3) S N=$G(@GLOBT@(N0))
 .I $L($G(SRCH)),'$$^W1SRCH(SRCH,N) Q
 .
 .W "<tr "
 . W ">" S I=I+1
 . W "<td id=""cd"_N_""">&nbsp;"_N_"&nbsp;</td>"
 .
 . W "<td align=""center"">&nbsp;"_$$NAME(N)_"&nbsp;</td>"
 . S AHRV=$$AHRV(N)
 . S @GLOBT@(N,"VL")=AHRV
 . W "<td align=""center"" >"
 . W "<input type=""text"" size=""5"" id=""ahrv"_N_""" "
 . W " onChange=""SetAhRv('ahrv"_N_"')"" "
 . W " value="""_AHRV_""" />",!
 . W "</td>",!
 .W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 ;
 Q
 ;
 ;
SAVEND ;
 N N,VL,GLOBT S GLOBT=$$GETP^%W1PRM("GLOBT") Q:GLOBT=""
 S N="" F  S N=$O(@GLOBT@(N)) Q:N=""  D
 .S VL=$G(^(N,"VL"))
 .D PUTGRAHRV(N,VL)
 Q
 ;
 ;
OPTNAME(N) ;
 Q "PROFITPERCENTTABLE"
 ;
GL(STAM) ;
 Q $$^W4GL("PARSUG")
 ;
NAME(N) ;
 Q $$^W3SHOWKV(N)
 ;
AHRV(GR) ;
 I $G(GR)="" Q ""
 Q $P($G(@$$^W4GL("PARSUG")@(GR,1)),"\",10)
 ;
SETAHRV(PRM)
 N GR,VL S GR=$P(PRM,";"),VL=$P(PRM,";",2)
 N GLOBT S GLOBT=$$GETP^%W1PRM("GLOBT")
 I GLOBT="" Q "NOGLOBT"
 N N S N="" F  S N=$O(@GLOBT@(N)) Q:N=""  D
 .I $G(^(N))=GR S @GLOBT@(N,"VL")=VL
 Q 1
 ;
PUTGRAHRV(GR,VL) ;
 Q:$G(GR)=""
 S $P(@$$^W4GL("PARSUG")@(GR,1),"\",10)=VL
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
