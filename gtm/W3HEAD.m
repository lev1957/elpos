W3HEAD ; [ 17.05.09 15:20 ] [ 16.09.08 09:50 ] [
 I '$D(JB),$D(%ARG("JB")) S JB=%ARG("JB")
 Q:$$^W3MENU  Q:$$CLOSEORD(JB)
 N I,T,R,HD,FLD,REG
 S T=$$T^W3HZHD
 S R=$$R^W3HZHD
 S HD=""
 ;
 D
 .S $P(@$$^W3TMPORD@(JB),"~",38)=$$AHUZ
 ;
 F I=1:1:50 S $P(HD,"~",I)="#"
 F I=1:1:$L(T,";") D
 .S FLD=$P(T,";",I) I FLD?.P Q
 .S REG=$$SPA^%L1FRM($P(R,";",I))
 .I $D(@FLD) S $P(HD,"~",I)=$$FLD(FLD,REG)
 ;
 I '$G(CODE) S CODE=$TR($$GET^%W1PRM("NMB"),"!-","")
 S CODE=$P(CODE,"~")
 S $P(HD,"~",27)=$S($G(CODE):CODE,1:$TR($G(NMB),"!-",""))
 S $P(HD,"~",30)=JB
 ;;S $P(HD,"~",31)=$$FLD("CITY","H")
 S CITY=$P(HD,"~",31)
 I CITY'="" D
 .S $P(@$$^W3TMPORD@(JB),"~",9)=$$DMSH(CITY)
 .S $P(@$$^W3TMPORD@(JB),"~",33)=$$MHMIN(CITY)
 .S $P(@$$^W3TMPORD@(JB),"~",37)=$$MHCNC(CITY)
 ;
 S $P(HD,"~",32)=$G(PELE)
 ;;I $P(HD,"~",5)'?2N1"."2N1"."2N D
 .S $P(HD,"~",5)=$P(HD,"~",39)_"."_$P(HD,"~",40)_"."_$P(HD,"~",41)
 I $P(HD,"~",6)'?2N1":"2N D
 .S $P(HD,"~",6)=$P(HD,"~",42)_":"_$P(HD,"~",43)
 F I=1:1:$L(HD,"~") D
 .I $P(HD,"~",I)?.P,$P(HD,"~",I)'="`" Q
 .S $P(@$$^W3TMPORD@(JB),"~",I)=$P(HD,"~",I)
 I $$GET^%W1PRM("MSL") S $P(@$$^W3TMPORD@(JB),"~",51)=2 ; -- MISHLOHIM
 I $$GET^%W1PRM("REST") S $P(@$$^W3TMPORD@(JB),"~",51)=3 ; -- REST
 D PUT^%W3DEB("W3HZTFR-HEAD","HD=HD")
 ;
 Q
 ;
FLD(F,RG) ;
 N ST,ST1,IND S ST=$TR($G(@F),$C(160),"")
 I $E(ST)="?" S ST=$E(ST,2,255)
 N FL S FL=0,ST1=ST,IND=""
 I RG="H",$$^%W1LNG="H" D
 .S ST1=""
 .N J F J=1:1:$L(ST) D
 ..I $E(ST,J)="&",$E(ST,J+1)="#" S FL=1,J=J+1 Q
 ..I FL,$E(ST,J)=";" S FL=0 S:IND>1392&(IND<(1392+123)) ST1=ST1_$C(IND-1392) S IND="" Q
 ..I FL S IND=IND_$E(ST,J) Q
 ..S ST1=ST1_$E(ST,J)
 .S ST1=$$INVH^%L1FRM(ST1)
 Q ST1
