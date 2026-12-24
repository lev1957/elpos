W3ANSFDB ; [ 05.07.26 11:33 ] [ 09.01.13 19:16 ] [ 19.06.12 12:04 ] 
 N (JB,%ARG,%REM)
 ;;M ^[$$^W3MAIN]LEVDB($H)=%ARG
 S FDB=$G(%ARG("FDB"))
 I '$L(FDB) Q
 S FDB=$$CNWEB^%L1FRM(FDB)
 N I
 F I=1:1:$L(FDB,";") D
 .S ANS=$P(FDB,";",I)
 .S HZW=$P(ANS,":")
 .S HZR=$P(ANS,":",2)
 .I 'HZW!'HZR Q
 .S $P(@$$^W3ORD(HZW)@(HZW,"S"),";",2)=2
 .S ^[$$^W3MAIN]W3ORDSND(HZW)=$H_";OK;;;"_HZR
 .;;D SNDMSH(HZW)
 Q
 ;
SNDMSH(HZW) ;
 N MSHORD,FLMSH,CMD
 S FLMSH="/pos/tmp/tmpmsh"_$R(10000000)
 S MSHORD=$$MSHORD(HZW)
 ;
 I MSHORD D
 .O FLMSH:(NEWVERSION:REWIND) U FLMSH
 .W "url=https://www.mishloha.co.il/rashad/approve_order.php?real_order_id="_MSHORD
 .C FLMSH
 .S CMD="curl -s -k -K "_FLMSH_" -o /tmp/mshou"
 .S ^[$$^W3MAIN]W3CMD($O(^W3CMD(99999999),-1)+1)=CMD
 .ZSY CMD
 .ZSY "rm -f "_FLMSH
 Q
 ;
MSHORD(HZW) ;
 N ASM
 S ASM=$$HZMLAK^W3HZMST(HZW)
 I ASM["/",$P(ASM,"/",2) S ASM=$P(ASM,"/",2)
 I $$MKR^W3HZMST(HZW)=12 Q ASM
 Q ""
 
