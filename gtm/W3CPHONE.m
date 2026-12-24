W3CPHONE ; [ 25.02.12 15:07 ] [ 24.10.10 20:58 ] [ 13.08.10 21:20 ]
 Q
 N (JB,%ARG,%REM)
 S REST=$G(%ARG("RESTID")) Q:REST=""
 S MSD=$G(^[$$^W3MAIN]W3CPM(REST)) Q:'MSD
 ;;I 'MSD D PUT^%W1PRM("ERR","NOMSD") Q
 D PUT^%W1PRM("MSD",MSD)
 D PUT("ORDERID","HZMLAK")
 D PUT("ORDERDATE","DAT")
 D PUT("CLIENTNAME","NAME","H")
 D PUT("CLPHONE","NMB")
 D PUT("CLCELLULAR","PELE")
 D PUT("CLFAX","FAX")
 D PUT("CLEMAIL","EMAIL")
 D PUT("COMPANY","COMP","H")
 D PUT("CITY","CITY","H")
 D PUT("STREET","STREET","H")
 D PUT("HOMENUM","HOME")
 D PUT("FLOOR","FLOOR","H")
 D PUT("FLAT","FLAT","H")
 D PUT("ENTRANCE","ENTRANCE","H")
 D PUT("LCOMMENTS","COMMENT","H")
 D PUT("ORDSUM","TSHL")
 D PUT("DLVFEENIS","DMSH")
 D PUT("DLVPERCDISC","AHUZ")
 D PUT("DLVDISCNIS","HNH")
 ;
 D PUT^W3HZMST(JB,"DATCB",$ZD($H,"DD.MM.YY  24:60"))
 D PUT^W3HZMST(JB,"CODTS",6)
 D PUT^W3HZMST(JB,"MKR",55)
 ;
 S SH=0
 D ORDITEMS($G(%ARG("ORDITEMS")))
 ;
 Q
 ;
PUT(ARGNM,RKV,PR) ;
 N A S A=$G(%ARG(ARGNM))
 S VL=A
 I $TR(VL,"-","")?1N.N S VL=$TR(VL,"-","")
 I VL="-1" S VL=""
 ;
 I $G(PR)="H" S VL=$$INVH^%L1FRM(VL)
 ;
 I ARGNM="ORDERID" D
 .S VL=$E(VL,7,14)
 ;
 I ARGNM="CLPHONE" D
 .S VL=$TR(VL,"!-,.","")
 ;
 I ARGNM="ORDERDATE" D  Q
 .N DAT S DAT=$E(VL,7,8)_"."_$E(VL,5,6)_"."_$E(VL,3,4)
 .D PUT^W3HZMST(JB,"DAT",DAT)
 .N SHAA S SHAA=$E(VL,10,11)_":"_$E(VL,12,13)
 .I DAT=$ZD($H,"DD.MM.YY")!'$TR(SHAA,":",""),SHAA*3600+($P(SHAA,":",2)*60)-$P($H,",",2)<1800 D
 ..S SHAA=$$TM^W3TIME($H,$G(%ARG("CITY")))
 .D PUT^W3HZMST(JB,"SHAA",SHAA)
 ;
 ;
 D PUT^W3HZMST(JB,RKV,VL)
 Q
 ;
 ;
ORDITEMS(A) ;
 D PUT^%W3DEB("W3CPHONE-ORDITEMS","A=A")
 S SH=0
 S MAIN=$$SPA^%L1FRM($P(A,"|"))
 S NMMAIN=""
 S CDMAIN=""
 S NOCD=0
 ;
 I MAIN?1N.N1"-".E D  G OI1
 .S CDMAIN=$$SPA^%L1FRM($P(MAIN,"-"))
 .S NMMAIN=$$SPA^%L1FRM($P(MAIN,CDMAIN_"-",2,20))
 ;
 I MAIN?.E1"-"1N.E D  G OI1
 .S CDMAIN=$P($P(MAIN,"-",2)," ")
 .S NMMAIN=$$SPA^%L1FRM($P(MAIN,"-"))
 ;
 I MAIN?1N.N1" ".E D  G OI1
 .S CDMAIN=$P(MAIN," ")
 .S NMMAIN=$$SPA^%L1FRM($P(MAIN," ",2,255))
 ;
 ;;I '$$NUM(MAIN) D  S NOCD=1
 .S CDMAIN=$P($P(A,":",2)," ")
 .S NMMAIN=$P($P(A,":",2),"~")
 .S NMMAIN=$P(NMMAIN," ",2,20)
 .S NMMAIN=$P(A,"|")_" "_$$SPA^%L1FRM(NMMAIN)
 ;
 S NOCD=0
 I '$$NUM(MAIN) D
 .N I F I=1:1:$L(A,"~") D
 ..S B=$P(A,"~",I)
 ..I B[":" S B=$P(B,":",2)
 ..I B?1N.N1"." D  S NOCD=2 Q
 ...S CDMAIN=$P(B,".")
 ...S NMMAIN=$P($P(B,".",2),"~")
 ...I NMMAIN["-" S NMMAIN=$P(NMMAIN,"-")
 ...S NMMAIN=$$SPA^%L1FRM(NMMAIN)
 .Q:NOCD
 .S CDMAIN=$P($$SPA^%L1FRM($P(A,":",2))," ")
 .S NMMAIN=$P($P(A,CDMAIN_" ",2),"~")
 .S NMMAIN=$P(A,"|")_" "_$$SPA^%L1FRM(NMMAIN)
 .S NOCD=1
 ;
OI1 S NMMAIN=$$INVH^%L1FRM(NMMAIN)
 S SH=SH+1
 S QN=1
 S MH=$J($P($G(%ARG("PAYTYPE")),"|",2),2,2)
 S HR=""
 I A["drxez:" D
 .S HR=$P($P(A,"drxez:",2),"~")
 .S HR=$$SPA^%L1FRM(HR)
 .S HR=$$INVH^%L1FRM(HR)
 S UR=0
 S @$$^W3TMPORD@(JB,SH)=UR_"~"_CDMAIN_"~"_NMMAIN_"~"_MH_"~"_QN_"~~"_HR
 ;
 S ADD=$P(A,"|",2,200)
 ;
 N I F I=$L(ADD,"~"):-1:1+NOCD D
 .S FLD=$P(ADD,"~",I) Q:FLD?." "
 .S FLD=$$SPA^%L1FRM(FLD)
 .S HR="",MH="",NM="",COD="",QN=""
 .I FLD[" X " D
 ..S COD=$$SPA^%L1FRM($P($P(FLD," X ",2)," "))
 ..S QN=$$SPA^%L1FRM($P(FLD," X "))
 ..S NM=$P(FLD," ",4,20)
 .I FLD[":" D
 ..S FLD=$P(FLD,":",2)
 ..S COD=$P(FLD," ")
 ..S NM=$P(FLD," ",2,20)
 .I NM[" - " D
 ..S NM=$P(NM," - ")
 .
 .S NM=$$INVH^%L1FRM($$SPA^%L1FRM(NM))
 .I COD[".",NOCD=2 Q
 .S SH=SH+1
 .S UR=1
 .I 'QN S QN=1
 .S @$$^W3TMPORD@(JB,SH)=UR_"~"_COD_"~"_NM_"~"_MH_"~"_QN_"~~"_HR
 ;
 D TERM^W3ORDVW
 Q
NUM(ST) ;
 N OK S OK=0
 N J F J=1:1:$L(ST)  I $A(ST,J)>47,$A(ST,J)<58 S OK=1 Q
 Q OK
