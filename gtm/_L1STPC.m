%L1STPC(ST,GL,MDP) ;  [ 20.05.24 15:21 ] [ 28.02.17 12:36 ] [ 16.12.15 13:32 ] 
 N GW,GWPC,J,ST1,ST2,TXT,FLAGRED
 S FLAGRED=0
 I '$D(TS0)!'$D(TSS) D TS
 I ST'[@MDP@("PG") S ST=$TR(ST,TS0,TSS)
 S GWPC=$G(@MDP@("GWPC"))
 S GW=$G(@MDP@("GWPC")) F J=1:1:$L(ST,"#") I '(J#2) S GW=GW-$L($P(ST,"#",J))
 S GW=GW+$L(ST,"#")-1
 S:GW<1 GW=10
 I $D(%L1STPC("RIGHT")) S ST=$J($$SPL^%L1FRM(ST),GW-1)
 ;
 S ST1=$$SPR^%L1FRM(ST)
 ;
 S ST2=$P(ST,"#")
 F J=2:1:$L(ST,"#") S ST2=ST2_$S('(J#2):@MDP@("B"),1:"")_$P(ST,"#",J)_$S('(J#2):@MDP@("N"),1:"")
 S TXT=ST2 D S1
 Q
 ;
S1 ;
 N IND S IND=$O(@GL@(99999),-1)+1
 ;;I ST'[@MDP@("PG") D
 .I '$D(%L1STPC("NOSHP")) S TXT=TXT_$J("",GW-$L(TXT))
 .;;S TXT=$E(TXT,$L(TXT)-GWPC+1,255)
 ;
 S @GL@(IND)=TXT
ES1 Q
 ;
TS ;
 S TS0=$C(96) F J=97:1:122 S TS0=TS0_$C(J)
 S TSS=$C(128) F J=129:1:154 S TSS=TSS_$C(J)
 Q
 
 
 
 
 
