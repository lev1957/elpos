W4HSBSV(HB,LKH,DOP,DF,SHUM,CODDOC,FUNC) ; [ 04.02.24 15:20 ] [ 14.02.19 04:27 ] [ 02.02.19 05:26 ] 
 Q:HB<1
 ;
 L +@$$^W4GL("KLF"):1
 L +@$$^W4GL("KLIN"):1
 ;
 I CODDOC="H" D
 .I HB>$P($G(@$$^W4GL("KLF")),"\",2) D
 ..S $P(@$$^W4GL("KLF"),"\",2)=HB
 ;
 I CODDOC="TZ" D
 .I HB>$P($G(@$$^W4GL("KLF")),"\",4) D
 ..S $P(@$$^W4GL("KLF"),"\",4)=HB
 ;
 I CODDOC="HI" D
 .I HB>$P($G(@$$^W4GL("KLF")),"\",5) D
 ..S $P(@$$^W4GL("KLF"),"\",5)=HB
 ;
 S @$$^W4GL("KLIN")@(CODDOC,HB)=LKH_DOP
 S @$$^W4GL("KLIN")@("DT",CODDOC,DF)=HB
 S @$$^W4GL("KLIN")@("DT",CODDOC,DF,HB)=$H
 ;
 D ^%S3GLSV($$^W4GL("KLIN")_"(""DT"","""_CODDOC_""","""_DF_""")",$$^W4FGIB)
 L  ;
 ;
 D ^W4LKHDZ ; -- 24/11/16 *** LEV
 ;
 I CODDOC="HMK" G END
 ;
 D
 .N DATE,CUSN,NUMBER,COD,SUM D ^W4KLINIT
 .S DATE=$ZD(DF,"YYMMDD"),NUMBER=HB,COD=FUNC,SUM=SHUM
 .D
 ..I '$G(@$$^W4GL("P1EZL")@(LKH)) S CUSN=LKH Q
 ..S CUSN=$G(@$$^W4GL("P1EZL")@(LKH))
 .
 .I CODDOC="TMZ" S SUM=-SHUM
 .D ^W4KLUP
 .D ^%S3GLSV($$^W4GL("KLF")_"("""_CUSN_""","""_CODDOC_""","""_NUMBER_""")",$$^W4FGIB)
 ;
END D ^%S3GLSV($$^W4GL("KLIN")_"("""_CODDOC_""","_HB_")",$$^W4FGIB)
 Q
 
 
 
 
 
 
 
 
 
 
