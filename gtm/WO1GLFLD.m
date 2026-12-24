WO1GLFLD ; [ 13.08.09 18:29 ] [
PTIHA ;
 S A100(1100)="A100"
 S A100(1101)=$TR($J("",9)," ",0) ;-  MISP RESHIMA
 S A100(1102)=$$HP^WO1P
 S A100(1103)=$$RN^WO1P
 S A100(1104)="&OF1.30&"
 S A100(1105)=$TR($J("",50)," ","!") ; -- SHIMUSH ATIDI
 Q
SGIRA ;
 S Z900(1150)="Z900"
 S Z900(1151)=$TR($J("",9)," ",0) ; MISP RESHIMA
 S Z900(1152)=$$HP^WO1P
 S Z900(1153)=$$RN^WO1P
 S Z900(1154)="&OF1.30&"
 S Z900(1155)=$TR($J("",15)," ","0") ; SAH RESHIMOT
 S Z900(1156)=$TR($J("",50)," ","!") ; ATIDI
 Q
HEADER ;
 S C100(1200)="C100"
 S C100(1201)=$TR($J("",9)," ",0) ; MISP RESHIMA
 S C100(1202)=$TR($J($$HP^WO1P,9)," ",0)
 S C100(1203)=$TR($J("",3)," ",0) ; SUG MISMAH
 S C100(1204)=$TR($J("",20)," ","!") ; MISP MISMAH
 S C100(1205)=$TR($J("",8)," ","0") ; TAARIH HAFAKA (YYYYMMDD)
 S C100(1206)=$TR($J("",4)," ","0") ; SHAA
 S C100(1207)=$TR($J("",50)," ","!") ; SHEM LAK/SAPAK
 S C100(1208)=$TR($J("",50)," ","!") ; REHOV LAK/SAP
 S C100(1209)=$TR($J("",10)," ","!") ; BAIT
 S C100(1210)=$TR($J("",30)," ","!") ; IR
 S C100(1211)=$TR($J("",8)," ","!") ; MIKUD
 S C100(1212)=$TR($J("",30)," ","!") ; MEDINA
 S C100(1213)=$TR($J("",2)," ","!") ; KOD MEDINA
 S C100(1214)=$TR($J("",15)," ","!") ; TEL LAK /SAP
 S C100(1215)=$TR($J("",9)," ","0") ; HP LAK/SAPAK
 S C100(1216)=$TR($J("",8)," ","0") ; TAARIH EREH (YYYYMMDD)
 S C100(1217)=$TR($J("",15)," ","0") ; SHUM SOFI BE MATAH (12V2)
 S C100(1218)=$TR($J("",3)," ","!") ; MATAH
 S C100(1219)=$TR($J("",15)," ","0") ; SHUM LIFNEY HANAHA
 S C100(1220)=$TR($J("",15)," ","0") ; HANAHAT MISMAH
 S C100(1221)=$TR($J("",15)," ","0") ; SHUM AHAREY HANAHA LIFNEY MAM
 S C100(1222)=$TR($J("",15)," ","0") ; MAM
 S C100(1223)=$TR($J("",15)," ","0") ; SHUM AHAREY HANAHA KOLEL MAM ( KABALA - LELO NIKUY MAKOR)
 S C100(1224)=$TR($J("",12)," ","0") ; NIKUY MAS   MAKOR
 S C100(1225)=$TR($J("",15)," ","!") ; CODE LAK /SAP
 S C100(1226)=$TR($J("",10)," ","!") ; SADE HATAMA
 S C100(1228)=$TR($J("",1)," ","!") ; SIMAN BITUL
 S C100(1230)=$TR($J("",8)," ","0") ; TAAR MISMAH
 S C100(1231)=$TR($J("",7)," ","!") ; SNIF
 S C100(1232)=$TR($J("",29)," ","!") ;  ATIDI
 Q
DETCB ;
 S D120(1300)="D120"
 S D120(1301)=$TR($J("",9)," ",0) ;-  MISP RESHIMA
 S D120(1302)=$$HP^WO1P
 S D120(1303)=$TR($J("",3)," ",0) ; SUG MISM
 S D120(1304)=$TR($J("",20)," ","!") ; MISP MISM
 S D120(1305)=$TR($J("",4)," ",0) ;-  MISP SHURA BEMISMAH
 S D120(1306)=$TR($J("",1)," ",0) ;-  SUG TASHL
 S D120(1307)=$TR($J("",10)," ",0) ;-  MISP BANK
 S D120(1308)=$TR($J("",10)," ",0) ;-  MISP SNIF
 S D120(1309)=$TR($J("",15)," ",0) ;-  MISP HESHBON
 S D120(1310)=$TR($J("",10)," ",0) ;-  MISP CHECK
 S D120(1311)=$TR($J("",8)," ",0) ;-  LE PRAON
 S D120(1312)=$TR($J("",15)," ",0) ;-  TOTAL
 S D120(1313)=$TR($J("",1)," ",0) ;-  CODE HEVRA SOLEKET
 S D120(1314)=$TR($J("",20)," ","!") ;-  SHEM KARTIS NISLAK
 S D120(1315)=$TR($J("",1)," ",0) ;-  SUG ISKAT ASHRAI
 S D120(1320)=$TR($J("",7)," ","!") ;-  SNIF
 S D120(1321)=$TR($J("",75)," ","!") ;-  ATIDI
 Q
DET ;
 S D110(1250)="D110"
 S D110(1251)=$TR($J("",9)," ",0) ;-  MISP RESHIMA
 S D110(1252)=$$HP^WO1P
 S D110(1253)=$TR($J("",3)," ",0) ; SUG MISM
 S D110(1254)=$TR($J("",20)," ","!") ; MISP MISM
 S D110(1255)=$TR($J("",4)," ",0) ;-  MISP SHURA BEMISMAH
 S D110(1256)=$TR($J("",3)," ",0) ;-  SUG MISM
 S D110(1257)=$TR($J("",20)," ","!") ;-  MISP MISM BASIS
 S D110(1258)="0"
 S D110(1259)=$TR($J("",20)," ","!") ;-  COD PARIT PNIMI
 S D110(1260)=$TR($J("",30)," ","!") ;-  SHEM PARIT
 S D110(1261)=$TR($J("",50)," ","!") ;-  SHEM YAZRAN
 S D110(1262)=$TR($J("",30)," ","!") ;-  BARCODE
 S D110(1263)=$TR($J("",20)," ","!") ;-  TEUR EM (dcigi)
 S D110(1264)=$TR($J("",17)," ",0) ;-  X9(12)V9(4)  - KAMUT
 S D110(1265)=$TR($J("",15)," ",0) ;-  MAHIR LELO MAM (YAH)
 S D110(1266)=$TR($J("",15)," ",0) ;-  HNH LE SHUR
 S D110(1267)=$TR($J("",15)," ",0) ;-  SAH SHURA
 S D110(1268)=$TR($J("",4)," ",0) ;-  % MAM BE SHURA
 S D110(1270)=$TR($J("",7)," ","!") ;- MISP SNIF
 S D110(1271)=$TR($J("",43)," ","!") ;-  ATIDI
 Q
MLY ;
 S M100(1450)="M100"
 S M100(1451)=$TR($J("",9)," ",0) ;-  MISP RESHIMA
 S M100(1452)=$$HP^WO1P
 S M100(1453)=$TR($J("",20)," ","!") ;-  BC ?
 S M100(1454)=$TR($J("",20)," ","!") ;-  MISP PARIT ECEL SAPAK
 S M100(1455)=$TR($J("",20)," ","!") ;-  MISP PARIT PNIMI
 S M100(1456)=$TR($J("",50)," ","!") ;-  SHEM PARIT
 S M100(1457)=$TR($J("",10)," ","!") ;-  CODE MIUN ( MAHL, KVUZA )
 S M100(1458)=$TR($J("",30)," ","!") ;-  TEUR COD MIUN
 S M100(1459)=$TR($J("",20)," ","!") ;-  TEUR EM
 S M100(1460)=$TR($J("",12)," ","0") ;-  ITRAT PTIHA (KAMUT)
 S M100(1461)=$TR($J("",12)," ","0") ;-  SAH KNISOT BE PARIT
 S M100(1462)=$TR($J("",12)," ","0") ;-  SAH ECIYOT BE PARIT
 S M100(1463)=$TR($J("",10)," ","0") ;-  MH ALUT BE SOF TKUFA MI HUZ
 S M100(1464)=$TR($J("",10)," ","0") ;-  MH ALUT BE MAHSANIM  (BIFNIM)
 S M100(1466)=$TR($J("",50)," ","!") ;-  MH ALUT BE SOF TKUFA
 Q
