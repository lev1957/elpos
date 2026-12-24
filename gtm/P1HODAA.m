P1HODAA ; [ 03.01.06 10:42 ] [ 04/16/99  1:10 PM ] [ 02/17/99  6:40 PM ]
 ;  IF MISP="D" - KOTERET TAHTOTNA ( FROM ^P1KOTD )
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C,^PLUINP,MDP^P1PC
BG K ^TEMP($P,"HD")
 S %SCRN="P1HODAA",(%SCVA,%SCVG)=1 D A^%L1SC K %SCVA,%SCVG
 S ^SCR(%SCRN,"G","MAX")=10
 ;;I $G(MISP)="D" S ^SCR(%SCRN,"G","MAX")=5 G M ;-- KOTERET TAHTONA
 I $G(MISP)="D" S ^SCR(%SCRN,"G","MAX")=25 G M ;-- KOTERET TAHTONA
 S FRST=0,%FNAME="MISP" D GETF^%L1SC I %BS G END
 I MISP="" G END
M S N="" F I=1:1 S N=$O(^P1HOD(MISP,N)) Q:N=""  S ^TEMP($P,"HD",I)=^P1HOD(MISP,N)
 D:MISP'="D" VG^%L1SC S %FNAME="MISP1" D GETF^%L1SC G:%TO="END" PC
G S %L1SCBEG=1 D GETFG^%L1SC
PC I MISP'="D" S %GET="99 - qitcdl" D N^%L1GET I %S=99 D
 .S %GETIN=1,%GET=" : miwzrd zenk " D N^%L1GET Q:%S<1!(%TO="END")  S KAMET=%S
 .L ^[$$^%L1GLD]pc(PRINT):2
 .F IT=1:1:KAMET D
 ..F J=1:1 Q:'$D(^PL("ESEK",J))  D PCST(^(J))
 ..S %TIM=$ZD($H,"24:60") D PCST(%TIM_" : dry "_$$^%L1DC($H,1)_" : d`ved jix`z")
 ..S TXT="" D S1
 ..S TXT=$TR($J("",GWPC)," ","*") D S1
 ..S TXT="" D S1
 ..F I=1:1 Q:'$D(^TEMP($P,"HD",I))  D
 ...N ST,ST1,ST2
 ...D PCST(^TEMP($P,"HD",I))
 ..S TXT="" D S1
 ..S TXT=$TR($J("",GWPC)," ","*") D S1
 ..D ^P1CUT(PRINT,%MDP("CUT"))
 .L
 I MISP="D" S %GETIN=2,%GET=" 0 - rval `l ,2 - rval ,1 - owzl " D N^%L1GET G M1:%S=2,END:%S=0,G
 S %GETIN="k",%GET="? (l/k) dlaha drced xenyl " D N^%L1GET
 G:'(%S="k"!(%S="F")!(%S="Y")) BG
M1 K ^P1HOD(MISP) F I=1:1 Q:'$D(^TEMP($P,"HD",I))  S ^P1HOD(MISP,I)=^(I)
 S ^P1HOD(MISP)=MISP1 G:MISP'="D" BG
END K ^TEMP($P,"HD") Q
 ;
BDIKA ;
 N L,J S L=$L($P(HODAA,"#")) F J=2:1:$L(HODAA,"#") S L=L+($S('(J#2):2,1:1)*$L($P(HODAA,"#",J)))
 I L>38 S %SAY=" ! dxeya  zeize` icin xzei " X %XMSGV(1) S %SC("ST")=1
 Q
PCST(ST) ;
 S %L1STPC("RIGHT")="",%L1STPC("NOSHP")=""
 D ^%L1STPC(ST,"^[$$^%L1GLD]pc(PRINT)","%MDP")
 Q
S1 ;
 S ^[$$^%L1GLD]pc(PRINT,$O(^[$$^%L1GLD]pc(PRINT,99999),-1)+1)=TXT
 Q
