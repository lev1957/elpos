%L1JSON(FILE,GL,PR) ; [ 22.08.23 11:02 ] [ 21.08.23 15:04 ] [ 20.08.23 18:28 ] 
 N (JB,%ARG,%REM,FILE,GL,PR)
 ;;N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I '$$EXIST^%L1ZOS(FILE) Q "FILENOTEXIST"
 O FILE:(REWIND:READONLY)
 U FILE S RES=0
 S H=+$H,H2=$P($H,",",2)
 ;
 K @GL S II=0,CHAPT=1 I $G(PR)="V" S CHAPT=0
 F  R A Q:$ZEOF  D  S RES=$$READ(A)  Q:'RES
 .S II=II+1,^LV(H,H2,"RESPJSON",II)=$E(A,1,3000)
 ;
 C FILE
 Q RES
 ;
 ;
READ(A) ;
 S J=0,UR=0,BU=0,OLDT=""
CYC ;
 S J=J+1 I J>$L(A) G END
 ;
 I $E(A,J)="""" D  G CYC
 .S NOM=$O(@GL@(CHAPT,""),-1)+1
 .F J1=J:1 Q:J1>$L(A)  Q:$E(A,J1)=","  Q:$E(A,J1)="}"  Q:$E(A,J1)="]"  Q:$E(A,J1)="{"  Q:$E(A,J1)="["
 .S B=$E(A,J,J1-1)
 .S B=$$SPA^%L1FRM(B)
 .I $G(PR)="V",$TR($P(B,":"),"""","")="merchent_receipt" S CHAPT=CHAPT+1,J=J1 Q
 .I $G(PR)="V",$TR($P(B,":"),"""","")="customer_receipt" S CHAPT=CHAPT+1,J=J1 Q
 .I $G(PR)="V",CHAPT=2,$TR($P(B,":"),"""","")="Verified by device" S CHAPT=CHAPT+1,J=J1 Q
 .I B[":",$L($P(B,":",2)) S @GL@(CHAPT,NOM)=B
 .S J=J1
 ;
 G CYC
 ;
END Q 1
 ;
 ;
ER D SVER^%L1X
 Q 0
 ;
LAST(UR) ;
 Q $O(@GL@(UR,9999999),-1)
 ;
CLRQ(VL) 
 Q $$CLRQ^W3SORD(VL)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
