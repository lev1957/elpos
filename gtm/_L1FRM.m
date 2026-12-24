%L1FRM ; [ 30.09.26 13:59 ] [ 30.06.26 10:01 ] [ 26.10.25 07:45 ] 
PRS(%TXT,%MKT,%RZD) ;
 N %I,%NM F %I=1:1:$L(%MKT,%RZD) S %NM=$P(%MKT,%RZD,%I) I %NM'?.P S @%NM=$$SPA($P(%TXT,%RZD,%I))
 Q
SET1(%MKT,%VRB,%RZD) ;
 N %I,%NM F %I=1:1:$L(%MKT,%RZD) S %NM=$P(%MKT,%RZD,%I) I %NM'?.P,$D(@%NM) S $P(@%VRB,%RZD,%I)=@%NM
 Q
SET(%VR1,%STR1,%RZD1,%VR2,%STR2,%RZD2) ;
 N %I,%NM,%L1FRM
 F %I=1:1:$L(%STR1,%RZD1) D
 .S %NM=$P(%STR1,%RZD1,%I) I %NM'?.P S %L1FRM("SET",%NM)=$P($G(%VR1),%RZD1,%I)
 F %I=1:1:$L(%STR2,%RZD2) D
 .S %NM=$P(%STR2,%RZD2,%I) I %NM'?.P,$D(%L1FRM("SET",%NM)) D
 ..S $P(@%VR2,%RZD2,%I)=%L1FRM("SET",%NM)
 Q
HBR(TXT,LN) ;
 I $G(%ENGLISH),TXT'?.P.N1"."1N.N S TXT=$E(TXT,1,LN)_$J("",LN-$L(TXT)) Q TXT
 S TXT=$J($E(TXT,$L(TXT)-LN+1,$L(TXT)),LN) Q TXT
ENG(TXT,LN) ;
 S TXT=$E(TXT,1,LN)_$J("",LN-$L(TXT)) Q TXT
FMTENG(TXT)
 N TX S TX=$E(TXT)_$$FUNC^%LCASE($E(TXT,2,1000))
 Q TX
NULL(TXT) ; --------- DELETE LEADING ZEROES
 N I F I=1:1:$L(TXT)+1 Q:$E(TXT,I)'=0
 S TXT=$E(TXT,I,255) Q TXT
CENTR(TXT,LN) ;
 I '$G(LN) S LN=$$WD
 N RV S RV=LN-$L(TXT)\2+$L(TXT)
 S TXT=$J(TXT,RV)_$J("",LN-RV)
 Q TXT
 ;
CENTRB(TXT,LN) ;---- CENTER FOR BIG LETEERS
 I '$G(LN) S LN=$$WD
 S LN=LN\2
 Q $J("",(LN-$L(TXT))\2)_TXT
 ;;Q $J("",LN-($L(TXT)*2)\4)_TXT
 ;;Q $J("",(29-$L(TXT))\2)_TXT
SPR(TXT) ;      ---- CLEAR RIGHT SPACE
 N I F I=$L(TXT):-1:0 Q:$E(TXT,I)'=" "
 S TXT=$E(TXT,1,I) Q TXT
SPL(TXT) ;      ---- CLEAR LEFT SPACE
 N I F I=1:1:$L(TXT)+1 Q:$E(TXT,I)'=" "
 S TXT=$E(TXT,I,$L(TXT)) Q TXT
SPA(TXT) ;      ---- CLEAR RIGHT & LEFT SPACE
 S TXT=$$SPL(TXT) S TXT=$$SPR(TXT) Q TXT
SPC(TXT) ;     TXT --> T X T
 N I,TXT1 S TXT1="" F I=1:1:$L(TXT) S TXT1=TXT1_$E(TXT,I)_" "
 S TXT=TXT1 Q TXT
SP1(TXT) ;TXT   TXT -> TXT TXT
 N I,TXT1,FL S TXT1="",FL=1 F I=1:1:$L(TXT) D
 .S FL=$S($E(TXT,I)=" ":FL-1,1:2) S:FL<0 FL=0
 .I FL S TXT1=TXT1_$E(TXT,I)
 Q TXT1
NUM(TXT) ;      ---- CLEAR RIGHT SPACE
 N TX S TX=""
 N I F I=1:1:$L(TXT) I $E(TXT,I)?1N S TX=TX_$E(TXT,I)
 Q TX
L(ST,%D1,%D2) ;-- LENGTH OF LINE (B+N), %D1'=%D2
 N L,N,%I,ST1 S L=0
 I %D1=%D2 D  Q L
 .F %I=1:1:$L(ST,%D1)  S L=L+($L($P(ST,%D1,%I))*$S(%I#2:1,1:2))
 S L=$L($P(ST,%D1)),%I=2,N=""
L1 S ST1=$P(ST,%D1,%I) I $L(ST1)=0 Q L
 S ST1=$P(ST1,%D2)
 S L=L+($L(ST1)*2)+$L($P($P(ST,%D2,%I),%D1))
 S %I=%I+1 G L1
 ;
LTX(TX) ;
 N SM,LTX,PRB S LTX=0,PRB=0
 N J,J1,J2 F J=1:1:$L(TX) D
 .F J1="B","BB" D  Q
 ..I $G(%MDP(J1))'="",$E(TX,J,J+$L(%MDP(J1))-1)=%MDP(J1) S PRB=1,J=J+$L(%MDP(J1))
 .F J1="N" D  Q
 ..I $G(%MDP(J1))'="",$E(TX,J,J+$L(%MDP(J1))-1)=%MDP(J1) S PRB=0,J=J+$L(%MDP(J1))
 .N PRM S PRM=0
 .F J2="" F  S J2=$O(%MDP(J2)) Q:J2=""  D
 ..I J2="B"!(J2="BB")!(J2="N") Q
 ..I $G(%MDP(J2))'="",$E(TX,J,J+$L(%MDP(J2))-1)=%MDP(J2) S J=J+$L(%MDP(J2)),PRM=1
 .Q:PRM
 .I $E(TX,J)="" Q
 .I J>$L(TX) Q
 .I PRB S LTX=LTX+2 Q
 .S LTX=LTX+1
 Q LTX
 ;
 ;
RPL(TXT,%S1,%S2) ;  --- %S1 --> %S2
 N TXT1,I S TXT1="" I %S1="" Q TXT
 F I=1:1:$L(TXT,%S1) S TXT1=TXT1_$P(TXT,%S1,I)_$S($P(TXT,%S1,I,255)[%S1:%S2,1:"")
 Q TXT1
RPLA(%TXT,%ARR,%DLM1,%DLM2) ; %TXT[(DLM1+SUBSTR+DLM2) -->- %ARR(<SUBSTR>)
 N TXT1,TXT2,TXT3,I,IND S TXT1=%TXT,I=1 I %TXT="" Q TXT1
 I %TXT'[%DLM1!(%TXT'[%DLM2)!($D(@%ARR)<10) Q TXT1
 S TXT1=$P(%TXT,%DLM1)
RPLA1 S IND=$P($P(%TXT,%DLM1,I+1),%DLM2),TXT3=$P($P(%TXT,%DLM2,I+1),%DLM1)
 I IND'="",$D(@%ARR@(IND)) S TXT1=TXT1_@%ARR@(IND)_TXT3
 E  S TXT1=TXT1_%DLM1_IND I $L(%TXT,%DLM2)>I S TXT1=TXT1_%DLM2_TXT3
 S I=I+1 I $L(%TXT,%DLM1)'>I Q TXT1
 G RPLA1
 ;
CLRDLM(%TXT,%DLM1,%DLM2) ; %TXT[(DLM1+SUBSTR+DLM2) -->- %TXT WITHOUT SUBSTR
 N %TXT1,%TXT2,%TXT3,I S I=1,%TXT1="",%TXT2="",%TXT3=""
CLRDLM1 I %TXT'[%DLM2!(%TXT'[%DLM1) S %TXT1=%TXT1_%TXT G ECLRDLM
 S %TXT2=$P(%TXT,%DLM1)
 I '$L($P(%TXT,%DLM1,2,255)) S %TXT1=%TXT1_%TXT2_$S(%TXT[%DLM1:%DLM1,1:"") G ECLRDLM
 S %TXT=%DLM1_$P(%TXT,%DLM1,2,255)
 ;
 I %TXT[%DLM1,%TXT[%DLM2 S %TXT3=$P(%TXT,%DLM2,2)
 I %TXT[%DLM2,%TXT[%DLM1 S %TXT=$P(%TXT,%DLM2,2,255)
 I %TXT3[%DLM1 S %TXT3=$P(%TXT3,%DLM1)
 I $L(%TXT3) S %TXT=$P(%TXT,%TXT3,2,255)
 ;;I '$L($P(%TXT,%DLM1,3,255)) S %TXT1=%TXT1_%TXT2_%TXT3 G ECLRDLM
 ;;S %TXT=%DLM1_$P(%TXT,%DLM1,3,255)
 ;
 S %TXT1=%TXT1_%TXT2_%TXT3
 I (%TXT2=""&(%TXT3=""))!(%TXT="") G ECLRDLM
 G CLRDLM1 
ECLRDLM ;
 Q %TXT1
 ;
CLWEB(TXT) ;
 N TXT1 S TXT1=$$RPL(TXT,"%","$1$")
 S TXT1=$$RPL^%L1FRM(TXT1," ","%20")
 S TXT1=$$RPL(TXT1,"""","%22")
 S TXT1=$$RPL(TXT1,"#","%23")
 S TXT1=$$RPL(TXT1,"\","%5C")
 S TXT1=$$RPL(TXT1,"/","%2F")
 S TXT1=$$RPL(TXT1,"~","%7E")
 S TXT1=$$RPL(TXT1,"'","%27")
 S TXT1=$$RPL(TXT1,"`","%60")
 S TXT1=$$RPL(TXT1,"+","%2B")
 S TXT1=$$RPL(TXT1,"&","%26")
 S TXT1=$$RPL(TXT1,"=","%3D")
 S TXT1=$$RPL(TXT1,";","%3B")
 S TXT1=$$RPL(TXT1,":","%3A")
 S TXT1=$$RPL(TXT1,",","%2C")
 S TXT1=$$RPL(TXT1,"(","%28")
 S TXT1=$$RPL(TXT1,")","%29")
 Q TXT1
 ;
CNWEB(TXT) ;
 N TXT1 S TXT1=$$RPL(TXT,"$1$","%")
 S TXT1=$$RPL^%L1FRM(TXT1,"%25","%")
 S TXT1=$$RPL^%L1FRM(TXT1,"%20"," ")
 S TXT1=$$RPL(TXT1,"%22","""")
 S TXT1=$$RPL(TXT1,"%23","#")
 S TXT1=$$RPL(TXT1,"%5C","\")
 S TXT1=$$RPL(TXT1,"%2F","/")
 S TXT1=$$RPL(TXT1,"%7E","~")
 S TXT1=$$RPL(TXT1,"%27","'")
 S TXT1=$$RPL(TXT1,"%60","`")
 S TXT1=$$RPL(TXT1,"%2B","+")
 S TXT1=$$RPL(TXT1,"%26","&")
 S TXT1=$$RPL(TXT1,"%3D","=")
 S TXT1=$$RPL(TXT1,"%3A",":")
 S TXT1=$$RPL(TXT1,"%3B",";")
 S TXT1=$$RPL(TXT1,"%2C",",")
 S TXT1=$$RPL(TXT1,"%3F","?")
 S TXT1=$$RPL(TXT1,"%60","`")
 S TXT1=$$RPL(TXT1,"%28","(")
 S TXT1=$$RPL(TXT1,"%29",")")
 ;
 N J F J=1:1:$L(TXT1)  Q:$E(TXT1)'="?"  S TXT1=$E(TXT1,2,$L(TXT1))
 Q TXT1
 ;
CLWEBKV(TXT) ;
 N TXT1 S TXT1=$$RPL(TXT,"""","\""")
 S TXT1=$$RPL(TXT1,"'","\'")
 Q $$^W4CLWTXT(TXT1)  ; --- 29/12/21 - $$CLWEB
 ;
CLHT(OU)
 N I,OU1 S OU1="" F I=1:1:$L(OU,"<E>")  D
 .I (I#2) S OU1=OU1_$$CLHTML($P(OU,"<E>",I)) Q
 .S OU1=OU1_$P(OU,"<E>",I)
 Q OU1
 ;
CLHTML(TXT) ;
 N TXT1
 I '$D(H2UG) D
 .S TXT1=$$RPL(TXT,"""","&#34;")
 .S TXT1=$$RPL(TXT1,"'","&#39;")
 I $D(H2UG) D
 .S TXT1=$$RPL(TXT,"""","\u0022")
 .S TXT1=$$RPL(TXT1,"'","\u0027")
 Q TXT1
 ;
CLEAR(V) ;
 N V0,J S V0=""
 S V=$TR(V,"?","")
 F J=1:1:$L(V)  I $A(V,J)>31,$A(V,J)<127 S V0=V0_$E(V,J)
 Q V0
 ;
ESC(TXT,ESCY) ;
 N TXT1,I,X S I=1,TXT1="",X=1,TXT=TXT_" "
ESC1 F I=I:1:$L(TXT) Q:$E(TXT,I)'=" "
 I I=$L(TXT) Q TXT1
 S TXT1=TXT1_$C(27,91)_ESCY_";"_I_"H"
 S X=I
 F I=I:1:$L(TXT) Q:$E(TXT,I)=" "
 D ESC2 I I=$L(TXT) Q TXT1
 S X=I G ESC1
ESC2 S TXT1=TXT1_$E(TXT,X,I-($E(TXT,I)=" "))
 Q
 ;
H2UG(TXT) ;
 N H2UG S H2UG=""
 I $$^%W1LNG'="H" Q $$CLHT(TXT)
 I $$^%W1LNG="R" Q $$CLHT($$R2U(TXT))
 I $$^%W1LNG'="H" Q $$CLHT(TXT)
 N OU,OU1,I S OU=$$^%W1H2U(TXT),OU1=""
 ;
 N J F J=96:1:122 D
 .N SMB S SMB=$$FUNC^%DH(J+1392)
 .S SMB=$E(SMB,$L(SMB)-3,$L(SMB))
 .S H2U($C(J))="\u"_SMB
 ;
 F I=1:1:$L(OU,"<E>")  D
 .I (I#2) S OU1=OU1_$$CLHT($$H2U1($P(OU,"<E>",I))) Q
 .S OU1=OU1_$P(OU,"<E>",I)
 Q OU1
 ;
 ;
H2U(TXT,WIN,NOTRG) ;
 I $G(TXT)="" Q ""
 S TXT=$$CNWEB^%L1FRM(TXT)
 I $$^%W1LNG="R" Q $$CLHT($$R2U(TXT))
 I $$^%W1LNG'="H" Q $$CLHT(TXT)
 ;
 I $G(NOTRG) G H2UMET
 I $$GETP^%W1PRM("ELPOS"),$$SUPER^W3PRM!$$TAW^W4PRM,$E(TXT)'="_" D
 .S TXT=$$RPL(TXT,"ogley","dtew")
 .S TXT=$$RPL(TXT,"zepgley","zetew")
 .S TXT=$$RPL(TXT,"xvln","(z)i`tew")
 .S TXT=$$RPL(TXT,"mixvln","mi`tew")
 ;
 I $$GETP^%W1PRM("ELPOS"),$$SUPER^W3PRM D
 .S TXT=$$RPL(TXT,"dcrqn","zepg")
 ;
H2UMET ; 
 I TXT["%60" S TXT=$$RPL(TXT,"%60","`")
 N OU,OU1,I S OU=$$^%W1H2U(TXT),OU1=""
 N H2U
 N J F J=96:1:122 S H2U($C(J))="&#"_(J+1392)_";"
 I $G(WIN) K H2U F J=224:1:250 S H2U($C(J))="&#"_(J+1392-128)_";"
 F I=1:1:$L(OU,"<E>")  D
 .I (I#2) S OU1=OU1_$$CLHT($$H2U1($P(OU,"<E>",I))) Q
 .S OU1=OU1_$P(OU,"<E>",I)
 Q OU1
 ;
H2U1(O) ;
 N O1 S O1=""
 N I F I=1:1:$L(O) D
 .S O1=O1_$S($D(H2U($E(O,I))):H2U($E(O,I)),1:$E(O,I))
 Q O1
 ;
U2H(ST) ;
 N ST1,IND
 I $E(ST)="?" S ST=$E(ST,2,255)
 I $A(ST)=$C(160) S ST=$E(ST,2,255)
 N FL S FL=0,ST1=ST,IND=""
 D
 .S ST1=""
 .N J F J=1:1:$L(ST) D
 ..I $E(ST,J)="&",$E(ST,J+1)="#" S FL=1,J=J+1 Q
 ..I FL,$E(ST,J)=";" S FL=0 S:IND>1392&(IND<(1392+123)) ST1=ST1_$C(IND-1392) S IND="" Q
 ..I FL S IND=IND_$E(ST,J) Q
 ..S ST1=ST1_$E(ST,J)
 .;;S ST1=$$INV^%L1FRM(ST1)
 I FL S:IND>1392&(IND<(1392+123)) ST1=ST1_$C(IND-1392)
 Q ST1
 ;
R2U(TXT)
 N I,J,M1,M2,SMB,SMB1,SMB2,TXT1,LNG S M2="",TXT1=""
 S M1="A,B,V,G,D,E,J,Z,I,!I,K,L,M,N,O,P,R,S,T,U,F,H,C,!04,!06,!S,!T,Y,!M,!E,!U,!A"
 S M1=M1_",a,b,v,g,d,e,j,z,i,!i,k,l,m,n,o,p,r,s,t,u,f,h,c,!4,!6,!s,!t,y,!m,!e,!u,!a"
 F I=1040:1:1103 S M2=M2_I_","
 S TXT1="",LNG=0
 F I=1:1:$L(TXT) D
 .S SMB=$E(TXT,I),SMB1="",SMB2=""
 .I SMB="!" D
 ..S SMB1=$E(TXT,I+1)
 ..I SMB1="0"!(SMB1="%") S SMB2=$E(TXT,I+2)
 ..I SMB1="%" S LNG=1-LNG,SMB=SMB2
 ..E  S SMB=SMB_SMB1_SMB2
 .N OK S OK=0
 .I 'LNG F J=1:1:$L(M1,",") I $P(M1,",",J)=SMB S TXT1=TXT1_"&#"_$P(M2,",",J)_";",OK=1 Q
 .I 'OK S TXT1=TXT1_SMB
 .I SMB2'="" S I=I+2 Q
 .I SMB1'="" S I=I+1 Q
 Q TXT1
 ;
WDOP(TXT,DL) ;
 Q $J(TXT,DL)
 ;;Q $$RPL^%L1FRM($J(TXT,DL)," ","%20")
 ;
INV(TXT) ;
 N TXT1,I S TXT1="" F I=1:1:$L(TXT) S TXT1=$E(TXT,I)_TXT1
 Q TXT1
 ;
INVD(TXT,D1,D2) ;
 I $G(D2)="" S D2=D1
 N TXT1,I S TXT1="" F I=1:1:$L(TXT,D1) S TXT1=$P(TXT,D1,I)_D2_TXT1
 Q $E(TXT1,1,$L(TXT1)-1)
 ;
INVH(TXT) ;
 N DIR,N S DIR=$$^%W1DIR
 I $G(DIR)="LTR" Q TXT
 Q $$^%W1H2U(TXT)
 ;
 N I,J,HB,W,TXT1
 S TXT1=""
 N DMLS S DLMS="=-)(*&^%$#@!\[]';?><|"
 N J F J=1:1:$L(DLMS) S TXT=$$RPL^%L1FRM(TXT,$E(DLMS,J)," "_$E(DLMS,J)_" ")
 N I F I=1:1:$L(TXT," ") D
 .S W=$P(TXT," ",I)
 .S HB=0 F J=1:1:$L(W) I $$INVHB($A($E(W,J))) S HB=1 Q
 .S TXT1=$S(HB:$$INV(W),1:W)_" "_TXT1
 N J F J=1:1:$L(DLMS) S TXT1=$$RPL^%L1FRM(TXT1," "_$E(DLMS,J)_" ",$E(DLMS,J))
 Q $$SPA(TXT1)
 ;
INVHBW(TXT) ;
 N TXT1,TXT2,I,I1,A,B,TS0,TS1,TSS,HB,HB0
 S HB=0,HB0=0 S TXT0=""
 F I=1:1:$L(TXT) Q:$A($E(TXT,I))>95
 S TXT0=$E(TXT,1,I-1),TXT=$E(TXT,I,$L(TXT))
 S I=0,TXT1="",TXT2="" D ^%L1TS
INVHBW1 S I=I+1 I I>$L(TXT) D INVHBW2 G INVHBWE
 S A=$A($E(TXT,I))
 ;I $$INVEN(A) S HB0=HB,HB=0
 I '$$INVHB(A) S HB0=HB,HB=0
 I $$INVHB(A) S HB0=HB,HB=1
 I A>31&(A<48)!(A=58)!(A=124) D
 .F I1=I+1:1 Q:$E(TXT,I1)'=" "
 .;I $$INVEN($A($E(TXT,I1))) S HB=0 Q
 .I '$$INVHB($A($E(TXT,I1))) S HB=0 Q
 .I $$INVHB($A($E(TXT,I1))) S HB=1
 I HB0'=HB,HB,$L(TXT2) S TXT1=$C(A)_TXT2_TXT1 S TXT2="" G INVHBW1
 I HB0'=HB,'HB,$L(TXT2) S TXT1=$C(A)_TXT2_TXT1 S TXT2="" G INVHBW1
 I HB S TXT2=$C(A)_TXT2 G INVHBW1
 S TXT2=TXT2_$C(A) G INVHBW1
INVHBWE Q $TR(TXT1,TS0,TS1)
 ;
INVHBW2 N I2 S HB=0 F I2=1:1:$L(TXT2) I $$INVHB($A($E(TXT2,I2))) S HB=1 Q
 I $L(TXT2),'HB S TXT1=TXT0_TXT1_TXT2 S TXT2="" Q
 I $L(TXT2),HB S TXT1=TXT0_TXT2_TXT1 S TXT2=""
 Q
 ;
INVEN(A) ;
 I A>47&(A<58)!(A>64&(A<91))!(A=124) Q 1
 Q 0
 ;
INVHB(A) I A>95&(A<123) Q 1
 I A>127&(A<155) Q 1
 I A>223&(A<251) Q 1
 Q 0
 ;
INVEH(TXT) ;
 N A S A=$$SPL(TXT)
 Q A_$J("",$L(TXT)-$L(A))
 ;
CLST(ST,%B,%N) ;
 S %PRW1=0
 I '$D(%LIGHT1) D ^%L1C
 I '$D(TSS)!'$D(TS0) D ^%L1TS
 I ST[%CLI S ST=$$RPL^%L1FRM(ST,%CLI,%B),%PRW1=1
 I ST[($C(27,91,48,109)) S ST=$$RPL^%L1FRM(ST,$C(27,91,48,109),%N) S %PRW1=0
 I ST[$TR($C(27,91,48,109),TS0,TSS) S ST=$$RPL^%L1FRM(ST,$TR($C(27,91,48,109),TS0,TSS),%N) S %PRW1=0
 I ST[$TR(%CLI,TS0,TSS) S ST=$$RPL^%L1FRM(ST,$TR(%CLI,TS0,TSS),%B),%PRW1=1
 I ST[$TR($C(27,91,48,109),TS0,TSS) S ST=$$RPL^%L1FRM(ST,$TR($C(27,91,48,109),TS0,TSS),%N) S %PRW1=0
 I ST[%CL0,%CL0'="" S ST=$$RPL^%L1FRM(ST,%CL0,"")
 I ST[$TR(%CL0,TS0,TSS),%CL0'="" S ST=$$RPL^%L1FRM(ST,$TR(%CL0,TS0,TSS),"")
 I ST[%HBR S ST=$$RPL^%L1FRM(ST,%HBR,"")
 I ST[%ENG S ST=$$RPL^%L1FRM(ST,%ENG,"")
 I ST[%LIGHT1 S ST=$$RPL^%L1FRM(ST,%LIGHT1,"")
 I ST[$TR(%LIGHT1,TS0,TSS) S ST=$$RPL^%L1FRM(ST,$TR(%LIGHT1,TS0,TSS),"")
 I %PRW1 S ST=ST_%N S %PRW1=0
 Q ST
 ;
CLA(ST) ;--- >64,<122
 N ST1,%I S ST1="" F %I=1:1:$L(ST) I $A($E(ST,%I))'<32,$A($E(ST,%I))'>122 S ST1=ST1_$E(ST,%I)
 Q ST1
 ;
MC(%ST1,%D1,%ST2,%D2) ;-- PECHAT LEFI MACKET
 N %MP,%I,%ST3 S %ST3=" "
 F %I=1:1:$L(%ST1,%D1)  S %RV=$P(%ST1,%D1,%I) S %ST3=%ST3_$J(%RV,$L($P(%ST2,%D2,%I+1)))_" "
 Q $E(%ST3,1,$L(%ST3)-1)
 ;
MCH(%ST1,%D1,%ST2,%D2) ; -- PECHAT LEFI MACKET (AFUH)
 N %MP,%I,%ST3 S %ST3=" "
 F %I=1:1:$L(%ST1,%D1)  S %RV=$P(%ST1,%D1,$L(%ST1,%D1)-%I+1) S %ST3=%ST3_$$HBR^%L1FRM(%RV,$L($P(%ST2,%D2,%I+1)))_" "
 Q $E(%ST3,1,$L(%ST3)-1)
 ;
FNDARR(%REF,%VL,%PR) ;
 S %IND=""
 N %N,%OK S %N="",%OK=0 F  S %N=$O(@%REF@(%N)) Q:%N=""  D  Q:%OK
 .I '$G(%PR),@%REF@(%N)=%VL S %OK=1 Q
 .I '$G(%PR),@%REF@(%N)[%VL S %OK=1 Q
 I %OK S %IND=%N
 Q %OK_"\"_%IND
 ;
DLG(%FRAZA,%DLG) ;------------ %FRAZA --> %CHAST(1-%KSS) LEFI %DLG
 I '$G(%NR) S %NR=1
 N %I,%POZ K %CHAST(%NR)
 S %I=0 G DELGEND1:$L(%FRAZA)'>%DLG
DELGC F %POZ=$L(%FRAZA)-%DLG+1:1:$L(%FRAZA) G DLG1:",:;?-  "[$E(%FRAZA,%POZ)
 S %I=%I+1,%CHAST(%NR,%I)="-"_$E(%FRAZA,$L(%FRAZA)-%DLG+2,$L(%FRAZA)),%FRAZA=$E(%FRAZA,1,$L(%FRAZA)-%DLG+1) G DELGEND1
DLG1 S %I=%I+1,%CHAST(%NR,%I)=$J($E(%FRAZA,%POZ,$L(%FRAZA)),%DLG)
 S %FRAZA=$E(%FRAZA,1,%POZ-1)
DELGEND1 G:$L(%FRAZA)>%DLG DELGC
 S %KSS=%I+1
 S %CHAST(%NR,%KSS)=$J(%FRAZA,%DLG)
 I %CHAST(%NR,%KSS)["<B>" D
 .N %DLM S %DLM="<B>"
 .N %A S %A=%CHAST(%NR,%KSS)
 .N %J,%A1,%A2 S %A1=$P(%A,%DLM)
 .F %J=2:2:$L(%A,%DLM) D
 ..S %A2=$P(%A,%DLM,%J)
 ..S %A1=%A1_$C(27,45,2)_%A2_$C(27,45,0)_$P(%A,%DLM,%J+1)
 .S %CHAST(%NR,%KSS)=%A1
 Q
 ;
DLGE(%FRAZA,%DLG) ;------------ %FRAZA --> %CHAST(1-%KSS) LEFI %DLG
 N %SM,%RZD S %RZD=",:;?-  "
 I '$G(%NR) S %NR=1
 N %I,%POZ,%J,%K K %CHAST(%NR) S %K=1
 S %I=0 I $L(%FRAZA)'>%DLG S %CHAST(1,1)=$$ENG(%FRAZA,%DLG) Q
 F %J=1:1:$L(%FRAZA) Q:$E(%FRAZA,%J)'=" "  S %K=%K+1
 S %FRZ=$E(%FRAZA,%K,%K+%DLG-1)
 I %RZD[$E(%FRAZA,%K+%DLG) S %POZ=$L(%FRZ) G DLGE2
DLGE1 F %POZ=$L(%FRZ):-1:1 G DLGE2:%RZD[$E(%FRZ,%POZ)
DLGE2 ;
 I %POZ=1 S %POZ=$L(%FRZ)
 S %SM=0
 I %RZD[$E(%FRZ,%POZ) S %POZ=%POZ-1,%SM=1
 S %I=%I+1,%CHAST(%NR,%I)=$$ENG($E(%FRZ,1,%POZ),%DLG)
 S %K=%K+%POZ+%SM Q:%K>$L(%FRAZA)
 I $E(%FRAZA,%K)=" " S %K=%K+1
 ;;F %J=%K:1:$L(%FRAZA) Q:$E(%FRAZA,%J)'=" "  S %K=%K+1
 S %FRZ=$E(%FRAZA,%K,%K+%DLG-1)
 I %K+%DLG>$L(%FRAZA) D  Q
 .S %I=%I+1,%CHAST(%NR,%I)=$$ENG(%FRZ,%DLG)
 I %RZD[$E(%FRAZA,%K+%DLG) S %POZ=$L(%FRZ) G DLGE2
 G DLGE1
 ;
H2J(ST) ;
 S ST=$$CNWEB(ST)
 N ST1,IND
 N FL S FL=0,ST1=ST,IND=""
 S ST=$$H2U(ST)
 D
 .S ST1=""
 .N J F J=1:1:$L(ST) D
 ..I $E(ST,J)="&",$E(ST,J+1)="#" S FL=1,J=J+1 Q
 ..I $E(ST,J)="<",$E(ST,J+1)=">" S ST1=ST1_"<>",J=J+1 Q
 ..I $E(ST,J)=">",$E(ST,J+1)="<" S ST1=ST1_"<>",J=J+1 Q
 ..I FL,$E(ST,J)=";" S FL=0 S ST1=ST1_IND_"," S IND="" Q
 ..I FL S IND=IND_$E(ST,J) Q
 ..S ST1=ST1_$A($E(ST,J))_","
 I $E(ST1,$L(ST1))="," S ST1=$E(ST1,1,$L(ST1)-1)
 Q ST1
 ;
MIN2HR(DAKOT) ;
 Q $$DOP(DAKOT\60)_":"_$$DOP(DAKOT#60)
 ;
DOP(TM,DL) ;
 I '$G(DL) S DL=2
 Q $TR($J(TM,DL)," ",0)
 ;
DCD(A) ;
 I '$D(TSS) D ^%L1TS
 N J,B,CHR
 S B="",J=0
DCDC S J=J+1 I J>$L(A) G DCDE
 S CHR=$A(A,J)
 I CHR'=215 D  G DCDC
 .S B=B_$C(CHR)
 S J=J+1 I J>$L(A) G DCDE
 S CHR=$A(A,J)
 S B=B_$C(CHR-16)
 G DCDC
DCDE ;
 S B=$$SPA(B)
 S B=$TR(B,TSS,TS0)
 Q $$^%W1H2U(B)
 ;
COUPLE(PRM,DLM) ;
 I $G(DLM)="" S DLM=";"
 N A,B,COUPL,I
 F I=1:1:$L(PRM,DLM)-1 D
 .S COUPL=$P(PRM,DLM,I)
 .S A=$P(COUPL,"=") Q:A=""
 .S B=$P(COUPL,"=",2)
 .S @A=B
 Q
ISCODE(TXT) ;
 I $G(TXT)="" Q 0
 N OK S OK=1
 N NMB S NMB=0
 N J,SMB F J=1:1:$L(TXT) D  Q:'OK
  .S SMB=$A(TXT,J)
  .I SMB<45 S OK=0 Q
  .I SMB>57&(SMB<65) S OK=0 Q
  .I SMB>47&(SMB<58) S NMB=1
  .I SMB>90&(SMB<97) S OK=0 Q
  .I SMB>122 S OK=0 Q
 ;
 I 'NMB S OK=0
 Q OK
 ;
CLRCOUPLE(TXT,BG,FIN)
 N TX S POS=0,TX=""
CCC S POS1=$F(TXT,BG,POS) I 'POS1 S TX=TX_$E(TXT,POS,800) G ECC
 S TX=TX_$E(TXT,POS,POS1-$L(BG)-1)
 S POS=POS1
 S POS2=$F(TXT,FIN,POS)
 I 'POS2 S TX=TX_$E(TXT,POS,800) G ECC
 S POS=POS2
 G CCC
ECC Q TX
 ;
NBSP(COL)
 N NBSP,%I S NBSP="" F %I=1:1:COL S NBSP=NBSP_"&nbsp;"
 Q NBSP
 ;
SHOWCARD(CARD,FULL) ; 
 N CARDV S CARDV="" 
 I CARD["..." Q "..."_$P(CARD,"...",2,10)
 I CARD["***" Q "***"_$P(CARD,"***",2,10)
SHOWCARD1 S CARD=$TR(CARD,"-","")
 S CARDV=$E(CARD,$L(CARD)-3,$L(CARD))_$S($L(CARDV):"-"_CARDV,1:"")
 I '$G(FULL) Q "..."_CARDV
 S CARD=$E(CARD,1,$L(CARD)-4) 
 I $L(CARD)>3 G SHOWCARD1 
 I $L(CARD)>0 Q CARD_"-"_CARDV 
 I $E(CARDV)="-" S CARDV=$E(CARDV,2,$L(CARDV))
 Q CARDV 
 ;
ZPT(NUM) ; 
 N R,R1 S R=$R
 ;;I $G(^P1PRM("NOZPT")) S:$D(@R) R1="" Q NUM
 I NUM'["." Q NUM
 N L S L=$L(NUM)
 S NUM=$$SPA(NUM)
 N A,A1,A2,B S A1=""
 S A=$P(NUM,".") 
 S B=$P(NUM,".",2)
 ;;S:$D(@R) R1=""
ZPT1 S A2=$E(A,$L(A)-2,$L(A))
 S A1=$S(A1="":A2,A2:A2_","_A1,1:A2_A1)
 S A=$E(A,1,$L(A)-3)
 I '$L(A),$L(B) Q $J(A1_"."_B,L)
 I '$L(A),'$L(B) Q $J(A1,L)
 G ZPT1
 ;
ZPTN(NUM) ; 
 S NUM=$G(NUM)
 Q $$ZPT($J(NUM,2,2)) 
 ;
WD(STAM) ; 
 Q 39 
 ;
TEL(TEL) ; 
 I $G(TEL)="" Q TEL 
 I TEL["-" Q TEL 
 I $E(TEL,1,2)="05" Q $E(TEL,1,3)_"-"_$E(TEL,4,14) 
 I $E(TEL)="+" Q $E(TEL,1,4)_"-"_$E(TEL,5,14) 
 I $E(TEL)="1",$L(TEL)>7 Q $E(TEL)_"-"_$E(TEL,2,4)_"-"_$E(TEL,5,14) 
 I $E(TEL)'=0 Q TEL 
 Q $E(TEL,1,2)_"-"_$E(TEL,3,14) 
 ;
ARG(TX,DLM) ; 
 I $G(DLM)="" S DLM="&"
 K %ARG
 N I,COUP,A,B F I=1:1:$L(TX,DLM) D
 .S COUP=$P(TX,DLM,I)
 .S A=$P(COUP,"=")
 .S B=$P(COUP,"=",2) 
 .I $E(A)?1U S %ARG(A)=B
 Q 
 ;
UPDPRM(ST,PRM) ; 
 S ST=$G(ST)
 S PRM=$G(PRM)
 I PRM="" Q ST
 S:$E(ST)'="&" ST="&"_ST 
 N PRML S PRML=$P(PRM,"=")_"=" 
 I $E(PRML)'="&" S PRML="&"_PRML 
 N ST1,ST2 S ST1=$P(ST,PRML) 
 S ST2=$P(ST,PRML,2) 
 S ST2=$P(ST2,"&",2,200) 
 I $L(ST1),$E(PRM)'="&" S PRM="&"_PRM 
 I $L(ST2),$E(PRM,$L(PRM))'="&" S PRM=PRM_"&" 
 ; 
 S ST=ST1_PRM_ST2 
 S:$E(ST)="&" ST=$E(ST,2,255) 
 I $E(ST,$L(ST))="&" S ST=$E(ST,1,$L(ST)-1) 
 Q ST
 ;
VWENG(TX) ; 
 N TX2 S TX2=""
 N J F J=1:1:$L(TX," ") D
 .N WORD S WORD=$P(TX," ",J)
 .S WORD=$$FUNC^%UCASE($E(WORD))_$$FUNC^%LCASE($E(WORD,2,100))
 .S TX2=TX2_WORD_" "
 Q $$SPA^%L1FRM(TX2)
 ;
ABS(%VL) ; 
 I $G(%VL)<0 Q -%VL 
 Q $G(%VL) 
 ;
ISNUM(%VL,%ZN) ; 
 S %VL=$$SPA(%VL)
 I $G(%ZN),%VL?."-"1N.N.".".N Q 1
 I $G(%ZN),%VL?."-."1N.N Q 1
 I %VL?1N.N.".".N.E Q 1
 I %VL?1"."1N.N.E Q 1
 Q 0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
