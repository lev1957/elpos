W3PRSDK ; [ 05.08.23 06:49 ] [ 02.12.21 08:26 ] [ 30.11.19 08:47 ] 
 N (JB,%ARG)
 I $G(%ARG("NOSHOW")) Q
 ;
 D NOSELECT^%W1JS
 ;
 D KILL^%W3DEB("W3PRSDK")
 D PUT^%W3DEB("W3PRSDK","%ARG=[%ARG")
 I $G(JB)="" W " JB number is not defined ! " Q
 I '$D(%ARG("MSD")) W " Restaurant number is not defined ! " Q
 I '$D(%ARG("CDKV")) W " Group number is not defined ! " Q
 I '$G(%ARG("CDKV")) Q
 D PUT^%W1PRM("CDKV",%ARG("CDKV"))
 W "<div align=""center"" >",!
 ;
 D ROUNDBUT^%W1JS("abcsort",$$^%W1DICT("ABCSORT"),"ABCSort()","color:green","wh,22")
 W "<br><br>",!
 ;
 W "<table id=""TblKvz"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" style=""background-color:white;color:black"" width=""70%"">",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 W "<th width=""10%"">"_$$^%W1DICT("ORDINALNUMBER")_"</th>"
 W "<th width=""10%"">"_$$^%W1DICT("ITEMCODE")_"</th>"
 W "<th width=""50%"">"_$$^%W1DICT("ITEMNAME")_"</th>"
 W "<th width=""15%"">"_$$^%W1DICT("MOVE")_"</th>"
 W "<th width=""15%"">"_$$^%W1DICT("NEWORDINUMBER")_"</th>"
 W "</tr>",!
 N N,NN,I
 D GLOB,GL,GLP
 ;
 I $G(%ARG("FIRST")) D
 .N I S I=0
 .K @GLP
 .
 .I '$$ADD D
 ..S N="" F  S N=$O(@$$^W4GL("PAR")@(N)) Q:N=""  D
 ...I $$NOPAR^W4PRTVW(N) Q
 ...I $$SUG^W4P(N)=%ARG("CDKV") D
 ....S @GLP@(N)=$P($G(@$$^W4GL("PAR")@(N)),"**")
 .;
 .I $$ADD D
 ..I $G(%ARG("CDKV")) M @GLP=@$$^W4GL("P1EZKI")@(%ARG("CDKV"))
 .;
 .S I=$O(@GLOB@(%ARG("CDKV"),99999),-1)
 .;
 .N N S N="" F  S N=$O(@GLP@(N)) Q:N=""  D
 ..I $$NOPAR^W4PRTVW(N) Q
 ..I '$$SRCSID(N) S I=I+1,@GLOB@(%ARG("CDKV"),I)=N
 ;
 I '$G(%ARG("SWAP")),$G(%ARG("FIRST")) D
 .K @GL S I=0 K MMM
 .;
 .N NN S NN="" F  S NN=$O(@GLOB@(%ARG("CDKV"),NN)) Q:NN=""  D
 ..S N=$G(^(NN)) Q:N=""
 ..I '$$ADD,$$SUG^W4P(N)'=%ARG("CDKV") Q
 ..I $$NOPAR^W4PRTVW(N) Q
 ..I '$D(@$$^W4GL("PAR")@(N)) Q
 ..I $D(MMM(N)) Q
 ..S I=I+1,MMM(N)=""
 ..M @GL@(I)=@GLOB@(%ARG("CDKV"),NN)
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
 .W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM($$SHEM^W4P(N))_"&nbsp;</td>"
 .
 .D TDVRXNIZ^W3KVSDK(N)
 .
 .W "<td id=""newnmb"_N_""" >",!
 .W "<input type=""button"" value="""_$$^%W1DICT("NEWORDINUMBER")_""" onClick=""NewOrdiNumber('"_N_"')"" />",!
 .W "</td>",!
 .W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
SAVEND(PRM) ;
 N CD,GL,GLOB D GL,GLOB D CLEAR
 S KV=$$GET^%W1PRM("CDKV")
 Q:'$G(KV)
 K @GLOB@(KV)
 M @GLOB@(KV)=@GL
 K @GL
 Q
ADD(STAM) ;
 Q +$$GETP^%W1PRM("ADDORDERING")
 ;
GLOB ;
 I $$ADD S GLOB=$$^W4GL("W4ADDSID") Q
 S GLOB=$$^W4GL("P1PARSID") Q
 Q
 ;
GL S GL="^[$$^W3MAIN]TMP(JB)"
 Q
 ;
GLP S GLP="^[$$^W3MAIN]TMPPAR(JB)"
 Q
 ;
SWAP(CD,DRC) ;
 N GL D GL N NST,NST0 S NST=""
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
 ;
SWAPN(PRM) ;
 D GL S NST=""
 D CLEAR
 N NEWST,CD
 S NEWST=+PRM,CD=$P(PRM,";",2)
 G:'NEWST SWPNE G:'CD SWPNE
 N NST S NST=$$GETPN(CD) G:'NST SWPNE
 Q $$SWAPN1(NEWST,NST,1) ;
 ;
SWAPN1(NEWST,NST,PR) ;
 D GL
 N VLO S VLO=$G(@GL@(NST))
 D DEL^%L1GSEQ(GL,NST)
 N N,I,OK S N="",I=0,OK=0
 I NST+1<NEWST,'$G(PR) S NEWST=NEWST-1
 D ADD^%L1GSEQ(GL,NEWST,VLO,OK)
 S @GL@(NEWST,"CUR")=1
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
SRCSID(CD) ;
 N OK,GLOB S OK=0 D GLOB
 N N S N="" F  S N=$O(@GLOB@(%ARG("CDKV"),N)) Q:N=""  I $G(^(N))=CD S OK=N Q
 Q OK
 ;
ABCSORT ;
 N TMP1 S TMP1="^[$$^W3MAIN]TMP1" K @TMP1
 D GL
 N N,NP,NM,J
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .S NP=$G(^(N)) Q:'NP
 .S NM=$$SPA^%L1FRM($$SHEM^W4P(NP))
 .S NM=$$INV^%L1FRM(NM)
 .S NM=$E(NM,1,10)
 .S NM=NM_$J("",10-$L(NM))
 .F J=1:1 Q:'$D(@TMP1@(NM_J))
 .S @TMP1@(NM_J)=NP
 ;
 K @GL N K,IND
 S N="",K=0 F  S N=$O(@TMP1@(N)) Q:N=""  D
 .S IND=$G(^(N)) Q:N=""
 .S K=K+1,@GL@(K)=IND
 K @TMP1
 Q
 ;
HD(STAM) ; 
 I $$ADD Q "ADDSORDERING" 
 Q "ITEMSORDERING" 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
