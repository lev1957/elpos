W1SVSHP(ST,ER) ; [ 26.02.26 09:56 ] [ 02.02.26 16:20 ] [ 05.01.26 04:05 ] 
 N FILE,TX,I
 ;;S ^AA("W1SVSHP-ST")=ST; ***
 S SHP=$P(ST,"<<>>")
 S TX=$P(ST,"<<>>",2,2000)
 ;
 S I=0
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ER^W1SVSHP"
SAVECYC
 S I=I+1
 I I>$L(TX,"$10$") G SAVEND
 S T=$P(TX,"$10$",I)
 S T=$TR(T,$C(13,10,27,8,9),"")
 S T=$$CNWEB^%L1FRM(T)
 S IND=$$^W4GL("SHP")_"("""_SHP_""","_I_")"
 I T="" G SAVECYC
 S CONT=$$INVH^%L1FRM(T)
 S @IND=CONT
 G SAVECYC
 ; 
SAVEND ;
END Q
 ;
 ;
ER ;
 W $ZS_"~"_SHP_"~"_I_"~IND="_$G(IND)_"~CONT="_$G(CONT)_"~"_$H,!
 S @$$^W4MAIN("W1SHP")@(+$G(I))=$ZS_"~"_$G(I)_"~IND="_$G(IND)_"~CONT="_$G(CONT)
 G SAVECYC
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
