%L1PCSND ; [ 29.10.06 18:41 ] [ 10.10.06 18:21 ] [ 15.02.06 16:36 ]
 S %L1PCOK=2 K ^TREPK($P),^L1PCSND($P)
ZM K %L1PC("HEAD") S %GET=" : (':' - mixgap , ** - mlek ) rcin xewn - fkxn++23,70,HH#"_$G(MRKZ)_"++4,E,I++++++^MRKZ\\\8\V"
 D ^%L1GET Q:%S=""!(%TO="END")
 Q:%S=$$^%L1MRK
 K MRKZ
 S N="" F  S N=$O(^MRKZ(N)) Q:N=""  S MRKZ(N)=$G(^(N))
 S %ALL=0 I %S="**" S %ALL=1
 I %S=":" D VIB S %ALL=.5
 I %ALL G BG
 ;
 I $$^%L1ZU("0")="MLY" Q:$D(^[^UCI("MLG")]MRKZNO(%S))
 I '$D(^MRKZ(%S)) S %SAY=" ! zkxrna miiw `l fkxn " X %XMSGV(1) G ZM
 I '$D(^MRKZ(%S,"MD")),'$D(^MRKZ(%S,"ADDR")) S %SAY=" ! zkxrna excbed `l fkxn ly IP zaezk e` mcen xtqn " X %XMSGV(1) G ZM
 S MRKZ=%S
BG ;
 N %FRST
 S %L1PCOK=1,%FRST=1
 I $D(^L1PCPRM) D  Q:'%L1PCOK
 .N %A S %A=$G(^L1PCPRM) Q:%A=""
 .S %JOB=$P(%A,"*")
 .S %PRT=$P(%A,"*",2)
 .I %JOB=$J,%PRT=$P Q
 .S %H=$P(%A,"*",3)
 .I $H-%H>1 Q
 .I $P($H,",",2)-$P(%H,",",2)>2000 Q
 .I $P($H,",",2)-$P(%H,",",2)<0,$P($H,",",2)-$P(%H,",",2)+84600>2000 Q
 .S %L1PCOK=0
 .S %GET="("_%JOB_" dniyn ) "_%PRT_" dcnrn wgexn aygnn zeg""ec zlaw zpkezd mr micaer " D N^%L1GET
 ;
 K ^L1PCPRM
 ;
 S ^L1PCPRM=$J_"*"_$P_"*"_$H
 S ^L1PCPRM("REPN")=%REPN
 D
 .N N S N="" F  S N=$O(%REPN(N)) Q:N=""  S ^L1PCPRM("VAL",N)=%REPN(N)
 ;
 N %J,%FLD,%MIUN,%CT,%SIK,%SIK0
 F %J=1:1:$L(^rep(%REPN,"FLD"),"*") D
 .S %FLD=$P(^rep(%REPN,"FLD"),"*",%J)
 .I $D(@("ME"_%FLD)) S ^L1PCPRM("VAL","ME"_%FLD)=@("ME"_%FLD)
 .I '$D(@("ME"_%FLD)) S ^L1PCPRM("VAL","ME"_%FLD)=$S($E(%FLD)="x":-99999999,1:"")
 .I $D(@("AD"_%FLD)) S ^L1PCPRM("VAL","AD"_%FLD)=@("AD"_%FLD)
 .I $G(@("AD"_%FLD))="" S ^L1PCPRM("VAL","AD"_%FLD)=$TR($J("",+$P(^rep(%REPN,0,%FLD),";",2))," ",9)
 ;
 S %N="" F  S %N=$O(MIUN(%N)) Q:%N=""  D
 .S ^L1PCPRM("MIUN",%N)=$G(MIUN(%N))
 ;
 S %N="" F  S %N=$O(CT(%N)) Q:%N=""  D
 .S ^L1PCPRM("CT",%N)=$G(CT(%N))
 ;
 S %N="" F  S %N=$O(SIK(%N)) Q:%N=""  D
 .S ^L1PCPRM("SIK",%N)=$G(SIK(%N))
 ;
 S %N="" F  S %N=$O(SIK0(%N)) Q:%N=""  D
 .S ^L1PCPRM("SIK0",%N)=$G(SIK0(%N))
 ;
 S ^L1PCPRM("QUERY")=$G(QUERY)
 ;
 I '%ALL D SNDMRK(MRKZ)
 I %ALL D
 .S MRKZ="" F  S MRKZ=$O(MRKZ(MRKZ)) Q:MRKZ=""  D
 ..D SNDMRK(MRKZ)
 .Q:$D(^TREPK($P))<10
 .I %REPN'["m" S %REPN=%REPN_"m"
 .k ^rep(%REPN) M ^rep(%REPN)=^rep($E(%REPN,1,$L(%REPN)-1))
 .Q:$D(^rep(%REPN,0,"MRKZ"))
 .S ^rep(%REPN,0,"MRKZ")="fkxn;4"
 .S ^rep(%REPN,0,"MRKZ","FILE")="^MRKZ"
 .S ^rep(%REPN,0,"MRKZ","OUT")="MRKZ1"
 .S ^rep(%REPN,0,"MRKZ","SET")=0
 .S ^rep(%REPN,0,"MRKZ1")="fkxn my;12H"
 .S ^rep(%REPN,0,"MRKZ","SH")=1
 .S ^rep(%REPN,0,"MRKZ","SET")=0
 .S ^rep(%REPN,"COD")="MRKZ*MRKZ1*"_^rep(%REPN,"COD")
 .I $D(%L1PC("COD")) S %L1PC("COD")="MRKZ*MRKZ1*"_%L1PC("COD")
 .S ^rep(%REPN,"FLD")="MRKZ*"_^rep(%REPN,"FLD")
 .I $D(%L1PC("FLD")) S %L1PC("FLD")="MRKZ*"_%L1PC("FLD")
 .I $D(^rep(%REPN,"FLD0")) S ^rep(%REPN,"FLD0")="MRKZ*"_^rep(%REPN,"FLD0")
 .I $D(%L1PC("FLD0")) I $D(%L1PC("FLD0")) S %L1PC("FLD0")="MRKZ*"_%L1PC("FLD0")
 .;S ^rep(%REPN,"CT")="1*1*"_^rep(%REPN,"CT")
 .;S %L1PC("CT")="1*1"_%L1PC("CT")
 .;S ^rep(%REPN,"SIK")="1*"_^rep(%REPN,"SIK")
 .;S %L1PC("SIK")="1*"_%L1PC("SIK")
 .;S ^rep(%REPN,"SIK0")="1*"_^rep(%REPN,"SIK0")
 .;I $D(%L1PC("SIK0")) S %L1PC("SIK0")="1*"_%L1PC("SIK0")
 .
 .S COL0=COL0+2
 .S COL01=COL01+2
 .S MAXMIUN=MAXMIUN+1
 .S SEDM="MRKZ*"_SEDM
 .S SEDSM="1*"_SEDSM
 ;
END K ^L1PCPRM
 I $D(^L1PCSND($P))>9 D ^%L1PCSNP
 Q
SND(PHONE) ;
 S JOB=$O(^L1TRPRM(999999),-1)+1
 I JOB>1000 K ^L1TRPRM(JOB-1000)
 M ^L1TRPRM(JOB,"REF")=^UTILITY($J)
 S ^L1TRPRM(JOB,"G")=1
 S ^L1TRPRM(JOB,"XON")="&K4"
 S ^L1TRPRM(JOB,"PHONE")=PHONE
 S ^L1TRPRM(JOB,"PORT")=$$^%L1PORT
 S ^L1TRPRM(JOB,"STAT")="S\"_$P_"\"_$H
 ;
 S ^L1TRPRM(JOB,"LKH")=2
 S ^L1TRPRM(JOB,"LKH1")="fkxn"
 S ^L1TRPRM(JOB,"UCI")=$$^%L1UCI
 ;S ^L1TRPRM(JOB,"DISPMSG")=1
 S ^L1TRPRM(JOB,"PROG")="%L1PCPRM"
 S ^L1TRPRM(JOB,"PROGRCV")="%L2GTR1"
 ;
 S %L2G1("TIME")=180
 S %SAY=" ... "_MRKZ_" fkxn ly aygnn g""ec ipezp zlawe zexywzdl oznd `p` " X %XMSGN
 D SENDJ^%L1MODJ(JOB)
 D ENDSEND(JOB)
 K ^UTILITY($J)
 Q
ENDSEND(JOB) ;
 H 1
 Q:$G(JOB)=""
 Q
 ;
CLR ;
 Q
 ;
MDPORT(STAM) Q $$MDPORT^%L1PORT
 ;
PHONE(LEAN) ;
 I $G(^MRKZ(LEAN,"ADDR")) Q $G(^MRKZ(LEAN,"ADDR"))
 Q $G(^MRKZ(LEAN,"MD"))
SNDMRK(MRKZ) ;
 I $$^%L1ZU("0")="MLY",$D(^MRKZNO(MRKZ)) Q
 K ^UTILITY($J)
 S ^UTILITY($J,"L1PCPRM")=""
 I '$D(^L1PCPRM("REPN")) S ^L1PCPRM("REPN")=%REPN
 D SND($$PHONE(MRKZ))
 S ^L1PCSND($P,MRKZ)="NOK"_"~"_$H_"~"_%REPN
 I $P($G(^L1TRPRM(JOB,"STAT")),"\")'="O" S %GET("TIME")=10,%GET=" <ENTER> ugl .xywzdl gilvd `l " D N^%L1GET G ENDS
 I $G(^L1PCPRM("ER"))="BUSY" S %GET=" <ENTER> ugl ! qetz wgexn aygn " D N^%L1GET G ENDS
 I $G(^L1PCPRM("ER"))="NODATA" S %SAY=" ! mipezp oi` " X %XMSGV(1) G ENDS
 S ^L1PCSND($P,MRKZ)="OK"_"~"_$H_"~"_%REPN
 K %GLOU N %L1PCSND S %L1PCSND="" D M1^%L1PCP
 I '%ALL K ^TREPK($P) M ^TREPK($P)=^L1PCPRM("GLOU")
 I %ALL D
 .I '%FRST D
 ..S NL=$O(^TREPK($P,999999),-1)+1
 ..S ^TREPK($P,NL)="#######"
 .N N S N="" F  S N=$O(^L1PCPRM("GLOU",N)) Q:N=""  D
 ..N %ST S %ST=$G(^(N))
 ..S NL=$O(^TREPK($P,999999),-1)+1
 ..N %FLD1 S %FLD1=$P(^L1PCPRM("GLOU",N),"*")
 ..I $E(%FLD1,1,2)="##"!(%ST="") D  Q
 ...S ^TREPK($P,NL)=^L1PCPRM("GLOU",N)
 ..I %FLD1?.P,$E(%FLD1,1,2)="--" D  Q
 ...S ^TREPK($P,NL)="-------*-------*"_^L1PCPRM("GLOU",N)
 ..I %FLD1?.P,$E(%FLD1,1,2)="==" D  Q
 ...S ^TREPK($P,NL)="=========*==========*"_^L1PCPRM("GLOU",N)
 ..S ^TREPK($P,NL)=MRKZ_"*"_$G(^MRKZ(MRKZ))_"*"_^L1PCPRM("GLOU",N)
 I $D(^TREPK($P))>10,'%ALL S %L1PC("HEAD")=$G(^MRKZ(MRKZ))
 I %FRST S %FRST=0
ENDS K ^L1PCPRM("GLOU"),^L1PCPRM("ER")
 Q
VIB ;
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,MRKZ) D ^%L1C
 S I=0 K ^TMP($P)
 S N="" F  S N=$O(^MRKZ(N)) Q:N=""  D
 .S ADR=$S($G(^MRKZ(N,"ADDR")):^("ADDR"),$G(^("MD")):^("MD"),1:"")
 .Q:ADR=""
 .S I=I+1,^TMP($P,I)=$J(ADR,18)_" | "_$$HBR^%L1FRM($G(^MRKZ(N)),22)_" | "_$J(N,5)
 ;
 S MAC="^TMP($P)"
 S %L2VIEW("T1")=": miyexc mifkxn , 'geex' ywn zxfra ,oiivl `p"
 S %L2VIEW("Y1")=6
 S %L2VIEW("H")=14
 S %L2VIEW("FIND")=2
 S %L2VIEW("SORT")=2
 S %L2VIEW("SORT",2)="H"
 S %L2VIEW("SORT","MASTER")=1
 S %L2VIEW("SORT","HEAD")="IP zaezk e` mcen 'qn|         fkxn  my         | fkxn "
 D ^%L2VIEW
 I $L($G(%L2VIN)),'$D(^L2VMM($J,%L2VIN)),%L2VIN,$G(%I) S ^L2VMM($J,%L2VIN)=%L2VNM
 I '$D(^L2VMM($J)) D A^%L1SC S %SC("ST")=1 Q
 K MRKZ
 S N="",I=0 F  S N=$O(^L2VMM($J,N)) Q:N=""  D
 .N LKH,MODEM,SHEM
 .S LKH=$$SPA^%L1FRM($P(^L2VMM($J,N),"|",3))
 .S MRKZ(LKH)=$G(^MRKZ(LKH))
 K ^TMP($P)
 Q
