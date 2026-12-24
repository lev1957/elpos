%L1SCSAY ;         [ 20.01.07 11:26 ] [ 19.01.07 14:59 ] [ 06.12.06 14:42 ]
SAY ;
 N V,CRD,TYP,VL,%XX,%YY,%INV,%X1,%X2,%Y1,%Y2,%LS,%L1WH
 S V=^SCR(%SCRN,"P","NM",%NN) S CRD=^SCR(%SCRN,"P",%NN,"CRD")
 S TYP=^("TYP") U $P:(NOECHO:NOWRAP:NOESC)
 I %TYPCRT["VT5" W $C(27,91),$P(CRD,",")+1,";",$P(CRD,",",2)+1-$S($E(TYP)'="H":0,1:($P(CRD,",",4))),";",$P(CRD,",")+1,";",$P(CRD,",",2)+1+$S($E(TYP)="H":0,1:$P(CRD,",",4)),"${"
 ;I %TYPCRT["VT5",%ENGLISH W $C(27,91),$P(CRD,",")+2,";",$P(CRD,",",2)+1-$S($E(TYP)'="H":0,1:($P(CRD,",",4))),";",$P(CRD,",")+1,";",$P(CRD,",",2)+2+$S($E(TYP)="H":0,1:$P(CRD,",",4)),"${"
 S VL=$G(@V) Q:VL?." "&(%TYPCRT["VT5")  Q:+VL=0&(TYP="N")&(%TYPCRT["VT5")
 I $P(CRD,",",5)'>0,'%ENGLISH S VL=$J(VL,+$P(CRD,",",4))
 ;;I $P(CRD,",",5)'>0,%ENGLISH S VL=" "_VL_$J("",$P(CRD,",",4)-$L(VL)-1)
 I $P(CRD,",",5)'>0,%ENGLISH S VL=VL_$J("",$P(CRD,",",4)-$L(VL))
 I TYP="N",$P(CRD,",",5)>0 S VL=$J(VL,$P(CRD,",",4),$P(CRD,",",5)) I +$TR(VL," ","")=0 S VL=$J("",$P(CRD,",",4))
 I TYP="D",VL?6N S VL=$E(VL,1,2)_"."_$E(VL,3,4)_"."_$E(VL,5,6)
 I TYP="T",VL?6N S VL=$E(VL,1,2)_":"_$E(VL,3,4)_":"_$E(VL,5,6)
 I TYP'="HH" D  G END
 .I TYP'="N",TYP'="EE" S %SAY=$$^%L1HB($E(VL,$L(VL)-$P(CRD,",",4)+1,$L(VL)))_"++"_$P(CRD,",")_","_$P(CRD,",",2)_","_$S(TYP="H":"HH",1:"EE")
 .I TYP="N" S %SAY=VL_"++"_$P(CRD,",")_","_$P(CRD,",",2)_","_$S(TYP="H":"HH",1:"EE")
 .I $P(CRD,",",4)["/",$L(VL)>$P(CRD,",",4) D
 ..S $P(%SAY,"++")="..."_$E(VL,$L(VL)-$P(CRD,",",4)+4,$L(VL))
 .S $Y=$P(CRD,","),$X=$P(CRD,",",2)
 .I $P(CRD,",",4)["!",VL'?.P S %SAY=%SAY_",I"
 .E  X %LIGHT
 .I %CVET W $S($D(%L1SCSAY("CV")):%L1SCSAY("CV"),1:%CV("YF"))
 .X %XMSG,%XCL
 N %X1,%Y1,%X2,%Y2 S %L1WH=""
 S %X1=$P(CRD,",",2)-$P(CRD,",",4),%X2=$P(CRD,",",2)-1
 S %Y1=$P(CRD,","),%Y2=%Y1+$P($P(CRD,",",4),"*",2)-1 K %LS
 K %INV I $P(CRD,",",4)["!",$L(VL) S %INV=""
 S %S=VL D ^%L1WH K %L1WH,%INV
END K %L1SCSAY X %XCL Q
 ;
P Q:$G(%FNAME)=""  N %NN S %NN=$G(^SCR(%SCRN,"P","NAME",%FNAME)) Q:%NN=""  G SAY
 Q
P1(%FIELD) ;
 Q:$G(%FIELD)=""  Q:$G(%SCRN)=""  Q:'$D(^SCR(%SCRN))
 N %I,%FLD F %I=1:1:$L(%FIELD,",") S %FLD=$P(%FIELD,",",%I)  Q:%FLD=""  D
 .I %FLD["=" D
 ..I $E($P(%FLD,"=",2))'="""" S @($P(%FLD,"=")_"="""_$P(%FLD,"=",2)_""""),%FLD=$P(%FLD,"=") Q
 ..S @($P(%FLD,"=")_"="_$P(%FLD,"=",2)),%FLD=$P(%FLD,"=") Q
 .Q:$G(%FLD)=""
 .N %NN,%I S %NN=$G(^SCR(%SCRN,"P","NAME",%FLD)) Q:%NN=""  D SAY
