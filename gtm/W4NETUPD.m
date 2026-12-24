W4NETUPD(MSDR,MEDAT,ADDAT,MSD) ; [ 01.10.23 19:48 ] [ 13.12.21 17:29 ] [ 07.12.21 12:46 ] 
 N (JB,%ARG,MSDR,MEDAT,ADDAT,MSD)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 S GL="^|"""_$$^W3MAIN_"""|W3MSDR("""_MSDR_""")"
 ;
 S $ZT="G ER^W4NETUPD"
 D ^%W1ARG
 S N=""
CYC S N=$O(@GL@(N)) G:N="" END D
 .I $G(MSD),N'=MSD Q
 .S REF=$$SITE^W3R(N) Q:REF=""
 .S REF=$P(REF,"/",1,$L(REF,"/")-1)_"/w4updnet.jsp?MEDAT="_MEDAT_"&ADDAT="_ADDAT
 .S FILEIN="/tmp/tmpnetupd"_JB
 .C FILEIN:(DELETE) 
 .O FILEIN:(NEWVWERSION:REWIND)
 .U FILEIN W "url="_REF
 .C FILEIN
 .S FLOU="/home/www2order/w4netupdou"_N
 .S CMD="curl -s -m 45 -K "_FILEIN_" -o "_FLOU
 .ZSY CMD
 .;
 .U 0 W "N="_N
 .W "  $ZSY="_$ZSY,! H 1
 G CYC
END ;
 S $ZT="",N="" Q
 ;
ER ;
 U 0 W N_": "_$ZS,!
 S ^|$$^W3MAIN|W4UPDERR(+$H,"ER",N)=$ZS
 G CYC
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
