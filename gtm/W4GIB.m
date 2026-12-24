W4GIB(ACT,GL,IND) ; [ 27.09.26 14:58 ] [ 01.07.25 10:20 ] [ 20.02.25 13:27 ] 
 N GLGB
 I $E(GL,$L(GL))'[")" S GLGB=GL_"("
 E  S GLGB=$E(GL,1,$L(GL)-1)_","
 N J F J=1:1:$L(IND,";") D
 .S GLGB=GLGB_""""_$P(IND,";",J)_""","
 S GLGB=$E(GLGB,1,$L(GLGB)-1)_")"
 ;
 I ACT="K" D ^%S2GLSV(GLGB,$$^W4FGIB,"K") Q
 D ^%S2GLSV(GLGB,$$^W4FGIB)
 Q
 ;
 ;
RCVGIB(JB,GL) ;
 N $ZT S $ZT="K @$$^W4flag(""RCVGIB"") S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I $G(GL)="" S GL=$$^W4GL("RCVGIB")
 N RCVGIB,TM,SEC,OLDTIME,PR,glflag
 S glflag=$$^W4flag_"(""RCVGIB"")"
 N SHR S SHR=0
RCVGIBCYC ;
 I $$^%L1FLAG(glflag) Q
 I '$G(@glflag) S @glflag=$J
 I $D(@$$^W4GL("STLOOP")@("PC")) K @glflag Q
 ;
 S SHR=SHR+1
 S ^SHR=SHR
 I '(SHR#100) D
 .ZSY "/home/gtmuser/igib/scp4iash"
 .ZSY "/home/gtmuser/gib/scp4padash"
 .ZSY "/home/gtmuser/gib/scp4yaash"
 .ZSY "/home/gtmuser/gib/scp4ash"
 ;
 S RCVGIB=$G(@GL) I RCVGIB=""!(RCVGIB="00:00") G RCVGIBEND
 ;
 S PR=0
RCVGIBCYC1 ;
 S TM=RCVGIB*3600+($P(RCVGIB,":",2)*60)
 S SEC=$P($H,",",2)
 ;
 I SEC<TM G RCVGIBEND
 I SEC>(TM+300) G RCVGIBEND
 ;
 S OLDTIME=$G(@GL@("LAST"))
 I $$DIF^%L1TIME($H,OLDTIME)<30 G RCVGIBEND
 ZSY "/home/gtmuser/igib/scp4iall"
 ZSY "/home/gtmuser/gib/scp4padgib"
 ZSY "/home/gtmuser/gib/scp4yagib"
 ZSY "/home/gtmuser/gib/scp4all"
 S @GL@($ZD($H,"YYMMDD 24:60"))=$ZSY
 S @GL@("LAST")=$H
RCVGIBEND H 20 G RCVGIBCYC
 ;
 ;
GIB(JB,GL) ;
 N $ZT S $ZT="K @$$^W4flag(""W4GIB"") S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 N GIB,TM,SEC,OLDTIME,glflag
 I $G(GL)="" S GL=$$^W4GL("W4GIB")
 S glflag=$$^W4flag_"(""W4GIB"")"
 F  Q:$$^%L1FLAG(glflag)  Q:$G(@$$^W4GL("STLOOP")@("PC"))  D GIBCYC H 60
 K @glflag
 Q
 ;
GIBCYC ;
 ZSY "cp /opt/Modularity/SPI/bin/AshraitDB.db /home/gtmuser/ash.db"
 N PATH S PATH=$$PATHGB^W4FGIB
 N YYMMDD S YYMMDD=$ZD($H,"YYMMDD")
 ZSY "cp "_PATH_"\#J"_YYMMDD_" /home/gtmuser/GIBJ"
 ;
 S GIB=$G(@GL) I GIB=""!(GIB="00:00") S GIB="02:00"
GIBCYC1 S TM=GIB*3600+($P(GIB,":",2)*60)
 S SEC=$P($H,",",2)
 ;
 I SEC<TM G GIBEND
 I SEC>(TM+500) G GIBEND
 ;
 S OLDTIME=$G(@GL@("LAST"))
 I $$DIF^%L1TIME($H,OLDTIME)<30 G GIBEND
 K ^pc,^pc1
 D ^W4BCKUP(JB)
 S @GL@($ZD($H,"YYMMDD 24:60"))=$ZSY
 S @GL@("LAST")=$H
 I $$SUPER^W3PRM,$P($H,",",2)<(6*3600) D CRSUG^W4HZTFR
GIBEND Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
