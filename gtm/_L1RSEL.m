%L1RSEL ; [ 09.11.07 19:17 ] [ 08.11.07 13:16 ] [ 20.06.07 08:24 ]
 N A,I,N
 K ^l1rsel($J),%ZR
 F  U $P W !!,$S($D(%JSP):"JSP FILE",1:"ROUTINE")_" SELECTOR : " R A Q:A=""  D
 .I $D(%JSP) S A=$$FUNC^%LCASE(A)
 .I A="^D" D ^%RD Q
 .I A="?"!(A="^L") D  Q
 ..W !
 ..N N,I S N="" F I=1:1 S N=$O(%ZR(N)) Q:N=""  D
 ...W N_$J("",8-$L(N)),"  " I '(I#8) W !
 .
 .D SEL(A) Q
 ;
 S N="",I=0 F  S N=$O(%ZR(N)) Q:N=""  S I=I+1
 S %ZR=I
 ;;W # ZWR %ZR
 k ^l1rsel($J) Q
 ;
SEL(A) ;
 N DIR,A1,A2,D,I,N,%PR,%SH
 ;
 I A'["*",A'["-",A'[":" S DIR=$$EXIST(A) D:$L(DIR)  Q
 .Q:A=""
 .S %ZR(A)=DIR_"/" U $P W " -- 1 ROUTINE SELECTED" Q
 ;
 I A["*",A'["-" D  U $P W " -- "_%SH_" ROUTINES SELECTED" Q
 .S A1=A,%SH=0
 .I $E(A1)="%" S $E(A1)="_"
 .I A1'["." S A1=A1_$S($D(%JSP):".jsp",1:".m")
 .S ZROU=$ZROUTINE I $D(%JSP) S ZROU=%JSP
 .F D=1:1:$L(ZROU," ") S DIR=$P(ZROU," ",D) D HIP
 ;
 I $E(A)="-" D
 .N A1 S %SH=0
 .S A1=$E(A,2,200)
 .
 .I A1'="",$D(%ZR(A1)) K %ZR(A1) U $P W " -- 1 ROUTINE DE-SELECTED" Q
 .
 .I A1["*" D
 ..N A2 S A2=""
 ..
 ..I A1?1"*".E D  Q
 ...S A2=$P(A1,"*",2)
 ...I A2="" K %ZR D  Q
 ....U $P W " -- ALL ROUTINES DE-SELECTED" Q
 ...S N="" F  S N=$O(%ZR(N)) Q:N=""  I $E(N,$L(N)-$L(A2)+1,$L(N))=A2 K %ZR(N) S %SH=%SH+1
 ...U $P W " -- "_%SH_" ROUTINES DE-SELECTED" Q
 ..
 ..I A1?.E1"*" D  Q
 ...S A2=$P(A1,"*")
 ...I A2="" K %ZR D  Q
 ....U $P W " -- ALL ROUTINES DE-SELECTED" Q
 ...S N="" F  S N=$O(%ZR(N)) Q:N=""  I $E(N,1,$L(A2))=A2 K %ZR(N) S %SH=%SH+1
 ...U $P W " -- "_%SH_" ROUTINES DE-SELECTED" Q
 Q
 ;
HIP ;
 N FLRS S FLRS="l1rsel."_$J
 I $$^%L1ZOS(10,FLRS)'<0 C FLRS:(DELETE)
 I A1="" Q
 ZSY "ls "_DIR_"/"_A1_" > "_FLRS
 D ^%L1F2G(FLRS,"^l1rsel($J)")
 S N="" F  S N=$O(^l1rsel($J,N)) Q:N=""  D
 .S %PR=$G(^(N))
 .I %PR["/" S %PR=$P(%PR,"/",$L(%PR,"/"))
 .S %PR=$TR($P(%PR,$S($D(%JSP):".jsp",1:".m")),"_","%")
 .I $L(%PR) S %ZR(%PR)=DIR_"/",%SH=%SH+1
 C FLRS:(DELETE)
 Q
 ;
EXIST(%RO) ;
 N ZROU,D,OK S OK=""
 S ZROU=$ZROUTINE I $D(%JSP) S ZROU=%JSP
 I $E(%RO)="%" S $E(%RO)="_"
 I %RO'["." S %RO=%RO_$S($D(%JSP):".jsp",1:".m")
 F D=1:1:$L(ZROU," ") S DIR=$P(ZROU," ",D) D  Q:OK
 .I $$^%L1ZOS(10,DIR_"/"_%RO)'<0 S OK=DIR
 Q OK
