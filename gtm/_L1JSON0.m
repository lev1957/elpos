%L1JSON(FILE,GL,PR) ; [ 21.08.23 10:16 ] [ 20.08.23 18:28 ] [ 09.12.21 22:00 ] 
 N (JB,%ARG,%REM,FILE,GL,PR)
 ;;N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 O FILE:(REWIND:READONLY)
 U FILE S RES=0
 S H=+$H,H2=$P($H,",",2)
 ;
 K @GL S II=0
 F  R A Q:$ZEOF  D  S RES=$$READ  Q:'RES
 .S II=II+1,^LV(H,H2,"RESPJSON",II)=$E(A,1,3000)
 ;
 I $G(PR)="" C FILE
 I $G(PR)="DEL" C FILE:(DELETE)
 Q RES
 ;
 ;
READ(STAM) ;
 S J=0,UR=0,BU=0,OLDT=""
CYC ;
 S J=J+1 I J>$L(A) G END
 ;
 I $E(A,J)="{"!($E(A,J)="[") D  G CYC
 .S NOMSH=$O(@GL@(""),-1)+1
 .S GL=$E(GL,1,$L(GL)-1)_","_NOMSH_")"
 .F J1=J-1:-1:0 Q:$E(A,J1)=":"  Q:$E(A,J1)=","  Q:$E(A,J1)="}"  Q:$E(A,J1)="]"
 .I $E(A,J,J1)["vuid" B  ;
 .I $E(A,J1)=":" D
 ..N T S T=$E(A,1,J1-1)
 ..I T["," S T=$P(T,",",$L(T,","))
 ..I T["}" S T=$P(T,"}",2)
 ..I T["]" S T=$P(T,"]",2)
 ..I T[":" S T=$P(T,":",2)
 ..I $L(T) S @GL=$TR(T,"{[","")_"="
 ;
 I $E(A,J)="}"!($E(A,J)="]") D  G CYC
 .S GL=$P(GL,",",1,$L(GL,",")-1)_")",BU=1
 ;
 S @GL=$G(@GL)_$S(BU&$L($G(@GL))&$L($E(A,J)):",",1:"")_$E(A,J),BU=0
 G CYC
 ;
END Q 1
 ;
ER D SVER^%L1X
 Q 0
 ;
LAST(UR) ;
 Q $O(@GL@(UR,9999999),-1)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
