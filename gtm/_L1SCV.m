%L1SCV ;     [ 10.12.06 17:38 ] [ 21.04.02  9:56 AM ] [ 14.03.02 11:02 AM ]
G(%SCRN,%ST) ;
 N R,%I,NM S R=^SCR(%SCRN,"G","RZD")
 F %I=1:1 Q:'$D(^SCR(%SCRN,"G","NM",%I))  S NM=^(%I) I NM?."%"1U.E S @NM=$P(%ST,R,%I)
 Q
P(%SCRN,%ST) ;
 N R,%I,NM S R=^SCR(%SCRN,"G","RZD")
 F %I=1:1 Q:'$D(^SCR(%SCRN,"G","NM",%I))  S NM=^(%I) I NM?."%"1U.E S $P(@%ST,R,%I)=@NM
 Q
SCG(SCRN,ST,RZD) ; SHURA ^SCR(SCRN)
 I SCRN="" S ST1="<SUBSCR>" Q ST1
 I '$D(^SCR(SCRN)) S ST1="<"_SCRN_">" Q ST1
 I $D(^SCR(SCRN,"G"))<10 S ST1="<"_SCRN_"(G)>" Q ST1
 I '$D(^SCR(SCRN,"G","STG")) S ST1="<"_SCRN_"(STG)>" Q ST1
 S %STG=^("STG") S ST1=""
 N EN S EN=($G(^SCR(%SCRN))="E")
 N %I F %I=1:1 Q:'$D(^SCR(SCRN,"G",%I))  D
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
SCH ; HEAD
 N MAS,SMB1,SMB2,%SCRN,CRD,SC,ST,ST1,%I,%I1,%SHP
 S %SCRN=%SCV("SCRN") ;,SC=%SCV("SC")
 S %SHP=$G(%SCV("SHP"),%SCRN_"v")
 N %NN,%NB S %NN="" F  S %NN=$O(%SCV("MS",%NN)) Q:%NN=""  D
 .Q:'$G(^SCR(%SCRN,"P","NAME",%NN))
 .S %NB=^(%NN) S MAS(%NB)=%SCV("MS",%NN)
 .S CRD=^SCR(%SCRN,"P",%NB,"CRD")
 .I $P(CRD,",",3)["H" D
 ..N LN S LN=$P(CRD,",",4)
 ..I LN["/" S LN=$P(LN,"/",2)
 ..S MAS(%NB)=$E(MAS(%NB),$L(MAS(%NB))-LN+1,255)
 .I $P(CRD,",",3)["E",%ENGLISH S MAS(%NB)=$$SPA^%L1FRM(MAS(%NB)) S MAS(%NB)=$E(MAS(%NB),1,$P(CRD,",",4)) S MAS(%NB)=MAS(%NB)_$J("",$P(CRD,",",4)-$L(MAS(%NB)))
 .I $P(CRD,",",5) S MAS(%NB)=$J(MAS(%NB),$P(CRD,",",4),$P(CRD,",",5))
 S %NN="" F  S %NN=$O(%SCV("MS1",%NN)) Q:%NN=""  I %NN?1N.N S MAS(%NN)=%SCV("MS1",%NN)
 N %STRS S %I1=0
 F %I=1:1 Q:'$D(^SHP(%SHP,%I))  S ST=^(%I) S:ST["$" %I1=%I1+1 Q:%SCV="V"&%I1  I ST'["$",(%SCV="V"&'%I1)!(%SCV="N"&(%I1=2)) D
 .I ST'["{",ST'["}",ST'["[",ST'["]",ST'["#" D W Q
 .S SMB1="{",SMB2="}" D FIG S SMB1="[",SMB2="]" D FIG
 .I ST["#" S %W1=0,ST1=$P(ST,"#") D  S ST=ST1
 ..;F %II=2:1:$L(ST,"#") S %W1='%W1  S:%W1 ST1=ST1_%CLI_" "_$P(ST,"#",%II) S:'%W1 ST1=ST1_" "_$C(27,91,48,109)_$S($D(%CL0):%CL0,1:"")_$P(ST,"#",%II)
 ..F %II=2:1:$L(ST,"#") S %W1='%W1  S:%W1 ST1=ST1_%CLI_$P(ST,"#",%II) S:'%W1 ST1=ST1_$C(27,91,48,109)_$S($D(%CL0):%CL0,1:"")_$P(ST,"#",%II)
 .D W
 Q
W S ^TMPS111($J,$ZP(^TMPS111($J,99999))+1)=$E(ST,1,255)
 Q
FIG N P1,P2,%IN
 I '$D(%ENGLISH) D ^%L1C
 F  S P1=$F(ST,SMB1) S:'P1 P1=1000 S P2=$F(ST,SMB2) S:'P2 P2=1000 Q:P1+P2>1000  D
 .S %IN=0
 .I $E(ST,P1)?1N S %IN=+$E(ST,P1,P1+1)
 .E  I $E(ST,P2-2)?1N S %IN=+$TR($E(ST,P2-3,P2-2)," ","")
 .I '%ENGLISH S $E(ST,P1-1,P2-1)=$J($G(MAS(%IN)),P2-P1+1) Q
 .I %ENGLISH S $E(ST,P1-1,P2-1)=$G(MAS(%IN))_$J("",P2-P1+1-$L($G(MAS(%IN)))) Q
 Q
