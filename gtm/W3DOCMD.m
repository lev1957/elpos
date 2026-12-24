W3DOCMD ; [ 17.06.26 10:51 ] [ 17.02.26 16:46 ] [ 14.01.25 15:46 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 S FDB=$G(%ARG("FDB"))
 ;;S ^AA("W3DOCMD","FDB")=FDB
 ;;S ^AA("W3DOCMD","MSDR")=$G(%ARG("MSDR"))
 ;;S ^AA("W3DOCMD","MSD")=$G(%ARG("MSD"))
 S MSDR=$G(%ARG("MSDR")) Q:MSDR=""
 S MSD=$G(%ARG("MSD")) Q:MSD=""
 ;
 S H=+$H
 S CMD=$G(^|$$^W3MAIN|W2CMDSET(H,MSDR,MSD)) I CMD="" D  Q
 .W "<DoCmd>"_MSD_"<>"_CMD_"</DoCmd>",!
 ;
 S ^|$$^W3MAIN|W2CMDSETA(H,MSDR,MSD,$P($H,",",2))=$G(^|$$^W3MAIN|W2CMDSET(H,MSDR,MSD))
 K ^|$$^W3MAIN|W2CMDSET(H,MSDR,MSD)
 S ST="<DoCmd>"_MSD_"<>"_CMD_"</DoCmd>"
 ;;S ^AA("W3DOCMD","CMD")=ST
 W ST,!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
