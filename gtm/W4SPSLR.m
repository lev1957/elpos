W4SPSLR ; [ 26.10.16 13:24 ] [ 27.04.10 12:06 ] [ 16.04.10 11:06 ] 
 N (JB,%ARG,SRCH)
 I '$D(JB) W " JB number is not defined ! " Q
 W "<table id=""Tbl"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" width=""100%"">",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3PRM)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3PRM)_""""
 W " >"
 W "<th width=""10%"">&nbsp;</th>"
 W "<th width=""10%"">"_$$H2U^%L1FRM($$KEYNAME)_"</th>"
 W "<th width=""20%"">"_$$H2U^%L1FRM($$NAME(0))_"</th>"
 F J=1:1:$$COLDOP D
 .W "<th>"_$$H2U^%L1FRM($$NAME(J))_"</th>"
 ;
 W "<th>"_$$^%W1DICT("CHANGED")_"</th>"
 W "</tr>",!
 N N,I
 D GLOB
 D GET
 S N="",I=0 F  S N=$O(@GLOB@(N)) Q:N=""  D
 .W "<tr>" S I=I+1
 .W "<td id=""cd"_N_""">&nbsp;"_N_"&nbsp;</td>"
 .
 .W "<td align=""center"">&nbsp;<input id=""name"_N_""" type=""text"" size="""_$$LEN(0)_""" maxlength="""_$$LEN(0)_""" value="""_$$H2U^%L1FRM($$VAL(N,0))_""" "_$S($$READONLY(N,0):" readonly=""readonly""",1:"")_" onChange=""OnChange('"_N_"')"" />&nbsp;</td>"
 .S CHN=0
 .F J=1:1:$$COLDOP D
 ..W "<td align=""center"" "_$S($$TYP(J)="H":" dir=""RTL""",1:" dir=""LTR""")_" >&nbsp;"
 ..S SEL=0
 ..W $$INPUT(N_";"_J) I 'SEL S CHN=1
 ..W "</td>"
CHN .W "<td align=""center""><input name=""chn"" id=""chn"_N_""" type=""checkbox"" "_$S(CHN:"checked=""checked""",1:"")_" disabled=""disabled"" /></td>"
 .W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
SAVE(PRM) ;
 D PUT^%W3DEB("W4SPSLR-SAVE","PRM=PRM")
 ;
 N CD,NM,NM1,MH,DESC,GR,SHOW,SCR,LSCR
 S CD=$P(PRM,";")
 ;
 N GLOB D GLOB
 ;
 S NM=$$CNWEB^%L1FRM($P(PRM,";",2))
 S NM1=$S($$^%W1DIR="RTL":$$INVH^%L1FRM(NM),1:NM)
 ;
 D W4SP
 S SCR=$$SCR,LSCR=$L(SCR)
 ;
 I LSCR,$D(@W4SP@(SCR,"PUT",0))#2 X @W4SP@(SCR,"PUT",0)
 I LSCR,'$D(@W4SP@(SCR,"PUT",0))#2 D
 .S @GLOB@(CD)=NM1
 I 'LSCR D
 .S @GLOB@(CD)=NM1
 ;
 N J F J=3:1:$L(PRM,";") D
 .S NM=$$CNWEB^%L1FRM($P(PRM,";",J))
 .I $$TYP(J-2)="H",$$^%W1DIR="RTL" S NM=$$INVH^%L1FRM(NM)
 .
 .I LSCR,$D(@W4SP@(SCR,"PUT",J))#2 X @W4SP@(SCR,"PUT",J) Q
 .
 .S $P(@GLOB@(CD,1),"\",J-2)=NM
 Q 1
 ;
SAVEND ;
 N SCR,LSCR
 D W4SP
 S SCR=$$SCR,LSCR=$L(SCR)
 I LSCR,$D(@W4SP@(SCR,"PUT"))#2 X @W4SP@(SCR,"PUT")
 ;
 K @$$^W4MAIN("TMPDEL")
 K @$$^W4MAIN("TMPLAST")
 Q
 ;
GLOB ;
 I $L($G(%ARG("GLOB"))) S GLOB=%ARG("GLOB") G GLOBM
 S GLOB=$G(@$$^W4MAIN("TMPARG")@("GLOB"))
GLOBM S GLOB0=GLOB S:$E(GLOB)="^" GLOB0=$E(GLOB,2,20)
 S @$$^W4MAIN("TMPARG")@("GLOB")=GLOB0
 S GLOB=$$^W4GL(GLOB0)
 Q
 ;
GLOBPRM ;
 N GLOB,GLOB0 D GLOB
 Q:$G(GLOB0)=""
 I '$D(@$$^W4TABL@(GLOB0)) Q
 S @$$^W4MAIN("TMPARG")@("TBLNAME")=$$^%W1DICT("SLRTBLHR")
 S @$$^W4MAIN("TMPARG")@("KEYSIZE")=5
 S @$$^W4MAIN("TMPARG")@("KEYNAME")=$$^%W1DICT("EMPLID")
 S @$$^W4MAIN("TMPARG")@("NAME")=$$^%W1DICT("EMPLNAME")
 S @$$^W4MAIN("TMPARG")@("LEN")=16
 ;
 Q
 ;
D(PRM)
 N GLOB D GLOB
 I $G(PRM)="" Q $D(@GLOB)
 Q $D(@GLOB@(PRM))
 ;
COLDOP(STAM) ;
 N J F J=1:1 Q:'$D(@$$^W4MAIN("TMPARG")@("NAME"_J))
 Q (J-1)
 ;
VL(RKV)
 Q $G(@$$^W4MAIN("TMPARG")@(RKV))
 ;
NAME(J) ;
 I +$G(J)=0 S J=""
 Q $$VL("NAME"_J)
 ;
LEN(J) ;
 I +$G(J)=0 S J=""
 N LEN S LEN=$$VL("LEN"_J)
 I 'LEN S LEN=12
 Q LEN
 ;
TYP(J) ;
 I +$G(J)=0 S J=""
 N TYP S TYP=$$VL("TYP"_J)
 I TYP="" S TYP="E"
 Q TYP
 ;
BOOL(J) I $$TYP(J)="B" Q 1
 Q 0
 ;
TIME(J) I $$TYP(J)="T" Q 1
 Q 0
 ;
DATE(J) I $$TYP(J)="D" Q 1
 Q 0
 ;
GL(J) ;
 I +$G(J)=0 S J=""
 N GL S GL=$$VL("GL"_J)
 Q GL
 ;
VAL(N,J) ;
 N GLOB,VAL D GLOB
 D W4SP
 I $L($$SCR),$D(@W4SP@($$SCR,"GET",J)) Q @(@W4SP@($$SCR,"GET",J))
 ;
 I +$G(J)=0 Q $G(@GLOB@(N))
 Q $P($G(@GLOB@(N,1)),"\",J)
 ;
VALYES(N,J)
 I $$VAL(N,J) S SEL=1 Q 1
 I $$VAL(N,J)="k" S SEL=1 Q 1
 I $$VAL(N,J)=0 S SEL=1 Q 0
 I $$VAL(N,J)="l" S SEL=1 Q 0
 Q 0
 ;
VALDD(N,J)
 N VL S VL=$TR($$VAL(N,J),"./","")
 I VL'?6N Q ""
 Q $E(VL,1,2)
 ;
VALMM(N,J)
 N VL S VL=$TR($$VAL(N,J),"./","")
 I VL'?6N Q ""
 Q $E(VL,3,4)
 ;
VALYY(N,J)
 N VL S VL=$TR($$VAL(N,J),"./","")
 I VL'?6N Q ""
 Q $E(VL,5,6)
 ;
VALHR(N,J)
 N VL S VL=$TR($$VAL(N,J),":","")
 Q $E(VL,1,2)
 ;
VALMN(N,J)
 N VL S VL=$TR($$VAL(N,J),":","")
 Q $E(VL,3,4)
 ;
READONLY(N,J) ;
 I '$L($$SCR) Q 0
 N GLOB,VAL D GLOB
 D W4SP
 I $D(@W4SP@($$SCR,"GET",J,"OU")) Q 1
 Q 0
 ;
KEYSIZE(STAM) ;
 Q $$VL("KEYSIZE")
 ;
KEYNAME(STAM) ;
 I $L($G(MRKVZ(1,1))) Q MRKVZ(1,1)
 Q $$VL("KEYNAME")
 ;
TBLNAME(STAM)
 I $L($G(MRKVZ("KOT"))) Q MRKVZ("KOT")
 Q $$VL("TBLNAME")
 ;
INPUT(PRM) ;
 N CD,J,INP
 S CD=$P(PRM,";")
 S J=$P(PRM,";",2)
 ;
 S INP="&nbsp;"
 ;
 I $$BOOL(J) D  G EINP
 .S INP="<input id=""name"_CD_"dop"_J_""" type=""checkbox"""_$S($$VALYES(CD,J):" checked=""checked""",1:"")_" onChange=""OnChange('"_CD_"')"" />"
 ;
 I $$TIME(J) D  G EINP
 .S INP="<select id=""name"_CD_"dop"_J_"hr"" onChange=""OnChange('"_CD_"')"" >"
 .F I=0:1:23 D
 ..N NN S NN=$TR($J(I,2)," ",0)
 ..I NN=$$VALHR(CD,J) S SEL=1
 ..S INP=INP_"<option value="""_NN_""""_$S(+NN=+$$VALHR(CD,J):" selected=""selected""",1:"")_" >"_NN_"</option>"
 .S INP=INP_"</select>"
 .S INP=INP_"<select id=""name"_CD_"dop"_J_"mn"" onChange=""OnChange('"_CD_"')"" >"
 .F I=0:5:55 D
 ..N NN S NN=$TR($J(I,2)," ",0)
 ..I NN=$$VALMN(CD,J) S SEL=1
 ..S INP=INP_"<option value="""_NN_""""_$S(+NN=+$$VALMN(CD,J):" selected=""selected""",1:"")_" >"_NN_"</option>"
 .S INP=INP_"</select>"
 ;
 I $$DATE(J) D  G EINP
 .S SEL=1
 .N %W1DAT S %W1DAT("CHANGE")="OnChange('"_CD_"')"
 .S INP=$$STDT^%W1DAT("name"_CD_"dop"_J,"",$$VALDD(CD,J),$$VALMM(CD,J),$$VALYY(CD,J))
 ;
 I $$GL(J)="",'$$BOOL(J) D  G EINP
 .S SEL=1
 .S INP="<input id=""name"_CD_"dop"_J_""" type=""text"" size="""_$$LEN(J)_""" maxlength="""_$$LEN(J)_""" value="""_$$H2U^%L1FRM($$VAL(CD,J))_""" "_$S($$READONLY(CD,J):" readonly=""readonly""",1:"")_" onChange=""OnChange('"_CD_"')"" />&nbsp;"
 ;
 I $$GL(J)'="" D  G EINP
 .N GL S GL=$$GL(J) S:$E(GL)="^" GL=$E(GL,2,25)
 .S INP="<select dir="""_$S(GL["dev":"LTR",1:$$^%W1DIR)_""" id=""name"_CD_"dop"_J_""" onChange=""OnChange('"_CD_"')"" >"
 .N NN S NN="" F  S NN=$O(@$$^W4GL(GL)@(NN)) Q:NN=""  D
 ..N A S A=$G(^(NN))
 ..I NN=$$VAL(CD,J) S SEL=1
 ..S INP=INP_"<option value="""_NN_""""_$S(NN=$$VAL(CD,J):" selected=""selected""",1:"")_" >"_NN_" "_$S(GL["dev":" : "_A,1:$$H2U^%L1FRM(A))_"</option>"
 .S INP=INP_"</select>"
EINP ;
 Q INP
 ;
SCR(STAM)
 Q $$SCR^W4SPVIDK
 ;
SAVETABLES(STAM)
 Q 1
 ;
W4SP ;
 S W4SP="^[$$^W3MAIN]W4SP"
 Q
 ;
GET ;
 D W4SP
 S SCR=$$SCR,LSCR=$L(SCR)
 ;
 I LSCR,$D(@W4SP@(SCR,"GET"))#2 X @W4SP@(SCR,"GET")
 Q
 ;
SHULHAN3(CD,NM) ;
 S $P(@$$^W4GL("LKH")@(CD,2),"*",5)=NM D
 .I @$$^W4GL("SUGS")@(NM)="xa"!(@$$^W4GL("SUGS")@(NM)="BAR") D
 ..S @$$^W4GL("BAR")@(CD)=""
 Q
SHULHAN4(CD,NM) ;
 S $P(@$$^W4GL("LKH")@(CD,2),"*",7)=NM
 Q
 ;
LEVTB3(CD,NM) ;
 S $P(@$$^W4GL("NAME")@(CD),"\",1)=NM
 Q
LEVTB4(CD,NM) ;
 S $P(@$$^W4GL("NAME")@(CD),"\",2)=NM
 Q
LEVTB5(CD,NM) ;
 S @$$^W4GL("NAME")@(CD,11)=NM
 Q
GETMDP ;
 N GLOB D GLOB K @GLOB
 N N S N="" F  S N=$O(@$$^W4PRM@("MDP",N)) Q:N=""  D
 .S @GLOB@(N)=$P($G(@$$^W4PRM@("MDP",N)),"\",4)
 .S $P(@GLOB@(N,1),"\")=$P($G(@$$^W4PRM@("MDP",N)),"\",3)
 .S $P(@GLOB@(N,1),"\",2)=$P($G(@$$^W4PRM@("MDP",N)),"\",5)
 .S $P(@GLOB@(N,1),"\",3)=$P($G(@$$^W4PRM@("MDP",N)),"\",6)
 Q
 ;
MDP ;
 N GLOB D GLOB
 N PORTLP
 N N S N="" F  S N=$O(@GLOB@(N)) Q:N=""  D
 .S PORTLP=$P($G(@GLOB@(N,1)),"\") Q:PORTLP=""
 .S $P(@$$^W4PRM@("MDP",N),"\",1)=$$MDPS^W4MDP(PORTLP)
 .S $P(@$$^W4PRM@("MDP",N),"\",2)=$$MDPS1^W4MDP(PORTLP)
 .S $P(@$$^W4PRM@("MDP",N),"\",4)=$G(@GLOB@(N))
 .S $P(@$$^W4PRM@("MDP",N),"\",3)=PORTLP
 .S $P(@$$^W4PRM@("MDP",N),"\",5)=$P($G(@GLOB@(N,1)),"\",2)
 .S $P(@$$^W4PRM@("MDP",N),"\",6)=$P($G(@GLOB@(N,1)),"\",3)
 K @GLOB
 Q
 ;
GETMDPH ;
 N GLOB D GLOB K @GLOB
 N N,I S N="",I=0
 F  S N=$O(@$$^W4GL("PLUK")@(N)) Q:N=""  D
 .S I=I+1,@GLOB@(I)=$G(@$$^W4GL("PLUK")@(N))
 .S $P(@GLOB@(I,1),"\")=N
 .S $P(@GLOB@(I,1),"\",2)=$G(@$$^W4GL("PLUK")@(N,"LP"))
 .S $P(@GLOB@(I,1),"\",3)=$G(@$$^W4GL("PLUK")@(N,"HSB"))
 .S $P(@GLOB@(I,1),"\",4)=$G(@$$^W4GL("PLUK")@(N,"BIT"))
 .S $P(@GLOB@(I,1),"\",5)=$G(@$$^W4GL("PLUK")@(N,"HNH"))
 .S $P(@GLOB@(I,1),"\",6)=$G(@$$^W4GL("PLUK")@(N,"MZM"))
 Q
 ;
MDPH ;
 N GLOB D GLOB
 N N,A,KUP,PORT,PORTLP
 N P S P=$G(@$$^W4GL("PLUK"))
 M @$$^W4GL("PLUK0")=@$$^W4GL("PLUK")
 K @$$^W4GL("PLUK")
 S N="" F  S N=$O(@GLOB@(N)) Q:N=""  D
 .S KUP=$G(^(N))
 .S A=$G(^(N,1))
 .S PORT=$P(A,"\",1) Q:'PORT
 .S @$$^W4GL("PLUK")@(PORT)=KUP
 .S PORTLP=$P(A,"\",2)
 .S @$$^W4GL("PLUK")@(PORT,"LP")=PORTLP
 .S @$$^W4GL("PLUK")@(PORT,"LP","SUG")=$$MDPS^W4P(PORTLP)
 .S @$$^W4GL("PLUK")@(PORT,"HSB")=$P(A,"\",3)
 .S @$$^W4GL("PLUK")@(PORT,"BIT")=$P(A,"\",4)
 .S @$$^W4GL("PLUK")@(PORT,"HNH")=$P(A,"\",5)
 .S @$$^W4GL("PLUK")@(PORT,"MZM")=$P(A,"\",6)
 ;
 S @$$^W4GL("PLUK")=P
 K @GLOB
 Q
 
