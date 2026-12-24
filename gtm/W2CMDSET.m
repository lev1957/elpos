W2CMDSET ; [ 17.02.26 14:49 ] [ 29.12.24 12:04 ] [ 04.04.24 21:38 ] 
 N (JB,%ARG,%REM)
 I '$G(JB) S JB=$$^%W1SsID("W2CMDSET")
 ;
 D ^%L1C X %chista
 S %SCRN="W2CMDSET"
SC D ^%L1SC
Z S %GET="DO - 1 , REPAIR - 2 ,ESCAPE - <ESC>"
 I %TO="END" G END
 D N^%L1GET
 I %S=2 G SC
 I (MSDR="")!(MSD="")!(CMD="") G SC
 I %S'=1 G Z
 ;
 I '$D(^|$$^W3MAIN|W3MSDR(MSDR,MSD)) D  G SC
 .S %SAY="REST NUMBER "_MSD_" NOT DEFINED IN RESTAURANTS NET "_MSDR
 .X %XMSGV H 3
 ;
 S GL="^|$$^W3MAIN|W2CMDSET"
 S MMSD=MSD 
 ;
 I MSD="*" D
 .S MMSD=""
 .S N="" F  S N=$O(^|$$^W3MAIN|W3MSDR(MSDR,N)) Q:N=""  D
 ..S MMSD=MMSD_N_","
 .S MMSD=$E(MMSD,1,$L(MMSD)-1)
 ;
 F I=1:1:$L(MMSD,",") D
 .S MSD=$P(MMSD,",",I) Q:MSD=""
 .S @GL@(+$H,MSDR,MSD)=CMD
END Q ; 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
