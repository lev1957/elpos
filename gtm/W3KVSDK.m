W3KVSDK ; [ 05.08.23 06:48 ] [ 10.08.21 11:59 ] [ 11.07.14 16:27 ] 
 N (JB,%ARG)
 I $G(JB)="" W " JB number is not defined ! " Q
 I '$D(%ARG("MSD")) W " Restaurant number is not defined ! " Q
 D NOSELECT^%W1JS
 W "<div align=""center"" >",!
 W "<table id=""TblKvz"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" style=""background-color:white;color:black"" width=""70%"">",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 W "<th width=""10%"">"_$$^%W1DICT("ORDINALNUMBER")_"</th>"
 W "<th width=""10%"">"_$$^%W1DICT("ITEMCODE")_"</th>"
 W "<th width=""48%"">"_$$^%W1DICT("GROUPNAME")_"</th>"
 W "<th width=""14%"">"_$$^%W1DICT("MOVE")_"</th>"
 W "<th width=""18%"">"_$$^%W1DICT("NEWORDINUMBER")_"</th>"
 W "</tr>",!
 N N,NN,I
 D GL
 ;
 I '$G(%ARG("SWAP")) D
 .N I S I=$O(@$$^W4GL("P1KVZSID")@(99999),-1)
 .N N S N="" F  S N=$O(@$$^W4GL("PARSUG")@(N)) Q:N=""  D
 ..I '$$^W4VWGR(N) Q
 ..I '$$SRCSID(N) S I=I+1,@$$^W4GL("P1KVZSID")@(I)=N
 .K @GL
 .S NN="",I=0 F  S NN=$O(@$$^W4GL("P1KVZSID")@(NN)) Q:NN=""  D
 ..S N=$G(^(NN)) Q:N=""
 ..I '$$^W4VWGR(N) Q
 ..I '$D(@$$^W4GL("PARSUG")@(N)) Q
 ..S I=I+1 M @GL@(I)=@$$^W4GL("P1KVZSID")@(NN)
 ;
 S NN="",I=0 F  S NN=$O(@GL@(NN)) Q:NN=""  D
 .S N=$G(^(NN)) Q:N=""
 .W "<tr id=""tr"_N_""""
 .I $D(@GL@(NN,"CUR")) W " style=""background-color:#eaeaea"""
 .W " >" S I=I+1
 .
 .W "<td align=""center"" style=""font-size:"_$$^W3FSZ(12)_";color:white;background-color:gray"" >&nbsp;"_I_"&nbsp;</td>"
 .
 .W "<td id=""cd"_N_""" "
 . W " onmousedown=""MouseDown(this,'"_I_"',event)"" "
 . W " onmouseover=""this.style.cursor='pointer'"" "
 . ;;W " onmouseout=""this.style.backgroundColor='white'"" "
 .W ">&nbsp;"_N_"&nbsp;</td>"
 .
 .W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM($G(@$$^W4GL("PARSUG")@(N)))_"&nbsp;</td>"
 .
 .D TDVRXNIZ(N)
 .
 .W "<td id=""newnmb"_N_""" >",!
 .W "<input type=""button"" value="""_$$^%W1DICT("NEWORDINUMBER")_""" onClick=""NewOrdiNumber('"_N_"')"" />",!
 .W "</td>",!
 .W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
TDVRXNIZ(N)
 W "<td align=""center"">"
 W " <table width=""100%""><tr>"
  W " <td align=""center"" style=""cursor:pointer"" onClick=""Vverx('"_N_"')"">",!
  W "  <img src=""w3vverx.jpg"">",!
  W " </td>",!
  W " <td align=""center"" style=""cursor:pointer"" onClick=""Vniz('"_N_"')"">",!
  W "  <img src=""w3vniz.jpg"">"
  W " </td>"
 W " </tr></table>",!
 W "</td>" 
 Q
 ;
SAVEND(PRM) ;
 N CD D GL D CLEAR
 K @$$^W4GL("P1KVZSID0")
 M @$$^W4GL("P1KVZSID0")=@$$^W4GL("P1KVZSID")
 K @$$^W4GL("P1KVZSID")
 M @$$^W4GL("P1KVZSID")=@GL
 K @GL
 Q
GL S GL="^[$$^W3MAIN]TMP(JB)"
 Q
SWAP(CD,DRC) ;
 D GL N NAT,NST0 S NST=""
 D CLEAR
 S NST=$$GETPN(CD)
 Q:'NST
 N A,A0,NST0
 S A=$G(@GL@(NST))
 S NST0=$O(@GL@(NST),DRC) I NST0="" Q
 S A0=$G(@GL@(NST0))
 S @GL@(NST)=A0
 S @GL@(NST0)=A
 S @GL@(NST0,"CUR")=1
 Q
SWAPN(PRM) ;
 D CLEAR
 N NMB,CD
 S NMB=+PRM,CD=$P(PRM,";",2)
 G:'NMB SWPNE G:'CD SWPNE
 N NST S NST=$$GETPN(CD) G:'NST SWPNE
 Q $$SWAPN1(NMB,NST,1)
 ;
SWAPN1(NMB,NST,PR) ;
 D GL
 N VLO S VLO=$G(@GL@(NST))
 D DEL^%L1GSEQ(GL,NST)
 I NST+1<NMB,'$G(PR) S NMB=NMB-1
 N N,I,OK S N="",I=0,OK=0
 D ADD^%L1GSEQ(GL,NMB,VLO,OK)
 S @GL@(NMB,"CUR")=1
 Q 1
 ;
SWPNE Q 0
 ;
GETPN(CD) ;
 D GL N N,NP S NP=""
 S N="" F  S N=$O(@GL@(N)) Q:N=""  I $G(^(N))=CD S NP=N Q
 Q NP
CLEAR ;
 D GL N N S N="" F  S N=$O(@GL@(N)) Q:N=""  K ^(N,"CUR")
 Q
SRCSID(CDGR) ;
 N OK S OK=0
 N N S N="" F  S N=$O(@$$^W4GL("P1KVZSID")@(N)) Q:N=""  I $G(^(N))=CDGR S OK=N Q
 Q OK
 
 
 
 
 
 
 
 
