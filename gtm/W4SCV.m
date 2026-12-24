W4SCV ;     [ 29.12.21 08:19 ] [ 23.07.20 15:58 ] [ 19.07.20 15:29 ] 
G(%SCRN,%ST) ;
 N R,%I,NM S R=@$$^W4SCR@(%SCRN,"G","RZD")
 F %I=1:1 Q:'$D(@$$^W4SCR@(%SCRN,"G","NM",%I))  D
 .S NM=^(%I) I NM?."%"1U.E S @NM=$P(%ST,R,%I)
 Q
 ;
P(%SCRN,%ST) ;
 N R,%I,NM S R=@$$^W4SCR@(%SCRN,"G","RZD")
 F %I=1:1 Q:'$D(@$$^W4SCR@(%SCRN,"G","NM",%I))  D
 .S NM=^(%I) I NM?."%"1U.E S $P(@%ST,R,%I)=$G(@NM)
 Q
 ;
 ;
SCG(SCRN,ST,RZD) ; SHURA @$$^W4SCR@(SCRN)
 I SCRN="" S ST1="<SUBSCR>" Q ST1
 I '$D(@$$^W4SCR@(SCRN)) S ST1="<"_SCRN_">" Q ST1
 I $D(@$$^W4SCR@(SCRN,"G"))<10 S ST1="<"_SCRN_"(G)>" Q ST1
 I '$D(@$$^W4SCR@(SCRN,"G","STG")) S ST1="<"_SCRN_"(STG)>" Q ST1
 S %STG=^("STG") S ST1=""
 ;
 N EN S EN=($G(@$$^W4SCR@(%SCRN))="E")
 N %I F %I=1:1 Q:'$D(@$$^W4SCR@(SCRN,"G",%I))  D
 .N %DL,%SC,%HE,%DL1,%GR S %SC=^(%I,"CRD")
 .I 'EN S %DL=$L($P(%STG,":",$L(%STG,":")-%I))
 .I EN S %DL=$L($P(%STG,":",%I+1))
 .S %DL1=$P(%SC,",",5)
 .S %HE=$P(%SC,",",3),%GR=$P(ST,RZD,%I)
 .S %GR=$S(%HE="N":$J(%GR,%DL,%DL1),1:$$HBR^%L1FRM(%GR,%DL))
 .I 'EN S ST1=%GR_" "_ST1
 .I EN S ST1=ST1_" "_%GR
 I 'EN S ST1=$P(%STG,":")_" "_ST1
 I EN S ST1=$P(%STG,":")_ST1
 Q ST1
 ;
 ;
SCH ; HEAD
 N MAS,SMB1,SMB2,%SCRN,CRD,SC,ST,ST1,%I,%I1,%SHP
 S %SCRN=%SCV("SCRN")
 S %SHP=$G(%SCV("SHP"),%SCRN_"v")
 ;
 N %NN,%NB S %NN="" F  S %NN=$O(%SCV("MS",%NN)) Q:%NN=""  D
 .Q:'$G(@$$^W4SCR@(%SCRN,"P","NAME",%NN))
 .S %NB=^(%NN) S MAS(%NB)=%SCV("MS",%NN)
 .S CRD=@$$^W4SCR@(%SCRN,"P",%NB,"CRD")
 .
 .I $P(CRD,",",3)["H" D
 ..N LN S LN=$P(CRD,",",4)
 ..I LN["/" S LN=$P(LN,"/",2)
 ..S MAS(%NB)=$E(MAS(%NB),$L(MAS(%NB))-LN+1,255)
 .
 .I $P(CRD,",",3)["E",$$^%W1DIR="LTR" D
 ..S MAS(%NB)=$$SPA^%L1FRM(MAS(%NB))
 ..S MAS(%NB)=$E(MAS(%NB),1,$P(CRD,",",4))
 ..S MAS(%NB)=MAS(%NB)_$J("",$P(CRD,",",4)-$L(MAS(%NB)))
 .
 .I $P(CRD,",",5) S MAS(%NB)=$J(MAS(%NB),$P(CRD,",",4),$P(CRD,",",5))
 ;
 S %NN="" F  S %NN=$O(%SCV("MS1",%NN)) Q:%NN=""  D
 .I %NN?1N.N S MAS(%NN)=%SCV("MS1",%NN)
 ;
 N %STRS S %I1=0
 ;
 N MSHP
 I '$D(%SCV("MSHP")) M MSHP=@$$^W4SHP@(%SHP)
 I $D(%SCV("MSHP")) M MSHP=%SCV("MSHP")
 ;
 F %I=1:1 Q:'$D(MSHP(%I))  S ST=MSHP(%I) S:ST["$" %I1=%I1+1 Q:%SCV="V"&%I1  I ST'["$",(%SCV="V"&'%I1)!(%SCV="N"&(%I1=2)) D
 .I ST'["{",ST'["}",ST'["#",ST'["_",ST'["^",ST'["?" D W Q
 .S SMB1="{",SMB2="}" D FIG
 .S ST=$$PROC(ST,"#","B","N")
 .S ST=$$PROC(ST,"_","U","UE")
 .S ST=$$PROC(ST,"^","I","IE")
 .S ST=$$PROC(ST,"?","BB","N")
 .D W
 Q
 ;
PROC(ST,SMB,SGN1,SGN2)
 N ST1,%II S ST1=ST
 ;
 I ST[SMB S %W1=0,ST1=$P(ST,SMB) D  S ST=ST1
 .F %II=2:1:$L(ST,SMB) D
 ..S %W1='%W1  S:%W1 ST1=ST1_"<"_SGN1_">"_$P(ST,SMB,%II)
 ..S:'%W1 ST1=ST1_"<"_SGN2_">"_$P(ST,SMB,%II)
 Q ST1
 ;
 ;
W ;
 G WW1 ; ***
 N ST1
 N LN D
 .N J,PRB,PRS S LN=0,J=0,PRB=0,PRS=1
LNCYC .S J=J+1 I J>$L(ST) Q
 .I $E(ST,J,J+2)="<B>" S J=J+3,PRB=1,PRS=0 G LNCYC
 .I $E(ST,J,J+2)="<N>" S J=J+3,PRB=0,PRS=1 G LNCYC
 .I PRB S LN=LN+2 G LNCYC
 .S LN=LN+1 G LNCYC
 S ST1=$$RPL^%L1FRM(ST,"<B>","")
 S ST1=$$RPL^%L1FRM(ST1,"<N>","")
 I LN>40 D  Q
 .D DLG^%L1FRM(ST1,$$WD\2)
 .;
 .N I F I=1:1 Q:'$D(%CHAST(1,I))  D
 ..N TXT S TXT="<B>"_%CHAST(1,I)_"<N>"
 ..S ^AA("CHAST",I)=TXT
 ..D W1(TXT)
 ;
WW1 D W1(ST) 
 Q
 ;
W1(ST) ;
 N NEWI S NEWI=$O(@$$^W4MAIN("TMPS111")@(99999),-1)+1
 S @$$^W4MAIN("TMPS111")@(NEWI)=$E(ST,1,255)
 I $D(ST("MAS")) S @$$^W4MAIN("TMPS111")@(NEWI,"MAS")=""
 K ST Q
 ;
FIG N P1,P2,%IN
 F  S P1=$F(ST,SMB1) S:'P1 P1=1000 S P2=$F(ST,SMB2) S:'P2 P2=1000 Q:P1+P2>1000  D
 .S %IN=0
 .I $E(ST,P1)?1N S %IN=+$E(ST,P1,P1+1)
 .E  I $E(ST,P2-2)?1N S %IN=+$TR($E(ST,P2-3,P2-2)," ","")
 .I %IN S ST("MAS")=""
 .I $$^%W1DIR="RTL" S $E(ST,P1-1,P2-1)=$J($G(MAS(%IN)),P2-P1+1) Q
 .I $$^%W1DIR="LTR" S $E(ST,P1-1,P2-1)=$G(MAS(%IN))_$J("",P2-P1+1-$L($G(MAS(%IN)))) Q
 Q
 ;
WD(STAM) ;
 Q $$WD^W4HZPCFN
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
