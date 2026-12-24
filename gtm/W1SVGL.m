W1SVGL(ST,ER) ; [ 05.01.26 04:05 ] [ 22.10.25 15:05 ] [ 
 N FILE,TX,I
 ;;S ^AA("W1SVGL-ST")=ST; ***
 S GLOB=$P(ST,"<<>>")
 S GLOB=$$RPL^%L1FRM(GLOB,"0g","")
 S TX=$P(ST,"<<>>",2,2000)
 D
 .I GLOB["(" S GLOB0=$P(GLOB,"(")_"0g"_"("_$P(GLOB,"(",2,20) Q
 .S GLOB0=GLOB_"0g"
 ;
 K @GLOB0
 ;
 S I=0
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ER^W1SVGL"
SAVECYC
 S I=I+1
 I I>$L(TX,"$10$") G SAVEND
 S T=$P(TX,"$10$",I)
 S T=$TR(T,$C(13,10,27,8,9),"")
 S T=$$CNWEB^%L1FRM(T)
 S IND=""
 I T="" G SAVECYC
 D
 .I T[")=" S IND=$P(T,")=")_")" Q
 .I T["=" S IND=$P(T,"=")
 ;
 D
 .I IND["(" S IND=$P(IND,"(")_"0g"_"("_$P(IND,"(",2,20) Q
 .S IND=IND_"0g"
 ;
 D
 .I T[")=" S CONT=$P(T,")=",2,200) Q
 .S CONT=$P(T,"=",2,200)
 ;
 I $E(IND)="^",$L(IND)>1 S @IND=CONT
 G SAVECYC
 ; 
SAVEND ;
 S $ZT=""
 D
 .I $E(GLOB)'="^" S GLOB="^"_GLOB
 .I $E(GLOB0)'="^" S GLOB0="^"_GLOB0
 .K @GLOB
 .N GL S GL=$P(GLOB,"(")
 .N N S N=$P(GLOB0,"(")_"("""")"
 .F  S N=$Q(@N) Q:N=""  D
 ..N IND S IND=$P(N,"(",2,200)
 ..S @(GL_"("_IND)=$G(@N) 
 .K @GLOB0
 ;
END Q
 ;
 ;
ER ;
 W $ZS_"~"_$$GETP^%W1PRM("GLOB")_"~"_I_"~IND="_$G(IND)_"~CONT="_$G(CONT)_"~"_$H,!
 S @$$^W4MAIN("W1G")@(+$G(I))=$ZS_"~"_$G(I)_"~IND="_$G(IND)_"~CONT="_$G(CONT)
 G SAVECYC
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
