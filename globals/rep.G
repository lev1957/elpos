%GO Global Output Utility
GT.M 24-DEC-2026 12:22:42
^rep
mixvln itl mihixt g"ec
^rep("AH")
zegex` g"ec
^rep("AH",0,"OVED")
caer;5.
^rep("AH",0,"OVED","FILE")
^NAME
^rep("AH",0,"OVED","M2")
S OVED1=$G(^NAME(OVED,1))
^rep("AH",0,"OVED","OUT")
OVED1
^rep("AH",0,"OVED","SET")
1
^rep("AH",0,"OVED1")
caer my;12H
^rep("AH",0,"OVED1","SET")
0
^rep("AH",0,"OVED1","SH")
1
^rep("AH",0,"SUG")
dgex` beq;10H
^rep("AH",0,"SUG","SET")
0
^rep("AH",0,"SUG","SH")
1
^rep("AH",0,"TRH")
jix`z;8D
^rep("AH",0,"TRH","SET")
0
^rep("AH",0,"TRH","SH")
1
^rep("AH",0,"x1")
zenk;5,0
^rep("AH",0,"x2")
;,
^rep("AH","COD")
TRH*OVED*OVED1*SUG*x1
^rep("AH","CT")
0*0*0
^rep("AH","FLD")
TRH*OVED*SUG*x1
^rep("AH","FLD0")

^rep("AH","GLOB1")
^AH
^rep("AH","GLOB2")
^AH(OVED,DT,IND)
^rep("AH","LPT")
B
^rep("AH","MIUN")
2*1*3
^rep("AH","QUERY","micaer itl g""ec","CT")
0*0*0
^rep("AH","QUERY","micaer itl g""ec","FLD0")

^rep("AH","QUERY","micaer itl g""ec","MIUN")
2*1*3
^rep("AH","QUERY","micaer itl g""ec","SIK0")
0*1*0
^rep("AH","QUERY","mikix`z itl g""ec","CT")
0*0*0
^rep("AH","QUERY","mikix`z itl g""ec","FLD0")

^rep("AH","QUERY","mikix`z itl g""ec","MIUN")
1*2*3
^rep("AH","QUERY","mikix`z itl g""ec","SIK0")
1*0*0
^rep("AH","SIK")
1*
^rep("AH","SIK0")
0*1*0
^rep("AH","US",2)
S TRH=$$^%L1DC(DT,1)
^rep("AH","US",3)
S SUG=$G(^AHSUG(IND)),x1=1
^rep("BIT")
mihixt milehia g"ec
^rep("BIT",0,"HB")
zipeayg;8
^rep("BIT",0,"HZM")
dpnfd;7
^rep("BIT",0,"HZM","SH")
1
^rep("BIT",0,"LKH")
gewl 'qn;10
^rep("BIT",0,"LKH","FILE")
^LKH
^rep("BIT",0,"LKH","OUT")
LKH1
^rep("BIT",0,"LKH1")
gewl my;20H
^rep("BIT",0,"NAME")
gewl my;12H
^rep("BIT",0,"NAME","SH")
1
^rep("BIT",0,"NCAB")
zipeayg;6
^rep("BIT",0,"NCAB","SH")
0
^rep("BIT",0,"NMB")
gewl xtqn;10
^rep("BIT",0,"NMB","FILE")
^LKH
^rep("BIT",0,"NMB","OUT")
NAME
^rep("BIT",0,"PAR")
hixt 'qn;8
^rep("BIT",0,"PAR","FILE")
^PAR
^rep("BIT",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^rep("BIT",0,"PAR","OUT")
PAR1
^rep("BIT",0,"PAR1")
hixt xe`z;16H
^rep("BIT",0,"PAR1","SH")
1
^rep("BIT",0,"PSL")
gily cew;3
^rep("BIT",0,"PSL","FILE")
^P1SL
^rep("BIT",0,"PSL","OUT")
PSL1
^rep("BIT",0,"PSL1")
gily my;10H
^rep("BIT",0,"PSL1","SH")
1
^rep("BIT",0,"SHAA")
dryl;5
^rep("BIT",0,"SHAA","SH")
1
^rep("BIT",0,"SL")
gily cew;5
^rep("BIT",0,"SL","FILE")
^P1SL
^rep("BIT",0,"SL","OUT")
SL1
^rep("BIT",0,"SL1")
gily my;12H
^rep("BIT",0,"SUGT")
melyz beq;5
^rep("BIT",0,"SUGT","SH")
1
^rep("BIT",0,"TRH")
jix`z;8D
^rep("BIT",0,"TRH","M2")
S TRH=$$^%L1DC(DT,1)
^rep("BIT",0,"TRH","SH")
1
^rep("BIT",0,"TS")
melyzl;8
^rep("BIT",0,"TSHL")
melyzl;8
^rep("BIT",0,"TSHL","OUT")
TSHL
^rep("BIT",0,"x1")
lhea;4,0
^rep("BIT",0,"x2")
mekqa;8,2
^rep("BIT",0,"x3")
;,
^rep("BIT","COD")
TRH*SHAA*HZM*PAR*PAR1*x1*x2
^rep("BIT","CT")
0*0*0*0*0*0
^rep("BIT","FLD")
TRH*SHAA*HZM*PAR*x1*x2
^rep("BIT","FLD0")
*-*-***
^rep("BIT","GLOB1")
^VRM($J)
^rep("BIT","GLOB2")
^VRM($J,DT,SHAA,HZM,PAR)
^rep("BIT","LPT")
B
^rep("BIT","MIUN")
1*3*1*2*0*0
^rep("BIT","MIUN","PROG")
TRH^P1DPBIT
^rep("BIT","QUERY","(gahndn e`vi `ly mihixt itl) fkexn","CT")
0*0*0*0*0*0
^rep("BIT","QUERY","(gahndn e`vi `ly mihixt itl) fkexn","FLD0")
*-*-***
^rep("BIT","QUERY","(gahndn e`vi `ly mihixt itl) fkexn","MIUN")
1*3*1*2*0*0
^rep("BIT","QUERY","(gahndn e`vi `ly mihixt itl) fkexn","SIK0")
1*0*0*0*0*0
^rep("BIT","QUERY","(gahndn e`vi `ly mihixt itl) hxetn","CT")
0*0*0*0*0*0
^rep("BIT","QUERY","(gahndn e`vi `ly mihixt itl) hxetn","FLD0")
*****
^rep("BIT","QUERY","(gahndn e`vi `ly mihixt itl) hxetn","MIUN")
2*4*3*1*0*0
^rep("BIT","QUERY","(gahndn e`vi `ly mihixt itl) hxetn","SIK0")
0*0*0*1*0*0
^rep("BIT","QUERY","(gahndn e`viy mihixt itl) fkexn","CT")
0*0*0*0*0*0
^rep("BIT","QUERY","(gahndn e`viy mihixt itl) fkexn","FLD0")
*-*-***
^rep("BIT","QUERY","(gahndn e`viy mihixt itl) fkexn","MIUN")
1*3*1*2*0*0
^rep("BIT","QUERY","(gahndn e`viy mihixt itl) fkexn","SIK0")
1*0*0*0*0*0
^rep("BIT","QUERY","(gahndn e`viy mihixt itl) hxetn","CT")
0*0*0*0*0*0
^rep("BIT","QUERY","(gahndn e`viy mihixt itl) hxetn","FLD0")
*****
^rep("BIT","QUERY","(gahndn e`viy mihixt itl) hxetn","MIUN")
2*4*3*1*0*0
^rep("BIT","QUERY","(gahndn e`viy mihixt itl) hxetn","SIK0")
0*0*0*1*0*0
^rep("BIT","SHP","KOD")
P1HZH
^rep("BIT","SIK")
1*1*
^rep("BIT","SIK0")
1*0*0*0*0*0
^rep("BIT","US",2)
S TRH=$$^%L1DC(DT,1)
^rep("BIT","US",5)
D PAR^P1DPBIT
^rep("BITS")
zeaiq itl mihixt milehia g"ec
^rep("BITS",0,"HZM")
dpnfd;7
^rep("BITS",0,"HZM","SH")
1
^rep("BITS",0,"MLZR")
xvln;5
^rep("BITS",0,"MLZR","FILE")
^NAME
^rep("BITS",0,"MLZR","M2")
S MLZR1=$$^P1NAME(MLZR)
^rep("BITS",0,"MLZR","OUT")
MLZR1
^rep("BITS",0,"MLZR1")
xvln my;10H
^rep("BITS",0,"MLZR1","SH")
1
^rep("BITS",0,"PAR")
hixt 'qn;8
^rep("BITS",0,"PAR","FILE")
^PAR
^rep("BITS",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^rep("BITS",0,"PAR","OUT")
PAR1
^rep("BITS",0,"PAR1")
hixt xe`z;16H
^rep("BITS",0,"PAR1","SH")
1
^rep("BITS",0,"SHAA")
dryl;5
^rep("BITS",0,"SHAA","SH")
1
^rep("BITS",0,"SIBA")
daiq;4
^rep("BITS",0,"SIBA","FILE")
^P1SBIT
^rep("BITS",0,"SIBA","OUT")
SIBA1
^rep("BITS",0,"SIBA1")
daiq xe`z;10H
^rep("BITS",0,"SIBA1","SH")
1
^rep("BITS",0,"TRH")
jix`z;8D
^rep("BITS",0,"TRH","SH")
1
^rep("BITS",0,"x1")
lhea;4,0
^rep("BITS",0,"x2")
mekqa;8,2
^rep("BITS",0,"x3")
;,
^rep("BITS","COD")
SIBA1*MLZR*MLZR1*TRH*SHAA*HZM*PAR*PAR1*x1*x2
^rep("BITS","CT")
2*0*0*0*0*0
^rep("BITS","FLD")
SIBA1*MLZR*TRH*SHAA*HZM*PAR*x1*x2
^rep("BITS","FLD0")
*-**-****
^rep("BITS","GLOB1")
^VRM($J)
^rep("BITS","GLOB2")
^VRM($J,SIBA1,MLZR,DT,SHAA,HZM,PAR)
^rep("BITS","LPT")
B
^rep("BITS","MIUN")
1*2*3*2*4*2
^rep("BITS","MIUN","PROG")
TRH^P1DPBITS
^rep("BITS","QUERY","1.  hxetn mihixt itl zeaiq","CT")
2*0*0*0*0*0
^rep("BITS","QUERY","1.  hxetn mihixt itl zeaiq","FLD0")
*-**-****
^rep("BITS","QUERY","1.  hxetn mihixt itl zeaiq","MIUN")
1*2*3*2*4*2
^rep("BITS","QUERY","1.  hxetn mihixt itl zeaiq","SIK0")
1*0*0*0*0*1
^rep("BITS","QUERY","2.  fkexn mihixt itl zeaiq","CT")
0*0*0*0*0*0
^rep("BITS","QUERY","2.  fkexn mihixt itl zeaiq","FLD0")
*-*-*-*-***
^rep("BITS","QUERY","2.  fkexn mihixt itl zeaiq","MIUN")
1*2*3*2*4*2
^rep("BITS","QUERY","2.  fkexn mihixt itl zeaiq","SIK0")
1*0*0*0*0*1
^rep("BITS","QUERY","3.       mikix`z itl zeaiq","CT")
2*0*0*0*0*0
^rep("BITS","QUERY","3.       mikix`z itl zeaiq","FLD0")
*-**-****
^rep("BITS","QUERY","3.       mikix`z itl zeaiq","MIUN")
1*2*2*2*3*4
^rep("BITS","QUERY","3.       mikix`z itl zeaiq","SIK0")
1*0*0*0*0*1
^rep("BITS","QUERY","4.       zeaiq itl mikix`z","CT")
0*0*2*0*0*0
^rep("BITS","QUERY","4.       zeaiq itl mikix`z","FLD0")
*-**-****
^rep("BITS","QUERY","4.       zeaiq itl mikix`z","MIUN")
2*2*1*2*3*4
^rep("BITS","QUERY","4.       zeaiq itl mikix`z","SIK0")
1*0*1*0*0*1
^rep("BITS","QUERY","5.        mixvln itl zeaiq","CT")
2*0*0*0*0*0
^rep("BITS","QUERY","5.        mixvln itl zeaiq","FLD0")
***-****
^rep("BITS","QUERY","5.        mixvln itl zeaiq","MIUN")
1*2*3*2*4*5
^rep("BITS","QUERY","5.        mixvln itl zeaiq","SIK0")
1*1*0*0*0*0
^rep("BITS","QUERY","6.        zeaiq itl mixvln","CT")
2*1*0*0*0*0
^rep("BITS","QUERY","6.        zeaiq itl mixvln","FLD0")
***-****
^rep("BITS","QUERY","6.        zeaiq itl mixvln","MIUN")
2*1*3*2*4*5
^rep("BITS","QUERY","6.        zeaiq itl mixvln","SIK0")
1*1*1*0*0*0
^rep("BITS","SHP","KOD")
P1HZH
^rep("BITS","SHP","PROG")
S MAS(5)=$S($G(EXIT)=1:"gahndn e`viy mihixt",$G(EXIT)=2:"gahndn e`vi `ly mihixt",1:" mihixtd lk")_" itl g""ec"
^rep("BITS","SIK")
1*1*
^rep("BITS","SIK0")
1*0*0*0*0*1
^rep("BITS","US",4)
S TRH=$$^%L1DC(DT,1)
^rep("BITS","US",7)
D PAR^P1DPBITS
^rep("CHMA")
miwiy ihxt 
^rep("CHMA",0,"ASMA")
`zknq`;6
^rep("CHMA",0,"ASMA","SH")
1
^rep("CHMA",0,"BANK")
wpa;3
^rep("CHMA",0,"BANK","SH")
1
^rep("CHMA",0,"CHEK")
wiy 'qn;9
^rep("CHMA",0,"CHEK","SH")
1
^rep("CHMA",0,"DAT")
dlaw jix`z;8D
^rep("CHMA",0,"DAT","SH")
1
^rep("CHMA",0,"DATE")
dlaw jix`z;8D
^rep("CHMA",0,"HESH")
oeayg 'qn;10
^rep("CHMA",0,"HESH","SH")
1
^rep("CHMA",0,"LPR")
oerxtl;8D
^rep("CHMA",0,"LPR","SH")
1
^rep("CHMA",0,"SNIF")
sipq;4
^rep("CHMA",0,"SNIF","SH")
1
^rep("CHMA",0,"SUM")
mekq;7
^rep("CHMA",0,"TZ")
zedf 'qn;9
^rep("CHMA",0,"TZ","SH")
1
^rep("CHMA",0,"x1")
mekq;7,2
^rep("CHMA",0,"x2")
;,
^rep("CHMA","COD")
DAT*LPR*HESH*SNIF*BANK*CHEK*TZ*ASMA*x1
^rep("CHMA","CT")
0*0*0*0*0*0*0*0
^rep("CHMA","FLD")
DAT*LPR*HESH*SNIF*BANK*CHEK*TZ*ASMA*x1
^rep("CHMA","FLD0")
********
^rep("CHMA","GLOB1")
^CHECK
^rep("CHMA","GLOB2")
^CHECK(DAT,KUP,MSHM,NSID)
^rep("CHMA","LPT")
B
^rep("CHMA","MIUN")
1*2*3*4*5*6*7*8
^rep("CHMA","QUERY","dlaw jix`z itl","CT")
0*0*0*0*0*0*0*0
^rep("CHMA","QUERY","dlaw jix`z itl","FLD0")
********
^rep("CHMA","QUERY","dlaw jix`z itl","MIUN")
1*2*3*4*5*6*7*8
^rep("CHMA","QUERY","dlaw jix`z itl","SIK0")
1*0*0*0*0*0*0*0
^rep("CHMA","QUERY","oerxtl jix`z itl","CT")
0*0*0*0*0*0*0*0
^rep("CHMA","QUERY","oerxtl jix`z itl","FLD0")

^rep("CHMA","QUERY","oerxtl jix`z itl","MIUN")
2*1*3*4*5*6*7*8
^rep("CHMA","QUERY","oerxtl jix`z itl","SIK0")
0*1*0*0*0*0*0*0
^rep("CHMA","SIK")
1*
^rep("CHMA","SIK0")
1*0*0*0*0*0*0*0
^rep("CHMA","US",1)
D DAT^PLCHMA ; S OK=1 I DAT<MEDAT!(DAT>ADDAT) S OK=0
^rep("CHMA","US",2)
S OK=1
^rep("CHMA","US",3)
S OK=1
^rep("CHMA","US",4)
D SET^PLCHMA
^rep("DCIB")
qeaiq zegewl ly ninelyz g"ec
^rep("DCIB",0,"CARD")
'qn;0
^rep("DCIB",0,"CARD","SET")
1
^rep("DCIB",0,"CARD","SH")
1
^rep("DCIB",0,"CMP")
dxag 'qn;8
^rep("DCIB",0,"CMP","SET")
1
^rep("DCIB",0,"CMP","SH")
1
^rep("DCIB",0,"HZ")
dpnfd 'qn;9
^rep("DCIB",0,"HZ","SET")
1
^rep("DCIB",0,"HZ","SH")
1
^rep("DCIB",0,"HZLK")
gewl zpnfd;10
^rep("DCIB",0,"HZLK","SET")
1
^rep("DCIB",0,"HZLK","SH")
1
^rep("DCIB",0,"TRH")
melyz jix`z;8D
^rep("DCIB",0,"TRH","SET")
0
^rep("DCIB",0,"TRH","SH")
1
^rep("DCIB",0,"x1")
qihxk 'qn;22,0
^rep("DCIB",0,"x2")
melyz mekq;10,2
^rep("DCIB",0,"x3")
;,
^rep("DCIB","COD")
TRH*HZ*CMP*HZLK*x1*x2
^rep("DCIB","CT")
0*0*0*0
^rep("DCIB","FLD")
TRH*HZ*CMP*HZLK*x1*x2
^rep("DCIB","FLD0")

^rep("DCIB","GLOB1")
^VRM($J)
^rep("DCIB","GLOB2")
^VRM($J,DT,HZ,CMP,HZLK)
^rep("DCIB","LPT")
B
^rep("DCIB","MIUN")
1*2*3*4
^rep("DCIB","QUERY","fkexn mikix`z itl","CT")
0*0*0*0
^rep("DCIB","QUERY","fkexn mikix`z itl","FLD0")
*-*-*-*-*
^rep("DCIB","QUERY","fkexn mikix`z itl","MIUN")
1*2*3*4
^rep("DCIB","QUERY","fkexn mikix`z itl","SIK0")
0*0*0*0
^rep("DCIB","QUERY","fkexn zexag itl","CT")
0*0*0*0
^rep("DCIB","QUERY","fkexn zexag itl","FLD0")
*-**-*-*
^rep("DCIB","QUERY","fkexn zexag itl","MIUN")
2*3*1*4
^rep("DCIB","QUERY","fkexn zexag itl","SIK0")
0*0*1*0
^rep("DCIB","QUERY","hxetn mikix`z itl","CT")
0*0*0*0
^rep("DCIB","QUERY","hxetn mikix`z itl","FLD0")

^rep("DCIB","QUERY","hxetn mikix`z itl","MIUN")
1*2*3*4
^rep("DCIB","QUERY","hxetn mikix`z itl","SIK0")
1*0*0*0
^rep("DCIB","QUERY","hxetn zexag itl","CT")
0*0*0*0
^rep("DCIB","QUERY","hxetn zexag itl","FLD0")

^rep("DCIB","QUERY","hxetn zexag itl","MIUN")
2*3*1*4
^rep("DCIB","QUERY","hxetn zexag itl","SIK0")
1*0*1*0
^rep("DCIB","SIK")
0*1*
^rep("DCIB","SIK0")
1*0*0*0
^rep("DCIB","US",2)
S TRH=$$^%L1DC(DT,1)
^rep("DCIB","US",5)
D HZLK^P1DCIB
^rep("DCIB","US",6)
D HZLK^P1DCIB
^rep("DLKP")
hxetn zegewl g"ec
^rep("DLKP",0,"DAT")
qwcpi`;0
^rep("DLKP",0,"DAT","SET")
1
^rep("DLKP",0,"DAT","SH")
0
^rep("DLKP",0,"KTV")
zaezk;24H
^rep("DLKP",0,"KTV","SET")
0
^rep("DLKP",0,"KTV","SH")
1
^rep("DLKP",0,"NOMTD")
dcerz 'qn;9
^rep("DLKP",0,"NOMTD","SET")
1
^rep("DLKP",0,"NOMTD","SH")
1
^rep("DLKP",0,"STRING")
gewl 'qn;11
^rep("DLKP",0,"STRING","FILE")
^LKH
^rep("DLKP",0,"STRING","OUT")
STRING1
^rep("DLKP",0,"STRING","SET")
1
^rep("DLKP",0,"STRING1")
gewl my;24H
^rep("DLKP",0,"STRING1","SET")
0
^rep("DLKP",0,"STRING1","SH")
1
^rep("DLKP",0,"SUGTD")
dcerz ceq;0
^rep("DLKP",0,"SUGTD","SET")
1
^rep("DLKP",0,"SUGTD","SH")
1
^rep("DLKP",0,"SUGTD1")
xe`z;11H
^rep("DLKP",0,"SUGTD1","SET")
0
^rep("DLKP",0,"SUGTD1","SH")
0
^rep("DLKP",0,"TRH")
jix`z;8D
^rep("DLKP",0,"TRH","SET")
0
^rep("DLKP",0,"TRH","SH")
1
^rep("DLKP",0,"x1")
dcerza mekq;12,0
^rep("DLKP",0,"x2")
daeg;8,2
^rep("DLKP",0,"x3")
zekf;8,2
^rep("DLKP",0,"x4")
dxzi;8,2
^rep("DLKP",0,"x5")
;,
^rep("DLKP","COD")
STRING*STRING1*KTV*DAT*TRH*SUGTD*SUGTD1*NOMTD*x1*x2*x3*x4
^rep("DLKP","CT")
1*1*0*0*0*0*0
^rep("DLKP","FLD")
STRING*KTV*DAT*TRH*SUGTD*SUGTD1*NOMTD*x1*x2*x3*x4
^rep("DLKP","GLOB1")
^VRM(PRTN)
^rep("DLKP","GLOB2")
^VRM(PRTN,STRING,DAT,SUGTD,NOMTD,NP)
^rep("DLKP","LPT")
B
^rep("DLKP","MIUN")
1*2*3*4*5*6*7
^rep("DLKP","MIUN","PROG")
FRM^W4DLKP
^rep("DLKP","SIK")
*1*1**
^rep("DLKP","SIK0")
1*0*0*0*0*0*0
^rep("DLKP","US",0)
D STRING^W4DLKP
^rep("DLKP","US",2)
D STRING^W4DLKP
^rep("DLKP","US",3)
D TRH^W4DLKP
^rep("DLKP","US",4)
D SUGTD^W4DLKP
^rep("DLKP","US",6)
D NP^W4DLKP
^rep("DMVC")
rvana zeipw zxiav g"ec
^rep("DMVC",0,"JOMH")
dcil 'z;8
^rep("DMVC",0,"JOMH","SH")
1
^rep("DMVC",0,"KTV")
zaezk;20H
^rep("DMVC",0,"KTV","SH")
0
^rep("DMVC",0,"LKH")
gewl;10
^rep("DMVC",0,"LKH","FILE")
^LKH
^rep("DMVC",0,"LKH","OUT")
LKH1
^rep("DMVC",0,"LKH1")
gewl my;16H
^rep("DMVC",0,"LKH1","SH")
0
^rep("DMVC",0,"MVC")
rvan;4
^rep("DMVC",0,"MVC","SH")
1
^rep("DMVC",0,"PRT")
hixt;5
^rep("DMVC",0,"PRT","FILE")
^PAR
^rep("DMVC",0,"PRT","M2")
S PRT1=$$SHEM^P1P(PRT)
^rep("DMVC",0,"PRT","OUT")
PRT1
^rep("DMVC",0,"PRT1")
hixt my;16
^rep("DMVC",0,"PRT1","SH")
0
^rep("DMVC",0,"SHR")
dxey;4
^rep("DMVC",0,"SHR","SH")
1
^rep("DMVC",0,"SHURA")
dxey;3
^rep("DMVC",0,"SHURA","SH")
1
^rep("DMVC",0,"TRH")
jix`z;8D
^rep("DMVC",0,"TRH","SH")
1
^rep("DMVC",0,"x1")
zenk;4,0
^rep("DMVC",0,"x2")
mekq;8,2
^rep("DMVC",0,"x3")
;,
^rep("DMVC","COD")
MVC*LKH*LKH1*TRH*PRT*PRT1*SHR*x1*x2
^rep("DMVC","CT")
0*0*0*0*0
^rep("DMVC","FLD")
MVC*LKH*TRH*PRT*SHR*x1*x2
^rep("DMVC","FLD0")
*-*-****
^rep("DMVC","GLOB1")
^P1MVCL1
^rep("DMVC","GLOB2")
^P1MVCL1(MVC,LKH,SHR,DT,PRT)
^rep("DMVC","LPT")
B
^rep("DMVC","MIUN")
1*4*5*2*3
^rep("DMVC","QUERY","gewl itl oein","CT")
0*0*0*0*0
^rep("DMVC","QUERY","gewl itl oein","FLD0")
**-***
^rep("DMVC","QUERY","gewl itl oein","MIUN")
1*2*5*3*4
^rep("DMVC","QUERY","gewl itl oein","SIK0")
1*1*0*0*0
^rep("DMVC","QUERY","hixt itl oein","CT")
0*0*0*0*0
^rep("DMVC","QUERY","hixt itl oein","FLD0")
*-*-****
^rep("DMVC","QUERY","hixt itl oein","MIUN")
1*4*5*2*3
^rep("DMVC","QUERY","hixt itl oein","SIK0")
1*0*0*1*0
^rep("DMVC","SIK")
1*1*
^rep("DMVC","SIK0")
1*0*0*1*0
^rep("DMVC","US",-1)
I MVC'=1,MVC'=3 S OK=0
^rep("DMVC","US",1)
I MVC'=1,MVC'=3 S OK=0
^rep("DMVC","US",4)
S TRH=$$^%L1DC(DT,1)
^rep("DMVC","US",5)
D PRT^P1DMVC1
^rep("DOHT")
mitih g"ec
^rep("DOHT",0,"HZ")
dpnfd;7
^rep("DOHT",0,"HZ","SET")
1
^rep("DOHT",0,"HZ","SH")
1
^rep("DOHT",0,"HZM")
dpnfd;7
^rep("DOHT",0,"HZM","SET")
1
^rep("DOHT",0,"HZM","SH")
1
^rep("DOHT",0,"MLZ")
xvln;5
^rep("DOHT",0,"MLZ","SET")
1
^rep("DOHT",0,"MLZ","SH")
1
^rep("DOHT",0,"MLZ1")
xvln my;12H
^rep("DOHT",0,"MLZ1","SET")
0
^rep("DOHT",0,"MLZ1","SH")
1
^rep("DOHT",0,"TRH")
jix`z;8D
^rep("DOHT",0,"TRH","SET")
0
^rep("DOHT",0,"TRH","SH")
1
^rep("DOHT",0,"x1")
`"ka mitih;10,2
^rep("DOHT",0,"x2")
dtwda mitih;10,2
^rep("DOHT",0,"x3")
w'v mitih;10,2
^rep("DOHT",0,"x4")
onefna mitih;10,2
^rep("DOHT",0,"x5")
mitih k"dq;10,2
^rep("DOHT",0,"x6")
;,
^rep("DOHT","COD")
MLZ*MLZ1*TRH*HZ*x1*x2*x3*x4*x5
^rep("DOHT","CT")
2*2*0*0
^rep("DOHT","FLD")
MLZ*MLZ1*TRH*HZ*x1*x2*x3*x4*x5
^rep("DOHT","GLOB1")
^VRM($J)
^rep("DOHT","GLOB2")
^VRM($J,DT,MLZ,HZ)
^rep("DOHT","LPT")
B
^rep("DOHT","MIUN")
1*2*3*4
^rep("DOHT","SIK")
1*1*1*1*1*
^rep("DOHT","SIK0")
1*0*0*0
^rep("DOHT","US",0)
D HZM^P1DOHTIP
^rep("DOHT","US",2)
D DT^P1DOHTIP
^rep("DOHT","US",3)
D MLZ1^P1DOHTIP
^rep("DOHT","US",4)
D HZ^P1DOHTIP
^rep("DPARC","FLD0")
-*-*****
^rep("DPMH")
mixign itl zexikn
^rep("DPMH",0,"DAT")
jix`z;8D
^rep("DPMH",0,"DAT","SH")
1
^rep("DPMH",0,"DATT")
jix`z;8D
^rep("DPMH",0,"DATT","SET")
0
^rep("DPMH",0,"DATT","SH")
1
^rep("DPMH",0,"MH")
xign;7
^rep("DPMH",0,"MH","SH")
1
^rep("DPMH",0,"MH1")
xign;8
^rep("DPMH",0,"MH1","SET")
0
^rep("DPMH",0,"MH1","SH")
1
^rep("DPMH",0,"MHL")
dwlgn;5
^rep("DPMH",0,"MHL","FILE")
^DEP
^rep("DPMH",0,"MHL","OUT")
MHL1
^rep("DPMH",0,"MHL","SET")
0
^rep("DPMH",0,"MHL1")
xe`z;12H
^rep("DPMH",0,"MHL1","SET")
0
^rep("DPMH",0,"MHL1","SH")
0
^rep("DPMH",0,"PARIT")
hixt cew;8
^rep("DPMH",0,"PARIT","FILE")
^PAR
^rep("DPMH",0,"PARIT","M2")
D PAR1^P1DPMH
^rep("DPMH",0,"PARIT","OUT")
PARIT1
^rep("DPMH",0,"PARIT","SET")
1
^rep("DPMH",0,"PARIT1")
hixt xe`z;18H
^rep("DPMH",0,"PARIT1","SET")
0
^rep("DPMH",0,"PARIT1","SH")
0
^rep("DPMH",0,"SUGP")
dveaw;5
^rep("DPMH",0,"SUGP","FILE")
^PARSUG
^rep("DPMH",0,"SUGP","OUT")
SUGP1
^rep("DPMH",0,"SUGP","SET")
0
^rep("DPMH",0,"SUGP1")
dveaw xe`z;12H
^rep("DPMH",0,"SUGP1","SET")
0
^rep("DPMH",0,"SUGP1","SH")
0
^rep("DPMH",0,"x1")
zenk;7,0
^rep("DPMH",0,"x2")
dgpd;6,1
^rep("DPMH",0,"x3")
mekq;9,1
^rep("DPMH",0,"x4")
n"rn iptl;9,1
^rep("DPMH",0,"x5")
;,
^rep("DPMH","COD")
MHL*MHL1*SUGP*SUGP1*PARIT*PARIT1*MH1*DATT*x1*x2*x3*x4
^rep("DPMH","CT")
1*1*0*0*2*0*0
^rep("DPMH","FLD")
MHL*SUGP*PARIT*MH1*DATT*x1*x2*x3*x4
^rep("DPMH","FLD0")
*******
^rep("DPMH","GLOB1")
^TEMPMH($P)
^rep("DPMH","GLOB2")
^TEMPMH($P,DAT,MRK,PARIT,MH)
^rep("DPMH","LPT")
B
^rep("DPMH","MIUN")
1*2*4*5*3*4**0
^rep("DPMH","QUERY","iztewz","CT")
1*2*0*0*2*0*0
^rep("DPMH","QUERY","iztewz","FLD0")
****-***
^rep("DPMH","QUERY","iztewz","MIUN")
1*2*3*4*3*4**0
^rep("DPMH","QUERY","iztewz","SIK0")
1*1*0*0*1*0*0
^rep("DPMH","QUERY","mini itl hxetn","CT")
1*1*0*0*2*0*0
^rep("DPMH","QUERY","mini itl hxetn","FLD0")
*******
^rep("DPMH","QUERY","mini itl hxetn","MIUN")
1*2*4*5*3*4**0
^rep("DPMH","QUERY","mini itl hxetn","SIK0")
1*1*0*0*1*0*0
^rep("DPMH","QUERY","zeveaw `ll iztewz","CT")
1*2*0*0*2*0*0
^rep("DPMH","QUERY","zeveaw `ll iztewz","FLD0")
*-***-***
^rep("DPMH","QUERY","zeveaw `ll iztewz","MIUN")
1*2*2*3*3*4**0
^rep("DPMH","QUERY","zeveaw `ll iztewz","SIK0")
1*1*0*0*1*0*0
^rep("DPMH","QUERY","zewlgne zeveaw `ll iztewz","CT")
1*2*0*0*2*0*0
^rep("DPMH","QUERY","zewlgne zeveaw `ll iztewz","FLD0")
-*-***-***
^rep("DPMH","QUERY","zewlgne zeveaw `ll iztewz","MIUN")
1*2*1*2*3*4**0
^rep("DPMH","QUERY","zewlgne zeveaw `ll iztewz","SIK0")
1*1*0*0*1*0*0
^rep("DPMH","SHP","KOD")
DPMH
^rep("DPMH","SHP","PROG")
S MAS(5)=SSOAD
^rep("DPMH","SIK")
1*1*1*1**1*0*
^rep("DPMH","SIK0")
1*1*0*0*1*0*0
^rep("DPMH","US",2)
D DAT^P1DPMH
^rep("DPMH","US",4)
D PAR^P1DPMH
^rep("DPMH","US",5)
D MH^P1DPMH
^rep("DPMN")
mihixt zeny itl zexikn
^rep("DPMN",0,"DAT")
jix`z;8D
^rep("DPMN",0,"DAT","SH")
1
^rep("DPMN",0,"DATT")
jix`z;8D
^rep("DPMN",0,"DATT","SET")
0
^rep("DPMN",0,"DATT","SH")
1
^rep("DPMN",0,"MH")
xign;7
^rep("DPMN",0,"MH","SH")
1
^rep("DPMN",0,"MH1")
xign;8
^rep("DPMN",0,"MH1","SET")
0
^rep("DPMN",0,"MH1","SH")
1
^rep("DPMN",0,"MHL")
dwlgn;5
^rep("DPMN",0,"MHL","FILE")
^DEP
^rep("DPMN",0,"MHL","OUT")
MHL1
^rep("DPMN",0,"MHL","SET")
0
^rep("DPMN",0,"MHL1")
xe`z;12H
^rep("DPMN",0,"MHL1","SET")
0
^rep("DPMN",0,"MHL1","SH")
0
^rep("DPMN",0,"PARIT")
hixt cew;8
^rep("DPMN",0,"PARIT","FILE")
^PAR
^rep("DPMN",0,"PARIT","SET")
1
^rep("DPMN",0,"PARIT","SH")
1
^rep("DPMN",0,"PARIT1")
hixt xe`z;18H
^rep("DPMN",0,"PARIT1","SET")
1
^rep("DPMN",0,"PARIT1","SH")
1
^rep("DPMN",0,"SUGP")
dveaw;5
^rep("DPMN",0,"SUGP","FILE")
^PARSUG
^rep("DPMN",0,"SUGP","OUT")
SUGP1
^rep("DPMN",0,"SUGP","SET")
0
^rep("DPMN",0,"SUGP1")
dveaw xe`z;12H
^rep("DPMN",0,"SUGP1","SET")
0
^rep("DPMN",0,"SUGP1","SH")
0
^rep("DPMN",0,"x1")
zenk;7,0
^rep("DPMN",0,"x2")
dgpd;6,1
^rep("DPMN",0,"x3")
mekq;9,1
^rep("DPMN",0,"x4")
n"rn iptl;9,1
^rep("DPMN",0,"x5")
;,
^rep("DPMN","COD")
MHL*MHL1*SUGP*SUGP1*PARIT1*PARIT*MH1*DATT*x1*x2*x3*x4
^rep("DPMN","CT")
1*2*0*0*0*0*0
^rep("DPMN","FLD")
MHL*SUGP*PARIT1*PARIT*MH1*DATT*x1*x2*x3*x4
^rep("DPMN","FLD0")
*******
^rep("DPMN","GLOB1")
^TEMPMH($P)
^rep("DPMN","GLOB2")
^TEMPMH($P,DAT,MRK,PARIT1,PARIT,MH)
^rep("DPMN","LPT")
B
^rep("DPMN","MIUN")
1*3*4*5*6*2**0
^rep("DPMN","QUERY","iztewz","CT")
1*2*0*0*0*0*0
^rep("DPMN","QUERY","iztewz","FLD0")
*****-****
^rep("DPMN","QUERY","iztewz","MIUN")
1*2*3*4*5*4**0
^rep("DPMN","QUERY","iztewz","SIK0")
1*1*1*0*0*0*0
^rep("DPMN","QUERY","mini itl hxetn","CT")
1*2*0*0*0*0*0
^rep("DPMN","QUERY","mini itl hxetn","FLD0")
*******
^rep("DPMN","QUERY","mini itl hxetn","MIUN")
1*3*4*5*6*2**0
^rep("DPMN","QUERY","mini itl hxetn","SIK0")
1*1*1*0*0*0*0
^rep("DPMN","QUERY","zeveaw `ll iztewz","CT")
1*2*2*0*0*0*0
^rep("DPMN","QUERY","zeveaw `ll iztewz","FLD0")
*-****-****
^rep("DPMN","QUERY","zeveaw `ll iztewz","MIUN")
1*2*2*3*4*4**0
^rep("DPMN","QUERY","zeveaw `ll iztewz","SIK0")
1*1*1*0*0*0*0
^rep("DPMN","QUERY","zewlgne zeveaw `ll iztewz","CT")
1*2*0*0*0*0*0
^rep("DPMN","QUERY","zewlgne zeveaw `ll iztewz","FLD0")
-*-****-****
^rep("DPMN","QUERY","zewlgne zeveaw `ll iztewz","MIUN")
1*2*1*2*3*4**0
^rep("DPMN","QUERY","zewlgne zeveaw `ll iztewz","SIK0")
1*1*1*0*0*0*0
^rep("DPMN","SHP","KOD")
DPMH
^rep("DPMN","SHP","PROG")
S MAS(5)=SSOAD
^rep("DPMN","SIK")
1*1*1*1**1*0*
^rep("DPMN","SIK0")
1*1*1*0*0*0*0
^rep("DPMN","US",2)
D DAT^P1DPMH
^rep("DPMN","US",6)
D MH^P1DPMN
^rep("DPNO")
exknp `ly mihixt g"ec
^rep("DPNO",0,"PAR")
hixt 'qn;8
^rep("DPNO",0,"PAR","FILE")
^PAR
^rep("DPNO",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^rep("DPNO",0,"PAR","OUT")
PAR1
^rep("DPNO",0,"PAR1")
hixt my;24H
^rep("DPNO",0,"PAR1","SH")
1
^rep("DPNO",0,"TRH")
jix`z;8D
^rep("DPNO",0,"TRH","SH")
1
^rep("DPNO",0,"x1")
xign;8,2
^rep("DPNO",0,"x2")
;,
^rep("DPNO","COD")
TRH*PAR*PAR1*x1
^rep("DPNO","CT")
0*0
^rep("DPNO","FLD")
TRH*PAR*x1
^rep("DPNO","FLD0")
-**
^rep("DPNO","GLOB1")
^PAR
^rep("DPNO","GLOB2")
^PAR(PAR)
^rep("DPNO","LPT")
B
^rep("DPNO","MIUN")
1*1
^rep("DPNO","SIK")
*
^rep("DPNO","SIK0")
0*0
^rep("DPNO","US",-1)
D PAR^P1DPNO
^rep("DPNO","US",1)
D PAR^P1DPNO
^rep("DPSP")
zeveaw itl mihixt g"ec
^rep("DPSP",0,"PAR")
hixt cew;8
^rep("DPSP",0,"PAR","M2")
S PRT1=$$SHEM^P1P(PAR)
^rep("DPSP",0,"PAR","OUT")
PRT1
^rep("DPSP",0,"PRT")
hixt 'qn;8
^rep("DPSP",0,"PRT","FILE")
^PAR
^rep("DPSP",0,"PRT","M2")
D PRT1^P1DPSP
^rep("DPSP",0,"PRT","OUT")
PRT1
^rep("DPSP",0,"PRT1")
hixt xe`z;20H
^rep("DPSP",0,"PRT1","SH")
0
^rep("DPSP",0,"SUGP")
mihixt zveaw;5
^rep("DPSP",0,"SUGP","FILE")
^PARSUG
^rep("DPSP",0,"SUGP","OUT")
SUGP1
^rep("DPSP",0,"SUGP1")
dveaw xe`z;8
^rep("DPSP",0,"SUGP1","SH")
0
^rep("DPSP",0,"TRH")
jix`z;8D
^rep("DPSP",0,"TRH","SH")
1
^rep("DPSP",0,"x1")
zenk;5,0
^rep("DPSP",0,"x2")
mekq;8,2
^rep("DPSP",0,"x3")
dgpd;7,2
^rep("DPSP",0,"x4")
ehp k"dq;8,2
^rep("DPSP",0,"x5")
oexg` xign;7,2
^rep("DPSP",0,"x6")
dveawn %;5,2
^rep("DPSP",0,"x7")
ehp k"dqn%;8,2
^rep("DPSP",0,"x8")
;,
^rep("DPSP","COD")
SUGP*SUGP1*PRT*PRT1*x1*x2*x3*x4*x5*x6*x7
^rep("DPSP","CT")
2*0*0
^rep("DPSP","FLD")
SUGP*PRT*x1*x2*x3*x4*x5*x6*x7
^rep("DPSP","FLD0")
*******-*-
^rep("DPSP","GLOB1")
^VRM($J)
^rep("DPSP","GLOB2")
^VRM($J,SUGP,PRT)
^rep("DPSP","LPT")
B
^rep("DPSP","MIUN")
1*2*3
^rep("DPSP","SHP","KOD")
DPSP
^rep("DPSP","SIK")
1*1*1*1****
^rep("DPSP","SIK0")
1*0*0
^rep("DPSP","US",3)
D PRT^P1DPSP
^rep("HBMK")
dlaw 'qn zeipeayg g"ec
^rep("HBMK",0,"HB")
dlaw qn 'ayg;9
^rep("HBMK",0,"HB","SET")
1
^rep("HBMK",0,"HB","SH")
1
^rep("HBMK",0,"HZM")
dpnfd;8
^rep("HBMK",0,"HZM","SET")
0
^rep("HBMK",0,"HZM","SH")
1
^rep("HBMK",0,"MLZ")
xvln 'qn;5
^rep("HBMK",0,"MLZ","FILE")
^NAME
^rep("HBMK",0,"MLZ","M2")
S MLZ1=$$^P1NAME(MLZ)
^rep("HBMK",0,"MLZ","OUT")
MLZ1
^rep("HBMK",0,"MLZ1")
xvln my;12H
^rep("HBMK",0,"MLZ1","SH")
1
^rep("HBMK",0,"NMB")
ogley;8
^rep("HBMK",0,"NMB","SH")
1
^rep("HBMK",0,"SHAA")
dry;5
^rep("HBMK",0,"SHAA","SH")
1
^rep("HBMK",0,"SHULH")
ogley;5
^rep("HBMK",0,"SHULH","SH")
1
^rep("HBMK",0,"SUGS")
ogley beq;5
^rep("HBMK",0,"SUGS","FILE")
^SUGS
^rep("HBMK",0,"SUGS","OUT")
SUGS1
^rep("HBMK",0,"SUGS1")
beq xe`z;6H
^rep("HBMK",0,"SUGS1","SH")
1
^rep("HBMK",0,"TRH")
jix`z;8D
^rep("HBMK",0,"TRH","SH")
1
^rep("HBMK",0,"TRHT")
jix`z;8D
^rep("HBMK",0,"TRHT","SET")
0
^rep("HBMK",0,"TRHT","SH")
1
^rep("HBMK",0,"x1")
melyzl;8,2
^rep("HBMK",0,"x2")
onefn;8,2
^rep("HBMK",0,"x3")
wiy;8,2
^rep("HBMK",0,"x4")
`"k;8,2
^rep("HBMK",0,"x5")
dtwd;8,2
^rep("HBMK",0,"x6")
yelz;8,2
^rep("HBMK",0,"x7")
tih;7,2
^rep("HBMK",0,"x8")
;,
^rep("HBMK","COD")
TRHT*HB*HZM*x1*x2*x3*x4*x5*x6*x7
^rep("HBMK","CT")
0*0*0*0*0*0
^rep("HBMK","FLD")
TRHT*HB*HZM*x1*x2*x3*x4*x5*x6*x7
^rep("HBMK","FLD0")
********-*
^rep("HBMK","GLOB1")
^P1HBI
^rep("HBMK","GLOB2")
^P1HBI(DATH,HB)
^rep("HBMK","LPT")
B
^rep("HBMK","MIUN")
1*2*3*4*2*3
^rep("HBMK","QUERY","hxetn zepgleye zepgley ibeq itl","CT")
1*1*2*0*0*0
^rep("HBMK","QUERY","hxetn zepgleye zepgley ibeq itl","FLD0")
-***-********-*
^rep("HBMK","QUERY","hxetn zepgleye zepgley ibeq itl","MIUN")
1*1*2*4*3*4
^rep("HBMK","QUERY","hxetn zepgleye zepgley ibeq itl","SIK0")
1*1*1*0*0*0
^rep("HBMK","SIK")
1*1*1*1*1*1*1*
^rep("HBMK","SIK0")
1*0*0*0*0*0
^rep("HBMK","US",-1)
D DATH^P1HBMK
^rep("HBMK","US",1)
D DATH^P1HBMK
^rep("HBMK","US",2)
D HB^P1HBMK
^rep("HNHS")
zeaiq itl zegpd g"ec
^rep("HNHS",0,"HZM")
dpnfd;7
^rep("HNHS",0,"HZM","SET")
1
^rep("HNHS",0,"HZM","SH")
1
^rep("HNHS",0,"MLZR")
xvln;5
^rep("HNHS",0,"MLZR","FILE")
^NAME
^rep("HNHS",0,"MLZR","M2")
S MLZR1=$$^P1NAME(MLZR)
^rep("HNHS",0,"MLZR","OUT")
MLZR1
^rep("HNHS",0,"MLZR","SET")
1
^rep("HNHS",0,"MLZR1")
xvln my;10H
^rep("HNHS",0,"MLZR1","SET")
0
^rep("HNHS",0,"MLZR1","SH")
1
^rep("HNHS",0,"PAR")
hixt 'qn;8
^rep("HNHS",0,"PAR","FILE")
^PAR
^rep("HNHS",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^rep("HNHS",0,"PAR","OUT")
PAR1
^rep("HNHS",0,"PAR","SET")
1
^rep("HNHS",0,"PAR1")
hixt xe`z;16H
^rep("HNHS",0,"PAR1","SET")
0
^rep("HNHS",0,"PAR1","SH")
1
^rep("HNHS",0,"SHAA")
dryl;5
^rep("HNHS",0,"SHAA","SET")
1
^rep("HNHS",0,"SHAA","SH")
1
^rep("HNHS",0,"SIBA")
daiq xe`z;12H
^rep("HNHS",0,"SIBA","SET")
1
^rep("HNHS",0,"SIBA","SH")
1
^rep("HNHS",0,"SIBA1")
daiq xe`z;10H
^rep("HNHS",0,"SIBA1","SET")
0
^rep("HNHS",0,"SIBA1","SH")
1
^rep("HNHS",0,"TRH")
jix`z;8D
^rep("HNHS",0,"TRH","SET")
0
^rep("HNHS",0,"TRH","SH")
1
^rep("HNHS",0,"x1")
dgpd iptl;9,2
^rep("HNHS",0,"x2")
dgpd;9,2
^rep("HNHS",0,"x3")
dgpd ixg`;9,2
^rep("HNHS",0,"x4")
%-a;6,2
^rep("HNHS",0,"x5")
;,
^rep("HNHS","COD")
SIBA*MLZR*MLZR1*TRH*SHAA*HZM*x1*x2*x3
^rep("HNHS","CT")
0*0*0*0*0*0
^rep("HNHS","FLD")
SIBA*MLZR*TRH*SHAA*HZM*x1*x2*x3
^rep("HNHS","FLD0")
*-**-****
^rep("HNHS","GLOB1")
^VRM($J)
^rep("HNHS","GLOB2")
^VRM($J,SIBA,MLZR,DT,SHAA,HZM)
^rep("HNHS","LPT")
B
^rep("HNHS","MIUN")
2*2*1*2*3*4
^rep("HNHS","MIUN","PROG")
TRH^P1DPHNHS
^rep("HNHS","QUERY","1.       mikix`z itl zeaiq","CT")
0*0*0*0*0*0
^rep("HNHS","QUERY","1.       mikix`z itl zeaiq","FLD0")
*-**-****
^rep("HNHS","QUERY","1.       mikix`z itl zeaiq","MIUN")
1*2*2*2*3*4
^rep("HNHS","QUERY","1.       mikix`z itl zeaiq","SIK0")
1*0*0*0*0*1
^rep("HNHS","QUERY","2.       zeaiq itl mikix`z","CT")
0*0*0*0*0*0
^rep("HNHS","QUERY","2.       zeaiq itl mikix`z","FLD0")
*-**-****
^rep("HNHS","QUERY","2.       zeaiq itl mikix`z","MIUN")
2*2*1*2*3*4
^rep("HNHS","QUERY","2.       zeaiq itl mikix`z","SIK0")
1*0*1*0*0*1
^rep("HNHS","QUERY","3.        mixvln itl zeaiq","CT")
2*0*0*0*0*0
^rep("HNHS","QUERY","3.        mixvln itl zeaiq","FLD0")
***-****
^rep("HNHS","QUERY","3.        mixvln itl zeaiq","MIUN")
1*2*3*2*4*5
^rep("HNHS","QUERY","3.        mixvln itl zeaiq","SIK0")
1*1*0*0*0*0
^rep("HNHS","QUERY","4.        zeaiq itl mixvln","CT")
0*2*0*0*0*0
^rep("HNHS","QUERY","4.        zeaiq itl mixvln","FLD0")
***-****
^rep("HNHS","QUERY","4.        zeaiq itl mixvln","MIUN")
2*1*3*2*4*5
^rep("HNHS","QUERY","4.        zeaiq itl mixvln","SIK0")
1*1*1*0*0*0
^rep("HNHS","SIK")
1*1*1**
^rep("HNHS","SIK0")
1*0*1*0*0*1
^rep("HNHS","US",4)
S TRH=$$^%L1DC(DT,1)
^rep("HNHS","US",6)
D HZM^P1DPHNHS
^rep("HZCA")
`"k itl zepnfd g"ec
^rep("HZCA",0,"HB")
zipeayg;8
^rep("HZCA",0,"HZM")
dpnfd;7
^rep("HZCA",0,"HZM","SH")
1
^rep("HZCA",0,"LKH")
gewl 'qn;10
^rep("HZCA",0,"LKH","FILE")
^LKH
^rep("HZCA",0,"LKH","OUT")
LKH1
^rep("HZCA",0,"LKH1")
gewl my;20H
^rep("HZCA",0,"MKBL")
xvln;5
^rep("HZCA",0,"MKBL","FILE")
^NAME
^rep("HZCA",0,"MKBL","M2")
S MKBL1=$$^P1NAME(MKBL)
^rep("HZCA",0,"MKBL","OUT")
MKBL1
^rep("HZCA",0,"MKBL1")
xvln my;12H
^rep("HZCA",0,"MKBL1","SH")
0
^rep("HZCA",0,"MLZR")
xvln 'qn;5
^rep("HZCA",0,"MLZR",2)
I MLZR S MLZR1=$G(^NAME(MLZR,1))
^rep("HZCA",0,"MLZR","OUT")
MLZR1
^rep("HZCA",0,"MLZR1")
xvln my;12H
^rep("HZCA",0,"MLZR1","SH")
1
^rep("HZCA",0,"NAME")
gewl my;12H
^rep("HZCA",0,"NAME","SH")
1
^rep("HZCA",0,"NCAB")
zipeayg;6
^rep("HZCA",0,"NCAB","SH")
0
^rep("HZCA",0,"NMB")
ogley;5
^rep("HZCA",0,"NMB","SH")
1
^rep("HZCA",0,"PSL")
gily cew;3
^rep("HZCA",0,"PSL","FILE")
^P1SL
^rep("HZCA",0,"PSL","OUT")
PSL1
^rep("HZCA",0,"PSL1")
gily my;10H
^rep("HZCA",0,"PSL1","SH")
1
^rep("HZCA",0,"SHAA")
dry;5
^rep("HZCA",0,"SHAA","SH")
1
^rep("HZCA",0,"SL")
gily cew;5
^rep("HZCA",0,"SL","FILE")
^P1SL
^rep("HZCA",0,"SL","OUT")
SL1
^rep("HZCA",0,"SL1")
gily my;12H
^rep("HZCA",0,"SOAD")
micreq;6
^rep("HZCA",0,"SOAD","SH")
1
^rep("HZCA",0,"SUGS")
ogley beq;8
^rep("HZCA",0,"SUGS","FILE")
^SUGS
^rep("HZCA",0,"SUGS","OUT")
SUGS1
^rep("HZCA",0,"SUGS1")
xe`z;12H
^rep("HZCA",0,"SUGS1","SH")
1
^rep("HZCA",0,"SUGT")
melyz beq;9
^rep("HZCA",0,"SUGT","SH")
1
^rep("HZCA",0,"TRH")
jix`z;8D
^rep("HZCA",0,"TRH","SH")
1
^rep("HZCA",0,"TS")
melyzl;8
^rep("HZCA",0,"TSHL")
melyzl;8
^rep("HZCA",0,"TSHL","OUT")
TSHL
^rep("HZCA",0,"x1")
milehia;9,2
^rep("HZCA",0,"x2")
zegpd;9,2
^rep("HZCA",0,"x3")
melyzl;9,2
^rep("HZCA",0,"x4")
micreq;6,0
^rep("HZCA",0,"x5")
;,
^rep("HZCA","COD")
TRH*HZM*SHAA*CA*x1
^rep("HZCA","CT")
0*0*0*0*0*0*0*0
^rep("HZCA","FLD")
MKBL*SUGS*NMB*TRH*SHAA*HZM*SUGT*x1*x2*x3*x4
^rep("HZCA","FLD0")
-*-*-*****-*-**-
^rep("HZCA","GLOB1")
^P1H
^rep("HZCA","GLOB2")
^P1H(DATH,HZM)
^rep("HZCA","LPT")
B
^rep("HZCA","MIUN")
2*3*4*2*4*3*1*7
^rep("HZCA","QUERY","dpnfd 'qn itl","CT")
0*0*0*0*0*0*0*0
^rep("HZCA","QUERY","dpnfd 'qn itl","FLD0")
*-*****-*-*-**
^rep("HZCA","QUERY","dpnfd 'qn itl","MIUN")
2*3*4*3*5*1*6*7
^rep("HZCA","QUERY","dpnfd 'qn itl","SIK0")
0*0*0*0*0*0*0*0
^rep("HZCA","QUERY","ogley beq itl","CT")
2*1*0*0*0*0*0
^rep("HZCA","QUERY","ogley beq itl","FLD0")
-******-****
^rep("HZCA","QUERY","ogley beq itl","MIUN")
3*1*2*3*4*5*6
^rep("HZCA","QUERY","ogley beq itl","SIK0")
0*1*1*0*0*0*0
^rep("HZCA","QUERY","xvln 'qn itl","CT")
1*0*0*0*0*0*0
^rep("HZCA","QUERY","xvln 'qn itl","FLD0")
*-*****-****
^rep("HZCA","QUERY","xvln 'qn itl","MIUN")
1*3*2*3*5*4*6
^rep("HZCA","QUERY","xvln 'qn itl","SIK0")
1*0*0*0*0*0*0
^rep("HZCA","SHP","KOD")
P1HZH
^rep("HZCA","SIK")
1*1*1*1*
^rep("HZCA","SIK0")
0*0*0*1*0*0*1*0
^rep("HZCA","US",-1)
D TRH^P1HZHC
^rep("HZCA","US",0)
D HZM^P1HZHC
^rep("HZCA","US",1)
D TRH^P1HZHC
^rep("HZCA","US",2)
D HZM^P1HZHC
^rep("HZH")
zepnfd g"ec
^rep("HZH",0,"HB")
zipeayg;8
^rep("HZH",0,"HZM")
dpnfd;7
^rep("HZH",0,"HZM","SET")
1
^rep("HZH",0,"HZM","SH")
1
^rep("HZH",0,"LKH")
gewl 'qn;10
^rep("HZH",0,"LKH","FILE")
^LKH
^rep("HZH",0,"LKH","OUT")
LKH1
^rep("HZH",0,"LKH1")
gewl my;20H
^rep("HZH",0,"MKBL")
lawn 'qn;8
^rep("HZH",0,"MKBL","FILE")
^NAME
^rep("HZH",0,"MKBL","M2")
S MKBL1="" I $G(MKBL) S MKBL1=$G(^NAME(MKBL,1))
^rep("HZH",0,"MKBL","OUT")
MKBL1
^rep("HZH",0,"MKBL","SET")
0
^rep("HZH",0,"MKBL1")
lawnd my;12H
^rep("HZH",0,"MKBL1","SET")
0
^rep("HZH",0,"MKBL1","SH")
1
^rep("HZH",0,"NAME")
gewl my;12H
^rep("HZH",0,"NAME","SET")
0
^rep("HZH",0,"NAME","SH")
1
^rep("HZH",0,"NCAB")
zipeayg;6
^rep("HZH",0,"NCAB","SH")
0
^rep("HZH",0,"NMB")
gewl xtqn;10
^rep("HZH",0,"NMB","FILE")
^LKH
^rep("HZH",0,"NMB","OUT")
NAME
^rep("HZH",0,"NMB","SET")
0
^rep("HZH",0,"PSL")
gily cew;3
^rep("HZH",0,"PSL","FILE")
^P1SL
^rep("HZH",0,"PSL","OUT")
PSL1
^rep("HZH",0,"PSL","SET")
0
^rep("HZH",0,"PSL1")
gily my;10H
^rep("HZH",0,"PSL1","SET")
0
^rep("HZH",0,"PSL1","SH")
1
^rep("HZH",0,"SHAA")
dryl;5
^rep("HZH",0,"SHAA","SET")
0
^rep("HZH",0,"SHAA","SH")
1
^rep("HZH",0,"SL")
gily cew;5
^rep("HZH",0,"SL","FILE")
^P1SL
^rep("HZH",0,"SL","OUT")
SL1
^rep("HZH",0,"SL1")
gily my;12H
^rep("HZH",0,"SUGT")
melyz beq;8
^rep("HZH",0,"SUGT","SET")
0
^rep("HZH",0,"SUGT","SH")
1
^rep("HZH",0,"SUGT1")
xe`z;8H
^rep("HZH",0,"SUGT1","SH")
0
^rep("HZH",0,"TRH")
jix`z;8D
^rep("HZH",0,"TRH","SET")
0
^rep("HZH",0,"TRH","SH")
1
^rep("HZH",0,"TS")
melyzl;8
^rep("HZH",0,"TSHL")
melyzl;8
^rep("HZH",0,"TSHL","OUT")
TSHL
^rep("HZH",0,"x1")
zexy inc;7,2
^rep("HZH",0,"x2")
melyzl;8,2
^rep("HZH",0,"x3")
;,
^rep("HZH","COD")
PSL*PSL1*MKBL*MKBL1*NMB*NAME*TRH*SHAA*HZM*SUGT*x1*x2
^rep("HZH","CT")
2*0*0*0*0*0*0
^rep("HZH","FLD")
PSL*MKBL*NMB*TRH*SHAA*HZM*SUGT*x1*x2
^rep("HZH","FLD0")
*-*******
^rep("HZH","GLOB1")
^P1H
^rep("HZH","GLOB2")
^P1H(DATH,HZM)
^rep("HZH","LPT")
B
^rep("HZH","MIUN")
1*5*4*2*3*5*6
^rep("HZH","QUERY","dpnfd ilawn itl oein","CT")
2*2*0*0*0*0*0
^rep("HZH","QUERY","dpnfd ilawn itl oein","FLD0")
-********
^rep("HZH","QUERY","dpnfd ilawn itl oein","MIUN")
1*1*2*3*4*5*6
^rep("HZH","QUERY","dpnfd ilawn itl oein","SIK0")
1*1*0*0*0*0*0
^rep("HZH","QUERY","migily itl oein","CT")
2*0*0*0*0*0*0
^rep("HZH","QUERY","migily itl oein","FLD0")
*-*******
^rep("HZH","QUERY","migily itl oein","MIUN")
1*5*4*2*3*5*6
^rep("HZH","QUERY","migily itl oein","SIK0")
1*0*0*1*0*0*0
^rep("HZH","QUERY","mikix`z itl oein","CT")
2*0*0*2*0*0*0
^rep("HZH","QUERY","mikix`z itl oein","FLD0")
-*-*******
^rep("HZH","QUERY","mikix`z itl oein","MIUN")
2*4*2*1*3*4*5
^rep("HZH","QUERY","mikix`z itl oein","SIK0")
0*0*0*1*0*0*0
^rep("HZH","QUERY","zegewl itl oein","CT")
2*0*2*0*0*0*0
^rep("HZH","QUERY","zegewl itl oein","FLD0")
-*-*******
^rep("HZH","QUERY","zegewl itl oein","MIUN")
1*5*1*2*3*4*5
^rep("HZH","QUERY","zegewl itl oein","SIK0")
1*0*1*0*0*0*0
^rep("HZH","QUERY","zerye mikix`z itl oein","CT")
2*0*0*2*0*0*0
^rep("HZH","QUERY","zerye mikix`z itl oein","FLD0")
-*-*******
^rep("HZH","QUERY","zerye mikix`z itl oein","MIUN")
2*4*3*1*2*4*5
^rep("HZH","QUERY","zerye mikix`z itl oein","SIK0")
0*0*0*1*0*0*0
^rep("HZH","SIK")
1*1*
^rep("HZH","SIK0")
1*0*0*1*0*0*0
^rep("HZH","US",0)
D HZM^P1HZHC
^rep("HZH","US",1)
D TRH^P1HZHC
^rep("HZH","US",2)
D HZM^P1HZHC
^rep("HZHA")
mixef` itl zepnfd g"ec
^rep("HZHA",0,"AZOR")
xef`;7
^rep("HZHA",0,"AZOR","SET")
0
^rep("HZHA",0,"AZOR","SH")
1
^rep("HZHA",0,"HB")
zipeayg;8
^rep("HZHA",0,"HZM")
dpnfd;7
^rep("HZHA",0,"HZM","SET")
1
^rep("HZHA",0,"HZM","SH")
1
^rep("HZHA",0,"IR")
xir;11H
^rep("HZHA",0,"IR","SET")
0
^rep("HZHA",0,"IR","SH")
1
^rep("HZHA",0,"KH")
zenk;4
^rep("HZHA",0,"KH","SET")
0
^rep("HZHA",0,"KH","SH")
1
^rep("HZHA",0,"KTV")
zaezk;13H
^rep("HZHA",0,"KTV","SET")
0
^rep("HZHA",0,"KTV","SH")
1
^rep("HZHA",0,"LKH")
gewl 'qn;10
^rep("HZHA",0,"LKH","FILE")
^LKH
^rep("HZHA",0,"LKH","OUT")
LKH1
^rep("HZHA",0,"LKH1")
gewl my;20H
^rep("HZHA",0,"MKBL")
lawn 'qn;8
^rep("HZHA",0,"MKBL","FILE")
^NAME
^rep("HZHA",0,"MKBL","M2")
S MKBL1="" I $G(MKBL) S MKBL1=$G(^NAME(MKBL,1))
^rep("HZHA",0,"MKBL","OUT")
MKBL1
^rep("HZHA",0,"MKBL1")
lawnd my;12H
^rep("HZHA",0,"MKBL1","SH")
1
^rep("HZHA",0,"NAME")
gewl my;12H
^rep("HZHA",0,"NAME","SET")
0
^rep("HZHA",0,"NAME","SH")
1
^rep("HZHA",0,"NCAB")
zipeayg;6
^rep("HZHA",0,"NCAB","SH")
0
^rep("HZHA",0,"NMB")
gewl xtqn;10
^rep("HZHA",0,"NMB","FILE")
^LKH
^rep("HZHA",0,"NMB","OUT")
NAME
^rep("HZHA",0,"NMB","SET")
0
^rep("HZHA",0,"PSL")
gily cew;3
^rep("HZHA",0,"PSL","FILE")
^P1SL
^rep("HZHA",0,"PSL","OUT")
PSL1
^rep("HZHA",0,"PSL","SET")
0
^rep("HZHA",0,"PSL1")
gily my;10H
^rep("HZHA",0,"PSL1","SET")
0
^rep("HZHA",0,"PSL1","SH")
1
^rep("HZHA",0,"SHAA")
dryl;5
^rep("HZHA",0,"SHAA","SET")
0
^rep("HZHA",0,"SHAA","SH")
1
^rep("HZHA",0,"SL")
gily cew;5
^rep("HZHA",0,"SL","FILE")
^P1SL
^rep("HZHA",0,"SL","OUT")
SL1
^rep("HZHA",0,"SL1")
gily my;12H
^rep("HZHA",0,"SUGT")
yz beq;2
^rep("HZHA",0,"SUGT","SET")
0
^rep("HZHA",0,"SUGT","SH")
1
^rep("HZHA",0,"SUGT1")
xe`z;8H
^rep("HZHA",0,"SUGT1","SH")
0
^rep("HZHA",0,"TRH")
jix`z;8D
^rep("HZHA",0,"TRH","SET")
0
^rep("HZHA",0,"TRH","SH")
1
^rep("HZHA",0,"TS")
melyzl;8
^rep("HZHA",0,"TSHL")
melyzl;8
^rep("HZHA",0,"TSHL","OUT")
TSHL
^rep("HZHA",0,"x1")
zenk;5,0
^rep("HZHA",0,"x2")
zexy inc;8,2
^rep("HZHA",0,"x3")
melyzl;8,2
^rep("HZHA",0,"x4")
gilyl;7,2
^rep("HZHA",0,"x5")
;,
^rep("HZHA","COD")
PSL*PSL1*IR*AZOR*NMB*NAME*KTV*TRH*SHAA*HZM*SUGT*x1*x2*x3*x4
^rep("HZHA","CT")
1*2*2*0*2*2*0*0*0*0*0
^rep("HZHA","FLD")
PSL*IR*AZOR*NMB*KTV*TRH*SHAA*HZM*SUGT*x1*x2*x3*x4
^rep("HZHA","FLD0")
**********
^rep("HZHA","GLOB1")
^P1H
^rep("HZHA","GLOB2")
^P1H(DATH,HZM)
^rep("HZHA","LPT")
B
^rep("HZHA","MIUN")
1*3*4*6*5*2*7*8*9*8*9
^rep("HZHA","QUERY","fkexn","CT")
1*2*2*0*2*0*0*0*0*0
^rep("HZHA","QUERY","fkexn","FLD0")
*****-*-****
^rep("HZHA","QUERY","fkexn","MIUN")
1*2*3*5*4*5*6*6*7*8
^rep("HZHA","QUERY","fkexn","SIK0")
1*0*1*0*0*0*0*0*0*0
^rep("HZHA","QUERY","hxetn","CT")
1*2*2*0*2*2*0*0*0*0*0
^rep("HZHA","QUERY","hxetn","FLD0")
**********
^rep("HZHA","QUERY","hxetn","MIUN")
1*3*4*6*5*2*7*8*9*8*9
^rep("HZHA","QUERY","hxetn","SIK0")
1*0*1*0*0*1*0*0*0*0*0
^rep("HZHA","SIK")
1*1*1*1*
^rep("HZHA","SIK0")
1*0*1*0*0*1*0*0*0*0*0
^rep("HZHA","US",0)
D HZM^P1HZHC
^rep("HZHA","US",1)
D TRH^P1HZHCA
^rep("HZHA","US",2)
D HZM^P1HZHCA
^rep("HZHL")
zepnfd itl dtwd zegewl g"ec
^rep("HZHL",0,"HB")
dtwd oeayg;8
^rep("HZHL",0,"HB","SET")
1
^rep("HZHL",0,"HB","SH")
1
^rep("HZHL",0,"HZM")
dpnfd;7
^rep("HZHL",0,"HZM","SET")
0
^rep("HZHL",0,"HZM","SH")
1
^rep("HZHL",0,"LKH")
gewl 'qn;11
^rep("HZHL",0,"LKH","FILE")
^LKH
^rep("HZHL",0,"LKH","OUT")
LKH1
^rep("HZHL",0,"LKH","SET")
0
^rep("HZHL",0,"LKH1")
ge'l my;12
^rep("HZHL",0,"LKH1","SET")
0
^rep("HZHL",0,"LKH1","SH")
1
^rep("HZHL",0,"LKHR")
iy`x gewl;10
^rep("HZHL",0,"LKHR","FILE")
^LKH
^rep("HZHL",0,"LKHR","OUT")
LKHR1
^rep("HZHL",0,"LKHR","SET")
0
^rep("HZHL",0,"LKHR1")
gewl my;12H
^rep("HZHL",0,"LKHR1","SET")
0
^rep("HZHL",0,"LKHR1","SH")
1
^rep("HZHL",0,"SUGL")
zegewl zveaw;8
^rep("HZHL",0,"SUGL","FILE")
^SUGL
^rep("HZHL",0,"SUGL","OUT")
SUGL1
^rep("HZHL",0,"SUGL","SET")
0
^rep("HZHL",0,"SUGL1")
dveaw xe`z;12H
^rep("HZHL",0,"SUGL1","SET")
0
^rep("HZHL",0,"SUGL1","SH")
1
^rep("HZHL",0,"TRH")
jix`z;8D
^rep("HZHL",0,"TRH","SET")
0
^rep("HZHL",0,"TRH","SH")
1
^rep("HZHL",0,"x1")
dgpd iptl;8,2
^rep("HZHL",0,"x2")
dgpd;7,2
^rep("HZHL",0,"x3")
dgpd ixg`;8,2
^rep("HZHL",0,"x4")
;,
^rep("HZHL","COD")
SUGL*SUGL1*LKHR*LKHR1*LKH*LKH1*TRH*HZM*HB*x1*x2*x3
^rep("HZHL","CT")
2*2*2*2*0*0
^rep("HZHL","FLD")
SUGL*LKHR*LKH*TRH*HZM*HB*x1*x2*x3
^rep("HZHL","FLD0")
-*-*******
^rep("HZHL","GLOB1")
^P1HB2I
^rep("HZHL","GLOB2")
^P1HB2I(DT,HB)
^rep("HZHL","LPT")
B
^rep("HZHL","MIUN")
2*3*1*2*3*4
^rep("HZHL","QUERY","mikix`ze zegewl itl","CT")
2*2*2*0*0*0
^rep("HZHL","QUERY","mikix`ze zegewl itl","FLD0")
-*-*******
^rep("HZHL","QUERY","mikix`ze zegewl itl","MIUN")
2*3*1*2*3*4
^rep("HZHL","QUERY","mikix`ze zegewl itl","SIK0")
1*1*1*1*0*0
^rep("HZHL","QUERY","zegewle mikix`z itl","CT")
2*2*2*2*0*0
^rep("HZHL","QUERY","zegewle mikix`z itl","FLD0")
-*-*******
^rep("HZHL","QUERY","zegewle mikix`z itl","MIUN")
2*3*1*2*3*4
^rep("HZHL","QUERY","zegewle mikix`z itl","SIK0")
1*1*1*1*0*0
^rep("HZHL","QUERY","zepnfde zegewl itl","CT")
1*1*2*0*0*0
^rep("HZHL","QUERY","zepnfde zegewl itl","FLD0")
********
^rep("HZHL","QUERY","zepnfde zegewl itl","MIUN")
1*2*3*4*5*6
^rep("HZHL","QUERY","zepnfde zegewl itl","SIK0")
1*1*1*0*0*0
^rep("HZHL","SIK")
1*1*1*
^rep("HZHL","SIK0")
1*1*1*1*0*0
^rep("HZHL","US",1)
D DT^P1HZHL
^rep("HZHL","US",2)
D HB^P1HZHL
^rep("HZHL2")
zegezt zepnfd g"ec
^rep("HZHL2","COD")

^rep("HZHL2","GLOB1")
^P1HL2
^rep("HZHL2","GLOB2")
^P1HL2(LKH,HZM)
^rep("HZHM")
dcrqnl zepnfd g"ec
^rep("HZHM",0,"HB")
zipeayg;8
^rep("HZHM",0,"HZM")
dpnfd;7
^rep("HZHM",0,"HZM","SH")
1
^rep("HZHM",0,"LKH")
gewl 'qn;10
^rep("HZHM",0,"LKH","FILE")
^LKH
^rep("HZHM",0,"LKH","OUT")
LKH1
^rep("HZHM",0,"LKH1")
gewl my;20H
^rep("HZHM",0,"MKBL")
xvln;5
^rep("HZHM",0,"MKBL","FILE")
^NAME
^rep("HZHM",0,"MKBL","M2")
S MKBL1=$$^P1NAME(MKBL)
^rep("HZHM",0,"MKBL","OUT")
MKBL1
^rep("HZHM",0,"MKBL1")
xvln my;12H
^rep("HZHM",0,"MKBL1","SH")
0
^rep("HZHM",0,"MLZR")
xvln 'qn;5
^rep("HZHM",0,"MLZR",2)
I MLZR S MLZR1=$G(^NAME(MLZR,1))
^rep("HZHM",0,"MLZR","OUT")
MLZR1
^rep("HZHM",0,"MLZR1")
xvln my;12H
^rep("HZHM",0,"MLZR1","SH")
1
^rep("HZHM",0,"NAME")
gewl my;12H
^rep("HZHM",0,"NAME","SH")
1
^rep("HZHM",0,"NCAB")
zipeayg;6
^rep("HZHM",0,"NCAB","SH")
0
^rep("HZHM",0,"NMB")
ogley;5
^rep("HZHM",0,"NMB","SH")
1
^rep("HZHM",0,"PSL")
gily cew;3
^rep("HZHM",0,"PSL","FILE")
^P1SL
^rep("HZHM",0,"PSL","OUT")
PSL1
^rep("HZHM",0,"PSL1")
gily my;10H
^rep("HZHM",0,"PSL1","SH")
1
^rep("HZHM",0,"SHAA")
dry;5
^rep("HZHM",0,"SHAA","SH")
1
^rep("HZHM",0,"SL")
gily cew;5
^rep("HZHM",0,"SL","FILE")
^P1SL
^rep("HZHM",0,"SL","OUT")
SL1
^rep("HZHM",0,"SL1")
gily my;12H
^rep("HZHM",0,"SOAD")
micreq;6
^rep("HZHM",0,"SOAD","SH")
1
^rep("HZHM",0,"SUGS")
ogley beq;8
^rep("HZHM",0,"SUGS","FILE")
^SUGS
^rep("HZHM",0,"SUGS","OUT")
SUGS1
^rep("HZHM",0,"SUGS1")
xe`z;12H
^rep("HZHM",0,"SUGS1","SH")
1
^rep("HZHM",0,"SUGT")
melyz beq;9
^rep("HZHM",0,"SUGT","SH")
1
^rep("HZHM",0,"TRH")
jix`z;8D
^rep("HZHM",0,"TRH","SH")
1
^rep("HZHM",0,"TS")
melyzl;8
^rep("HZHM",0,"TSHL")
melyzl;8
^rep("HZHM",0,"TSHL","OUT")
TSHL
^rep("HZHM",0,"x1")
milehia;8,2
^rep("HZHM",0,"x2")
zegpd;8,2
^rep("HZHM",0,"x3")
zexy;8,2
^rep("HZHM",0,"x4")
melyzl;9,2
^rep("HZHM",0,"x5")
micreq;6,0
^rep("HZHM",0,"x6")
;,
^rep("HZHM","COD")
MKBL*MKBL1*SUGS*SUGS1*NMB*TRH*SHAA*HZM*SUGT*x1*x2*x3*x4*x5
^rep("HZHM","CT")
0*0*0*0*0*0*0*0
^rep("HZHM","FLD")
MKBL*SUGS*NMB*TRH*SHAA*HZM*SUGT*x1*x2*x3*x4*x5
^rep("HZHM","FLD0")
*-*****-*-*-**
^rep("HZHM","GLOB1")
^P1H
^rep("HZHM","GLOB2")
^P1H(DATH,HZM)
^rep("HZHM","LPT")
B
^rep("HZHM","MIUN")
2*3*4*3*5*1*6*7
^rep("HZHM","QUERY","dpnfd 'qn itl","CT")
0*0*0*0*0*0*0*0
^rep("HZHM","QUERY","dpnfd 'qn itl","FLD0")
*-*****-*-*-**
^rep("HZHM","QUERY","dpnfd 'qn itl","MIUN")
2*3*4*3*5*1*6*7
^rep("HZHM","QUERY","dpnfd 'qn itl","SIK0")
0*0*0*0*0*0*0*0
^rep("HZHM","QUERY","fkexn ogley beq itl","CT")
2*2*0*0*0*0*0
^rep("HZHM","QUERY","fkexn ogley beq itl","FLD0")
-**-**-*-*-*****
^rep("HZHM","QUERY","fkexn ogley beq itl","MIUN")
3*1*3*2*4*5*6
^rep("HZHM","QUERY","fkexn ogley beq itl","SIK0")
0*1*1*0*0*0*0
^rep("HZHM","QUERY","hxetn ogley beq itl","CT")
2*1*0*2*0*0*0
^rep("HZHM","QUERY","hxetn ogley beq itl","FLD0")
-******-****
^rep("HZHM","QUERY","hxetn ogley beq itl","MIUN")
3*1*3*2*4*5*6
^rep("HZHM","QUERY","hxetn ogley beq itl","SIK0")
0*1*1*1*0*0*0
^rep("HZHM","QUERY","xvln 'qn itl","CT")
1*0*0*0*0*0*0
^rep("HZHM","QUERY","xvln 'qn itl","FLD0")
*-*****-****
^rep("HZHM","QUERY","xvln 'qn itl","MIUN")
1*3*2*3*5*4*6
^rep("HZHM","QUERY","xvln 'qn itl","SIK0")
1*0*0*0*0*0*0
^rep("HZHM","SHP","KOD")
P1HZH
^rep("HZHM","SIK")
1*1*1*1*1*
^rep("HZHM","SIK0")
0*0*0*0*0*0*0*0
^rep("HZHM","US",-1)
D TRH^P1HZHC
^rep("HZHM","US",0)
D HZM^P1HZHC
^rep("HZHM","US",1)
D TRH^P1HZHC
^rep("HZHM","US",2)
D HZM^P1HZHC
^rep("HZMM")
zecrqn itl itqk migelyn g"ec
^rep("HZMM",0,"HZM")
xtqn;7
^rep("HZMM",0,"HZM","SH")
0
^rep("HZMM",0,"MSD")
dcrqn;5
^rep("HZMM",0,"MSD","FILE")
^P1MSD
^rep("HZMM",0,"MSD","OUT")
MSD1
^rep("HZMM",0,"MSD1")
dcrqn my;12H
^rep("HZMM",0,"MSD1","SH")
1
^rep("HZMM",0,"TD")
dcerz;7
^rep("HZMM",0,"TD","SH")
1
^rep("HZMM",0,"TD1")
dcerz;7
^rep("HZMM",0,"TD1","SH")
0
^rep("HZMM",0,"TRH")
jix`z;8D
^rep("HZMM",0,"TRH","SH")
0
^rep("HZMM",0,"VT")
melyz beq;2
^rep("HZMM",0,"VT","SH")
1
^rep("HZMM",0,"VT1")
melyz beq;8
^rep("HZMM",0,"VT1","SH")
0
^rep("HZMM",0,"x1")
mley;8,2
^rep("HZMM",0,"x2")
zexy inc;8,2
^rep("HZMM",0,"x3")
dxzi;8,2
^rep("HZMM",0,"x4")
;0,0
^rep("HZMM",0,"x5")
;,
^rep("HZMM","COD")
MSD*MSD1*VT1*TRH*TD1*HZM*x1*x2*x3*x4
^rep("HZMM","CT")
1*2*0*0*0*
^rep("HZMM","FLD")
MSD*VT1*TRH*TD1*HZM*x1*x2*x3*x4
^rep("HZMM","GLOB1")
^VRM($J)
^rep("HZMM","GLOB2")
^VRM($J,MSD,DD,TD,HZM,VT)
^rep("HZMM","LPT")
B
^rep("HZMM","MIUN")
1*2*3*4*5*6
^rep("HZMM","SIK")
1*1*1**
^rep("HZMM","SIK0")
1*1*0*0*0*
^rep("HZMM","US",3)
D DD^P1SUMM
^rep("HZMM","US",4)
D TD^P1SUMM
^rep("HZMM","US",6)
D VT^P1SUMM
^rep("LEVD")
xvewn illk micaer g"ec
^rep("LEVD",0,"NOM")
dxey;5
^rep("LEVD",0,"NOM","SH")
1
^rep("LEVD",0,"STRING")
caer 'qn;8
^rep("LEVD",0,"STRING","FILE")
^NAME
^rep("LEVD",0,"STRING","M2")
S STRING1=$$^P1NAME(STRING)
^rep("LEVD",0,"STRING","OUT")
STRING1
^rep("LEVD",0,"STRING1")
caer my;16H
^rep("LEVD",0,"STRING1","SH")
1
^rep("LEVD",0,"x1")
dqipk jix`z;11,0
^rep("LEVD",0,"x2")
mei;3,0
^rep("LEVD",0,"x3")
dry;5,0
^rep("LEVD",0,"x4")
d`ivi jix`z;11,0
^rep("LEVD",0,"x5")
mei;3,0
^rep("LEVD",0,"x6")
dry;5,0
^rep("LEVD",0,"x7")
zery k"dq;9,2
^rep("LEVD","COD")
STRING*STRING1*NOM*x1*x2*x3*x4*x5*x6*x7
^rep("LEVD","CT")
2*0
^rep("LEVD","FLD")
STRING*NOM*x1*x2*x3*x4*x5*x6*x7
^rep("LEVD","FLD0")
********
^rep("LEVD","GLOB1")
^TEMP($P)
^rep("LEVD","GLOB2")
^TEMP($P,STRING,NOM)
^rep("LEVD","LPT")
B
^rep("LEVD","MIUN")
1*2
^rep("LEVD","QUERY","inei micaer g""ec","CT")
2*0
^rep("LEVD","QUERY","inei micaer g""ec","FLD0")
*****-*-**
^rep("LEVD","QUERY","inei micaer g""ec","MIUN")
1*2
^rep("LEVD","QUERY","inei micaer g""ec","SIK0")
1*0
^rep("LEVD","QUERY","iztewz micaer g""ec","CT")
2*0
^rep("LEVD","QUERY","iztewz micaer g""ec","FLD0")
********
^rep("LEVD","QUERY","iztewz micaer g""ec","MIUN")
1*2
^rep("LEVD","QUERY","iztewz micaer g""ec","SIK0")
1*0
^rep("LEVD","SIK")
******1*
^rep("LEVD","SIK0")
1*0
^rep("LEVD","US",2)
S STRING1=$$^P1NAME(STRING)
^rep("LEVD","US",3)
D TM^LEVD
^rep("MBPR")
zepnfd ilawn itl mihixt g"ec
^rep("MBPR",0,"MLZR")
xvln;9
^rep("MBPR",0,"MLZR","M2")
S MLZR1=$$^P1NAME(MLZR)
^rep("MBPR",0,"MLZR","OUT")
MLZR1
^rep("MBPR",0,"MLZR1")
xvln my;12H
^rep("MBPR",0,"MLZR1","SH")
0
^rep("MBPR",0,"PAR")
hixt;5
^rep("MBPR",0,"PAR","FILE")
^PAR
^rep("MBPR",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^rep("MBPR",0,"PAR","OUT")
PAR1
^rep("MBPR",0,"PAR1")
hixt xe`z;20H
^rep("MBPR",0,"PAR1","SH")
1
^rep("MBPR",0,"SUGP")
hixt beq;3
^rep("MBPR",0,"SUGP","FILE")
^PARSUG
^rep("MBPR",0,"SUGP","OUT")
SUGP1
^rep("MBPR",0,"SUGP1")
beq xe`z;10H
^rep("MBPR",0,"SUGP1","SH")
0
^rep("MBPR",0,"SUGS")
lawn;5.
^rep("MBPR",0,"SUGS","FILE")
^NAME
^rep("MBPR",0,"SUGS","M2")
S SUGS1=$G(^NAME(SUGS,1))
^rep("MBPR",0,"SUGS","OUT")
SUGS1
^rep("MBPR",0,"SUGS1")
lawnd my;12H
^rep("MBPR",0,"SUGS1","SH")
1
^rep("MBPR",0,"x1")
zenk;5,0
^rep("MBPR",0,"x2")
dgpd iptl;10,2
^rep("MBPR",0,"x3")
hixtl dgpd;10,2
^rep("MBPR",0,"x4")
k"dq;8,2
^rep("MBPR",0,"x5")
;,
^rep("MBPR",0,"x6")
;,
^rep("MBPR","COD")
SUGS*SUGS1*SUGP*SUGP1*PAR*PAR1*x1*x2*x3*x4
^rep("MBPR","CT")
1*2*0*0*0*0*0
^rep("MBPR","FLD")
SUGS*SUGP*PAR*x1*x2*x3*x4
^rep("MBPR","FLD0")
*-*****
^rep("MBPR","GLOB1")
^VRM(PRTN)
^rep("MBPR","GLOB2")
^VRM(PRTN,SUGS,SUGP,PAR)
^rep("MBPR","LPT")
S
^rep("MBPR","MIUN")
1*2*3*4*2*0*0
^rep("MBPR","QUERY","hixt beq `ll","CT")
1*2*0*0*0*0*0
^rep("MBPR","QUERY","hixt beq `ll","FLD0")
*-*****
^rep("MBPR","QUERY","hixt beq `ll","MIUN")
1*2*3*4*2*0*0
^rep("MBPR","QUERY","hixt beq `ll","SIK0")
1*0*0*0*0*0*0
^rep("MBPR","QUERY","hixt beq itl","CT")
2*1*0*0*0*0*0
^rep("MBPR","QUERY","hixt beq itl","FLD0")
******
^rep("MBPR","QUERY","hixt beq itl","MIUN")
1*1*2*4*2*0*0
^rep("MBPR","QUERY","hixt beq itl","SIK0")
0*0*0*0*0*0*0
^rep("MBPR","SHP","KOD")
P1DPMKB
^rep("MBPR","SHP","PROG")
S MAS(5)=MEDAT,MAS(10)=ADDAT
^rep("MBPR","SIK")
1*1*1*1**
^rep("MBPR","SIK0")
1*0*0*0*0*0*0
^rep("MBPR","US",4)
D PAR^P1DPMKB
^rep("MDBL")
zeveaw itl zegewl zbvd
^rep("MDBL",0,"EMAIL")
E-MAIL;30
^rep("MDBL",0,"EMAIL","SET")
0
^rep("MDBL",0,"EMAIL","SH")
0
^rep("MDBL",0,"IR")
xir;12H
^rep("MDBL",0,"IR","SH")
0
^rep("MDBL",0,"KTV")
zaezk;20H
^rep("MDBL",0,"KTV","SH")
0
^rep("MDBL",0,"LKH")
gewl 'qn;10
^rep("MDBL",0,"LKH","FILE")
^LKH
^rep("MDBL",0,"LKH","OUT")
LKH1
^rep("MDBL",0,"LKH","SET")
1
^rep("MDBL",0,"LKH1")
gewl xe`z;32H
^rep("MDBL",0,"LKH1","SET")
0
^rep("MDBL",0,"LKH1","SH")
1
^rep("MDBL",0,"MANUJ")
dcil jix`z;8D
^rep("MDBL",0,"MANUJ","SH")
1
^rep("MDBL",0,"MIKUD")
cewin;5
^rep("MDBL",0,"MIKUD","SH")
1
^rep("MDBL",0,"SUGL")
gewl beq;8
^rep("MDBL",0,"SUGL","FILE")
^SUGL
^rep("MDBL",0,"SUGL","OUT")
SUGL1
^rep("MDBL",0,"SUGL","SET")
0
^rep("MDBL",0,"SUGL1")
xe`z;12H
^rep("MDBL",0,"SUGL1","SET")
0
^rep("MDBL",0,"SUGL1","SH")
1
^rep("MDBL",0,"TEL")
oetlh;10
^rep("MDBL",0,"TEL","SH")
0
^rep("MDBL",0,"x1")
oetlh;10,0
^rep("MDBL",0,"x2")
zaezk;22,0
^rep("MDBL",0,"x3")
xir;12,0
^rep("MDBL",0,"x4")
cewin;5,0
^rep("MDBL",0,"x5")
;,
^rep("MDBL",0,"x6")
cewin;5,0
^rep("MDBL",0,"x7")
;,
^rep("MDBL","COD")
SUGL*SUGL1*LKH*LKH1*x1*x2*x3*x4
^rep("MDBL","CT")
1*0*0*0*0*0
^rep("MDBL","FLD")
SUGL*LKH*x1*x2*x3*x4
^rep("MDBL","FLD0")
*****
^rep("MDBL","GLOB1")
^LKH
^rep("MDBL","GLOB2")
^LKH(LKH)
^rep("MDBL","LPT")
B
^rep("MDBL","MIUN")
1*2*3*4*4*5
^rep("MDBL","QUERY","cewin itl ","CT")
1*0*0*0*0*0
^rep("MDBL","QUERY","cewin itl ","FLD0")
*****
^rep("MDBL","QUERY","cewin itl ","MIUN")
1*2*3*4*4*5
^rep("MDBL","QUERY","cewin itl ","SIK0")
0*0*0*0*0*0
^rep("MDBL","SIK")
****
^rep("MDBL","SIK0")
0*0*0*0*0*0
^rep("MDBL","US",-1)
D LKH^KLMADB
^rep("MDBL","US",1)
D LKH^KLMADB
^rep("MDBL0")
zeveaw itl zegewl zbvd
^rep("MDBL0",0,"IR")
xir;12H
^rep("MDBL0",0,"IR","SH")
0
^rep("MDBL0",0,"KTV")
zaezk;20H
^rep("MDBL0",0,"KTV","SH")
0
^rep("MDBL0",0,"LKH")
gewl 'qn;10
^rep("MDBL0",0,"LKH","FILE")
^LKH
^rep("MDBL0",0,"LKH","OUT")
LKH1
^rep("MDBL0",0,"LKH1")
gewl xe`z;32H
^rep("MDBL0",0,"LKH1","SH")
1
^rep("MDBL0",0,"MANUJ")
dcil jix`z;8D
^rep("MDBL0",0,"MANUJ","SH")
1
^rep("MDBL0",0,"MIKUD")
cewin;5
^rep("MDBL0",0,"MIKUD","SH")
1
^rep("MDBL0",0,"SUGL")
gewl beq;8
^rep("MDBL0",0,"SUGL","FILE")
^SUGL
^rep("MDBL0",0,"SUGL","OUT")
SUGL1
^rep("MDBL0",0,"SUGL1")
xe`z;12H
^rep("MDBL0",0,"SUGL1","SH")
1
^rep("MDBL0",0,"TEL")
oetlh;10
^rep("MDBL0",0,"TEL","SH")
0
^rep("MDBL0",0,"x1")
oetlh;10,0
^rep("MDBL0",0,"x2")
zaezk;22,0
^rep("MDBL0",0,"x3")
xir;12,0
^rep("MDBL0",0,"x4")
cewin;5,0
^rep("MDBL0",0,"x5")
;,
^rep("MDBL0","COD")
SUGL*SUGL1*LKH*LKH1*x1*x2*x3*x4
^rep("MDBL0","CT")
1*0*0*0*0*0
^rep("MDBL0","FLD")
SUGL*LKH*x1*x2*x3*x4
^rep("MDBL0","FLD0")
*****
^rep("MDBL0","GLOB1")
^LKH
^rep("MDBL0","GLOB2")
^LKH(LKH)
^rep("MDBL0","LPT")
B
^rep("MDBL0","MIUN")
1*2*3*4*4*5
^rep("MDBL0","QUERY","cewin itl ","CT")
1*0*0*0*0*0
^rep("MDBL0","QUERY","cewin itl ","FLD0")
*****
^rep("MDBL0","QUERY","cewin itl ","MIUN")
1*2*3*4*4*5
^rep("MDBL0","QUERY","cewin itl ","SIK0")
0*0*0*0*0*0
^rep("MDBL0","SIK")
****
^rep("MDBL0","SIK0")
0*0*0*0*0*0
^rep("MDBL0","US",-1)
D LKH^KLMADB
^rep("MDBL0","US",1)
D LKH^KLMADB
^rep("MHAL")
zelr xign mr zewlgn itl zexikn
^rep("MHAL",0,"DAT")
jix`z;8D
^rep("MHAL",0,"DAT","SH")
1
^rep("MHAL",0,"DATT")
jix`z;8D
^rep("MHAL",0,"DATT","SET")
0
^rep("MHAL",0,"DATT","SH")
1
^rep("MHAL",0,"MHL")
dwlgn;5
^rep("MHAL",0,"MHL","FILE")
^DEP
^rep("MHAL",0,"MHL","OUT")
MHL1
^rep("MHAL",0,"MHL","SET")
0
^rep("MHAL",0,"MHL1")
xe`z;12H
^rep("MHAL",0,"MHL1","SET")
0
^rep("MHAL",0,"MHL1","SH")
0
^rep("MHAL",0,"PAR")
hixt;8
^rep("MHAL",0,"PAR","FILE")
^PAR
^rep("MHAL",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^rep("MHAL",0,"PAR","OUT")
PAR1
^rep("MHAL",0,"PAR","SET")
0
^rep("MHAL",0,"PAR1")
hixt my;12H
^rep("MHAL",0,"PAR1","SET")
0
^rep("MHAL",0,"PAR1","SH")
1
^rep("MHAL",0,"PARIT")
hixt cew;8.
^rep("MHAL",0,"PARIT","FILE")
^PAR
^rep("MHAL",0,"PARIT","M2")
D PAR1^L2MHIRA
^rep("MHAL",0,"PARIT","OUT")
PARIT1
^rep("MHAL",0,"PARIT1")
hixt xe`z;18H
^rep("MHAL",0,"PARIT1","SH")
0
^rep("MHAL",0,"SUGP")
dveaw;5
^rep("MHAL",0,"SUGP","FILE")
^PARSUG
^rep("MHAL",0,"SUGP","OUT")
SUGP1
^rep("MHAL",0,"SUGP","SET")
0
^rep("MHAL",0,"SUGP1")
dveaw xe`z;12H
^rep("MHAL",0,"SUGP1","SET")
0
^rep("MHAL",0,"SUGP1","SH")
0
^rep("MHAL",0,"x1")
zenk;7,1
^rep("MHAL",0,"x2")
dxikn xign;7,2
^rep("MHAL",0,"x3")
zelr xign;7,2
^rep("MHAL",0,"x4")
n"rn iptl;9,1
^rep("MHAL",0,"x5")
zelr;9,1
^rep("MHAL",0,"x6")
geex;8,1
^rep("MHAL",0,"x7")
;,
^rep("MHAL","COD")
MHL*MHL1*SUGP*SUGP1*PAR*PAR1*DATT*x1*x2*x3*x4*x5*x6
^rep("MHAL","CT")
1*2*0*2*2*0*0
^rep("MHAL","FLD")
MHL*SUGP*PAR*DATT*x1*x2*x3*x4*x5*x6
^rep("MHAL","FLD0")
*******
^rep("MHAL","GLOB1")
^PLUTOT
^rep("MHAL","GLOB2")
^PLUTOT(DAT,MRK,PARIT)
^rep("MHAL","LPT")
B
^rep("MHAL","MIUN")
1*3*4*2*3*4**0
^rep("MHAL","QUERY","mini itl fkexn","CT")
1*2*0*0*2*0*0
^rep("MHAL","QUERY","mini itl fkexn","FLD0")
-*-*-***-*-***
^rep("MHAL","QUERY","mini itl fkexn","MIUN")
1*3*4*1*3*4**0
^rep("MHAL","QUERY","mini itl fkexn","SIK0")
1*1*0*0*1*0*0
^rep("MHAL","QUERY","mini itl hxetn","CT")
1*2*0*2*2*0*0
^rep("MHAL","QUERY","mini itl hxetn","FLD0")
*******
^rep("MHAL","QUERY","mini itl hxetn","MIUN")
1*3*4*2*3*4**0
^rep("MHAL","QUERY","mini itl hxetn","SIK0")
1*1*0*1*1*0*0
^rep("MHAL","QUERY","zeveaw ila hxetn","CT")
1*2*0*0*2*0*0
^rep("MHAL","QUERY","zeveaw ila hxetn","FLD0")
*-**-****
^rep("MHAL","QUERY","zeveaw ila hxetn","MIUN")
1*2*3*4*3*4**0
^rep("MHAL","QUERY","zeveaw ila hxetn","SIK0")
1*1*0*0*1*0*0
^rep("MHAL","QUERY","zeveawe zewlgn itl fkexn","CT")
2*0*0*0*2*0*0
^rep("MHAL","QUERY","zeveawe zewlgn itl fkexn","FLD0")
**-*-****
^rep("MHAL","QUERY","zeveawe zewlgn itl fkexn","MIUN")
1*2*3*4*3*4**0
^rep("MHAL","QUERY","zeveawe zewlgn itl fkexn","SIK0")
1*0*0*0*1*0*0
^rep("MHAL","QUERY","zeveawe zewlgn itl hxetn","CT")
1*2*0*0*2*0*0
^rep("MHAL","QUERY","zeveawe zewlgn itl hxetn","FLD0")
***-****
^rep("MHAL","QUERY","zeveawe zewlgn itl hxetn","MIUN")
1*2*3*4*3*4**0
^rep("MHAL","QUERY","zeveawe zewlgn itl hxetn","SIK0")
1*1*0*0*1*0*0
^rep("MHAL","SIK")
1***1*1*1**
^rep("MHAL","SIK0")
1*1*0*1*1*0*0
^rep("MHAL","US",-1)
D DAT^L2MHIRA
^rep("MHAL","US",1)
D DAT^L2MHIRA
^rep("MHAL","US",3)
D PAR^L2MHIRA
^rep("MHMK")
mifkxn itl zexikn
^rep("MHMK",0,"DAT")
jix`z;8D
^rep("MHMK",0,"DAT","SH")
1
^rep("MHMK",0,"DATT")
jix`z;8D
^rep("MHMK",0,"DATT","SET")
0
^rep("MHMK",0,"DATT","SH")
1
^rep("MHMK",0,"MHL")
dwlgn;5
^rep("MHMK",0,"MHL","FILE")
^DEP
^rep("MHMK",0,"MHL","OUT")
MHL1
^rep("MHMK",0,"MHL","SET")
0
^rep("MHMK",0,"MHL1")
xe`z;12H
^rep("MHMK",0,"MHL1","SET")
0
^rep("MHMK",0,"MHL1","SH")
0
^rep("MHMK",0,"MRKZ")
fkxn;4
^rep("MHMK",0,"MRKZ","FILE")
^MRKZ
^rep("MHMK",0,"MRKZ","OUT")
MRKZ1
^rep("MHMK",0,"MRKZ","SET")
1
^rep("MHMK",0,"MRKZ1")
fkxn my;12H
^rep("MHMK",0,"MRKZ1","SET")
0
^rep("MHMK",0,"MRKZ1","SH")
1
^rep("MHMK",0,"PAR")
hixt;8
^rep("MHMK",0,"PAR","FILE")
^PAR
^rep("MHMK",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^rep("MHMK",0,"PAR","OUT")
PAR1
^rep("MHMK",0,"PAR","SET")
1
^rep("MHMK",0,"PAR1")
hixt my;12H
^rep("MHMK",0,"PAR1","SET")
0
^rep("MHMK",0,"PAR1","SH")
1
^rep("MHMK",0,"PARIT")
hixt cew;8.
^rep("MHMK",0,"PARIT","FILE")
^PAR
^rep("MHMK",0,"PARIT","M2")
D PAR1^L2MHIRA
^rep("MHMK",0,"PARIT","OUT")
PARIT1
^rep("MHMK",0,"PARIT","SET")
1
^rep("MHMK",0,"PARIT1")
hixt xe`z;18H
^rep("MHMK",0,"PARIT1","SET")
0
^rep("MHMK",0,"PARIT1","SH")
0
^rep("MHMK",0,"PRT")
hixt 'qn;8
^rep("MHMK",0,"PRT","FILE")
^PAR
^rep("MHMK",0,"PRT","M2")
S PRT1=$$SHEM^P1P(PRT)
^rep("MHMK",0,"PRT","OUT")
PRT1
^rep("MHMK",0,"PRT","SET")
0
^rep("MHMK",0,"PRT1")
hixt my;12H
^rep("MHMK",0,"PRT1","SET")
0
^rep("MHMK",0,"PRT1","SH")
1
^rep("MHMK",0,"SUGP")
dveaw;5
^rep("MHMK",0,"SUGP","FILE")
^PARSUG
^rep("MHMK",0,"SUGP","OUT")
SUGP1
^rep("MHMK",0,"SUGP","SET")
0
^rep("MHMK",0,"SUGP1")
dveaw xe`z;12H
^rep("MHMK",0,"SUGP1","SET")
0
^rep("MHMK",0,"SUGP1","SH")
0
^rep("MHMK",0,"x1")
zenk;7,2
^rep("MHMK",0,"x2")
mekq;10,2
^rep("MHMK",0,"x3")
dxikn xign;10,2
^rep("MHMK",0,"x4")
n"rn iptl;10,2
^rep("MHMK",0,"x5")
;,
^rep("MHMK","COD")
MRKZ*MRKZ1*MHL*MHL1*SUGP*SUGP1*PRT*PRT1*DATT*x1*x2*x3*x4
^rep("MHMK","CT")
0*2*2*0*2*0*0
^rep("MHMK","FLD")
MRKZ*MHL*SUGP*PRT*DATT*x1*x2*x3*x4
^rep("MHMK","FLD0")
-*-*-**-****
^rep("MHMK","GLOB1")
^PLUMRK
^rep("MHMK","GLOB2")
^PLUMRK(DAT,MRKZ,PAR)
^rep("MHMK","LPT")
S
^rep("MHMK","MIUN")
2*1*2*1*3*4**0
^rep("MHMK","MIUN","PROG")
CP^L2MHIRA
^rep("MHMK","QUERY","fkexn mifkxn itl mihixt g""ec","CT")
0*2*2*0*2*0*0
^rep("MHMK","QUERY","fkexn mifkxn itl mihixt g""ec","FLD0")
-*-*-**-****
^rep("MHMK","QUERY","fkexn mifkxn itl mihixt g""ec","MIUN")
2*1*2*1*3*4**0
^rep("MHMK","QUERY","fkexn mifkxn itl mihixt g""ec","SIK0")
0*1*1*0*1*0*0
^rep("MHMK","QUERY","hxetn mifkxn itl mihixt g""ec","CT")
0*2*2*2*2*0*0
^rep("MHMK","QUERY","hxetn mifkxn itl mihixt g""ec","FLD0")
*-*-**-****
^rep("MHMK","QUERY","hxetn mifkxn itl mihixt g""ec","MIUN")
2*1*2*1*3*4**0
^rep("MHMK","QUERY","hxetn mifkxn itl mihixt g""ec","SIK0")
0*1*1*1*1*0*0
^rep("MHMK","QUERY","mihixte zeveaw ,zewlgn itl g""ec","CT")
1*2*2*0*2*0*0
^rep("MHMK","QUERY","mihixte zeveaw ,zewlgn itl g""ec","FLD0")
****-****
^rep("MHMK","QUERY","mihixte zeveaw ,zewlgn itl g""ec","MIUN")
1*2*3*4*3*4**0
^rep("MHMK","QUERY","mihixte zeveaw ,zewlgn itl g""ec","SIK0")
1*1*1*0*1*0*0
^rep("MHMK","QUERY","mini itl g""ec","CT")
1*2*0*0*2*0*0
^rep("MHMK","QUERY","mini itl g""ec","FLD0")
**-******
^rep("MHMK","QUERY","mini itl g""ec","MIUN")
1*3*3*4*2*4**0
^rep("MHMK","QUERY","mini itl g""ec","SIK0")
1*1*0*0*1*0*0
^rep("MHMK","QUERY","zeveawe zewlgn itl fkexn g""ec","CT")
1*2*0*0*2*0*0
^rep("MHMK","QUERY","zeveawe zewlgn itl fkexn g""ec","FLD0")
***-*-****
^rep("MHMK","QUERY","zeveawe zewlgn itl fkexn g""ec","MIUN")
1*2*3*4*3*4**0
^rep("MHMK","QUERY","zeveawe zewlgn itl fkexn g""ec","SIK0")
1*0*0*0*1*0*0
^rep("MHMK","QUERY","zewlgn `ll mini itl g""ec","CT")
1*2*0*0*2*0*0
^rep("MHMK","QUERY","zewlgn `ll mini itl g""ec","FLD0")
*-*-******
^rep("MHMK","QUERY","zewlgn `ll mini itl g""ec","MIUN")
1*3*3*3*2*4**0
^rep("MHMK","QUERY","zewlgn `ll mini itl g""ec","SIK0")
1*1*0*0*1*0*0
^rep("MHMK","QUERY","zewlgne mifkxn itl fkexn g""ec","CT")
2*0*0*0*2*0*0
^rep("MHMK","QUERY","zewlgne mifkxn itl fkexn g""ec","FLD0")
**-*-*-****
^rep("MHMK","QUERY","zewlgne mifkxn itl fkexn g""ec","MIUN")
1*2*3*4*3*4**0
^rep("MHMK","QUERY","zewlgne mifkxn itl fkexn g""ec","SIK0")
1*0*0*0*1*0*0
^rep("MHMK","SIK")
1*1*0*1**1*0*
^rep("MHMK","SIK0")
0*1*1*0*1*0*0
^rep("MHMK","US",1)
D DAT^L2MHIRA
^rep("MHMK","US",3)
D PAR^L2MHIRA
^rep("MHRA")
zewlgn itl zexikn
^rep("MHRA",0,"DAT")
jix`z;8D
^rep("MHRA",0,"DAT","SH")
1
^rep("MHRA",0,"DATT")
jix`z;8D
^rep("MHRA",0,"DATT","SET")
0
^rep("MHRA",0,"DATT","SH")
1
^rep("MHRA",0,"MHL")
dwlgn;5
^rep("MHRA",0,"MHL","FILE")
^DEP
^rep("MHRA",0,"MHL","OUT")
MHL1
^rep("MHRA",0,"MHL","SET")
0
^rep("MHRA",0,"MHL1")
xe`z;12H
^rep("MHRA",0,"MHL1","SET")
0
^rep("MHRA",0,"MHL1","SH")
0
^rep("MHRA",0,"PAR")
hixt;8
^rep("MHRA",0,"PAR","FILE")
^PAR
^rep("MHRA",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^rep("MHRA",0,"PAR","OUT")
PAR1
^rep("MHRA",0,"PAR","SET")
0
^rep("MHRA",0,"PAR1")
hixt my;12H
^rep("MHRA",0,"PAR1","SET")
0
^rep("MHRA",0,"PAR1","SH")
1
^rep("MHRA",0,"PARIT")
hixt cew;8.
^rep("MHRA",0,"PARIT","FILE")
^PAR
^rep("MHRA",0,"PARIT","M2")
D PAR1^L2MHIRA
^rep("MHRA",0,"PARIT","OUT")
PARIT1
^rep("MHRA",0,"PARIT1")
hixt xe`z;18H
^rep("MHRA",0,"PARIT1","SH")
0
^rep("MHRA",0,"SUGP")
dveaw;5
^rep("MHRA",0,"SUGP","FILE")
^PARSUG
^rep("MHRA",0,"SUGP","OUT")
SUGP1
^rep("MHRA",0,"SUGP","SET")
0
^rep("MHRA",0,"SUGP1")
dveaw xe`z;12H
^rep("MHRA",0,"SUGP1","SET")
0
^rep("MHRA",0,"SUGP1","SH")
0
^rep("MHRA",0,"x1")
zenk;7,2
^rep("MHRA",0,"x2")
mekq;10,2
^rep("MHRA",0,"x3")
dxikn xign;10,2
^rep("MHRA",0,"x4")
n"rn iptl;10,2
^rep("MHRA",0,"x5")
;,
^rep("MHRA","COD")
MHL*MHL1*SUGP*SUGP1*PAR*PAR1*DATT*x1*x2*x3*x4
^rep("MHRA","CT")
1*2*0*0*2*0*0
^rep("MHRA","FLD")
MHL*SUGP*PAR*DATT*x1*x2*x3*x4
^rep("MHRA","FLD0")
-*-*-****-*
^rep("MHRA","GLOB1")
^PLUTOT
^rep("MHRA","GLOB2")
^PLUTOT(DAT,MRK,PARIT)
^rep("MHRA","LPT")
S
^rep("MHRA","MIUN")
1*3*4*1*3*4**0
^rep("MHRA","QUERY","mini itl fkexn","CT")
1*2*0*0*2*0*0
^rep("MHRA","QUERY","mini itl fkexn","FLD0")
-*-*-****-*
^rep("MHRA","QUERY","mini itl fkexn","MIUN")
1*3*4*1*3*4**0
^rep("MHRA","QUERY","mini itl fkexn","SIK0")
1*1*0*0*1*0*0
^rep("MHRA","QUERY","mini itl hxetn","CT")
1*2*0*2*2*0*0
^rep("MHRA","QUERY","mini itl hxetn","FLD0")
*******
^rep("MHRA","QUERY","mini itl hxetn","MIUN")
1*3*4*2*3*4**0
^rep("MHRA","QUERY","mini itl hxetn","SIK0")
1*1*0*1*1*0*0
^rep("MHRA","QUERY","zeveaw ila hxetn","CT")
1*2*0*0*2*0*0
^rep("MHRA","QUERY","zeveaw ila hxetn","FLD0")
*-**-****
^rep("MHRA","QUERY","zeveaw ila hxetn","MIUN")
1*2*3*4*3*4**0
^rep("MHRA","QUERY","zeveaw ila hxetn","SIK0")
1*1*0*0*1*0*0
^rep("MHRA","QUERY","zeveawe zewlgn itl fkexn","CT")
2*0*0*0*2*0*0
^rep("MHRA","QUERY","zeveawe zewlgn itl fkexn","FLD0")
**-*-****
^rep("MHRA","QUERY","zeveawe zewlgn itl fkexn","MIUN")
1*2*3*4*3*4**0
^rep("MHRA","QUERY","zeveawe zewlgn itl fkexn","SIK0")
1*0*0*0*1*0*0
^rep("MHRA","QUERY","zeveawe zewlgn itl hxetn","CT")
1*2*0*0*2*0*0
^rep("MHRA","QUERY","zeveawe zewlgn itl hxetn","FLD0")
***-****
^rep("MHRA","QUERY","zeveawe zewlgn itl hxetn","MIUN")
1*2*3*4*3*4**0
^rep("MHRA","QUERY","zeveawe zewlgn itl hxetn","SIK0")
1*1*0*0*1*0*0
^rep("MHRA","SIK")
1*1*0*1**1*0*
^rep("MHRA","SIK0")
1*1*0*0*1*0*0
^rep("MHRA","US",1)
D DAT^L2MHIRA
^rep("MHRA","US",3)
D PAR^L2MHIRA
^rep("MLZT")
melyz ibeq itl g"ec
^rep("MLZT",0,"EMDA")
dcnr;4
^rep("MLZT",0,"EMDA","SET")
0
^rep("MLZT",0,"EMDA","SH")
1
^rep("MLZT",0,"HZM")
dpnfd;8
^rep("MLZT",0,"HZM","SET")
1
^rep("MLZT",0,"HZM","SH")
1
^rep("MLZT",0,"MLZ")
xvln 'qn;5
^rep("MLZT",0,"MLZ","FILE")
^NAME
^rep("MLZT",0,"MLZ","M2")
S MLZ1=$$^P1NAME(MLZ)
^rep("MLZT",0,"MLZ","OUT")
MLZ1
^rep("MLZT",0,"MLZ","SET")
0
^rep("MLZT",0,"MLZ1")
xvln my;12H
^rep("MLZT",0,"MLZ1","SET")
0
^rep("MLZT",0,"MLZ1","SH")
1
^rep("MLZT",0,"NMB")
ogley;8
^rep("MLZT",0,"NMB","SET")
0
^rep("MLZT",0,"NMB","SH")
1
^rep("MLZT",0,"PART")
dcnr;4
^rep("MLZT",0,"PART","FILE")
^PLUK
^rep("MLZT",0,"PART","SH")
1
^rep("MLZT",0,"SHAA")
dry;5
^rep("MLZT",0,"SHAA","SET")
0
^rep("MLZT",0,"SHAA","SH")
1
^rep("MLZT",0,"SHULH")
ogley;5
^rep("MLZT",0,"SHULH","SH")
1
^rep("MLZT",0,"SUGS")
ogley beq;5
^rep("MLZT",0,"SUGS","FILE")
^SUGS
^rep("MLZT",0,"SUGS","OUT")
SUGS1
^rep("MLZT",0,"SUGS","SET")
0
^rep("MLZT",0,"SUGS1")
beq xe`z;6H
^rep("MLZT",0,"SUGS1","SET")
0
^rep("MLZT",0,"SUGS1","SH")
1
^rep("MLZT",0,"TRH")
jix`z;8D
^rep("MLZT",0,"TRH","SH")
1
^rep("MLZT",0,"TRHT")
jix`z;8D
^rep("MLZT",0,"TRHT","SET")
0
^rep("MLZT",0,"TRHT","SH")
1
^rep("MLZT",0,"x1")
melyzl;8,2
^rep("MLZT",0,"x2")
onefn;8,2
^rep("MLZT",0,"x3")
wiy;8,2
^rep("MLZT",0,"x4")
`"k;8,2
^rep("MLZT",0,"x5")
dtwd;8,2
^rep("MLZT",0,"x6")
dpzn 'lz;8,2
^rep("MLZT",0,"x7")
tih;7,2
^rep("MLZT",0,"x8")
;,
^rep("MLZT","COD")
MLZ*MLZ1*SUGS*SUGS1*EMDA*NMB*SHAA*TRHT*HZM*x1*x2*x3*x4*x5*x6*x7
^rep("MLZT","CT")
1*2*0*0*0*2*0
^rep("MLZT","FLD")
MLZ*SUGS*EMDA*NMB*SHAA*TRHT*HZM*x1*x2*x3*x4*x5*x6*x7
^rep("MLZT","FLD0")
-*-*-*-*-********-*
^rep("MLZT","GLOB1")
^P1H
^rep("MLZT","GLOB2")
^P1H(DATH,HZM)
^rep("MLZT","LPT")
B
^rep("MLZT","MIUN")
1*2*3*4*3*1*2
^rep("MLZT","QUERY","1.                fkexn mixvln itl","CT")
2*2*0*0*2*0*0
^rep("MLZT","QUERY","1.                fkexn mixvln itl","FLD0")
*-*-*-*-**-*******
^rep("MLZT","QUERY","1.                fkexn mixvln itl","MIUN")
1*2*3*4*1*2*3
^rep("MLZT","QUERY","1.                fkexn mixvln itl","SIK0")
1*0*0*0*1*0*0
^rep("MLZT","QUERY","2.                hxetn mixvln itl","CT")
1*2*0*0*0*2*0
^rep("MLZT","QUERY","2.                hxetn mixvln itl","FLD0")
*-*-*-*-*********
^rep("MLZT","QUERY","2.                hxetn mixvln itl","MIUN")
1*2*3*4*2*2*3
^rep("MLZT","QUERY","2.                hxetn mixvln itl","SIK0")
1*0*0*0*0*1*0
^rep("MLZT","QUERY","3. fkexn zepgleye zepgley ibeq itl","CT")
1*1*0*2*2*0*0
^rep("MLZT","QUERY","3. fkexn zepgleye zepgley ibeq itl","FLD0")
-**-**-**-*******
^rep("MLZT","QUERY","3. fkexn zepgleye zepgley ibeq itl","MIUN")
1*1*3*2*1*3*3
^rep("MLZT","QUERY","3. fkexn zepgleye zepgley ibeq itl","SIK0")
1*1*0*1*1*0*0
^rep("MLZT","QUERY","4. hxetn zepgleye zepgley ibeq itl","CT")
1*1*2*0*0*2*0
^rep("MLZT","QUERY","4. hxetn zepgleye zepgley ibeq itl","FLD0")
-**-*-*-*********
^rep("MLZT","QUERY","4. hxetn zepgleye zepgley ibeq itl","MIUN")
1*1*2*4*4*2*3
^rep("MLZT","QUERY","4. hxetn zepgleye zepgley ibeq itl","SIK0")
1*1*1*0*0*1*0
^rep("MLZT","QUERY","5.        fkexn zecnre mikix`z itl","CT")
1*2*2*0*0*0*0
^rep("MLZT","QUERY","5.        fkexn zecnre mikix`z itl","FLD0")
-*-**-*-**-*******
^rep("MLZT","QUERY","5.        fkexn zecnre mikix`z itl","MIUN")
1*2*1*4*3*2*3
^rep("MLZT","QUERY","5.        fkexn zecnre mikix`z itl","SIK0")
1*0*1*0*0*0*0
^rep("MLZT","QUERY","6.        hxetn zecnre mikix`z itl","CT")
1*2*1*0*0*2*0
^rep("MLZT","QUERY","6.        hxetn zecnre mikix`z itl","FLD0")
-*-**-*-*********
^rep("MLZT","QUERY","6.        hxetn zecnre mikix`z itl","MIUN")
1*2*1*4*3*2*3
^rep("MLZT","QUERY","6.        hxetn zecnre mikix`z itl","SIK0")
1*0*1*0*0*1*0
^rep("MLZT","QUERY","7.               fkexn mikix`z itl","CT")
1*2*0*0*0*0*0
^rep("MLZT","QUERY","7.               fkexn mikix`z itl","FLD0")
-*-*-*-*-**-*******
^rep("MLZT","QUERY","7.               fkexn mikix`z itl","MIUN")
1*2*3*4*3*1*2
^rep("MLZT","QUERY","7.               fkexn mikix`z itl","SIK0")
1*0*0*0*0*0*0
^rep("MLZT","QUERY","8.               hxetn mikix`z itl","CT")
1*2*0*0*0*2*0
^rep("MLZT","QUERY","8.               hxetn mikix`z itl","FLD0")
-*-*-*-*-*********
^rep("MLZT","QUERY","8.               hxetn mikix`z itl","MIUN")
1*2*3*4*3*1*2
^rep("MLZT","QUERY","8.               hxetn mikix`z itl","SIK0")
1*0*0*0*0*1*0
^rep("MLZT","SIK")
1*1*1*1*1*1*1*
^rep("MLZT","SIK0")
1*0*0*0*0*1*0
^rep("MLZT","US",-1)
D DATH^P1MLZT
^rep("MLZT","US",1)
D DATH^P1MLZT
^rep("MLZT","US",2)
D HZM^P1MLZT
^rep("MMPR")
zecrqn itl mihixt g"ec
^rep("MMPR",0,"DAT1")
jix`z;8D
^rep("MMPR",0,"DAT1","SH")
1
^rep("MMPR",0,"HZM")
dpnfd;9
^rep("MMPR",0,"HZM","SH")
1
^rep("MMPR",0,"MLZR")
xvln;9
^rep("MMPR",0,"MLZR","M2")
S MLZR1=$$^P1NAME(MLZR)
^rep("MMPR",0,"MLZR","OUT")
MLZR1
^rep("MMPR",0,"MLZR1")
xvln my;12H
^rep("MMPR",0,"MLZR1","SH")
0
^rep("MMPR",0,"MSD")
dcrqn;5
^rep("MMPR",0,"MSD","FILE")
^P1MSD
^rep("MMPR",0,"MSD","OUT")
MSD1
^rep("MMPR",0,"MSD1")
dcrqn my;12
^rep("MMPR",0,"MSD1","SH")
1
^rep("MMPR",0,"PAR")
hixt;5
^rep("MMPR",0,"PAR","FILE")
^PAR
^rep("MMPR",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^rep("MMPR",0,"PAR","OUT")
PAR1
^rep("MMPR",0,"PAR1")
hixt xe`z;20H
^rep("MMPR",0,"PAR1","SH")
1
^rep("MMPR",0,"SUGP")
mihixt zveaw;9
^rep("MMPR",0,"SUGP","FILE")
^PARSUG
^rep("MMPR",0,"SUGP","OUT")
SUGP1
^rep("MMPR",0,"SUGP1")
dveaw xe`z;12H
^rep("MMPR",0,"SUGP1","SH")
0
^rep("MMPR",0,"x1")
zenk;5,0
^rep("MMPR",0,"x2")
hixtl dgpd;10,2
^rep("MMPR",0,"x3")
ehp mekq;10,2
^rep("MMPR",0,"x4")
;,
^rep("MMPR","COD")
MSD*MSD1*DAT1*HZM*PAR*PAR1*x1*x2*x3
^rep("MMPR","CT")
0*0*0*0*0*0*0
^rep("MMPR","FLD")
MSD*DAT1*HZM*PAR*x1*x2*x3
^rep("MMPR","FLD0")
***-*-***
^rep("MMPR","GLOB1")
^VRM(PRTN)
^rep("MMPR","GLOB2")
^VRM(PRTN,MSD,HZM,PAR)
^rep("MMPR","LPT")
S
^rep("MMPR","MIUN")
1*2*3*4*2*0*0
^rep("MMPR","QUERY","zecrqn itl fekix","CT")
0*0*0*0*0*0*0
^rep("MMPR","QUERY","zecrqn itl fekix","FLD0")
*-*-*-*-***
^rep("MMPR","QUERY","zecrqn itl fekix","MIUN")
1*2*3*4*2*0*0
^rep("MMPR","QUERY","zecrqn itl fekix","SIK0")
0*0*0*0*0*0*0
^rep("MMPR","QUERY","zecrqn itl mihixt zxikn","CT")
2*0*0*0*0*0*0
^rep("MMPR","QUERY","zecrqn itl mihixt zxikn","FLD0")
*-*-***-*
^rep("MMPR","QUERY","zecrqn itl mihixt zxikn","MIUN")
1*2*3*2*2*0*0
^rep("MMPR","QUERY","zecrqn itl mihixt zxikn","SIK0")
1*1*0*0*0*0*0
^rep("MMPR","QUERY","zepnfd itl g""ec","CT")
0*0*0*0*0*0*0
^rep("MMPR","QUERY","zepnfd itl g""ec","FLD0")
***-*-***
^rep("MMPR","QUERY","zepnfd itl g""ec","MIUN")
1*2*3*4*2*0*0
^rep("MMPR","QUERY","zepnfd itl g""ec","SIK0")
0*1*0*0*0*0*0
^rep("MMPR","SHP","KOD")
P1DMZPR
^rep("MMPR","SHP","PROG")
S MAS(5)=MEDAT,MAS(10)=ADDAT
^rep("MMPR","SIK")
1*1*1*
^rep("MMPR","SIK0")
0*1*0*0*0*0*0
^rep("MMPR","US",3)
D DAT^P1DMM
^rep("MMPR","US",4)
D PAR^P1DMM
^rep("MSHT")
melyz ibeq itl migily g"ec
^rep("MSHT",0,"HZM")
dpnfd;7
^rep("MSHT",0,"HZM","SH")
1
^rep("MSHT",0,"MLZ")
xvln 'qn;5
^rep("MSHT",0,"MLZ","FILE")
^NAME
^rep("MSHT",0,"MLZ","M2")
S MLZ1=$$^P1NAME(MLZ)
^rep("MSHT",0,"MLZ","OUT")
MLZ1
^rep("MSHT",0,"MLZ1")
xvln my;12H
^rep("MSHT",0,"MLZ1","SH")
1
^rep("MSHT",0,"PSL")
gily 'qn;5
^rep("MSHT",0,"PSL","FILE")
^P1SL
^rep("MSHT",0,"PSL","OUT")
PSL1
^rep("MSHT",0,"PSL1")
gily my;12H
^rep("MSHT",0,"PSL1","SH")
1
^rep("MSHT",0,"TRH")
jix`z;8D
^rep("MSHT",0,"TRH","SH")
1
^rep("MSHT",0,"x1")
melyzl;8,2
^rep("MSHT",0,"x2")
onefn;8,2
^rep("MSHT",0,"x3")
wiy;8,2
^rep("MSHT",0,"x4")
`"k;8,2
^rep("MSHT",0,"x5")
dtwd;8,2
^rep("MSHT",0,"x6")
yelz;8,2
^rep("MSHT",0,"x7")
tih;7,2
^rep("MSHT",0,"x8")
;,
^rep("MSHT","COD")
PSL*PSL1*TRH*HZM*x1*x2*x3*x4*x5*x6
^rep("MSHT","CT")
1*0*0
^rep("MSHT","FLD")
PSL*TRH*HZM*x1*x2*x3*x4*x5*x6
^rep("MSHT","FLD0")

^rep("MSHT","GLOB1")
^P1H
^rep("MSHT","GLOB2")
^P1H(DATH,HZM)
^rep("MSHT","LPT")
B
^rep("MSHT","MIUN")
1*2*3
^rep("MSHT","QUERY","fkexn","CT")
0*2*0
^rep("MSHT","QUERY","fkexn","FLD0")
**-******
^rep("MSHT","QUERY","fkexn","MIUN")
2*1*3
^rep("MSHT","QUERY","fkexn","SIK0")
0*1*0
^rep("MSHT","QUERY","hxetn","CT")
1*0*0
^rep("MSHT","QUERY","hxetn","FLD0")

^rep("MSHT","QUERY","hxetn","MIUN")
1*2*3
^rep("MSHT","QUERY","hxetn","SIK0")
1*0*0
^rep("MSHT","SIK")
1*1*1*1*1*1*1*
^rep("MSHT","SIK0")
1*0*0
^rep("MSHT","US",-1)
D DATH^P1MSHT
^rep("MSHT","US",1)
D DATH^P1MSHT
^rep("MSHT","US",2)
D HZM^P1MSHT
^rep("MZP")
mihixt itl mixvln g"ec
^rep("MZP",0,"DAT")
jix`z;8D
^rep("MZP",0,"DAT","SH")
1
^rep("MZP",0,"HZM")
dpnfd;7
^rep("MZP",0,"HZM","SH")
1
^rep("MZP",0,"MLZ")
xvln 'qn;8
^rep("MZP",0,"MLZ","FILE")
^NAME
^rep("MZP",0,"MLZ","M2")
S MLZ1=$$^P1NAME(MLZ)
^rep("MZP",0,"MLZ","OUT")
MLZ1
^rep("MZP",0,"MLZ1")
xvln my;16H
^rep("MZP",0,"MLZ1","SH")
1
^rep("MZP",0,"PAR")
hixt 'qn;8
^rep("MZP",0,"PAR","FILE")
^PAR
^rep("MZP",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^rep("MZP",0,"PAR","OUT")
PAR1
^rep("MZP",0,"PAR1")
hixt xe`z;20H
^rep("MZP",0,"PAR1","SH")
1
^rep("MZP",0,"x1")
zenk;5,0
^rep("MZP",0,"x2")
mekq;8,2
^rep("MZP",0,"x3")
dgpd;7,2
^rep("MZP",0,"x4")
k"dq;8,2
^rep("MZP",0,"x5")
;,
^rep("MZP","COD")
MLZ*MLZ1*DAT*HZM*PAR*PAR1*x1*x2*x3*x4
^rep("MZP","CT")
1*2*0*0
^rep("MZP","FLD")
MLZ*DAT*HZM*PAR*x1*x2*x3*x4
^rep("MZP","FLD0")
**-*****
^rep("MZP","GLOB1")
^P1MLZ
^rep("MZP","GLOB2")
^P1MLZ(HZM,MLZ,PAR)
^rep("MZP","LPT")
B
^rep("MZP","MIUN")
1*2*3*3
^rep("MZP","QUERY","hxetn","CT")
1*2*0*0
^rep("MZP","QUERY","hxetn","FLD0")

^rep("MZP","QUERY","hxetn","MIUN")
1*2*3*4
^rep("MZP","QUERY","hxetn","SIK0")
1*0*1*0
^rep("MZP","QUERY","mihixt itl fkexn","CT")
1*2*0*0
^rep("MZP","QUERY","mihixt itl fkexn","FLD0")
**-*****
^rep("MZP","QUERY","mihixt itl fkexn","MIUN")
1*2*3*3
^rep("MZP","QUERY","mihixt itl fkexn","SIK0")
1*0*1*0
^rep("MZP","SIK")
1*1*1*1*
^rep("MZP","SIK0")
1*0*1*0
^rep("MZP","US",-1)
D DAT^P1MZP
^rep("MZP","US",1)
D DAT^P1MZP
^rep("MZP","US",3)
D PAR^P1MZP
^rep("MZPR")
mixvln itl mihixt g"ec
^rep("MZPR",0,"MLZR")
xvln;5.
^rep("MZPR",0,"MLZR","FILE")
^NAME
^rep("MZPR",0,"MLZR","M2")
S MLZR1=$$^P1NAME(MLZR)
^rep("MZPR",0,"MLZR","OUT")
MLZR1
^rep("MZPR",0,"MLZR1")
xvln my;12H
^rep("MZPR",0,"MLZR1","SH")
1
^rep("MZPR",0,"PAR")
hixt;5
^rep("MZPR",0,"PAR","FILE")
^PAR
^rep("MZPR",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^rep("MZPR",0,"PAR","OUT")
PAR1
^rep("MZPR",0,"PAR1")
hixt xe`z;20H
^rep("MZPR",0,"PAR1","SH")
0
^rep("MZPR",0,"SUGP")
hixt beq;3
^rep("MZPR",0,"SUGP","FILE")
^PARSUG
^rep("MZPR",0,"SUGP","OUT")
SUGP1
^rep("MZPR",0,"SUGP1")
beq xe`z;10H
^rep("MZPR",0,"SUGP1","SH")
1
^rep("MZPR",0,"x1")
zenk;5,0
^rep("MZPR",0,"x2")
hixtl dgpd;10,2
^rep("MZPR",0,"x3")
ehp mekq;10,2
^rep("MZPR",0,"x4")
;,
^rep("MZPR","COD")
MLZR*MLZR1*SUGP*SUGP1*PAR*PAR1*x1*x2*x3
^rep("MZPR","CT")
1*2*0*0*0*0*0
^rep("MZPR","FLD")
MLZR*SUGP*PAR*x1*x2*x3
^rep("MZPR","FLD0")
******
^rep("MZPR","GLOB1")
^VRM(PRTN)
^rep("MZPR","GLOB2")
^VRM(PRTN,MLZR,SUGP,PAR)
^rep("MZPR","LPT")
S
^rep("MZPR","MIUN")
1*2*3*4*2*0*0
^rep("MZPR","QUERY","mihixt itl mixvln","CT")
1*2*0*0*0*0*0
^rep("MZPR","QUERY","mihixt itl mixvln","FLD0")
******
^rep("MZPR","QUERY","mihixt itl mixvln","MIUN")
1*2*3*4*2*0*0
^rep("MZPR","QUERY","mihixt itl mixvln","SIK0")
1*0*0*0*0*0*0
^rep("MZPR","QUERY","mixvln itl mihixt","CT")
0*2*0*0*0*0*0
^rep("MZPR","QUERY","mixvln itl mihixt","FLD0")
*****
^rep("MZPR","QUERY","mixvln itl mihixt","MIUN")
3*1*2*4*2*0*0
^rep("MZPR","QUERY","mixvln itl mihixt","SIK0")
0*1*1*0*0*0*0
^rep("MZPR","SHP","KOD")
P1DMZPR
^rep("MZPR","SHP","PROG")
S MAS(5)=MEDAT,MAS(10)=ADDAT
^rep("MZPR","SIK")
1*1*1*
^rep("MZPR","SIK0")
1*0*0*0*0*0*0
^rep("MZPR","US",4)
D PAR^P1DMZPR
^rep("MZPS")
zerye mixvln itl mihixt g"ec
^rep("MZPS",0,"MLZR")
xvln;5.
^rep("MZPS",0,"MLZR","FILE")
^NAME
^rep("MZPS",0,"MLZR","M2")
S MLZR1=$$^P1NAME(MLZR)
^rep("MZPS",0,"MLZR","OUT")
MLZR1
^rep("MZPS",0,"MLZR1")
xvln my;12H
^rep("MZPS",0,"MLZR1","SH")
1
^rep("MZPS",0,"PAR")
hixt;5
^rep("MZPS",0,"PAR","FILE")
^PAR
^rep("MZPS",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^rep("MZPS",0,"PAR","OUT")
PAR1
^rep("MZPS",0,"PAR1")
hixt xe`z;20H
^rep("MZPS",0,"PAR1","SH")
1
^rep("MZPS",0,"SHAA")
dry;5
^rep("MZPS",0,"SHAA","SH")
1
^rep("MZPS",0,"SHAA1")
dry;7
^rep("MZPS",0,"SHAA1","SH")
1
^rep("MZPS",0,"SUGP")
hixt beq;3
^rep("MZPS",0,"SUGP","FILE")
^PARSUG
^rep("MZPS",0,"SUGP","OUT")
SUGP1
^rep("MZPS",0,"SUGP1")
beq xe`z;10H
^rep("MZPS",0,"SUGP1","SH")
1
^rep("MZPS",0,"x1")
zenk;5,0
^rep("MZPS",0,"x2")
hixtl dgpd;10,2
^rep("MZPS",0,"x3")
ehp mekq;10,2
^rep("MZPS",0,"x4")
;,
^rep("MZPS","COD")
MLZR*MLZR1*SHAA1*SUGP*SUGP1*PAR*PAR1*x1*x2*x3
^rep("MZPS","CT")
1*2*0*0*0*0*0
^rep("MZPS","FLD")
MLZR*SHAA1*SUGP*PAR*x1*x2*x3
^rep("MZPS","FLD0")
*-*****
^rep("MZPS","GLOB1")
^VRM(PRTN)
^rep("MZPS","GLOB2")
^VRM(PRTN,MLZR,SHAA,SUGP,PAR)
^rep("MZPS","LPT")
S
^rep("MZPS","MIUN")
1*2*2*3*2*0*0
^rep("MZPS","SHP","KOD")
P1DMZPRS
^rep("MZPS","SHP","PROG")
S MAS(5)=MEDAT,MAS(10)=ADDAT,MAS(15)=MESHAA1,MAS(20)=ADSHAA1
^rep("MZPS","SIK")
1*1*1*
^rep("MZPS","SIK0")
1*1*0*0*0*0*0
^rep("MZPS","US",3)
D SHAA^P1DMZPRS
^rep("MZPS","US",5)
D PAR^P1DMZPRS
^rep("OTH")
OTH zepnfd g"ec
^rep("OTH",0,"HB")
zipeayg;8
^rep("OTH",0,"HZM")
dpnfd;5
^rep("OTH",0,"HZM","SH")
1
^rep("OTH",0,"LKH")
gewl 'qn;10
^rep("OTH",0,"LKH","FILE")
^LKH
^rep("OTH",0,"LKH","OUT")
LKH1
^rep("OTH",0,"LKH1")
gewl my;20H
^rep("OTH",0,"MKBL")
xvln 'qn;8
^rep("OTH",0,"MKBL","M2")
S MKBL1=$$^P1NAME(MKBL)
^rep("OTH",0,"MKBL","OUT")
MKBL1
^rep("OTH",0,"MKBL1")
xvln my;12H
^rep("OTH",0,"MKBL1","SH")
0
^rep("OTH",0,"MLZR")
xvln 'qn;5
^rep("OTH",0,"MLZR",2)
I MLZR S MLZR1=$G(^NAME(MLZR,1))
^rep("OTH",0,"MLZR","OUT")
MLZR1
^rep("OTH",0,"MLZR1")
xvln my;12H
^rep("OTH",0,"MLZR1","SH")
1
^rep("OTH",0,"NAME")
gewl my;12H
^rep("OTH",0,"NAME","SH")
1
^rep("OTH",0,"NCAB")
zipeayg;6
^rep("OTH",0,"NCAB","SH")
0
^rep("OTH",0,"NMB")
ogley;5
^rep("OTH",0,"NMB","SH")
1
^rep("OTH",0,"PSL")
gily cew;3
^rep("OTH",0,"PSL","FILE")
^P1SL
^rep("OTH",0,"PSL","OUT")
PSL1
^rep("OTH",0,"PSL1")
gily my;10H
^rep("OTH",0,"PSL1","SH")
1
^rep("OTH",0,"SHAA")
dry;5
^rep("OTH",0,"SHAA","SH")
1
^rep("OTH",0,"SL")
gily cew;5
^rep("OTH",0,"SL","FILE")
^P1SL
^rep("OTH",0,"SL","OUT")
SL1
^rep("OTH",0,"SL1")
gily my;12H
^rep("OTH",0,"SUGT")
melyz beq;9
^rep("OTH",0,"SUGT","SH")
1
^rep("OTH",0,"TRH")
jix`z;8D
^rep("OTH",0,"TRH","SH")
1
^rep("OTH",0,"TS")
melyzl;8
^rep("OTH",0,"TSHL")
melyzl;8
^rep("OTH",0,"TSHL","OUT")
TSHL
^rep("OTH",0,"x1")
dgpd iptl;9,2
^rep("OTH",0,"x2")
dgpd;9,2
^rep("OTH",0,"x3")
dgpd ixg`;9,2
^rep("OTH",0,"x4")
;,
^rep("OTH","COD")
NMB*MKBL*MKBL1*TRH*SHAA*HZM*x1*x2*x3
^rep("OTH","CT")
0*0*0*0*0*0*0
^rep("OTH","FLD")
NMB*MKBL*TRH*SHAA*HZM*x1*x2*x3
^rep("OTH","FLD0")
**-*-****
^rep("OTH","GLOB1")
^P1H
^rep("OTH","GLOB2")
^P1H(DATH,HZM)
^rep("OTH","LPT")
S
^rep("OTH","MIUN")
1*2*3*4*3*6*0
^rep("OTH","SIK")
1*1*1*
^rep("OTH","SIK0")
1*1*0*0*0*0*0
^rep("OTH","US",0)
D HZM^P1OTH
^rep("OTH","US",1)
D TRH^P1OTH
^rep("OTH","US",2)
D HZM^P1OTH
^rep("P1Z")
Z fekix
^rep("P1Z",0,"TRH")
jix`z;8D
^rep("P1Z",0,"TRH","SH")
0
^rep("P1Z",0,"x1")
onefn;8,2
^rep("P1Z",0,"x10")
dtwd;8,2
^rep("P1Z",0,"x11")
n"rn;8,2
^rep("P1Z",0,"x12")
;,
^rep("P1Z",0,"x2")
wiy;8,2
^rep("P1Z",0,"x3")
hxk`xyi;8,2
^rep("P1Z",0,"x4")
dfie;8,2
^rep("P1Z",0,"x5")
qxpiic;8,2
^rep("P1Z",0,"x6")
AM.EX.;8,2
^rep("P1Z",0,"x7")
`"k k"dq;8,2
^rep("P1Z",0,"x8")
tih;8,2
^rep("P1Z",0,"x9")
oeict k"dq;10,2
^rep("P1Z","COD")
TRH*x1*x2*x3*x4*x5*x6*x7*x8*x9*x10*x11
^rep("P1Z","CT")

^rep("P1Z","FLD")
TRH*x1*x2*x3*x4*x5*x6*x7*x8*x9*x10*x11
^rep("P1Z","FLD0")
*******-**-**-
^rep("P1Z","GLOB1")
^TEMP($P)
^rep("P1Z","GLOB2")
^TEMP($P,I)
^rep("P1Z","LPT")
B
^rep("P1Z","MIUN")
1
^rep("P1Z","SIK")
1*1*1*1*1*1*1*1*1*1*1*
^rep("P1Z","SIK0")

^rep("P1Z","US",2)
D Z^P1Z
^rep("PAR")
mihixt gec
^rep("PAR",0,"DAT")
jix`z;8D
^rep("PAR",0,"PAR")
hixt cew;4
^rep("PAR",0,"PAR",2)
S PAR1=$P($G(^PAR(PAR)),"**")
^rep("PAR",0,"PAR","OUT")
PAR1
^rep("PAR",0,"PAR1")
hixt xe`z;20H
^rep("PAR",0,"x1")
zenk;6,0
^rep("PAR",0,"x2")
mekq;8,2
^rep("PAR",0,"x3")
xign;7,2
^rep("PAR",0,"x4")
;,
^rep("PAR","COD")
DAT*PAR*PAR1*x1*x2*x3
^rep("PAR","CT")
0*0
^rep("PAR","FLD")
DAT*PAR*x1*x2*x3
^rep("PAR","GLOB1")
^PLUTOT
^rep("PAR","GLOB2")
^PLUTOT(DAT,MRK,PAR)
^rep("PAR","LPT")
B
^rep("PAR","MIUN")
2*1
^rep("PAR","SHP","KOD")
PAR
^rep("PAR","SIK")
1*1*0*
^rep("PAR","SIK0")
1*1
^rep("PAR","US",-1)
B  S x1=$P(@GLOB,"*"),x2=$P(@GLOB,"*",2),x3=$P(@GLOB,"*",3)
^rep("PAR","US",3)
D PAR^P1DP
^rep("PARK")
zeveaw itl mihixt zxikn gec
^rep("PARK",0,"PAR")
hixt;6
^rep("PARK",0,"PAR","FILE")
^PAR
^rep("PARK",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^rep("PARK",0,"PAR","OUT")
PAR1
^rep("PARK",0,"PAR1")
hixt xe`z;20H
^rep("PARK",0,"PAR1","SH")
1
^rep("PARK",0,"SUGP")
dveaw;5
^rep("PARK",0,"SUGP","FILE")
^PARSUG
^rep("PARK",0,"SUGP","OUT")
SUGP1
^rep("PARK",0,"SUGP1")
dveaw xe`z;14H
^rep("PARK",0,"SUGP1","SH")
1
^rep("PARK",0,"TRH")
jix`z;8D
^rep("PARK",0,"TRH","SH")
1
^rep("PARK",0,"x1")
zenk;5,0
^rep("PARK",0,"x2")
oexg` xign;7,2
^rep("PARK",0,"x3")
mekq;8,2
^rep("PARK",0,"x4")
dgpd;7,2
^rep("PARK",0,"x5")
k"dq;9,2
^rep("PARK",0,"x6")
;,
^rep("PARK","COD")
SUGP*SUGP1*PAR*PAR1*TRH*x1*x2*x3*x4*x5
^rep("PARK","CT")
2*0
^rep("PARK","FLD")
SUGP*PAR*TRH*x1*x2*x3*x4*x5
^rep("PARK","FLD0")
**-*****
^rep("PARK","GLOB1")
^PLUTOT
^rep("PARK","GLOB2")
^PLUTOT(DAT,MRK,PAR)
^rep("PARK","LPT")
B
^rep("PARK","MIUN")
1*2
^rep("PARK","SIK")
1**1*1*1*
^rep("PARK","SIK0")
1*0
^rep("PARK","US",-1)
D DAT^P1DPARK
^rep("PARK","US",1)
D DAT^P1DPARK
^rep("PARK","US",3)
D PAR^P1DPARK
^rep("PARS")
zery itl mihixt g"ec
^rep("PARS",0,"DAT")
;0
^rep("PARS",0,"DAT","SH")
1
^rep("PARS",0,"DEP")
dwlgn;5
^rep("PARS",0,"DEP","FILE")
^DEP
^rep("PARS",0,"DEP","OUT")
DEP1
^rep("PARS",0,"DEP1")
dwlgn my;12H
^rep("PARS",0,"DEP1","SH")
1
^rep("PARS",0,"PAR")
hixt;8
^rep("PARS",0,"PAR","FILE")
^PAR
^rep("PARS",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^rep("PARS",0,"PAR","OUT")
PAR1
^rep("PARS",0,"PAR1")
hixt xe`z;20H
^rep("PARS",0,"PAR1","SH")
0
^rep("PARS",0,"SHAA")
dry;5
^rep("PARS",0,"SHAA","SH")
1
^rep("PARS",0,"SHAA1")
dry;6
^rep("PARS",0,"SHAA1","SH")
1
^rep("PARS",0,"SUGP")
dveaw;5
^rep("PARS",0,"SUGP","FILE")
^PARSUG
^rep("PARS",0,"SUGP","OUT")
SUGP1
^rep("PARS",0,"SUGP1")
dveaw xe`z;11H
^rep("PARS",0,"SUGP1","SH")
1
^rep("PARS",0,"TRH")
jix`z;8D
^rep("PARS",0,"TRH","SH")
1
^rep("PARS",0,"x1")
zenk;6,0
^rep("PARS",0,"x2")
mekq;9,2
^rep("PARS",0,"x3")
dgpd;8,2
^rep("PARS",0,"x4")
k"dq;9,2
^rep("PARS",0,"x5")
;,
^rep("PARS","COD")
DEP*DEP1*SHAA1*TRH*SUGP*SUGP1*PAR*PAR1*x1*x2*x3*x4
^rep("PARS","CT")
1*1*2*2*0
^rep("PARS","FLD")
DEP*SHAA1*TRH*SUGP*PAR*x1*x2*x3*x4
^rep("PARS","FLD0")
*******
^rep("PARS","GLOB1")
^PLUTOT
^rep("PARS","GLOB2")
^PLUTOT(DAT,MRK,PAR,SHAA)
^rep("PARS","LPT")
B
^rep("PARS","MIUN")
1*2*3*4*5
^rep("PARS","QUERY",".mihixte zery itl hxetn","CT")
1*1*2*2*0
^rep("PARS","QUERY",".mihixte zery itl hxetn","FLD0")
**-******
^rep("PARS","QUERY",".mihixte zery itl hxetn","MIUN")
2*1*2*3*4
^rep("PARS","QUERY",".mihixte zery itl hxetn","SIK0")
1*1*1*1*0
^rep("PARS","QUERY",".zerye mihixt itl hxetn","CT")
1*1*2*2*0
^rep("PARS","QUERY",".zerye mihixt itl hxetn","FLD0")
**-******
^rep("PARS","QUERY",".zerye mihixt itl hxetn","MIUN")
1*2*2*3*4
^rep("PARS","QUERY",".zerye mihixt itl hxetn","SIK0")
1*1*1*1*0
^rep("PARS","QUERY","fkexn","CT")
1*0*2*2*0
^rep("PARS","QUERY","fkexn","FLD0")
-**-*-*-*-***
^rep("PARS","QUERY","fkexn","MIUN")
1*1*1*2*3
^rep("PARS","QUERY","fkexn","SIK0")
1*0*1*1*0
^rep("PARS","QUERY","fkexn mihixt itl g""ec","CT")
1*0*2*2*0
^rep("PARS","QUERY","fkexn mihixt itl g""ec","FLD0")
*-*-******
^rep("PARS","QUERY","fkexn mihixt itl g""ec","MIUN")
1*2*1*2*3
^rep("PARS","QUERY","fkexn mihixt itl g""ec","SIK0")
1*0*1*1*0
^rep("PARS","QUERY","mikix`z itl hxetn","CT")
1*1*2*2*0
^rep("PARS","QUERY","mikix`z itl hxetn","FLD0")
*******
^rep("PARS","QUERY","mikix`z itl hxetn","MIUN")
1*2*3*4*5
^rep("PARS","QUERY","mikix`z itl hxetn","SIK0")
1*1*1*1*0
^rep("PARS","SHP","KOD")
PARS
^rep("PARS","SHP","PROG")
S MAS(5)=$$^%L1DC(METRH,1),MAS(10)=$$^%L1DC(ADTRH,1),MAS(15)=MESHAA1#24,MAS(20)=$S(ADSHAA1<40:ADSHAA1#24,1:ADSHAA1)
^rep("PARS","SIK")
1*1*1*1*
^rep("PARS","SIK0")
1*1*1*1*0
^rep("PARS","US",-1)
D DAT^P1DPARS
^rep("PARS","US",1)
D DAT^P1DPARS
^rep("PARS","US",3)
D PAR^P1DPARS
^rep("PARS","US",4)
D SHAA^P1DPARS
^rep("PRER")
mihixt jxr g"ec
^rep("PRER",0,"DEP")
dwlgn;5
^rep("PRER",0,"DEP","FILE")
^DEP
^rep("PRER",0,"DEP","OUT")
DEP1
^rep("PRER",0,"DEP","SET")
0
^rep("PRER",0,"DEP1")
dwlgn my;15H
^rep("PRER",0,"DEP1","SET")
0
^rep("PRER",0,"DEP1","SH")
1
^rep("PRER",0,"HB")
zipeayg;8
^rep("PRER",0,"HZM")
dpnfd;7
^rep("PRER",0,"HZM","SET")
1
^rep("PRER",0,"HZM","SH")
1
^rep("PRER",0,"LKH")
gewl 'qn;10
^rep("PRER",0,"LKH","FILE")
^LKH
^rep("PRER",0,"LKH","OUT")
LKH1
^rep("PRER",0,"LKH1")
gewl my;20H
^rep("PRER",0,"MRK")
sipq;4
^rep("PRER",0,"MRK","FILE")
^["MLY"]YZRN
^rep("PRER",0,"MRK","OUT")
MRK1
^rep("PRER",0,"MRK1")
sipq my;15H
^rep("PRER",0,"MRK1","SH")
1
^rep("PRER",0,"NAME")
gewl my;12H
^rep("PRER",0,"NAME","SH")
1
^rep("PRER",0,"NCAB")
zipeayg;6
^rep("PRER",0,"NCAB","SH")
0
^rep("PRER",0,"NMB")
gewl xtqn;10
^rep("PRER",0,"NMB","FILE")
^LKH
^rep("PRER",0,"NMB","OUT")
NAME
^rep("PRER",0,"PAR")
hixt 'qn;8
^rep("PRER",0,"PAR","FILE")
^PAR
^rep("PRER",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^rep("PRER",0,"PAR","OUT")
PAR1
^rep("PRER",0,"PAR","SET")
1
^rep("PRER",0,"PAR1")
hixt xe`z;16H
^rep("PRER",0,"PAR1","SET")
0
^rep("PRER",0,"PAR1","SH")
1
^rep("PRER",0,"PSL")
gily cew;3
^rep("PRER",0,"PSL","FILE")
^P1SL
^rep("PRER",0,"PSL","OUT")
PSL1
^rep("PRER",0,"PSL1")
gily my;10H
^rep("PRER",0,"PSL1","SH")
1
^rep("PRER",0,"SHAA")
dryl;7
^rep("PRER",0,"SHAA","SH")
1
^rep("PRER",0,"SHL")
ogley;3
^rep("PRER",0,"SHL","SET")
1
^rep("PRER",0,"SHL","SH")
1
^rep("PRER",0,"SL")
gily cew;5
^rep("PRER",0,"SL","FILE")
^P1SL
^rep("PRER",0,"SL","OUT")
SL1
^rep("PRER",0,"SL1")
gily my;12H
^rep("PRER",0,"SUGL")
gewl beq;8
^rep("PRER",0,"SUGL","FILE")
^SUGL
^rep("PRER",0,"SUGL","OUT")
SUGL1
^rep("PRER",0,"SUGL1")
gewl beq xe`z;15H
^rep("PRER",0,"SUGL1","SH")
1
^rep("PRER",0,"SUGP")
mihixt zveaw;12
^rep("PRER",0,"SUGP","FILE")
^PARSUG
^rep("PRER",0,"SUGP","OUT")
SUGP1
^rep("PRER",0,"SUGP","SET")
0
^rep("PRER",0,"SUGP1")
mihixt zveaw my;15H
^rep("PRER",0,"SUGP1","SET")
0
^rep("PRER",0,"SUGP1","SH")
1
^rep("PRER",0,"SUGS")
ogley beq;5
^rep("PRER",0,"SUGS","FILE")
^SUGS
^rep("PRER",0,"SUGS","OUT")
SUGS1
^rep("PRER",0,"SUGS","SET")
0
^rep("PRER",0,"SUGS1")
'ley beq xe`z;12
^rep("PRER",0,"SUGS1","OUT")
1
^rep("PRER",0,"SUGS1","SET")
0
^rep("PRER",0,"SUGT")
melyz beq;5
^rep("PRER",0,"SUGT","SH")
1
^rep("PRER",0,"TRH")
jix`z;8D
^rep("PRER",0,"TRH","M2")
S TRH=$ZD(DT,3)
^rep("PRER",0,"TRH","SET")
0
^rep("PRER",0,"TRH","SH")
1
^rep("PRER",0,"TRH1")
YYYYMMDD;8
^rep("PRER",0,"TRH1","SH")
1
^rep("PRER",0,"TS")
melyzl;8
^rep("PRER",0,"TSHL")
melyzl;8
^rep("PRER",0,"TSHL","OUT")
TSHL
^rep("PRER",0,"x1")
zenk;4,0
^rep("PRER",0,"x2")
mekq;8,2
^rep("PRER",0,"x3")
`ln xign;8,2
^rep("PRER",0,"x4")
yxtd;8,2
^rep("PRER",0,"x5")
;,
^rep("PRER","COD")
TRH*SUGS*SUGS1*DEP*DEP1*SUGP*SUGP1*PAR*PAR1*HZM*x1*x2*x3*x4
^rep("PRER","CT")
1*1*1*2*0*0*1*2*0*0
^rep("PRER","FLD")
TRH*SUGS*DEP*SUGP*PAR*HZM*x1*x2*x3*x4
^rep("PRER","FLD0")
*******
^rep("PRER","GLOB1")
^VRM($J)
^rep("PRER","GLOB2")
^VRM($J,DT,HZM,PAR)
^rep("PRER","LPT")
B
^rep("PRER","MIUN")
1*2*3*4*5*6*3*4*8*5
^rep("PRER","MIUN","PROG")
TRH^P1PRER
^rep("PRER","QUERY","fkexn iztewz zewlgne ogley ibeq itl","CT")
0*1*1*2*0*0*1*2*0*0
^rep("PRER","QUERY","fkexn iztewz zewlgne ogley ibeq itl","FLD0")
*****-**
^rep("PRER","QUERY","fkexn iztewz zewlgne ogley ibeq itl","MIUN")
5*1*2*3*4*6*3*4*8*5
^rep("PRER","QUERY","fkexn iztewz zewlgne ogley ibeq itl","SIK0")
0*1*1*1*0*0*0*0*0*0
^rep("PRER","QUERY","fkexn mihixt zeveawe zewlgn itl","CT")
0*0*1*2*0*0*1*2*0*0
^rep("PRER","QUERY","fkexn mihixt zeveawe zewlgn itl","FLD0")
*-****-**
^rep("PRER","QUERY","fkexn mihixt zeveawe zewlgn itl","MIUN")
4*4*1*2*3*5*2*3*5*6
^rep("PRER","QUERY","fkexn mihixt zeveawe zewlgn itl","SIK0")
0*1*1*1*0*0*1*1*1*0
^rep("PRER","QUERY","fkexn zewlgne ogley ibeq , mikix`z itl","CT")
1*1*1*2*0*0*1*2*0*0
^rep("PRER","QUERY","fkexn zewlgne ogley ibeq , mikix`z itl","FLD0")
*****-**
^rep("PRER","QUERY","fkexn zewlgne ogley ibeq , mikix`z itl","MIUN")
1*2*3*4*5*6*3*4*8*5
^rep("PRER","QUERY","fkexn zewlgne ogley ibeq , mikix`z itl","SIK0")
1*1*1*1*0*0*0*0*0*0
^rep("PRER","QUERY","hxetn iztewz zewlgne ogley ibeq itl","CT")
0*1*1*2*0*0*1*2*0*0
^rep("PRER","QUERY","hxetn iztewz zewlgne ogley ibeq itl","FLD0")
*******
^rep("PRER","QUERY","hxetn iztewz zewlgne ogley ibeq itl","MIUN")
5*1*2*3*4*6*3*4*8*5
^rep("PRER","QUERY","hxetn iztewz zewlgne ogley ibeq itl","SIK0")
0*1*1*1*0*0*0*0*0*0
^rep("PRER","QUERY","hxetn mihixt zeveawe zewlgn itl","CT")
0*0*1*2*0*0*1*2*0*0
^rep("PRER","QUERY","hxetn mihixt zeveawe zewlgn itl","FLD0")
*-******
^rep("PRER","QUERY","hxetn mihixt zeveawe zewlgn itl","MIUN")
4*4*1*2*3*5*2*3*5*6
^rep("PRER","QUERY","hxetn mihixt zeveawe zewlgn itl","SIK0")
0*1*1*1*0*0*1*1*1*0
^rep("PRER","QUERY","hxetn zewlgne ogley ibeq , mikix`z itl","CT")
1*1*1*2*0*0*1*2*0*0
^rep("PRER","QUERY","hxetn zewlgne ogley ibeq , mikix`z itl","FLD0")
*******
^rep("PRER","QUERY","hxetn zewlgne ogley ibeq , mikix`z itl","MIUN")
1*2*3*4*5*6*3*4*8*5
^rep("PRER","QUERY","hxetn zewlgne ogley ibeq , mikix`z itl","SIK0")
1*1*1*1*0*0*0*0*0*0
^rep("PRER","SIK")
1*1**1*
^rep("PRER","SIK0")
1*1*1*1*0*0*0*0*0*0
^rep("PRER","US",2)
D DT^P1PRER
^rep("PRER","US",3)
D HZM1^P1PRER
^rep("PRER","US",4)
D PAR^P1PRER
^rep("PRER","US",5)
D PAR^P1PRBT
^rep("PRER","US",6)
D PAR^P1PRPP
^rep("PRHZ")
zepnfd itl mihixt zxikn g"ec 
^rep("PRHZ",0,"HB")
zipeayg;8
^rep("PRHZ",0,"HZM")
dpnfd;7
^rep("PRHZ",0,"HZM","SH")
1
^rep("PRHZ",0,"LKH")
gewl 'qn;10
^rep("PRHZ",0,"LKH","FILE")
^LKH
^rep("PRHZ",0,"LKH","OUT")
LKH1
^rep("PRHZ",0,"LKH1")
gewl my;20H
^rep("PRHZ",0,"LKHN")
gewl 'qn;11
^rep("PRHZ",0,"LKHN","FILE")
^LKH
^rep("PRHZ",0,"LKHN","OUT")
LKHN1
^rep("PRHZ",0,"LKHN1")
gewl my;14H
^rep("PRHZ",0,"LKHN1","SH")
1
^rep("PRHZ",0,"NAME")
gewl my;12H
^rep("PRHZ",0,"NAME","SH")
1
^rep("PRHZ",0,"NCAB")
zipeayg;6
^rep("PRHZ",0,"NCAB","SH")
0
^rep("PRHZ",0,"NMB")
gewl xtqn;10
^rep("PRHZ",0,"NMB","FILE")
^LKH
^rep("PRHZ",0,"NMB","OUT")
NAME
^rep("PRHZ",0,"PAR")
hixt 'qn;8
^rep("PRHZ",0,"PAR","FILE")
^PAR
^rep("PRHZ",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^rep("PRHZ",0,"PAR","OUT")
PAR1
^rep("PRHZ",0,"PAR1")
hixt xe`z;16H
^rep("PRHZ",0,"PAR1","SH")
1
^rep("PRHZ",0,"PSL")
gily cew;3
^rep("PRHZ",0,"PSL","FILE")
^P1SL
^rep("PRHZ",0,"PSL","OUT")
PSL1
^rep("PRHZ",0,"PSL1")
gily my;10H
^rep("PRHZ",0,"PSL1","SH")
1
^rep("PRHZ",0,"SHAA")
dryl;7
^rep("PRHZ",0,"SHAA","SH")
1
^rep("PRHZ",0,"SL")
gily cew;5
^rep("PRHZ",0,"SL","FILE")
^P1SL
^rep("PRHZ",0,"SL","OUT")
SL1
^rep("PRHZ",0,"SL1")
gily my;12H
^rep("PRHZ",0,"SUGL")
zegewl zveaw;8
^rep("PRHZ",0,"SUGL","FILE")
^SUGL
^rep("PRHZ",0,"SUGL","OUT")
SUGL1
^rep("PRHZ",0,"SUGL1")
dveaw my;12H
^rep("PRHZ",0,"SUGL1","SH")
1
^rep("PRHZ",0,"SUGT")
melyz beq;5
^rep("PRHZ",0,"SUGT","SH")
1
^rep("PRHZ",0,"TRH")
jix`z;8D
^rep("PRHZ",0,"TRH","M2")
S TRH=$ZD(DT,"DD.MM.YY")
^rep("PRHZ",0,"TRH","SH")
1
^rep("PRHZ",0,"TS")
melyzl;8
^rep("PRHZ",0,"TSHL")
melyzl;8
^rep("PRHZ",0,"TSHL","OUT")
TSHL
^rep("PRHZ",0,"x1")
zenk;4,0
^rep("PRHZ",0,"x2")
mekq;8,2
^rep("PRHZ",0,"x3")
hixtl dgpd;8,2
^rep("PRHZ",0,"x4")
dgpd ixg`;8,2
^rep("PRHZ",0,"x5")
;,
^rep("PRHZ","COD")
TRH*SHAA*SUGL*SUGL1*LKHN*LKHN1*HZM*PAR*PAR1*x1*x2*x3*x4
^rep("PRHZ","CT")
0*0*0*0*0*2
^rep("PRHZ","FLD")
TRH*SHAA*SUGL*LKHN*HZM*PAR*x1*x2*x3*x4
^rep("PRHZ","FLD0")
**-*-******
^rep("PRHZ","GLOB1")
^VRM($J)
^rep("PRHZ","GLOB2")
^VRM($J,DT,SHAA,SUGL,LKHN,HZM,PAR)
^rep("PRHZ","LPT")
B
^rep("PRHZ","MIUN")
3*4*3*1*2*1
^rep("PRHZ","MIUN","PROG")
TRH^P1PRHZ
^rep("PRHZ","QUERY","(mihixt itl oein) hxetn","CT")
0*0*0*0*2*0
^rep("PRHZ","QUERY","(mihixt itl oein) hxetn","FLD0")
**-*-****
^rep("PRHZ","QUERY","(mihixt itl oein) hxetn","MIUN")
3*4*3*2*1*2
^rep("PRHZ","QUERY","(mihixt itl oein) hxetn","SIK0")
0*0*0*0*1*0
^rep("PRHZ","QUERY","(mikix`z itl oein) hxetn","CT")
2*0*0*0*0*0
^rep("PRHZ","QUERY","(mikix`z itl oein) hxetn","FLD0")
*-*-*-******
^rep("PRHZ","QUERY","(mikix`z itl oein) hxetn","MIUN")
1*3*1*3*2*4
^rep("PRHZ","QUERY","(mikix`z itl oein) hxetn","SIK0")
1*0*0*0*0*0
^rep("PRHZ","QUERY","(zepnfd itl oein) hxetn","CT")
0*0*0*0*0*2
^rep("PRHZ","QUERY","(zepnfd itl oein) hxetn","FLD0")
**-*-******
^rep("PRHZ","QUERY","(zepnfd itl oein) hxetn","MIUN")
3*4*3*1*2*1
^rep("PRHZ","QUERY","(zepnfd itl oein) hxetn","SIK0")
0*0*0*1*0*1
^rep("PRHZ","SHP","KOD")
P1HZH
^rep("PRHZ","SHP","PROG")
S MAS(5)="zepnfd itl mihixt g""ec"
^rep("PRHZ","SIK")
1*1*1*1*
^rep("PRHZ","SIK0")
0*0*0*1*0*1
^rep("PRHZ","US",2)
S TRH=$ZD(DT,"DD.MM.YY")
^rep("PRHZ","US",7)
D PAR^P1PRHZ
^rep("PROT")
OTH ihixt zexikn g"ec
^rep("PROT",0,"HB")
zipeayg;8
^rep("PROT",0,"HZM")
dpnfd;7
^rep("PROT",0,"HZM","SH")
1
^rep("PROT",0,"LKH")
gewl 'qn;10
^rep("PROT",0,"LKH","FILE")
^LKH
^rep("PROT",0,"LKH","OUT")
LKH1
^rep("PROT",0,"LKH1")
gewl my;20H
^rep("PROT",0,"LKHN")
gewl 'qn;11
^rep("PROT",0,"LKHN","FILE")
^LKH
^rep("PROT",0,"LKHN","OUT")
LKHN1
^rep("PROT",0,"LKHN1")
gewl my;14H
^rep("PROT",0,"LKHN1","SH")
1
^rep("PROT",0,"NAME")
gewl my;12H
^rep("PROT",0,"NAME","SH")
1
^rep("PROT",0,"NCAB")
zipeayg;6
^rep("PROT",0,"NCAB","SH")
0
^rep("PROT",0,"NMB")
gewl xtqn;10
^rep("PROT",0,"NMB","FILE")
^LKH
^rep("PROT",0,"NMB","OUT")
NAME
^rep("PROT",0,"PAR")
hixt 'qn;8
^rep("PROT",0,"PAR","FILE")
^PAR
^rep("PROT",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^rep("PROT",0,"PAR","OUT")
PAR1
^rep("PROT",0,"PAR1")
hixt xe`z;16H
^rep("PROT",0,"PAR1","SH")
1
^rep("PROT",0,"PSL")
gily cew;3
^rep("PROT",0,"PSL","FILE")
^P1SL
^rep("PROT",0,"PSL","OUT")
PSL1
^rep("PROT",0,"PSL1")
gily my;10H
^rep("PROT",0,"PSL1","SH")
1
^rep("PROT",0,"SHAA")
dryl;7
^rep("PROT",0,"SHAA","SH")
1
^rep("PROT",0,"SL")
gily cew;5
^rep("PROT",0,"SL","FILE")
^P1SL
^rep("PROT",0,"SL","OUT")
SL1
^rep("PROT",0,"SL1")
gily my;12H
^rep("PROT",0,"SUGL")
zegewl zveaw;8
^rep("PROT",0,"SUGL","FILE")
^SUGL
^rep("PROT",0,"SUGL","OUT")
SUGL1
^rep("PROT",0,"SUGL1")
dveaw my;12H
^rep("PROT",0,"SUGL1","SH")
1
^rep("PROT",0,"SUGT")
melyz beq;5
^rep("PROT",0,"SUGT","SH")
1
^rep("PROT",0,"TRH")
jix`z;8D
^rep("PROT",0,"TRH","M2")
S TRH=$ZD(DT,"DD.MM.YY")
^rep("PROT",0,"TRH","SH")
1
^rep("PROT",0,"TS")
melyzl;8
^rep("PROT",0,"TSHL")
melyzl;8
^rep("PROT",0,"TSHL","OUT")
TSHL
^rep("PROT",0,"x1")
zenk;4,0
^rep("PROT",0,"x2")
mekq;8,2
^rep("PROT",0,"x3")
`ln mekq;8,2
^rep("PROT",0,"x4")
;,
^rep("PROT","COD")
TRH*SHAA*SUGL*SUGL1*LKHN*LKHN1*HZM*PAR*PAR1*x1*x2*x3
^rep("PROT","CT")
0*0*0*0*2*0
^rep("PROT","FLD")
TRH*SHAA*SUGL*LKHN*HZM*PAR*x1*x2*x3
^rep("PROT","FLD0")
**-*-*****
^rep("PROT","GLOB1")
^VRM($J)
^rep("PROT","GLOB2")
^VRM($J,DT,SHAA,SUGL,LKHN,HZM,PAR)
^rep("PROT","LPT")
B
^rep("PROT","MIUN")
3*4*3*2*1*2
^rep("PROT","MIUN","PROG")
TRH^P1PRHZ
^rep("PROT","QUERY","(mihixt itl oein) hxetn","CT")
0*0*0*0*2*0
^rep("PROT","QUERY","(mihixt itl oein) hxetn","FLD0")
**-*-*****
^rep("PROT","QUERY","(mihixt itl oein) hxetn","MIUN")
3*4*3*2*1*2
^rep("PROT","QUERY","(mihixt itl oein) hxetn","SIK0")
0*0*0*0*1*0
^rep("PROT","QUERY","(mikix`z itl oein) hxetn","CT")
2*0*0*0*0*0
^rep("PROT","QUERY","(mikix`z itl oein) hxetn","FLD0")
*-*-*-*****
^rep("PROT","QUERY","(mikix`z itl oein) hxetn","MIUN")
1*3*1*3*2*3
^rep("PROT","QUERY","(mikix`z itl oein) hxetn","SIK0")
1*0*0*0*0*0
^rep("PROT","QUERY","(zegewl zveaw itl oein) hxetn","CT")
0*0*1*2*0*0
^rep("PROT","QUERY","(zegewl zveaw itl oein) hxetn","FLD0")
-*-***-****
^rep("PROT","QUERY","(zegewl zveaw itl oein) hxetn","MIUN")
2*5*1*2*4*3
^rep("PROT","QUERY","(zegewl zveaw itl oein) hxetn","SIK0")
1*0*1*0*0*0
^rep("PROT","QUERY","(zepnfd itl oein) hxetn","CT")
0*0*0*0*0*2
^rep("PROT","QUERY","(zepnfd itl oein) hxetn","FLD0")
**-*-*****
^rep("PROT","QUERY","(zepnfd itl oein) hxetn","MIUN")
3*4*3*1*2*1
^rep("PROT","QUERY","(zepnfd itl oein) hxetn","SIK0")
0*0*0*1*0*1
^rep("PROT","SHP","KOD")
P1HZH
^rep("PROT","SHP","PROG")
S MAS(5)=$S($D(PAROTH):"zepnfd itl OTH ihixt g""ec",1:"zepnfd mihixt g""ec")
^rep("PROT","SIK")
1*1*1*
^rep("PROT","SIK0")
0*0*0*0*1*0
^rep("PROT","US",2)
S TRH=$ZD(DT,"DD.MM.YY")
^rep("PROT","US",7)
D PAR^P1PRHZ
^rep("PRPP")
hxetn hixt zxikn g"ec
^rep("PRPP",0,"DEP")
dwlgn;5
^rep("PRPP",0,"DEP","FILE")
^DEP
^rep("PRPP",0,"DEP","OUT")
DEP1
^rep("PRPP",0,"DEP1")
dwlgn my;15H
^rep("PRPP",0,"DEP1","SH")
1
^rep("PRPP",0,"HB")
zipeayg;8
^rep("PRPP",0,"HZM")
dpnfd;7
^rep("PRPP",0,"HZM","SH")
1
^rep("PRPP",0,"LKH")
gewl 'qn;10
^rep("PRPP",0,"LKH","FILE")
^LKH
^rep("PRPP",0,"LKH","OUT")
LKH1
^rep("PRPP",0,"LKH1")
gewl my;20H
^rep("PRPP",0,"MRK")
sipq;4
^rep("PRPP",0,"MRK","FILE")
^[^UCI("MLG")]YZRN
^rep("PRPP",0,"MRK","OUT")
MRK1
^rep("PRPP",0,"MRK1")
sipq my;15H
^rep("PRPP",0,"MRK1","SH")
1
^rep("PRPP",0,"NAME")
gewl my;12H
^rep("PRPP",0,"NAME","SH")
1
^rep("PRPP",0,"NCAB")
zipeayg;6
^rep("PRPP",0,"NCAB","SH")
0
^rep("PRPP",0,"NMB")
gewl xtqn;10
^rep("PRPP",0,"NMB","FILE")
^LKH
^rep("PRPP",0,"NMB","OUT")
NAME
^rep("PRPP",0,"PAR")
hixt 'qn;8
^rep("PRPP",0,"PAR","FILE")
^PAR
^rep("PRPP",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^rep("PRPP",0,"PAR","OUT")
PAR1
^rep("PRPP",0,"PAR1")
hixt xe`z;16H
^rep("PRPP",0,"PAR1","SH")
1
^rep("PRPP",0,"PSL")
gily cew;3
^rep("PRPP",0,"PSL","FILE")
^P1SL
^rep("PRPP",0,"PSL","OUT")
PSL1
^rep("PRPP",0,"PSL1")
gily my;10H
^rep("PRPP",0,"PSL1","SH")
1
^rep("PRPP",0,"SHAA")
dryl;7
^rep("PRPP",0,"SHAA","SH")
1
^rep("PRPP",0,"SL")
gily cew;5
^rep("PRPP",0,"SL","FILE")
^P1SL
^rep("PRPP",0,"SL","OUT")
SL1
^rep("PRPP",0,"SL1")
gily my;12H
^rep("PRPP",0,"SUGL")
gewl beq;8
^rep("PRPP",0,"SUGL","FILE")
^SUGL
^rep("PRPP",0,"SUGL","OUT")
SUGL1
^rep("PRPP",0,"SUGL1")
gewl beq xe`z;15H
^rep("PRPP",0,"SUGL1","SH")
1
^rep("PRPP",0,"SUGP")
mihixt zveaw;12
^rep("PRPP",0,"SUGP","FILE")
^PARSUG
^rep("PRPP",0,"SUGP","OUT")
SUGP1
^rep("PRPP",0,"SUGP1")
mihixt zveaw my;15H
^rep("PRPP",0,"SUGP1","SH")
1
^rep("PRPP",0,"SUGS")
ogley beq;5
^rep("PRPP",0,"SUGS","FILE")
^SUGS
^rep("PRPP",0,"SUGS","OUT")
SUGS1
^rep("PRPP",0,"SUGS1")
'ley beq xe`z;12
^rep("PRPP",0,"SUGS1","OUT")
1
^rep("PRPP",0,"SUGT")
melyz beq;5
^rep("PRPP",0,"SUGT","SH")
1
^rep("PRPP",0,"TRH")
jix`z;8D
^rep("PRPP",0,"TRH","M2")
S TRH=$ZD(DT,3)
^rep("PRPP",0,"TRH","SH")
1
^rep("PRPP",0,"TRH1")
YYYYMMDD;8
^rep("PRPP",0,"TRH1","SH")
1
^rep("PRPP",0,"TS")
melyzl;8
^rep("PRPP",0,"TSHL")
melyzl;8
^rep("PRPP",0,"TSHL","OUT")
TSHL
^rep("PRPP",0,"x1")
zenk;4,0
^rep("PRPP",0,"x2")
mekq;8,2
^rep("PRPP",0,"x3")
;,
^rep("PRPP","COD")
MRK*MRK1*TRH*TRH1*SHAA*SUGL*SUGL1*SUGS*SUGS1*DEP*DEP1*SUGP*SUGP1*PAR*PAR1*HZM*x1*x2
^rep("PRPP","CT")
0*0*0*0*0*1*1*2*0*0
^rep("PRPP","FLD")
MRK*TRH*TRH1*SHAA*SUGL*SUGS*DEP*SUGP*PAR*HZM*x1*x2
^rep("PRPP","FLD0")
*-****-******
^rep("PRPP","GLOB1")
^VRM($J)
^rep("PRPP","GLOB2")
^VRM($J,DT,SHAA,SUGL,HZM,PAR)
^rep("PRPP","LPT")
B
^rep("PRPP","MIUN")
1*4*6*7*2*1*3*4*8*5
^rep("PRPP","MIUN","PROG")
TRH^P1PRPP
^rep("PRPP","QUERY","zewlgne zegewl ibeq , mitipq itl","CT")
0*0*0*0*0*1*1*2*0*0
^rep("PRPP","QUERY","zewlgne zegewl ibeq , mitipq itl","FLD0")
*-****-******
^rep("PRPP","QUERY","zewlgne zegewl ibeq , mitipq itl","MIUN")
1*5*6*7*2*3*3*4*8*5
^rep("PRPP","QUERY","zewlgne zegewl ibeq , mitipq itl","SIK0")
0*0*0*0*0*0*0*0*0*0
^rep("PRPP","SHP","KOD")
P1HZH
^rep("PRPP","SIK")
1*1*
^rep("PRPP","SIK0")
0*1*0*0*0*1*0*0*0*0
^rep("PRPP","US",2)
D DT^P1PRPP
^rep("PRPP","US",5)
D HZM1^P1PRPP
^rep("PRPP","US",6)
D PAR^P1PRPP
^rep("PRTH")
iz`eeyd mihixt zxikn g"ec
^rep("PRTH",0,"DEP")
dwlgn;5
^rep("PRTH",0,"DEP","FILE")
^DEP
^rep("PRTH",0,"DEP","OUT")
DEP1
^rep("PRTH",0,"DEP","SET")
0
^rep("PRTH",0,"DEP1")
dwlgn my;12H
^rep("PRTH",0,"DEP1","SET")
0
^rep("PRTH",0,"DEP1","SH")
1
^rep("PRTH",0,"KVZ")
dveaw;5
^rep("PRTH",0,"KVZ","FILE")
^PARSUG
^rep("PRTH",0,"KVZ","OUT")
KVZ1
^rep("PRTH",0,"KVZ","SET")
1
^rep("PRTH",0,"KVZ1")
dveaw xe`z;12H
^rep("PRTH",0,"KVZ1","SET")
0
^rep("PRTH",0,"KVZ1","SH")
1
^rep("PRTH",0,"PRT")
hixt cew;8
^rep("PRTH",0,"PRT","FILE")
^PAR
^rep("PRTH",0,"PRT","M2")
S PRT1=$$SHEM^P1P(PRT)
^rep("PRTH",0,"PRT","OUT")
PRT1
^rep("PRTH",0,"PRT","SET")
1
^rep("PRTH",0,"PRT1")
hixt my;16H
^rep("PRTH",0,"PRT1","SET")
0
^rep("PRTH",0,"PRT1","SH")
1
^rep("PRTH",0,"x1")
1 zenk;6,0
^rep("PRTH",0,"x2")
2 zenk;6,0
^rep("PRTH",0,"x3")
zenka yxtd;10S,0
^rep("PRTH",0,"x4")
%-a yxtd;10S,2
^rep("PRTH",0,"x5")
1 mekq;9,2
^rep("PRTH",0,"x6")
2 mekq;9,2
^rep("PRTH",0,"x7")
mekqa yxtd;10S,2
^rep("PRTH",0,"x8")
%-a yxtd;8S,2
^rep("PRTH",0,"x9")
;,
^rep("PRTH","COD")
DEP*DEP1*KVZ*KVZ1*PRT*PRT1*x1*x2*x3*x4*x5*x6*x7*x8
^rep("PRTH","CT")
1*2*0
^rep("PRTH","FLD")
DEP*KVZ*PRT*x1*x2*x3*x4*x5*x6*x7*x8
^rep("PRTH","FLD0")
**********
^rep("PRTH","GLOB1")
^VRM($J)
^rep("PRTH","GLOB2")
^VRM($J,KVZ,PRT)
^rep("PRTH","LPT")
S
^rep("PRTH","MIUN")
1*2*3
^rep("PRTH","QUERY","fkexn","CT")
2*0*0
^rep("PRTH","QUERY","fkexn","FLD0")
**-********
^rep("PRTH","QUERY","fkexn","MIUN")
1*2*3
^rep("PRTH","QUERY","fkexn","SIK0")
1*0*0
^rep("PRTH","QUERY","hxetn","CT")
1*2*0
^rep("PRTH","QUERY","hxetn","FLD0")
**********
^rep("PRTH","QUERY","hxetn","MIUN")
1*2*3
^rep("PRTH","QUERY","hxetn","SIK0")
1*1*0
^rep("PRTH","SHP","KOD")
PRTH
^rep("PRTH","SHP","PROG")
S MAS(1)=YY1,MAS(2)=MM10,MAS(3)=MM11,MAS(5)=YY2,MAS(7)=MM20,MAS(8)=MM21
^rep("PRTH","SIK")
1*1*1*0*1*1*1**
^rep("PRTH","SIK0")
1*1*0
^rep("PRTH","SIX")
S SUM(K,4)="" S:SUM(K,1) SUM(K,4)=$J(SUM(K,3)/SUM(K,1)*100,2,2) S SUM(K,8)="" I SUM(K,5) S SUM(K,8)=$J(SUM(K,7)/SUM(K,5)*100,2,2)
^rep("PRTH","US",2)
D KVZ^P1DPSV
^rep("PRTH","US",3)
D PRT^P1DPSV
^rep("SHPM")
mixvlne 'gley itl mihixt g"ec
^rep("SHPM",0,"DEP")
dwlgn;5
^rep("SHPM",0,"DEP","FILE")
^DEP
^rep("SHPM",0,"DEP","OUT")
DEP1
^rep("SHPM",0,"DEP1")
xe`z;12H
^rep("SHPM",0,"DEP1","SH")
1
^rep("SHPM",0,"MLZ")
xvln 'qn;5.
^rep("SHPM",0,"MLZ","FILE")
^NAME
^rep("SHPM",0,"MLZ","M2")
S MLZ1=$$^P1NAME(MLZ)
^rep("SHPM",0,"MLZ","OUT")
MLZ1
^rep("SHPM",0,"MLZ1")
xvln my;12H
^rep("SHPM",0,"MLZ1","SH")
1
^rep("SHPM",0,"MLZR")
xvln;9
^rep("SHPM",0,"MLZR","M2")
S MLZR1=$$^P1NAME(MLZR)
^rep("SHPM",0,"MLZR","OUT")
MLZR1
^rep("SHPM",0,"MLZR1")
xvln my;12H
^rep("SHPM",0,"MLZR1","SH")
0
^rep("SHPM",0,"PAR")
hixt;6
^rep("SHPM",0,"PAR","FILE")
^PAR
^rep("SHPM",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^rep("SHPM",0,"PAR","OUT")
PAR1
^rep("SHPM",0,"PAR1")
hixt xe`z;20H
^rep("SHPM",0,"PAR1","SH")
1
^rep("SHPM",0,"SHULH")
ogley;3
^rep("SHPM",0,"SHULH","SH")
1
^rep("SHPM",0,"SUGP")
hixt beq;3
^rep("SHPM",0,"SUGP","FILE")
^PARSUG
^rep("SHPM",0,"SUGP","OUT")
SUGP1
^rep("SHPM",0,"SUGP1")
beq xe`z;10H
^rep("SHPM",0,"SUGP1","SH")
0
^rep("SHPM",0,"SUGS")
ogley beq;8
^rep("SHPM",0,"SUGS","FILE")
^SUGS
^rep("SHPM",0,"SUGS","OUT")
SUGS1
^rep("SHPM",0,"SUGS1")
xe`z;12H
^rep("SHPM",0,"SUGS1","SH")
1
^rep("SHPM",0,"x1")
zenk;7,0
^rep("SHPM",0,"x2")
dgpd iptl;9,2
^rep("SHPM",0,"x3")
dgpd;8,2
^rep("SHPM",0,"x4")
dgpd ixg`;9,2
^rep("SHPM",0,"x5")
;,
^rep("SHPM",0,"x6")
;,
^rep("SHPM","COD")
SUGS*SUGS1*MLZ*MLZ1*SHULH*DEP*DEP1*SUGP*SUGP1*PAR*PAR1*x1*x2*x3*x4
^rep("SHPM","CT")
1*2*0*2*0*0*0
^rep("SHPM","FLD")
SUGS*MLZ*SHULH*DEP*SUGP*PAR*x1*x2*x3*x4
^rep("SHPM","FLD0")
**-*-*-******
^rep("SHPM","GLOB1")
^VRM(PRTN)
^rep("SHPM","GLOB2")
^VRM(PRTN,SUGS,MLZ,SHULH,DEP,SUGP,PAR)
^rep("SHPM","LPT")
S
^rep("SHPM","MIUN")
1*2*3*2*3*3*0
^rep("SHPM","SHP","KOD")
P1DPMS
^rep("SHPM","SHP","PROG")
S MAS(5)=MEDAT,MAS(10)=ADDAT
^rep("SHPM","SIK")
1*1*1*1**
^rep("SHPM","SIK0")
1*1*0*1*0*0*0
^rep("SHPM","US",7)
D PAR^P1DPSHLM
^rep("SHPR")
ogley beq itl mihixt g"ec
^rep("SHPR",0,"DEP")
dwlgn;5
^rep("SHPR",0,"DEP","FILE")
^DEP
^rep("SHPR",0,"DEP","OUT")
DEP1
^rep("SHPR",0,"DEP1")
xe`z;12H
^rep("SHPR",0,"DEP1","SH")
1
^rep("SHPR",0,"MLZR")
xvln;9
^rep("SHPR",0,"MLZR","M2")
S MLZR1=$$^P1NAME(MLZR)
^rep("SHPR",0,"MLZR","OUT")
MLZR1
^rep("SHPR",0,"MLZR1")
xvln my;12H
^rep("SHPR",0,"MLZR1","SH")
0
^rep("SHPR",0,"PAR")
hixt;5
^rep("SHPR",0,"PAR","FILE")
^PAR
^rep("SHPR",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^rep("SHPR",0,"PAR","OUT")
PAR1
^rep("SHPR",0,"PAR1")
hixt xe`z;20H
^rep("SHPR",0,"PAR1","SH")
1
^rep("SHPR",0,"SHULH")
ogley;3
^rep("SHPR",0,"SHULH","SH")
1
^rep("SHPR",0,"SUGP")
hixt beq;3
^rep("SHPR",0,"SUGP","FILE")
^PARSUG
^rep("SHPR",0,"SUGP","OUT")
SUGP1
^rep("SHPR",0,"SUGP1")
beq xe`z;10H
^rep("SHPR",0,"SUGP1","SH")
0
^rep("SHPR",0,"SUGS")
ogley beq;8
^rep("SHPR",0,"SUGS","FILE")
^SUGS
^rep("SHPR",0,"SUGS","OUT")
SUGS1
^rep("SHPR",0,"SUGS1")
xe`z;12H
^rep("SHPR",0,"SUGS1","SH")
1
^rep("SHPR",0,"x1")
zenk;5,0
^rep("SHPR",0,"x2")
dgpd iptl;10,2
^rep("SHPR",0,"x3")
hixtl dgpd;10,2
^rep("SHPR",0,"x4")
OTH dgpd;8,2
^rep("SHPR",0,"x5")
zegpd ixg`;10,2
^rep("SHPR",0,"x6")
;,
^rep("SHPR","COD")
SUGS*SUGS1*SHULH*DEP*DEP1*SUGP*SUGP1*PAR*PAR1*x1*x2*x3*x4*x5
^rep("SHPR","CT")
1*2*2*2*0*0*0
^rep("SHPR","FLD")
SUGS*SHULH*DEP*SUGP*PAR*x1*x2*x3*x4*x5
^rep("SHPR","FLD0")
*-*-*******
^rep("SHPR","GLOB1")
^VRM(PRTN)
^rep("SHPR","GLOB2")
^VRM(PRTN,SUGS,SHULH,DEP,SUGP,PAR)
^rep("SHPR","LPT")
S
^rep("SHPR","MIUN")
1*2*2*2*3*0*0
^rep("SHPR","SHP","KOD")
P1DMZPR
^rep("SHPR","SHP","PROG")
S MAS(5)=MEDAT,MAS(10)=ADDAT
^rep("SHPR","SIK")
1*1*1*1*1*
^rep("SHPR","SIK0")
1*0*1*1*0*0*0
^rep("SHPR","US",6)
D PAR^P1DPSHL
^rep("SUGM")
zerahn ixry dixehqid
^rep("SUGM",0,"DAT1")
jix`z;8D
^rep("SUGM",0,"DAT1","SH")
1
^rep("SUGM",0,"SUGM")
rahn beq;8
^rep("SUGM",0,"SUGM","FILE")
^P1SUGM
^rep("SUGM",0,"SUGM","M2")
D SUGM^PLMATBS
^rep("SUGM",0,"SUGM","OUT")
SUGM1
^rep("SUGM",0,"SUGM1")
beq xe`z;8H
^rep("SUGM",0,"SUGM1","SH")
1
^rep("SUGM",0,"x1")
rahn xry;8,3
^rep("SUGM",0,"x2")
;,
^rep("SUGM","COD")
DAT1*SUGM*SUGM1*x1
^rep("SUGM","CT")
2*0
^rep("SUGM","FLD")
DAT1*SUGM*x1
^rep("SUGM","GLOB1")
^P1SUGM("H")
^rep("SUGM","GLOB2")
^P1SUGM("H",DT,SUGM)
^rep("SUGM","LPT")
B
^rep("SUGM","MIUN")
1*2
^rep("SUGM","SIK")
*
^rep("SUGM","SIK0")
0*0
^rep("SUGM","US",2)
S DAT1=$$^%L1DC(DT,1)
^rep("SUGM","US",3)
D SUGM^PLMATBS
^rep("SUGP")
zeveaw itl mihixt zniyx
^rep("SUGP",0,"PAR")
hixt 'qn;8
^rep("SUGP",0,"PAR","FILE")
^PAR
^rep("SUGP",0,"PAR","M2")
D PAR1^P1DSUGP
^rep("SUGP",0,"PAR","OUT")
PAR1
^rep("SUGP",0,"PAR1")
hixt xe`z;24H
^rep("SUGP",0,"PAR1","SH")
0
^rep("SUGP",0,"SUGP")
dveaw;5
^rep("SUGP",0,"SUGP","FILE")
^PARSUG
^rep("SUGP",0,"SUGP","OUT")
SUGP1
^rep("SUGP",0,"SUGP1")
dveaw xe`z;18H
^rep("SUGP",0,"SUGP1","SH")
0
^rep("SUGP",0,"x1")
dxikn xign;10,2
^rep("SUGP",0,"x2")
;,
^rep("SUGP","COD")
SUGP*SUGP1*PAR*PAR1*x1
^rep("SUGP","CT")
2*0*
^rep("SUGP","FLD")
SUGP*PAR*x1
^rep("SUGP","FLD0")
***
^rep("SUGP","GLOB1")
^PAR
^rep("SUGP","GLOB2")
^PAR(PAR)
^rep("SUGP","LPT")
B
^rep("SUGP","MIUN")
1*2*3
^rep("SUGP","SIK")
*
^rep("SUGP","SIK0")
0*0*
^rep("SUGP","US",-1)
S x1=$$MH^P1P(PAR)
^rep("SUGP","US",1)
D PAR^P1DSUGP
^rep("TIPM")
mixvlnl mitih g"ec
^rep("TIPM",0,"MLZ")
xvln;5.
^rep("TIPM",0,"MLZ","FILE")
^NAME
^rep("TIPM",0,"MLZ","M2")
S MLZ1=$$^P1NAME(MLZ)
^rep("TIPM",0,"MLZ","OUT")
MLZ1
^rep("TIPM",0,"MLZ1")
xvln my;20H
^rep("TIPM",0,"MLZ1","SH")
1
^rep("TIPM",0,"TRH")
jix`z;8D
^rep("TIPM",0,"TRH","SH")
1
^rep("TIPM",0,"x1")
xky;8,2
^rep("TIPM",0,"x2")
i`xy`a tih;9,2
^rep("TIPM",0,"x3")
k"dq;8,2
^rep("TIPM",0,"x4")
;,
^rep("TIPM","COD")
MLZ*MLZ1*TRH*x1*x2*x3
^rep("TIPM","CT")
0*0
^rep("TIPM","FLD")
MLZ*TRH*x1*x2*x3
^rep("TIPM","GLOB1")
^P1TIPM
^rep("TIPM","GLOB2")
^P1TIPM(DT,MLZ)
^rep("TIPM","LPT")
B
^rep("TIPM","MIUN")
1*2
^rep("TIPM","SIK")
1*1*1*
^rep("TIPM","SIK0")
1*0
^rep("TIPM","US",-1)
S TRH=$$^%L1DC(TIP,1)
^rep("TIPM","US",1)
D REPTRH^P1TIPM
^rep("TIPM","US",2)
D REPMLZ^P1TIPM
^rep("TMSH")
zery itl migelyn gec
^rep("TMSH",0,"SHAA")
dry;8
^rep("TMSH",0,"SHAA","SET")
0
^rep("TMSH",0,"SHAA","SH")
1
^rep("TMSH",0,"TRH")
jix`z;8D
^rep("TMSH",0,"TRH","SET")
0
^rep("TMSH",0,"TRH","SH")
1
^rep("TMSH",0,"x1")
zepnfd zenk;12,0
^rep("TMSH",0,"x2")
melyzl k"dq;12,2
^rep("TMSH",0,"x3")
;,
^rep("TMSH",0,"x4")
;,
^rep("TMSH","COD")
TRH*SHAA*x1*x2
^rep("TMSH","CT")
0*0
^rep("TMSH","FLD")
TRH*SHAA*x1*x2
^rep("TMSH","FLD0")

^rep("TMSH","GLOB1")
^P1TMI
^rep("TMSH","GLOB2")
^P1TMI(DT,TM)
^rep("TMSH","LPT")
B
^rep("TMSH","MIUN")
1*2
^rep("TMSH","QUERY","zery itl fkexn migelyn g""ec","CT")
0*0
^rep("TMSH","QUERY","zery itl fkexn migelyn g""ec","FLD0")
-***
^rep("TMSH","QUERY","zery itl fkexn migelyn g""ec","MIUN")
1*1
^rep("TMSH","QUERY","zery itl fkexn migelyn g""ec","SIK0")
1*0
^rep("TMSH","QUERY","zerye migix`z itl fkexn migelyn g""ec","CT")
0*0
^rep("TMSH","QUERY","zerye migix`z itl fkexn migelyn g""ec","FLD0")

^rep("TMSH","QUERY","zerye migix`z itl fkexn migelyn g""ec","MIUN")
1*2
^rep("TMSH","QUERY","zerye migix`z itl fkexn migelyn g""ec","SIK0")
1*0
^rep("TMSH","SIK")
1*1**
^rep("TMSH","SIK0")
1*0
^rep("TMSH","US",-1)
D DT^P1DTMSH
^rep("TMSH","US",1)
D DT^P1DTMSH
^rep("TMSH","US",2)
D SHAA^P1DTMSH
^rep("TPDH")
mitih aeyig g"ec
^rep("TPDH",0,"MISHM")
zxnyn;5
^rep("TPDH",0,"MISHM","SH")
1
^rep("TPDH",0,"OV")
xtqn;5.
^rep("TPDH",0,"OV","FILE")
^NAME
^rep("TPDH",0,"OV","M2")
S OV1=$$^P1NAME(OV)
^rep("TPDH",0,"OV","OUT")
OV1
^rep("TPDH",0,"OV1")
caer my;12H
^rep("TPDH",0,"OV1","SH")
1
^rep("TPDH",0,"TRH")
jix`z;8D
^rep("TPDH",0,"TRH","SH")
1
^rep("TPDH",0,"x1")
tih;8,2
^rep("TPDH",0,"x2")
zexy inc;8,2
^rep("TPDH",0,"x3")
zery;8,2
^rep("TPDH",0,"x4")
ehp;8,2
^rep("TPDH",0,"x5")
zxekyn;8,2
^rep("TPDH",0,"x6")
dnlyd;8,2
^rep("TPDH",0,"x7")
dtewa cwted;8,2
^rep("TPDH",0,"x8")
;,
^rep("TPDH","COD")
OV*OV1*TRH*MISHM*x1*x2*x3*x4*x5*x6*x7
^rep("TPDH","CT")
1*2*0
^rep("TPDH","FLD")
OV*TRH*MISHM*x1*x2*x3*x4*x5*x6*x7
^rep("TPDH","FLD0")

^rep("TPDH","GLOB1")
^TEMP($P)
^rep("TPDH","GLOB2")
^TEMP($P,I)
^rep("TPDH","LPT")
B
^rep("TPDH","MIUN")
1*2*3
^rep("TPDH","MIUN","PROG")
PREP^P1TIPDOH
^rep("TPDH","QUERY","fkexn g""ec","CT")
2*2*0
^rep("TPDH","QUERY","fkexn g""ec","FLD0")
*-*-*******
^rep("TPDH","QUERY","fkexn g""ec","MIUN")
1*2*3
^rep("TPDH","QUERY","fkexn g""ec","SIK0")
1*0*0
^rep("TPDH","QUERY","micaer itl mikix`z g""ec","CT")
2*1*0
^rep("TPDH","QUERY","micaer itl mikix`z g""ec","FLD0")

^rep("TPDH","QUERY","micaer itl mikix`z g""ec","MIUN")
2*1*3
^rep("TPDH","QUERY","micaer itl mikix`z g""ec","SIK0")
0*0*0
^rep("TPDH","QUERY","mikix`z itl micaer g""ec","CT")
1*2*0
^rep("TPDH","QUERY","mikix`z itl micaer g""ec","FLD0")

^rep("TPDH","QUERY","mikix`z itl micaer g""ec","MIUN")
1*2*3
^rep("TPDH","QUERY","mikix`z itl micaer g""ec","SIK0")
1*0*0
^rep("TPDH","SIK")
1*1*1*1*1*1*1*
^rep("TPDH","SIK0")
1*0*0
^rep("TPDH","US",2)
D FRM^P1TIPDOH
^rep("TRRD")
excey `l oiicry  mihixt zniyx
^rep("TRRD",0,"MRK")
fkxn 'qn;4
^rep("TRRD",0,"MRK","FILE")
^PARSEND
^rep("TRRD",0,"MRK","M2")
D MRK^P1TR
^rep("TRRD",0,"MRK","OUT")
MRK1
^rep("TRRD",0,"MRK1")
fkxn my;16H
^rep("TRRD",0,"MRK1","SH")
1
^rep("TRRD",0,"PAR")
hixt 'qn;8
^rep("TRRD",0,"PAR","FILE")
^PAR
^rep("TRRD",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^rep("TRRD",0,"PAR","OUT")
PAR1
^rep("TRRD",0,"PAR1")
hixt xe`z;20H
^rep("TRRD",0,"PAR1","SH")
1
^rep("TRRD",0,"ZMAN")
dpkd onf;14
^rep("TRRD",0,"ZMAN","SH")
1
^rep("TRRD",0,"x1")
xign;8,2
^rep("TRRD",0,"x2")
;,
^rep("TRRD","COD")
MRK*MRK1*PAR*PAR1*x1
^rep("TRRD","CT")
2*0*0
^rep("TRRD","FLD")
MRK*PAR*x1
^rep("TRRD","GLOB1")
^PARSEND
^rep("TRRD","GLOB2")
^PARSEND(MRK,PAR)
^rep("TRRD","LPT")
B
^rep("TRRD","MIUN")
1*2*3
^rep("TRRD","SHP","KOD")
TRRD
^rep("TRRD","SHP","PROG")
N A S A=$G(^PARSEND) I A S MAS(5)=$$^%L1DC(A,1)_" "_$$T^%L1TIME($P(A,",",2))
^rep("TRRD","SIK")
*
^rep("TRRD","SIK0")
0*0*0
^rep("TRRD","US",1)
D ZMAN^P1TR
^rep("TRRD","US",2)
D PAR^P1TR
^rep("TRRL")
excey `l oiicry  zegewl zniyx
^rep("TRRL",0,"LKH")
gewl 'qn;10
^rep("TRRL",0,"LKH","FILE")
^LKH
^rep("TRRL",0,"LKH","OUT")
LKH1
^rep("TRRL",0,"LKH1")
gewl my;30H
^rep("TRRL",0,"LKH1","SH")
1
^rep("TRRL",0,"MRK")
fkxn 'qn;4
^rep("TRRL",0,"MRK","FILE")
^LKHSEND
^rep("TRRL",0,"MRK","M2")
D MRK^P1TR
^rep("TRRL",0,"MRK","OUT")
MRK1
^rep("TRRL",0,"MRK1")
fkxn my;16H
^rep("TRRL",0,"MRK1","SH")
1
^rep("TRRL",0,"PAR")
hixt 'qn;8
^rep("TRRL",0,"PAR","FILE")
^PAR
^rep("TRRL",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^rep("TRRL",0,"PAR","OUT")
PAR1
^rep("TRRL",0,"PAR1")
hixt xe`z;20H
^rep("TRRL",0,"PAR1","SH")
1
^rep("TRRL",0,"ZMAN")
dpkd onf;14
^rep("TRRL",0,"ZMAN","SH")
1
^rep("TRRL",0,"x1")
xign;8,2
^rep("TRRL",0,"x2")
;,
^rep("TRRL","COD")
MRK*MRK1*LKH*LKH1
^rep("TRRL","CT")
2*0*0
^rep("TRRL","FLD")
MRK*LKH
^rep("TRRL","GLOB1")
^LKHSEND
^rep("TRRL","GLOB2")
^LKHSEND(MRK,LKH)
^rep("TRRL","LPT")
B
^rep("TRRL","MIUN")
1*2*3
^rep("TRRL","SHP","KOD")
TRRL
^rep("TRRL","SHP","PROG")
N A S A=$G(^LKHSEND) I A S MAS(5)=$$^%L1DC(A,1)_" "_$$T^%L1TIME($P(A,",",2))
^rep("TRRL","SIK")
*
^rep("TRRL","SIK0")
0*0*0
^rep("TRRL","US",-1)
D ZMAN^P1TR
^rep("TRRL","US",1)
D ZMAN^P1TR
^rep("TRRM")
excey `l oiicry zerced zniyx
^rep("TRRM",0,"DAT")
oekcr jix`z;11D
^rep("TRRM",0,"DAT","SH")
0
^rep("TRRM",0,"MRK")
fkxn 'qn;4
^rep("TRRM",0,"MRK","FILE")
^PARSEND
^rep("TRRM",0,"MRK","M2")
D MRK^P1TR
^rep("TRRM",0,"MRK","OUT")
MRK1
^rep("TRRM",0,"MRK1")
fkxn my;16H
^rep("TRRM",0,"MRK1","SH")
1
^rep("TRRM",0,"MSG")
drced cew;9
^rep("TRRM",0,"MSG","FILE")
^SC
^rep("TRRM",0,"MSG","M2")
D MSG^P1TR
^rep("TRRM",0,"MSG","OUT")
MSG1
^rep("TRRM",0,"MSG1")
drced xe`z;22H
^rep("TRRM",0,"MSG1","SH")
1
^rep("TRRM",0,"PAR")
hixt 'qn;8
^rep("TRRM",0,"PAR","FILE")
^PAR
^rep("TRRM",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^rep("TRRM",0,"PAR","OUT")
PAR1
^rep("TRRM",0,"PAR1")
hixt xe`z;20H
^rep("TRRM",0,"PAR1","SH")
1
^rep("TRRM",0,"ZMAN")
dpkd onf;14
^rep("TRRM",0,"ZMAN","SH")
1
^rep("TRRM",0,"x1")
xign;8,2
^rep("TRRM",0,"x2")
;,
^rep("TRRM","COD")
MRK*MRK1*MSG*MSG1*DAT
^rep("TRRM","CT")
2*0*0
^rep("TRRM","FLD")
MRK*MSG*DAT
^rep("TRRM","GLOB1")
^MSGSEND
^rep("TRRM","GLOB2")
^MSGSEND(MRK,MSG)
^rep("TRRM","LPT")
B
^rep("TRRM","MIUN")
1*2*3
^rep("TRRM","SHP","KOD")
TRRD
^rep("TRRM","SHP","PROG")
N A S A=$G(^PARSEND) I A S MAS(5)=$$^%L1DC(A,1)_" "_$$T^%L1TIME($P(A,",",2))
^rep("TRRM","SIK")
*
^rep("TRRM","SIK0")
0*0*0
^rep("TRRM","US",1)
S MRK1=$G(^MRKZ(MRK))
^rep("TRRM","US",2)
D MSG^P1TR
^rep("W4DHNH")
zegpd g"ec
^rep("W4DHNH",0,"HZM")
dpnfd;7
^rep("W4DHNH",0,"HZM","SET")
1
^rep("W4DHNH",0,"HZM","SH")
1
^rep("W4DHNH",0,"NST")
dxey;4
^rep("W4DHNH",0,"NST","SET")
1
^rep("W4DHNH",0,"NST","SH")
1
^rep("W4DHNH",0,"SIBA")
daiq;3
^rep("W4DHNH",0,"SIBA","SET")
1
^rep("W4DHNH",0,"SIBA","SH")
1
^rep("W4DHNH",0,"SIBA1")
daiq xe`z;12H
^rep("W4DHNH",0,"SIBA1","SET")
1
^rep("W4DHNH",0,"SIBA1","SH")
1
^rep("W4DHNH",0,"SUGH")
dgpd beq;6
^rep("W4DHNH",0,"SUGH","SET")
1
^rep("W4DHNH",0,"SUGH","SH")
1
^rep("W4DHNH",0,"SUGH1")
beq xe`z;10H
^rep("W4DHNH",0,"SUGH1","SET")
0
^rep("W4DHNH",0,"SUGH1","SH")
1
^rep("W4DHNH",0,"TRH")
jix`z;8D
^rep("W4DHNH",0,"TRH","SET")
0
^rep("W4DHNH",0,"TRH","SH")
1
^rep("W4DHNH",0,"WHO")
lhan;5
^rep("W4DHNH",0,"WHO","FILE")
^NAME
^rep("W4DHNH",0,"WHO","M2")
S WHO1=$$^W4NAME(WHO)
^rep("W4DHNH",0,"WHO","OUT")
WHO1
^rep("W4DHNH",0,"WHO","SET")
1
^rep("W4DHNH",0,"WHO1")
lhan my;12H
^rep("W4DHNH",0,"WHO1","SET")
0
^rep("W4DHNH",0,"WHO1","SH")
1
^rep("W4DHNH",0,"x1")
;,
^rep("W4DHNH","COD")
TRH*WHO*WHO1*SUGH*SUGH1*HZM*NST*SIBA*SIBA1*x1*x2*x3
^rep("W4DHNH","FLD")
TRH*WHO*SUGH*SUGH1*HZM*NST*SIBA*SIBA1*x1*x2*x3
^rep("W4DHNH","GLOB1")
^VRM(PRTN)
^rep("W4DHNH","GLOB2")
^VRM(PRTN,DT,WHO,SUGH,HZM,NST,SIBA,SIBA1)
^rep("W4DHNH","LPT")
B
^rep("W4DHNH","SIK")

^rep("W4LEVD")
xvewn micaer g"ec
^rep("W4LEVD",0,"NOM")
dxey;5
^rep("W4LEVD",0,"NOM","SET")
1
^rep("W4LEVD",0,"NOM","SH")
1
^rep("W4LEVD",0,"STRING")
caer 'qn;8
^rep("W4LEVD",0,"STRING","FILE")
^NAME
^rep("W4LEVD",0,"STRING","M2")
S STRING1=$$^W4NAME(STRING)
^rep("W4LEVD",0,"STRING","OUT")
STRING1
^rep("W4LEVD",0,"STRING","SET")
1
^rep("W4LEVD",0,"STRING1")
caer my;16H
^rep("W4LEVD",0,"STRING1","SET")
0
^rep("W4LEVD",0,"STRING1","SH")
1
^rep("W4LEVD",0,"x1")
dqipk jix`z;11,0
^rep("W4LEVD",0,"x2")
mei;3,0
^rep("W4LEVD",0,"x3")
dry;5,0
^rep("W4LEVD",0,"x4")
d`ivi jix`z;11,0
^rep("W4LEVD",0,"x5")
mei;3,0
^rep("W4LEVD",0,"x6")
dry;5,0
^rep("W4LEVD",0,"x7")
zery k"dq;9,2
^rep("W4LEVD",0,"x8")
;,
^rep("W4LEVD","COD")
STRING*STRING1*NOM*x1*x2*x3*x4*x5*x6*x7
^rep("W4LEVD","FLD")
STRING*NOM*x1*x2*x3*x4*x5*x6*x7
^rep("W4LEVD","GLOB1")
^TEMP(PRTN)
^rep("W4LEVD","GLOB2")
^TEMP(PRTN,STRING,NOM)
^rep("W4LEVD","LPT")
B
^rep("W4LEVD","SIK")
******1*
^rep("W4LEVD","US",3)
D TM^W4LEVD
^rep("W4LKDP")
hxetn zegewl g"ec
^rep("ZMRK")
mifkxn itl Z-im fekix
^rep("ZMRK",0,"DAT")
jix`z;8D
^rep("ZMRK",0,"DAT","SH")
1
^rep("ZMRK",0,"MRK")
fkxn;4
^rep("ZMRK",0,"MRK","FILE")
^MRKZ
^rep("ZMRK",0,"MRK","OUT")
MRKZ1
^rep("ZMRK",0,"MRK1")
fkxn my;12H
^rep("ZMRK",0,"MRKZ")
fkxn;6
^rep("ZMRK",0,"MRKZ","FILE")
^MRKZ
^rep("ZMRK",0,"MRKZ","OUT")
MRKZ1
^rep("ZMRK",0,"MRKZ1")
fkxn my;12H
^rep("ZMRK",0,"MRKZ1","SH")
1
^rep("ZMRK",0,"TRH")
jix`z;8D
^rep("ZMRK",0,"TRH","SH")
1
^rep("ZMRK",0,"x1")
onefn;9,1
^rep("ZMRK",0,"x2")
scer;9,1
^rep("ZMRK",0,"x3")
wiy;9,1
^rep("ZMRK",0,"x4")
`"k;9,1
^rep("ZMRK",0,"x5")
oeict k"dq;9,1
^rep("ZMRK",0,"x6")
dtwd;9,1
^rep("ZMRK",0,"x7")
zexiknd k"dq;9,1
^rep("ZMRK",0,"x8")
;,
^rep("ZMRK","COD")
TRH*MRKZ*MRKZ1*x1*x2*x3*x4*x5*x6*x7
^rep("ZMRK","CT")
2*2
^rep("ZMRK","FLD")
TRH*MRKZ*x1*x2*x3*x4*x5*x6*x7
^rep("ZMRK","FLD0")
********
^rep("ZMRK","GLOB1")
^Z1MRK
^rep("ZMRK","GLOB2")
^Z1MRK(DAT,MRKZ,NM,VT)
^rep("ZMRK","LPT")
B
^rep("ZMRK","MIUN")
2*1
^rep("ZMRK","MIUN","PROG")
CP^P1ZMRK
^rep("ZMRK","QUERY","iztewz mekiq mifkxn","CT")
2*2
^rep("ZMRK","QUERY","iztewz mekiq mifkxn","FLD0")
-********
^rep("ZMRK","QUERY","iztewz mekiq mifkxn","MIUN")
2*1
^rep("ZMRK","QUERY","iztewz mekiq mifkxn","SIK0")
1*1
^rep("ZMRK","QUERY","mifkxn itl mikix`z","CT")
2*2
^rep("ZMRK","QUERY","mifkxn itl mikix`z","FLD0")

^rep("ZMRK","QUERY","mifkxn itl mikix`z","MIUN")
1*2
^rep("ZMRK","QUERY","mifkxn itl mikix`z","SIK0")
1*0
^rep("ZMRK","QUERY","mikix`z itl mifkxn","CT")
2*2
^rep("ZMRK","QUERY","mikix`z itl mifkxn","FLD0")
********
^rep("ZMRK","QUERY","mikix`z itl mifkxn","MIUN")
2*1
^rep("ZMRK","QUERY","mikix`z itl mifkxn","SIK0")
1*1
^rep("ZMRK","SIK")
1*1*1*1*1*1*1*
^rep("ZMRK","SIK0")
1*1
^rep("ZMRK","US",1)
D DAT^P1ZMRK
^rep("ZMRK","US",4)
D VT^P1ZMRK


