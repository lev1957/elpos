W3MSG(PRM) ; [ 29.09.26 15:32 ] [ 24.06.26 12:59 ] [ 17.06.26 10:52 ] 
 D PUT^%W3DEB("W3MSG","PRM=PRM")
 ;;S ^AA("W3MSG","PRM")=PRM
 N LNG,%W1LNG S LNG=$$GET^%W1PRM("LNG") I LNG'["UNDEF" S %W1LNG=LNG
 N FLD,P,P1 S FLD=$P(PRM,"~")
 S FLD=$E(FLD,1,225)
 S P=$P(PRM,"~",2)
 I $G(FLD)="" Q "***"
 ;
 I $E(FLD)="!" Q $E(FLD,2,255)
 ;
 I '$D(^[$$^W3MAIN]W1DICT(FLD)) Q "*** "_FLD
 ;
 S P1=""
 N DLM S DLM=";"
 I P["<>" S DLM="<>"
 ;
 N I F I=1:1:$L(P,DLM) D
 .N PR S PR=$P(P,DLM,I)
 .I PR["!D",$L(PR)>2 S PR=$G(^[$$^W3MAIN]W1DICT($P(PR,"!D"),$$^%W1LNG))
 .S P1=P1_PR_"<>"
 ;
 S P1=$E(P1,1,$L(P1)-2)
 ;
 ;;S ^AA("W3MSG","FLD")=FLD
 ;;S ^AA("W3MSG","P1")=P1
 Q $$^%W1DICT(FLD,P1)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
