W4LKTN ;  [ 04.10.26 12:33 ] [ 14.09.26 06:56 ] [ 22.07.26 03:26 ] 
 I $G(JB)="" W "JB NOT DEFINED !" Q
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 N MSDR,W3MSDR,TMP,TMPSN
 S MSDR=$G(%ARG("MSDR"))
 S W3MSDR="^|$$^W3MAIN|W3MSDR"
 I MSDR="" W "MSDR NOT DEFINED !" Q
 N TMPPROT S TMPPROT=$$^W4MAIN("TMPPROT") K @TMPPROT
 ;
 D
 .N UCI,MSDF
 .K @$$^W4MAIN("TMPLKG")
 .S MSDF=$O(^[$$^W3MAIN]W3MSDR(MSDR,""))
 .S UCI=$G(^[$$^W3MAIN]UCI(+MSDF))
 .;
 .M @$$^W4MAIN("TMPLKG")=^|UCI|SUGL
 .
 .N N S N=999 F  S N=$O(@$$^W4GL("LKH")@(N)) Q:N=""  D
 ..N NM S NM=$G(^(N)) 
 ..I NM'="",$G(^|$$^W3MAIN|W4LK(N))="" S ^|$$^W3MAIN|W4LK(N)=NM
 ;
 S GLMSD=$$^W4MAIN("TMPMSD") K @GLMSD
 N N S N="" F  S N=$O(@W3MSDR@(MSDR,N)) Q:N=""  D
 .S @GLMSD@(N)=$G(^|$$^W3MAIN|W3MSD(N))
 ;
 ;;M ^AA("TMPLKG")=^TMPLKG
 ;
 D ^%W1ARG
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ERWB^%L1X"
 D ^W4IN K %L1PC S SHL=""
 ;
 K %L1PC
 S %REPN="W4LKTN"
 S %REPN("TRH","NM")=$$TV^%W1DICT($$^%W1LNG,"DATE")
 S %REPN("PRTN")=$$^%W1JB
 S %REPN("MSDR")=MSDR
 ;
 K @$$^%W1GLPRM
 M @$$^%W1GLPRM@("REPN")=%REPN
 S @$$^%W1GLPRM@("VAL","MSDR")=MSDR
 S @$$^%W1GLPRM@("BEGIN")=1
 Q
 ;
 ;
MSDR ;
 Q
 ;
DT ;
 I DT<METRH S OK=0 Q
 I DT>ADTRH S OK=2 Q
 N REPDAYS S REPDAYS=$$GETP^%W1PRM("REPDAYS")
 I REPDAYS,'$E(REPDAYS,$$^%L1DC(DT,8)) S OK=0 Q
 S TRH=$ZD(DT,"DD.MM.YY")
 S TMPPROT=$$^W4MAIN("TMPPROT")
 N MS S MS="" F  S MS=$O(^|$$^W3MAIN|W3MSDR(MSDR,MS)) Q:MS=""  D
 .I $D(^|$$^W3MAIN|W4LKTN(MSDR,DT,MS))<10 D
 ..I +$G(MS)=10299 Q
 ..N SH S SH=$O(@TMPPROT@(999999),-1)+1
 ..S @TMPPROT@(SH)="! zxyl sipq ipezp oia dn`zd wecal `p -  "_$$MSD^W3R(+MS)_" "_+MS_" sipq  "_$ZD(DT,"DD.MM.YY")_" jix`z"
 Q
 ;
MSD ;
 S MSD1=$$MSD^W3R(+MSD)
 I MSD<MEMSD S OK=0 Q
 I MSD>ADMSD S OK=2 Q
 I $G(MSD),'$D(^|$$^W3MAIN|W3MSDR(MSDR,MSD)) S OK=0 Q
 ;
 Q
 ;
 ;
LKR ;
 I $G(LKR),LKR<MELKR S OK=0 Q
 I $G(LKR),LKR>ADLKR S OK=2 Q
 I $G(LKR) D LKG(LKR) I MELKG!ADLKG,LKG<MELKG!(LKG>ADLKG) S OK=0 Q
 ;;S ^AA("W4LKTN-LKR")=LKR
 ;;S ^AA("W4LKTN-LKR",LKR,"MSD")=$G(MSD)
 S LKR1=$$LK1(LKR,$G(MSD))
 Q
 ;
LK ;
 ;;I LK=LKR S LK="",LK1="" Q
 I LK<MELK S OK=0 Q
 I LK>ADLK S OK=2 Q
 ;;S ^AA("W4LKTN-LK")=LK
 S LK1=$$LK1(LK,$G(MSD))
 I $G(LK)="" S OK=2 Q
 D LKG(LK)
 I $G(LKG),MELKG!ADLKG,LKG<MELKG!(LKG>ADLKG) S OK=0 Q
 Q
 ;
 ;
HZ ; 
 I HZ<MEHZ S OK=0 Q
 I HZ>ADHZ S OK=2 Q
 S ^AA("W4LKTN",HZ,"OK")=1
 ;;S ^AA("W4LKTN-HZ")=HZ
 S x1=$P($G(@GLOB),"*")
 ;;S x2=$$H2U^%L1FRM($P($G(@GLOB),"*",2))
 S x2=$P($G(@GLOB),"*",2)
 S x3=$P($G(@GLOB),"*",3)
 S x4=$P($G(@GLOB),"*",6)
 I x4 S x4=$ZD(x4,"DD.MM.YY")
 I 'x4,$G(TRH) S x4=TRH I x4?5N S x4=$ZD(x4,"DD.MM.YY")
 ;
 I $G(LKG)="" D
 .S LKG=$P($G(@GLOB),"*",4)
 .S LKG1=$P($G(@GLOB),"*",5)
 .S ^AA("W4LKTN",HZ,"LKG")=LKG
 .S ^AA("W4LKTN",HZ,"MELKG")=MELKG
 .S ^AA("W4LKTN",HZ,"ADLKG")=ADLKG
 .I LKG,LKG<MELKG!(LKG>ADLKG) S OK=0
 ;
 S ^AA("W4LKTN",HZ,"LKG","OK")=OK
 I $G(OK)=0!($G(OK)=2) Q
 ;
 D
 .I x3["-" Q 
 .I $E(x3)="5" S x3="0"_$E(x3,1,2)_"-"_$E(x3,3,20) Q
 .I $E(x3,1,2)="05" S x3=$E(x3,1,3)_"-"_$E(x3,4,20) Q
 S ^AA("W4LKTN",HZ,"OK1")=OK
 Q 
 ;
 ;
LK1(LK,MSD) ;
 N LK1
 D
 .I $G(MSD),$G(^|$$^W3MAIN|W4LK(LK,MSD))'?.P S LK1=$G(^(MSD)) Q
 .S LK1=$G(^|$$^W3MAIN|W4LK(LK))
 Q LK1 
 ;;
LKG(LK) ;
 N UCI,MSDF S (LKG,LKG1)=""
 S MSDF=$O(^[$$^W3MAIN]W3MSDR(MSDR,""))
 S UCI=$G(^[$$^W3MAIN]UCI(+MSDF)) Q:UCI=""
 S LKG1=""
 S LKG=$P($G(^|UCI|LKH(LK,2)),"*",5) Q:LKG=""
 S LKG1=$G(^|UCI|SUGL(LKG))
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
