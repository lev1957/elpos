W4SNDPRP(JB,DT) ; [ 01.08.23 12:05 ] [ 23.06.23 14:46 ] [ 18.05.23 06:42 ] 
 N (JB,%ARG,%REM,DT)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 N TMP S TMP=$$^W4MAIN("TMPPC") K @TMP
 ;
 D CRTMPPC^W4TMPREP(DT,DT)
 ;
 S N="",I=0 F  S N=$O(@TMP@(N)) S I=I+1 Q:N=""
 S ATIME=$G(AVR(DT))
 S SHZ=I
 S FDBT=DT_";"_ATIME_"~"_SHZ
 ;
 N MSD S MSD=$G(@$$^W4PRM@("WEB","MSD"))
 N FILEINT S FILEINT="timprep"_MSD_"_"_DT
 N URLT S URLT=$$OU^W3ASKURL_"w3ansprep.jsp?"
 S MSDR=$G(@$$^W4PRM@("WEB","MSDR"))
 I 'MSDR S MSDR=$G(@$$^W4PRM@("IT4WEB","MSDR"))
 S PRM="MSDR="_MSDR_"&MSD="_$G(@$$^W4PRM@("WEB","MSD"))_"&PSW="_$G(@$$^W4PRM@("WEB","PSW"))
 ;
 D SEND(FILEINT,URLT,PRM,FDBT)
 K @TMP
 Q  ;
 ;
 ;
SEND(FILEIN,URL,PRM,FDB)
 D SEND^W3ASKFD1(FILEIN,URL,PRM,FDB)
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
