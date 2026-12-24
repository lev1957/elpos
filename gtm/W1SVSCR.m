W1SVSCR(ST,ER) ; [ 04.06.26 06:33 ] [ 02.02.26 16:20 ] [ 05.01.26 04:05 ] 
 N FILE,TX,I
 ;;S ^AA("W1SVSCR","GBLDIR")=$ZGBLDIR
 ;;S ^AA("W1SVSCR-ST")=ST; ***
 ;;S ^AA("W1SVSCR","MAIN")=$$^W3MAIN
 S SCR=$P(ST,"<<>>")
 S TX=$P(ST,"<<>>",2,2000)
 ;
 I '$G(JB) S JB=$$^%W1SsID("W1SVSCR")
 ;
 S I=0
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ER^W1SVSCR"
SAVECYC
 S I=I+1
 I I>$L(TX,"$10$") G SAVEND
 S T=$P(TX,"$10$",I)
 S T=$TR(T,$C(13,10,27,8,9),"")
 S T=$$CNWEB^%L1FRM(T)
 S IND=$$^W4GL("SCR")_"("""_SCR_""","_I_")"
 ;;S ^AA("W1SVSCR","GBLDIR",I)=$ZGBLDIR
 ;;S ^AA("W1SVSCR","IND",I)=IND
 ;;S ^AA("W1SVSCR","JB",I)=JB
 ;;S ^AA("W1SVSCR","UCI",I)=$$^%W1UCI(JB)
 I T="" G SAVECYC
 S CONT=$$INVH^%L1FRM(T)
 S @IND=CONT
 G SAVECYC
 ; 
SAVEND ;
 S %SCRN0=SCR
 D SV^%L1SF(SCR)
END Q
 ;
 ;
ER ;
 W $ZS_"~"_$$GETP^%W1PRM("SCR")_"~"_I_"~IND="_$G(IND)_"~CONT="_$G(CONT)_"~"_$H,!
 S @$$^W4MAIN("W1SCR")@(+$G(I))=$ZS_"~"_$G(I)_"~IND="_$G(IND)_"~CONT="_$G(CONT)
 G SAVECYC
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
