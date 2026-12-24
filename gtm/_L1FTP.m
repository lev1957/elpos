%L1FTP(ADR,FL) ; [ 10.11.16 15:51 ] [ 06.08.15 13:55 ] [ 04.08.15 08:53 ]
 ;;N %ST S %ST="ncftpput -u lev -p 17101957 "_ADR_" /home/lev/ "_FL_" > /dev/null"
 N %ST S %ST="/pos/sbin/ftpsend.sh "_FL_" "_ADR ; -- /home/lev/upload
 ;;N %ST S %ST=$$WEBL^W3MAIN_"ftpsend.sh "_FL_" "_ADR
 S ^L1FTP(+$H,"CMD",$P($H,",",2))=%ST
 ZSY %ST
 S ^L1FTP(+$H,"ZSY",$P($H,",",2))=$ZSY
 Q  ;
 ;
TV(ADR,FL,USR,PSW) ;
 S PORT=44828
 S ADR="ftp1.marketman.co.il"
 S USR="rashad"
 S PSW="d8fdfSDFew82k"
 D TV1(FL,ADR,USR,PSW,PORT) ;
 Q
 ;
TV1(FL,ADR,USR,PSW,PORT) ;
 S %ST="/usr/bin/ncftpput -u "_USR_" -p "_PSW_" -P "_PORT_" "_ADR_" . "_FL_" > /dev/null"
 S ^L1FTP(+$H,"CMD",$P($H,",",2))=%ST
 ZSY %ST
 S ^L1FTP(+$H,"ZSY",$P($H,",",2))=$ZSY
 Q
TV2(FL);
 S PORT=44828
 S ADR="ftp1.marketman.co.il"
 S USR="rashad"
 S PSW="d8fdfSDFew82k"
 S %ST="/usr/bin/ncftpput -u "_USR_" -p "_PSW_" -P "_PORT_" "_ADR_" NewFormat "_FL_" > /dev/null"
 S ^L1FTP(+$H,"CMD",$P($H,",",2))=%ST
 ZSY %ST
 S ^L1FTP(+$H,"ZSY",$P($H,",",2))=$ZSY
 Q
 
 
 
 
 
 
