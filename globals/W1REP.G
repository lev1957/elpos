%GO Global Output Utility
GT.M 24-DEC-2026 12:22:40
^W1REP("E")
mixvln itl mihixt g"ec
^W1REP("E","AH")
zegex` g"ec
^W1REP("E","AH",0,"OVED")
caer;5.
^W1REP("E","AH",0,"OVED","FILE")
^NAME
^W1REP("E","AH",0,"OVED","M2")
S OVED1=$G(^NAME(OVED,1))
^W1REP("E","AH",0,"OVED","OUT")
OVED1
^W1REP("E","AH",0,"OVED","SET")
1
^W1REP("E","AH",0,"OVED1")
caer my;12H
^W1REP("E","AH",0,"OVED1","SET")
0
^W1REP("E","AH",0,"OVED1","SH")
1
^W1REP("E","AH",0,"SUG")
dgex` beq;10H
^W1REP("E","AH",0,"SUG","SET")
0
^W1REP("E","AH",0,"SUG","SH")
1
^W1REP("E","AH",0,"TRH")
jix`z;8D
^W1REP("E","AH",0,"TRH","SET")
0
^W1REP("E","AH",0,"TRH","SH")
1
^W1REP("E","AH",0,"x1")
zenk;5,0
^W1REP("E","AH",0,"x2")
;,
^W1REP("E","AH","COD")
TRH*OVED*OVED1*SUG*x1
^W1REP("E","AH","CT")
0*0*0
^W1REP("E","AH","FLD")
TRH*OVED*SUG*x1
^W1REP("E","AH","FLD0")

^W1REP("E","AH","GLOB1")
^AH
^W1REP("E","AH","GLOB2")
^AH(OVED,DT,IND)
^W1REP("E","AH","LPT")
B
^W1REP("E","AH","MIUN")
2*1*3
^W1REP("E","AH","QUERY","micaer itl g""ec","CT")
0*0*0
^W1REP("E","AH","QUERY","micaer itl g""ec","FLD0")

^W1REP("E","AH","QUERY","micaer itl g""ec","MIUN")
2*1*3
^W1REP("E","AH","QUERY","micaer itl g""ec","SIK0")
0*1*0
^W1REP("E","AH","QUERY","mikix`z itl g""ec","CT")
0*0*0
^W1REP("E","AH","QUERY","mikix`z itl g""ec","FLD0")

^W1REP("E","AH","QUERY","mikix`z itl g""ec","MIUN")
1*2*3
^W1REP("E","AH","QUERY","mikix`z itl g""ec","SIK0")
1*0*0
^W1REP("E","AH","SIK")
1*
^W1REP("E","AH","SIK0")
0*1*0
^W1REP("E","AH","US",2)
S TRH=$$^%L1DC(DT,1)
^W1REP("E","AH","US",3)
S SUG=$G(^AHSUG(IND)),x1=1
^W1REP("E","BIT")
mihixt milehia g"ec
^W1REP("E","BIT",0,"HB")
zipeayg;8
^W1REP("E","BIT",0,"HZM")
dpnfd;7
^W1REP("E","BIT",0,"HZM","SH")
1
^W1REP("E","BIT",0,"LKH")
gewl 'qn;10
^W1REP("E","BIT",0,"LKH","FILE")
^LKH
^W1REP("E","BIT",0,"LKH","OUT")
LKH1
^W1REP("E","BIT",0,"LKH1")
gewl my;20H
^W1REP("E","BIT",0,"NAME")
gewl my;12H
^W1REP("E","BIT",0,"NAME","SH")
1
^W1REP("E","BIT",0,"NCAB")
zipeayg;6
^W1REP("E","BIT",0,"NCAB","SH")
0
^W1REP("E","BIT",0,"NMB")
gewl xtqn;10
^W1REP("E","BIT",0,"NMB","FILE")
^LKH
^W1REP("E","BIT",0,"NMB","OUT")
NAME
^W1REP("E","BIT",0,"PAR")
hixt 'qn;8
^W1REP("E","BIT",0,"PAR","FILE")
^PAR
^W1REP("E","BIT",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("E","BIT",0,"PAR","OUT")
PAR1
^W1REP("E","BIT",0,"PAR1")
hixt xe`z;16H
^W1REP("E","BIT",0,"PAR1","SH")
1
^W1REP("E","BIT",0,"PSL")
gily cew;3
^W1REP("E","BIT",0,"PSL","FILE")
^P1SL
^W1REP("E","BIT",0,"PSL","OUT")
PSL1
^W1REP("E","BIT",0,"PSL1")
gily my;10H
^W1REP("E","BIT",0,"PSL1","SH")
1
^W1REP("E","BIT",0,"SHAA")
dryl;5
^W1REP("E","BIT",0,"SHAA","SH")
1
^W1REP("E","BIT",0,"SL")
gily cew;5
^W1REP("E","BIT",0,"SL","FILE")
^P1SL
^W1REP("E","BIT",0,"SL","OUT")
SL1
^W1REP("E","BIT",0,"SL1")
gily my;12H
^W1REP("E","BIT",0,"SUGT")
melyz beq;5
^W1REP("E","BIT",0,"SUGT","SH")
1
^W1REP("E","BIT",0,"TRH")
jix`z;8D
^W1REP("E","BIT",0,"TRH","M2")
S TRH=$$^%L1DC(DT,1)
^W1REP("E","BIT",0,"TRH","SH")
1
^W1REP("E","BIT",0,"TS")
melyzl;8
^W1REP("E","BIT",0,"TSHL")
melyzl;8
^W1REP("E","BIT",0,"TSHL","OUT")
TSHL
^W1REP("E","BIT",0,"x1")
lhea;4,0
^W1REP("E","BIT",0,"x2")
mekqa;8,2
^W1REP("E","BIT",0,"x3")
;,
^W1REP("E","BIT","COD")
TRH*SHAA*HZM*PAR*PAR1*x1*x2
^W1REP("E","BIT","CT")
0*0*0*0*0*0
^W1REP("E","BIT","FLD")
TRH*SHAA*HZM*PAR*x1*x2
^W1REP("E","BIT","FLD0")
*-*-***
^W1REP("E","BIT","GLOB1")
^VRM($J)
^W1REP("E","BIT","GLOB2")
^VRM($J,DT,SHAA,HZM,PAR)
^W1REP("E","BIT","LPT")
B
^W1REP("E","BIT","MIUN")
1*3*1*2*0*0
^W1REP("E","BIT","MIUN","PROG")
TRH^P1DPBIT
^W1REP("E","BIT","QUERY","(gahndn e`vi `ly mihixt itl) fkexn","CT")
0*0*0*0*0*0
^W1REP("E","BIT","QUERY","(gahndn e`vi `ly mihixt itl) fkexn","FLD0")
*-*-***
^W1REP("E","BIT","QUERY","(gahndn e`vi `ly mihixt itl) fkexn","MIUN")
1*3*1*2*0*0
^W1REP("E","BIT","QUERY","(gahndn e`vi `ly mihixt itl) fkexn","SIK0")
1*0*0*0*0*0
^W1REP("E","BIT","QUERY","(gahndn e`vi `ly mihixt itl) hxetn","CT")
0*0*0*0*0*0
^W1REP("E","BIT","QUERY","(gahndn e`vi `ly mihixt itl) hxetn","FLD0")
*****
^W1REP("E","BIT","QUERY","(gahndn e`vi `ly mihixt itl) hxetn","MIUN")
2*4*3*1*0*0
^W1REP("E","BIT","QUERY","(gahndn e`vi `ly mihixt itl) hxetn","SIK0")
0*0*0*1*0*0
^W1REP("E","BIT","QUERY","(gahndn e`viy mihixt itl) fkexn","CT")
0*0*0*0*0*0
^W1REP("E","BIT","QUERY","(gahndn e`viy mihixt itl) fkexn","FLD0")
*-*-***
^W1REP("E","BIT","QUERY","(gahndn e`viy mihixt itl) fkexn","MIUN")
1*3*1*2*0*0
^W1REP("E","BIT","QUERY","(gahndn e`viy mihixt itl) fkexn","SIK0")
1*0*0*0*0*0
^W1REP("E","BIT","QUERY","(gahndn e`viy mihixt itl) hxetn","CT")
0*0*0*0*0*0
^W1REP("E","BIT","QUERY","(gahndn e`viy mihixt itl) hxetn","FLD0")
*****
^W1REP("E","BIT","QUERY","(gahndn e`viy mihixt itl) hxetn","MIUN")
2*4*3*1*0*0
^W1REP("E","BIT","QUERY","(gahndn e`viy mihixt itl) hxetn","SIK0")
0*0*0*1*0*0
^W1REP("E","BIT","QUERY","gahndn e`vi `ly mihixt itl fkexn","CT")
0*0*0*0*0*0
^W1REP("E","BIT","QUERY","gahndn e`vi `ly mihixt itl fkexn","FLD0")
*-*-***
^W1REP("E","BIT","QUERY","gahndn e`vi `ly mihixt itl fkexn","MIUN")
1*3*1*2*0*0
^W1REP("E","BIT","QUERY","gahndn e`vi `ly mihixt itl fkexn","SIK0")
1*0*0*0*0*0
^W1REP("E","BIT","QUERY","gahndn e`vi `ly mihixt itl hxetn","CT")
0*0*0*0*0*0
^W1REP("E","BIT","QUERY","gahndn e`vi `ly mihixt itl hxetn","FLD0")
*****
^W1REP("E","BIT","QUERY","gahndn e`vi `ly mihixt itl hxetn","MIUN")
2*4*3*1*0*0
^W1REP("E","BIT","QUERY","gahndn e`vi `ly mihixt itl hxetn","SIK0")
0*0*0*1*0*0
^W1REP("E","BIT","QUERY","gahndn e`viy mihixt itl fkexn","CT")
0*0*0*0*0*0
^W1REP("E","BIT","QUERY","gahndn e`viy mihixt itl fkexn","FLD0")
*-*-***
^W1REP("E","BIT","QUERY","gahndn e`viy mihixt itl fkexn","MIUN")
1*3*1*2*0*0
^W1REP("E","BIT","QUERY","gahndn e`viy mihixt itl fkexn","SIK0")
1*0*0*0*0*0
^W1REP("E","BIT","QUERY","gahndn e`viy mihixt itl hxetn","CT")
0*0*0*0*0*0
^W1REP("E","BIT","QUERY","gahndn e`viy mihixt itl hxetn","FLD0")
*****
^W1REP("E","BIT","QUERY","gahndn e`viy mihixt itl hxetn","MIUN")
2*4*3*1*0*0
^W1REP("E","BIT","QUERY","gahndn e`viy mihixt itl hxetn","SIK0")
0*0*0*1*0*0
^W1REP("E","BIT","SHP","KOD")
P1HZH
^W1REP("E","BIT","SIK")
1*1*
^W1REP("E","BIT","SIK0")
1*0*0*0*0*0
^W1REP("E","BIT","US",2)
S TRH=$$^%L1DC(DT,1)
^W1REP("E","BIT","US",5)
D PAR^P1DPBIT
^W1REP("E","BITS")
zeaiq itl mihixt milehia g"ec
^W1REP("E","BITS",0,"HZM")
dpnfd;7
^W1REP("E","BITS",0,"HZM","SH")
1
^W1REP("E","BITS",0,"MLZR")
xvln;5
^W1REP("E","BITS",0,"MLZR","FILE")
^NAME
^W1REP("E","BITS",0,"MLZR","M2")
S MLZR1=$$^P1NAME(MLZR)
^W1REP("E","BITS",0,"MLZR","OUT")
MLZR1
^W1REP("E","BITS",0,"MLZR1")
xvln my;10H
^W1REP("E","BITS",0,"MLZR1","SH")
1
^W1REP("E","BITS",0,"PAR")
hixt 'qn;8
^W1REP("E","BITS",0,"PAR","FILE")
^PAR
^W1REP("E","BITS",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("E","BITS",0,"PAR","OUT")
PAR1
^W1REP("E","BITS",0,"PAR1")
hixt xe`z;16H
^W1REP("E","BITS",0,"PAR1","SH")
1
^W1REP("E","BITS",0,"SHAA")
dryl;5
^W1REP("E","BITS",0,"SHAA","SH")
1
^W1REP("E","BITS",0,"SIBA")
daiq;4
^W1REP("E","BITS",0,"SIBA","FILE")
^P1SBIT
^W1REP("E","BITS",0,"SIBA","OUT")
SIBA1
^W1REP("E","BITS",0,"SIBA1")
daiq xe`z;10H
^W1REP("E","BITS",0,"SIBA1","SH")
1
^W1REP("E","BITS",0,"TRH")
jix`z;8D
^W1REP("E","BITS",0,"TRH","SH")
1
^W1REP("E","BITS",0,"x1")
lhea;4,0
^W1REP("E","BITS",0,"x2")
mekqa;8,2
^W1REP("E","BITS",0,"x3")
;,
^W1REP("E","BITS","COD")
SIBA1*MLZR*MLZR1*TRH*SHAA*HZM*PAR*PAR1*x1*x2
^W1REP("E","BITS","CT")
2*0*0*0*0*0
^W1REP("E","BITS","FLD")
SIBA1*MLZR*TRH*SHAA*HZM*PAR*x1*x2
^W1REP("E","BITS","FLD0")
*-**-****
^W1REP("E","BITS","GLOB1")
^VRM($J)
^W1REP("E","BITS","GLOB2")
^VRM($J,SIBA1,MLZR,DT,SHAA,HZM,PAR)
^W1REP("E","BITS","LPT")
B
^W1REP("E","BITS","MIUN")
1*2*3*2*4*2
^W1REP("E","BITS","MIUN","PROG")
TRH^P1DPBITS
^W1REP("E","BITS","QUERY","1.  hxetn mihixt itl zeaiq","CT")
2*0*0*0*0*0
^W1REP("E","BITS","QUERY","1.  hxetn mihixt itl zeaiq","FLD0")
*-**-****
^W1REP("E","BITS","QUERY","1.  hxetn mihixt itl zeaiq","MIUN")
1*2*3*2*4*2
^W1REP("E","BITS","QUERY","1.  hxetn mihixt itl zeaiq","SIK0")
1*0*0*0*0*1
^W1REP("E","BITS","QUERY","2.  fkexn mihixt itl zeaiq","CT")
0*0*0*0*0*0
^W1REP("E","BITS","QUERY","2.  fkexn mihixt itl zeaiq","FLD0")
*-*-*-*-***
^W1REP("E","BITS","QUERY","2.  fkexn mihixt itl zeaiq","MIUN")
1*2*3*2*4*2
^W1REP("E","BITS","QUERY","2.  fkexn mihixt itl zeaiq","SIK0")
1*0*0*0*0*1
^W1REP("E","BITS","QUERY","3.       mikix`z itl zeaiq","CT")
2*0*0*0*0*0
^W1REP("E","BITS","QUERY","3.       mikix`z itl zeaiq","FLD0")
*-**-****
^W1REP("E","BITS","QUERY","3.       mikix`z itl zeaiq","MIUN")
1*2*2*2*3*4
^W1REP("E","BITS","QUERY","3.       mikix`z itl zeaiq","SIK0")
1*0*0*0*0*1
^W1REP("E","BITS","QUERY","4.       zeaiq itl mikix`z","CT")
0*0*2*0*0*0
^W1REP("E","BITS","QUERY","4.       zeaiq itl mikix`z","FLD0")
*-**-****
^W1REP("E","BITS","QUERY","4.       zeaiq itl mikix`z","MIUN")
2*2*1*2*3*4
^W1REP("E","BITS","QUERY","4.       zeaiq itl mikix`z","SIK0")
1*0*1*0*0*1
^W1REP("E","BITS","QUERY","5.        mixvln itl zeaiq","CT")
2*0*0*0*0*0
^W1REP("E","BITS","QUERY","5.        mixvln itl zeaiq","FLD0")
***-****
^W1REP("E","BITS","QUERY","5.        mixvln itl zeaiq","MIUN")
1*2*3*2*4*5
^W1REP("E","BITS","QUERY","5.        mixvln itl zeaiq","SIK0")
1*1*0*0*0*0
^W1REP("E","BITS","QUERY","6.        zeaiq itl mixvln","CT")
2*1*0*0*0*0
^W1REP("E","BITS","QUERY","6.        zeaiq itl mixvln","FLD0")
***-****
^W1REP("E","BITS","QUERY","6.        zeaiq itl mixvln","MIUN")
2*1*3*2*4*5
^W1REP("E","BITS","QUERY","6.        zeaiq itl mixvln","SIK0")
1*1*1*0*0*0
^W1REP("E","BITS","SHP","KOD")
P1HZH
^W1REP("E","BITS","SHP","PROG")
S MAS(5)=$S($G(EXIT)=1:"gahndn e`viy mihixt",$G(EXIT)=2:"gahndn e`vi `ly mihixt",1:" mihixtd lk")_" itl g""ec"
^W1REP("E","BITS","SIK")
1*1*
^W1REP("E","BITS","SIK0")
1*0*0*0*0*1
^W1REP("E","BITS","US",4)
S TRH=$$^%L1DC(DT,1)
^W1REP("E","BITS","US",7)
D PAR^P1DPBITS
^W1REP("E","CHMA")
miwiy ihxt 
^W1REP("E","CHMA",0,"ASMA")
`zknq`;6
^W1REP("E","CHMA",0,"ASMA","SH")
1
^W1REP("E","CHMA",0,"BANK")
wpa;3
^W1REP("E","CHMA",0,"BANK","SH")
1
^W1REP("E","CHMA",0,"CHEK")
wiy 'qn;9
^W1REP("E","CHMA",0,"CHEK","SH")
1
^W1REP("E","CHMA",0,"DAT")
dlaw jix`z;8D
^W1REP("E","CHMA",0,"DAT","SH")
1
^W1REP("E","CHMA",0,"DATE")
dlaw jix`z;8D
^W1REP("E","CHMA",0,"HESH")
oeayg 'qn;10
^W1REP("E","CHMA",0,"HESH","SH")
1
^W1REP("E","CHMA",0,"LPR")
oerxtl;8D
^W1REP("E","CHMA",0,"LPR","SH")
1
^W1REP("E","CHMA",0,"SNIF")
sipq;4
^W1REP("E","CHMA",0,"SNIF","SH")
1
^W1REP("E","CHMA",0,"SUM")
mekq;7
^W1REP("E","CHMA",0,"TZ")
zedf 'qn;9
^W1REP("E","CHMA",0,"TZ","SH")
1
^W1REP("E","CHMA",0,"x1")
mekq;7,2
^W1REP("E","CHMA",0,"x2")
;,
^W1REP("E","CHMA","COD")
DAT*LPR*HESH*SNIF*BANK*CHEK*TZ*ASMA*x1
^W1REP("E","CHMA","CT")
0*0*0*0*0*0*0*0
^W1REP("E","CHMA","FLD")
DAT*LPR*HESH*SNIF*BANK*CHEK*TZ*ASMA*x1
^W1REP("E","CHMA","FLD0")
********
^W1REP("E","CHMA","GLOB1")
^CHECK
^W1REP("E","CHMA","GLOB2")
^CHECK(DAT,KUP,MSHM,NSID)
^W1REP("E","CHMA","LPT")
B
^W1REP("E","CHMA","MIUN")
1*2*3*4*5*6*7*8
^W1REP("E","CHMA","QUERY","dlaw jix`z itl","CT")
0*0*0*0*0*0*0*0
^W1REP("E","CHMA","QUERY","dlaw jix`z itl","FLD0")
********
^W1REP("E","CHMA","QUERY","dlaw jix`z itl","MIUN")
1*2*3*4*5*6*7*8
^W1REP("E","CHMA","QUERY","dlaw jix`z itl","SIK0")
1*0*0*0*0*0*0*0
^W1REP("E","CHMA","QUERY","oerxtl jix`z itl","CT")
0*0*0*0*0*0*0*0
^W1REP("E","CHMA","QUERY","oerxtl jix`z itl","FLD0")

^W1REP("E","CHMA","QUERY","oerxtl jix`z itl","MIUN")
2*1*3*4*5*6*7*8
^W1REP("E","CHMA","QUERY","oerxtl jix`z itl","SIK0")
0*1*0*0*0*0*0*0
^W1REP("E","CHMA","SIK")
1*
^W1REP("E","CHMA","SIK0")
1*0*0*0*0*0*0*0
^W1REP("E","CHMA","US",1)
D DAT^PLCHMA ; S OK=1 I DAT<MEDAT!(DAT>ADDAT) S OK=0
^W1REP("E","CHMA","US",2)
S OK=1
^W1REP("E","CHMA","US",3)
S OK=1
^W1REP("E","CHMA","US",4)
D SET^PLCHMA
^W1REP("E","DCIB")
qeaiq zegewl ly ninelyz g"ec
^W1REP("E","DCIB",0,"CARD")
'qn;0
^W1REP("E","DCIB",0,"CARD","SET")
1
^W1REP("E","DCIB",0,"CARD","SH")
1
^W1REP("E","DCIB",0,"CMP")
dxag 'qn;8
^W1REP("E","DCIB",0,"CMP","SET")
1
^W1REP("E","DCIB",0,"CMP","SH")
1
^W1REP("E","DCIB",0,"HZ")
dpnfd 'qn;9
^W1REP("E","DCIB",0,"HZ","SET")
1
^W1REP("E","DCIB",0,"HZ","SH")
1
^W1REP("E","DCIB",0,"HZLK")
gewl zpnfd;10
^W1REP("E","DCIB",0,"HZLK","SET")
1
^W1REP("E","DCIB",0,"HZLK","SH")
1
^W1REP("E","DCIB",0,"TRH")
melyz jix`z;8D
^W1REP("E","DCIB",0,"TRH","SET")
0
^W1REP("E","DCIB",0,"TRH","SH")
1
^W1REP("E","DCIB",0,"x1")
qihxk 'qn;22,0
^W1REP("E","DCIB",0,"x2")
melyz mekq;10,2
^W1REP("E","DCIB",0,"x3")
;,
^W1REP("E","DCIB","COD")
TRH*HZ*CMP*HZLK*x1*x2
^W1REP("E","DCIB","CT")
0*0*0*0
^W1REP("E","DCIB","FLD")
TRH*HZ*CMP*HZLK*x1*x2
^W1REP("E","DCIB","FLD0")

^W1REP("E","DCIB","GLOB1")
^VRM($J)
^W1REP("E","DCIB","GLOB2")
^VRM($J,DT,HZ,CMP,HZLK)
^W1REP("E","DCIB","LPT")
B
^W1REP("E","DCIB","MIUN")
2*3*1*4
^W1REP("E","DCIB","QUERY","fkexn mikix`z itl","CT")
0*0*0*0
^W1REP("E","DCIB","QUERY","fkexn mikix`z itl","FLD0")
*-*-*-*-*
^W1REP("E","DCIB","QUERY","fkexn mikix`z itl","MIUN")
1*2*3*4
^W1REP("E","DCIB","QUERY","fkexn mikix`z itl","SIK0")
0*0*0*0
^W1REP("E","DCIB","QUERY","fkexn zexag itl","CT")
0*0*0*0
^W1REP("E","DCIB","QUERY","fkexn zexag itl","FLD0")
*-**-*-*
^W1REP("E","DCIB","QUERY","fkexn zexag itl","MIUN")
2*3*1*4
^W1REP("E","DCIB","QUERY","fkexn zexag itl","SIK0")
0*0*1*0
^W1REP("E","DCIB","QUERY","hxetn mikix`z itl","CT")
0*0*0*0
^W1REP("E","DCIB","QUERY","hxetn mikix`z itl","FLD0")

^W1REP("E","DCIB","QUERY","hxetn mikix`z itl","MIUN")
1*2*3*4
^W1REP("E","DCIB","QUERY","hxetn mikix`z itl","SIK0")
1*0*0*0
^W1REP("E","DCIB","QUERY","hxetn zexag itl","CT")
0*0*0*0
^W1REP("E","DCIB","QUERY","hxetn zexag itl","FLD0")

^W1REP("E","DCIB","QUERY","hxetn zexag itl","MIUN")
2*3*1*4
^W1REP("E","DCIB","QUERY","hxetn zexag itl","SIK0")
1*0*1*0
^W1REP("E","DCIB","SIK")
0*1*
^W1REP("E","DCIB","SIK0")
1*0*1*0
^W1REP("E","DCIB","US",2)
S TRH=$$^%L1DC(DT,1)
^W1REP("E","DCIB","US",5)
D HZLK^P1DCIB
^W1REP("E","DCIB","US",6)
D HZLK^P1DCIB
^W1REP("E","DMVC")
rvana zeipw zxiav g"ec
^W1REP("E","DMVC",0,"JOMH")
dcil 'z;8
^W1REP("E","DMVC",0,"JOMH","SH")
1
^W1REP("E","DMVC",0,"KTV")
zaezk;20H
^W1REP("E","DMVC",0,"KTV","SH")
0
^W1REP("E","DMVC",0,"LKH")
gewl;10
^W1REP("E","DMVC",0,"LKH","FILE")
^LKH
^W1REP("E","DMVC",0,"LKH","OUT")
LKH1
^W1REP("E","DMVC",0,"LKH1")
gewl my;16H
^W1REP("E","DMVC",0,"LKH1","SH")
0
^W1REP("E","DMVC",0,"MVC")
rvan;4
^W1REP("E","DMVC",0,"MVC","SH")
1
^W1REP("E","DMVC",0,"PRT")
hixt;8
^W1REP("E","DMVC",0,"PRT","FILE")
^PAR
^W1REP("E","DMVC",0,"PRT","M2")
S PRT1=$$SHEM^P1P(PRT)
^W1REP("E","DMVC",0,"PRT","OUT")
PRT1
^W1REP("E","DMVC",0,"PRT1")
hixt my;16
^W1REP("E","DMVC",0,"PRT1","SH")
0
^W1REP("E","DMVC",0,"SHR")
dxey;4
^W1REP("E","DMVC",0,"SHR","SH")
1
^W1REP("E","DMVC",0,"SHURA")
dxey;3
^W1REP("E","DMVC",0,"SHURA","SH")
1
^W1REP("E","DMVC",0,"TRH")
jix`z;8D
^W1REP("E","DMVC",0,"TRH","SH")
1
^W1REP("E","DMVC",0,"x1")
zenk;4,0
^W1REP("E","DMVC",0,"x2")
mekq;8,2
^W1REP("E","DMVC",0,"x3")
;,
^W1REP("E","DMVC","COD")
MVC*LKH*LKH1*TRH*PRT*PRT1*SHR*x1*x2
^W1REP("E","DMVC","CT")
0*0*0*0*0
^W1REP("E","DMVC","FLD")
MVC*LKH*TRH*PRT*SHR*x1*x2
^W1REP("E","DMVC","FLD0")
*-*-****
^W1REP("E","DMVC","GLOB1")
^P1MVCL1
^W1REP("E","DMVC","GLOB2")
^P1MVCL1(MVC,LKH,SHR,DT,PRT)
^W1REP("E","DMVC","LPT")
B
^W1REP("E","DMVC","MIUN")
1*4*5*2*3
^W1REP("E","DMVC","QUERY","gewl itl oein","CT")
0*0*0*0*0
^W1REP("E","DMVC","QUERY","gewl itl oein","FLD0")
**-***
^W1REP("E","DMVC","QUERY","gewl itl oein","MIUN")
1*2*5*3*4
^W1REP("E","DMVC","QUERY","gewl itl oein","SIK0")
1*1*0*0*0
^W1REP("E","DMVC","QUERY","hixt itl oein","CT")
0*0*0*0*0
^W1REP("E","DMVC","QUERY","hixt itl oein","FLD0")
*-*-****
^W1REP("E","DMVC","QUERY","hixt itl oein","MIUN")
1*4*5*2*3
^W1REP("E","DMVC","QUERY","hixt itl oein","SIK0")
1*0*0*1*0
^W1REP("E","DMVC","SIK")
1*1*
^W1REP("E","DMVC","SIK0")
1*0*0*1*0
^W1REP("E","DMVC","US",-1)
I MVC'=1,MVC'=3 S OK=0
^W1REP("E","DMVC","US",1)
I MVC'=1,MVC'=3 S OK=0
^W1REP("E","DMVC","US",4)
S TRH=$$^%L1DC(DT,1)
^W1REP("E","DMVC","US",5)
D PRT^P1DMVC1
^W1REP("E","DOHT")
mitih g"ec
^W1REP("E","DOHT",0,"HZ")
dpnfd;7
^W1REP("E","DOHT",0,"HZ","SET")
1
^W1REP("E","DOHT",0,"HZ","SH")
1
^W1REP("E","DOHT",0,"HZM")
dpnfd;7
^W1REP("E","DOHT",0,"HZM","SET")
1
^W1REP("E","DOHT",0,"HZM","SH")
1
^W1REP("E","DOHT",0,"MLZ")
xvln;5
^W1REP("E","DOHT",0,"MLZ","SET")
1
^W1REP("E","DOHT",0,"MLZ","SH")
1
^W1REP("E","DOHT",0,"MLZ1")
xvln my;12H
^W1REP("E","DOHT",0,"MLZ1","SET")
0
^W1REP("E","DOHT",0,"MLZ1","SH")
1
^W1REP("E","DOHT",0,"TRH")
jix`z;8D
^W1REP("E","DOHT",0,"TRH","SET")
0
^W1REP("E","DOHT",0,"TRH","SH")
1
^W1REP("E","DOHT",0,"x1")
`"ka mitih;10,2
^W1REP("E","DOHT",0,"x2")
dtwda mitih;10,2
^W1REP("E","DOHT",0,"x3")
w'v mitih;10,2
^W1REP("E","DOHT",0,"x4")
onefna mitih;10,2
^W1REP("E","DOHT",0,"x5")
mitih k"dq;10,2
^W1REP("E","DOHT",0,"x6")
;,
^W1REP("E","DOHT","COD")
MLZ*MLZ1*TRH*HZ*x1*x2*x3*x4*x5
^W1REP("E","DOHT","CT")
2*2*0*0
^W1REP("E","DOHT","FLD")
MLZ*MLZ1*TRH*HZ*x1*x2*x3*x4*x5
^W1REP("E","DOHT","GLOB1")
^VRM($J)
^W1REP("E","DOHT","GLOB2")
^VRM($J,DT,MLZ,HZ)
^W1REP("E","DOHT","LPT")
B
^W1REP("E","DOHT","MIUN")
1*2*3*4
^W1REP("E","DOHT","SIK")
1*1*1*1*1*
^W1REP("E","DOHT","SIK0")
1*0*0*0
^W1REP("E","DOHT","US",0)
D HZM^P1DOHTIP
^W1REP("E","DOHT","US",2)
D DT^P1DOHTIP
^W1REP("E","DOHT","US",3)
D MLZ1^P1DOHTIP
^W1REP("E","DOHT","US",4)
D HZ^P1DOHTIP
^W1REP("E","DPAR")
mihixt zexikn g"ec
^W1REP("E","DPAR",0,"IR")
xir;12H
^W1REP("E","DPAR",0,"IR","SET")
1
^W1REP("E","DPAR",0,"IR","SH")
1
^W1REP("E","DPAR",0,"LKH")
gewl cew;11
^W1REP("E","DPAR",0,"LKH","FILE")
^[$$^W3MAIN]LKH
^W1REP("E","DPAR",0,"LKH","OUT")
LKH1
^W1REP("E","DPAR",0,"LKH","SET")
1
^W1REP("E","DPAR",0,"LKH1")
gewl my;20
^W1REP("E","DPAR",0,"LKH1","SET")
0
^W1REP("E","DPAR",0,"LKH1","SH")
1
^W1REP("E","DPAR",0,"PAR")
hixt cew;8
^W1REP("E","DPAR",0,"PAR","FILE")
^PAR
^W1REP("E","DPAR",0,"PAR","M2")
S PAR1=$$SHEM^W3P(PAR)
^W1REP("E","DPAR",0,"PAR","OUT")
PAR1
^W1REP("E","DPAR",0,"PAR","SET")
1
^W1REP("E","DPAR",0,"PAR1")
hixt my;20H
^W1REP("E","DPAR",0,"PAR1","SET")
0
^W1REP("E","DPAR",0,"PAR1","SH")
1
^W1REP("E","DPAR",0,"REST")
dcrqn cew;5
^W1REP("E","DPAR",0,"REST","FILE")
^[$$^W3MAIN]W3MSD
^W1REP("E","DPAR",0,"REST","OUT")
REST1
^W1REP("E","DPAR",0,"REST","SET")
1
^W1REP("E","DPAR",0,"REST1")
dcrqn my;12
^W1REP("E","DPAR",0,"REST1","SET")
0
^W1REP("E","DPAR",0,"REST1","SH")
1
^W1REP("E","DPAR",0,"SNIF")
sipq cew;3
^W1REP("E","DPAR",0,"SNIF","FILE")
^W3SNIF
^W1REP("E","DPAR",0,"SNIF","OUT")
SNIF1
^W1REP("E","DPAR",0,"SNIF","SET")
1
^W1REP("E","DPAR",0,"SNIF1")
sipq my;12
^W1REP("E","DPAR",0,"SNIF1","SET")
0
^W1REP("E","DPAR",0,"SNIF1","SH")
1
^W1REP("E","DPAR",0,"x1")
zenk;5,0
^W1REP("E","DPAR",0,"x2")
mekq;8,2
^W1REP("E","DPAR",0,"x3")
oexg` xign;7,2
^W1REP("E","DPAR",0,"x4")
;,
^W1REP("E","DPAR","COD")
REST*REST1*SNIF*SNIF1*IR*LKH*LKH1*PAR*PAR1*x1*x2*x3
^W1REP("E","DPAR","CT")
1*1*2*2*0*0
^W1REP("E","DPAR","FLD")
REST*SNIF*IR*LKH*PAR*x1*x2*x3
^W1REP("E","DPAR","FLD0")
*-*-*-****
^W1REP("E","DPAR","GLOB1")
^VRM(PRTN)
^W1REP("E","DPAR","GLOB2")
^VRM(PRTN,REST,SNIF,IR,LKH,PAR)
^W1REP("E","DPAR","LPT")
B
^W1REP("E","DPAR","MIUN")
1*2*3*4*5*6
^W1REP("E","DPAR","QUERY","cala mihixt itl","CT")
1*1*2*2*0*0
^W1REP("E","DPAR","QUERY","cala mihixt itl","FLD0")
-*-*-*-****
^W1REP("E","DPAR","QUERY","cala mihixt itl","MIUN")
1*2*3*4*5*6
^W1REP("E","DPAR","QUERY","cala mihixt itl","SIK0")
1*1*1*1*0*0
^W1REP("E","DPAR","QUERY","mitipqe zecrqn itl","CT")
1*1*2*2*0*0
^W1REP("E","DPAR","QUERY","mitipqe zecrqn itl","FLD0")
**-*-****
^W1REP("E","DPAR","QUERY","mitipqe zecrqn itl","MIUN")
1*2*3*4*3*6
^W1REP("E","DPAR","QUERY","mitipqe zecrqn itl","SIK0")
1*1*1*1*0*0
^W1REP("E","DPAR","QUERY","mixr itl","CT")
1*1*2*2*0*0
^W1REP("E","DPAR","QUERY","mixr itl","FLD0")
*-**-****
^W1REP("E","DPAR","QUERY","mixr itl","MIUN")
1*2*2*4*3*6
^W1REP("E","DPAR","QUERY","mixr itl","SIK0")
1*1*1*1*0*0
^W1REP("E","DPAR","QUERY","zecrqn itl","CT")
1*1*2*2*0*0
^W1REP("E","DPAR","QUERY","zecrqn itl","FLD0")
*-*-*-****
^W1REP("E","DPAR","QUERY","zecrqn itl","MIUN")
1*2*3*4*5*6
^W1REP("E","DPAR","QUERY","zecrqn itl","SIK0")
1*1*1*1*0*0
^W1REP("E","DPAR","QUERY","zegewl itl","CT")
1*1*2*2*0*0
^W1REP("E","DPAR","QUERY","zegewl itl","FLD0")
-*-*-*****
^W1REP("E","DPAR","QUERY","zegewl itl","MIUN")
1*2*3*1*2*6
^W1REP("E","DPAR","QUERY","zegewl itl","SIK0")
1*1*1*1*0*0
^W1REP("E","DPAR","QUERY","zegewle mixr ,mitipq,zecrqn itl","CT")
1*1*2*2*0*0
^W1REP("E","DPAR","QUERY","zegewle mixr ,mitipq,zecrqn itl","FLD0")

^W1REP("E","DPAR","QUERY","zegewle mixr ,mitipq,zecrqn itl","MIUN")
1*2*3*4*5*6
^W1REP("E","DPAR","QUERY","zegewle mixr ,mitipq,zecrqn itl","SIK0")
1*1*1*1*0*0
^W1REP("E","DPAR","SIK")
1*1**
^W1REP("E","DPAR","SIK0")
1*1*1*1*0*0
^W1REP("E","DPAR","US",6)
D PAR^P1DPAR
^W1REP("E","DPARC")
mihixt zxikn g"ec
^W1REP("E","DPARC",0,"LKH")
gewl 'qn;11
^W1REP("E","DPARC",0,"LKH","FILE")
^|$$^%W1UCI(JB)|LKH
^W1REP("E","DPARC",0,"LKH","OUT")
LKH1
^W1REP("E","DPARC",0,"LKH","SET")
1
^W1REP("E","DPARC",0,"LKH1")
gewl my;20
^W1REP("E","DPARC",0,"LKH1","SET")
0
^W1REP("E","DPARC",0,"LKH1","SH")
1
^W1REP("E","DPARC",0,"PRT")
hixt 'qn;8
^W1REP("E","DPARC",0,"PRT","FILE")
^|$$^%W1UCI(JB)|PAR
^W1REP("E","DPARC",0,"PRT","M2")
S PRT1=$$SHEM^W4P(PRT)
^W1REP("E","DPARC",0,"PRT","OUT")
PRT1
^W1REP("E","DPARC",0,"PRT","SET")
1
^W1REP("E","DPARC",0,"PRT1")
hixt my;20H
^W1REP("E","DPARC",0,"PRT1","SET")
0
^W1REP("E","DPARC",0,"PRT1","SH")
1
^W1REP("E","DPARC",0,"TRH")
jix`z;8D
^W1REP("E","DPARC",0,"TRH","SET")
0
^W1REP("E","DPARC",0,"TRH","SH")
1
^W1REP("E","DPARC",0,"x1")
zenk;5,0
^W1REP("E","DPARC",0,"x2")
n"rn iptl mekq;9,2
^W1REP("E","DPARC",0,"x3")
n"rn llek mekq;9,2
^W1REP("E","DPARC",0,"x4")
igkep xign;7,2
^W1REP("E","DPARC",0,"x5")
;,
^W1REP("E","DPARC","COD")
LKH*LKH1*PRT*PRT1*x1*x2*x3*x4
^W1REP("E","DPARC","CT")
0
^W1REP("E","DPARC","DPARC","LPT")
B
^W1REP("E","DPARC","FLD")
LKH*PRT*x1*x2*x3*x4
^W1REP("E","DPARC","FLD0")
-*****
^W1REP("E","DPARC","GLOB1")
^|$$^W3MAIN|VRM($$^%W1JB)
^W1REP("E","DPARC","GLOB2")
^|$$^W3MAIN|VRM($$^%W1JB,LKH,PRT)
^W1REP("E","DPARC","LPT")
B
^W1REP("E","DPARC","MIUN")

^W1REP("E","DPARC","QUERY","cala mihixt itl g""ec","CT")
0
^W1REP("E","DPARC","QUERY","cala mihixt itl g""ec","FLD0")
-*****
^W1REP("E","DPARC","QUERY","cala mihixt itl g""ec","MIUN")

^W1REP("E","DPARC","QUERY","cala mihixt itl g""ec","SIK0")
0
^W1REP("E","DPARC","QUERY","mihixte zegewl itl g""ec","CT")
2*0
^W1REP("E","DPARC","QUERY","mihixte zegewl itl g""ec","FLD0")
*****
^W1REP("E","DPARC","QUERY","mihixte zegewl itl g""ec","MIUN")
1*2
^W1REP("E","DPARC","QUERY","mihixte zegewl itl g""ec","SIK0")
1*0
^W1REP("E","DPARC","SIK")
1*1*1**
^W1REP("E","DPARC","SIK0")
0
^W1REP("E","DPARC","US",3)
D PRT^W3DPARC
^W1REP("E","DPARC","US",4)
D PRT^W3DPARC
^W1REP("E","DPMH")
mixign itl zexikn
^W1REP("E","DPMH",0,"DAT")
jix`z;8D
^W1REP("E","DPMH",0,"DAT","SH")
1
^W1REP("E","DPMH",0,"DATT")
jix`z;8D
^W1REP("E","DPMH",0,"DATT","SET")
0
^W1REP("E","DPMH",0,"DATT","SH")
1
^W1REP("E","DPMH",0,"MH")
xign;7
^W1REP("E","DPMH",0,"MH","SH")
1
^W1REP("E","DPMH",0,"MH1")
xign;8
^W1REP("E","DPMH",0,"MH1","SET")
0
^W1REP("E","DPMH",0,"MH1","SH")
1
^W1REP("E","DPMH",0,"MHL")
dwlgn;5
^W1REP("E","DPMH",0,"MHL","FILE")
^DEP
^W1REP("E","DPMH",0,"MHL","OUT")
MHL1
^W1REP("E","DPMH",0,"MHL","SET")
0
^W1REP("E","DPMH",0,"MHL1")
xe`z;12H
^W1REP("E","DPMH",0,"MHL1","SET")
0
^W1REP("E","DPMH",0,"MHL1","SH")
0
^W1REP("E","DPMH",0,"PARIT")
hixt cew;8
^W1REP("E","DPMH",0,"PARIT","FILE")
^PAR
^W1REP("E","DPMH",0,"PARIT","M2")
D PAR1^P1DPMH
^W1REP("E","DPMH",0,"PARIT","OUT")
PARIT1
^W1REP("E","DPMH",0,"PARIT","SET")
1
^W1REP("E","DPMH",0,"PARIT1")
hixt xe`z;18H
^W1REP("E","DPMH",0,"PARIT1","SET")
0
^W1REP("E","DPMH",0,"PARIT1","SH")
0
^W1REP("E","DPMH",0,"SUGP")
dveaw;5
^W1REP("E","DPMH",0,"SUGP","FILE")
^PARSUG
^W1REP("E","DPMH",0,"SUGP","OUT")
SUGP1
^W1REP("E","DPMH",0,"SUGP","SET")
0
^W1REP("E","DPMH",0,"SUGP1")
dveaw xe`z;12H
^W1REP("E","DPMH",0,"SUGP1","SET")
0
^W1REP("E","DPMH",0,"SUGP1","SH")
0
^W1REP("E","DPMH",0,"x1")
zenk;7,0
^W1REP("E","DPMH",0,"x2")
dgpd;6,1
^W1REP("E","DPMH",0,"x3")
mekq;9,1
^W1REP("E","DPMH",0,"x4")
n"rn iptl;9,1
^W1REP("E","DPMH",0,"x5")
;,
^W1REP("E","DPMH","COD")
MHL*MHL1*SUGP*SUGP1*PARIT*PARIT1*MH1*DATT*x1*x2*x3*x4
^W1REP("E","DPMH","CT")
1*2*0*0*2*0*0
^W1REP("E","DPMH","FLD")
MHL*SUGP*PARIT*MH1*DATT*x1*x2*x3*x4
^W1REP("E","DPMH","FLD0")
****-***
^W1REP("E","DPMH","GLOB1")
^TEMPMH($P)
^W1REP("E","DPMH","GLOB2")
^TEMPMH($P,DAT,MRK,PARIT,MH)
^W1REP("E","DPMH","LPT")
B
^W1REP("E","DPMH","MIUN")
1*2*3*4*3*4**0
^W1REP("E","DPMH","QUERY","iztewz","CT")
1*2*0*0*2*0*0
^W1REP("E","DPMH","QUERY","iztewz","FLD0")
****-***
^W1REP("E","DPMH","QUERY","iztewz","MIUN")
1*2*3*4*3*4**0
^W1REP("E","DPMH","QUERY","iztewz","SIK0")
1*1*0*0*1*0*0
^W1REP("E","DPMH","QUERY","mini itl hxetn","CT")
1*1*0*0*2*0*0
^W1REP("E","DPMH","QUERY","mini itl hxetn","FLD0")
*******
^W1REP("E","DPMH","QUERY","mini itl hxetn","MIUN")
1*2*4*5*3*4**0
^W1REP("E","DPMH","QUERY","mini itl hxetn","SIK0")
1*1*0*0*1*0*0
^W1REP("E","DPMH","QUERY","zeveaw `ll iztewz","CT")
1*2*0*0*2*0*0
^W1REP("E","DPMH","QUERY","zeveaw `ll iztewz","FLD0")
*-***-***
^W1REP("E","DPMH","QUERY","zeveaw `ll iztewz","MIUN")
1*2*2*3*3*4**0
^W1REP("E","DPMH","QUERY","zeveaw `ll iztewz","SIK0")
1*1*0*0*1*0*0
^W1REP("E","DPMH","QUERY","zewlgne zeveaw `ll iztewz","CT")
1*2*0*0*2*0*0
^W1REP("E","DPMH","QUERY","zewlgne zeveaw `ll iztewz","FLD0")
-*-***-***
^W1REP("E","DPMH","QUERY","zewlgne zeveaw `ll iztewz","MIUN")
1*2*1*2*3*4**0
^W1REP("E","DPMH","QUERY","zewlgne zeveaw `ll iztewz","SIK0")
1*1*0*0*1*0*0
^W1REP("E","DPMH","SHP","KOD")
DPMH
^W1REP("E","DPMH","SHP","PROG")
S MAS(5)=SSOAD
^W1REP("E","DPMH","SIK")
1*1*1*1**1*0*
^W1REP("E","DPMH","SIK0")
1*1*0*0*1*0*0
^W1REP("E","DPMH","US",2)
D DAT^P1DPMH
^W1REP("E","DPMH","US",4)
D PAR^P1DPMH
^W1REP("E","DPMH","US",5)
D MH^P1DPMH
^W1REP("E","DPMN")
mihixt zeny itl zexikn
^W1REP("E","DPMN",0,"DAT")
jix`z;8D
^W1REP("E","DPMN",0,"DAT","SH")
1
^W1REP("E","DPMN",0,"DATT")
jix`z;8D
^W1REP("E","DPMN",0,"DATT","SET")
0
^W1REP("E","DPMN",0,"DATT","SH")
1
^W1REP("E","DPMN",0,"MH")
xign;7
^W1REP("E","DPMN",0,"MH","SH")
1
^W1REP("E","DPMN",0,"MH1")
xign;8
^W1REP("E","DPMN",0,"MH1","SET")
0
^W1REP("E","DPMN",0,"MH1","SH")
1
^W1REP("E","DPMN",0,"MHL")
dwlgn;5
^W1REP("E","DPMN",0,"MHL","FILE")
^DEP
^W1REP("E","DPMN",0,"MHL","OUT")
MHL1
^W1REP("E","DPMN",0,"MHL","SET")
0
^W1REP("E","DPMN",0,"MHL1")
xe`z;12H
^W1REP("E","DPMN",0,"MHL1","SET")
0
^W1REP("E","DPMN",0,"MHL1","SH")
0
^W1REP("E","DPMN",0,"PARIT")
hixt cew;8
^W1REP("E","DPMN",0,"PARIT","FILE")
^PAR
^W1REP("E","DPMN",0,"PARIT","SET")
1
^W1REP("E","DPMN",0,"PARIT","SH")
1
^W1REP("E","DPMN",0,"PARIT1")
hixt xe`z;18H
^W1REP("E","DPMN",0,"PARIT1","SET")
1
^W1REP("E","DPMN",0,"PARIT1","SH")
1
^W1REP("E","DPMN",0,"SUGP")
dveaw;5
^W1REP("E","DPMN",0,"SUGP","FILE")
^PARSUG
^W1REP("E","DPMN",0,"SUGP","OUT")
SUGP1
^W1REP("E","DPMN",0,"SUGP","SET")
0
^W1REP("E","DPMN",0,"SUGP1")
dveaw xe`z;12H
^W1REP("E","DPMN",0,"SUGP1","SET")
0
^W1REP("E","DPMN",0,"SUGP1","SH")
0
^W1REP("E","DPMN",0,"x1")
zenk;7,0
^W1REP("E","DPMN",0,"x2")
dgpd;6,1
^W1REP("E","DPMN",0,"x3")
mekq;9,1
^W1REP("E","DPMN",0,"x4")
n"rn iptl;9,1
^W1REP("E","DPMN",0,"x5")
;,
^W1REP("E","DPMN","COD")
MHL*MHL1*SUGP*SUGP1*PARIT1*PARIT*MH1*DATT*x1*x2*x3*x4
^W1REP("E","DPMN","CT")
1*2*0*0*0*0*0
^W1REP("E","DPMN","FLD")
MHL*SUGP*PARIT1*PARIT*MH1*DATT*x1*x2*x3*x4
^W1REP("E","DPMN","FLD0")
*****-****
^W1REP("E","DPMN","GLOB1")
^TEMPMH($P)
^W1REP("E","DPMN","GLOB2")
^TEMPMH($P,DAT,MRK,PARIT1,PARIT,MH)
^W1REP("E","DPMN","LPT")
B
^W1REP("E","DPMN","MIUN")
1*2*3*4*5*4**0
^W1REP("E","DPMN","QUERY","iztewz","CT")
1*2*0*0*0*0*0
^W1REP("E","DPMN","QUERY","iztewz","FLD0")
*****-****
^W1REP("E","DPMN","QUERY","iztewz","MIUN")
1*2*3*4*5*4**0
^W1REP("E","DPMN","QUERY","iztewz","SIK0")
1*1*1*0*0*0*0
^W1REP("E","DPMN","QUERY","mini itl hxetn","CT")
1*2*0*0*0*0*0
^W1REP("E","DPMN","QUERY","mini itl hxetn","FLD0")
*******
^W1REP("E","DPMN","QUERY","mini itl hxetn","MIUN")
1*3*4*5*6*2**0
^W1REP("E","DPMN","QUERY","mini itl hxetn","SIK0")
1*1*1*0*0*0*0
^W1REP("E","DPMN","QUERY","zeveaw `ll iztewz","CT")
1*2*2*0*0*0*0
^W1REP("E","DPMN","QUERY","zeveaw `ll iztewz","FLD0")
*-****-****
^W1REP("E","DPMN","QUERY","zeveaw `ll iztewz","MIUN")
1*2*2*3*4*4**0
^W1REP("E","DPMN","QUERY","zeveaw `ll iztewz","SIK0")
1*1*1*0*0*0*0
^W1REP("E","DPMN","QUERY","zewlgne zeveaw `ll iztewz","CT")
1*2*0*0*0*0*0
^W1REP("E","DPMN","QUERY","zewlgne zeveaw `ll iztewz","FLD0")
-*-****-****
^W1REP("E","DPMN","QUERY","zewlgne zeveaw `ll iztewz","MIUN")
1*2*1*2*3*4**0
^W1REP("E","DPMN","QUERY","zewlgne zeveaw `ll iztewz","SIK0")
1*1*1*0*0*0*0
^W1REP("E","DPMN","SHP","KOD")
DPMH
^W1REP("E","DPMN","SHP","PROG")
S MAS(5)=SSOAD
^W1REP("E","DPMN","SIK")
1*1*1*1**1*0*
^W1REP("E","DPMN","SIK0")
1*1*1*0*0*0*0
^W1REP("E","DPMN","US",2)
D DAT^P1DPMH
^W1REP("E","DPMN","US",6)
D MH^P1DPMN
^W1REP("E","DPNO")
exknp `ly mihixt g"ec
^W1REP("E","DPNO",0,"PAR")
hixt 'qn;8
^W1REP("E","DPNO",0,"PAR","FILE")
^PAR
^W1REP("E","DPNO",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("E","DPNO",0,"PAR","OUT")
PAR1
^W1REP("E","DPNO",0,"PAR1")
hixt my;24H
^W1REP("E","DPNO",0,"PAR1","SH")
1
^W1REP("E","DPNO",0,"TRH")
jix`z;8D
^W1REP("E","DPNO",0,"TRH","SH")
1
^W1REP("E","DPNO",0,"x1")
xign;8,2
^W1REP("E","DPNO",0,"x2")
;,
^W1REP("E","DPNO","COD")
TRH*PAR*PAR1*x1
^W1REP("E","DPNO","CT")
0*0
^W1REP("E","DPNO","FLD")
TRH*PAR*x1
^W1REP("E","DPNO","FLD0")
-**
^W1REP("E","DPNO","GLOB1")
^PAR
^W1REP("E","DPNO","GLOB2")
^PAR(PAR)
^W1REP("E","DPNO","LPT")
B
^W1REP("E","DPNO","MIUN")
1*1
^W1REP("E","DPNO","SIK")
*
^W1REP("E","DPNO","SIK0")
0*0
^W1REP("E","DPNO","US",-1)
D PAR^P1DPNO
^W1REP("E","DPNO","US",1)
D PAR^P1DPNO
^W1REP("E","DPSP")
zeveaw itl mihixt g"ec
^W1REP("E","DPSP",0,"PAR")
hixt cew;8
^W1REP("E","DPSP",0,"PAR","M2")
S PRT1=$$SHEM^P1P(PAR)
^W1REP("E","DPSP",0,"PAR","OUT")
PRT1
^W1REP("E","DPSP",0,"PRT")
hixt 'qn;8
^W1REP("E","DPSP",0,"PRT","FILE")
^PAR
^W1REP("E","DPSP",0,"PRT","M2")
D PRT1^P1DPSP
^W1REP("E","DPSP",0,"PRT","OUT")
PRT1
^W1REP("E","DPSP",0,"PRT1")
hixt xe`z;20H
^W1REP("E","DPSP",0,"PRT1","SH")
0
^W1REP("E","DPSP",0,"SUGP")
mihixt zveaw;5
^W1REP("E","DPSP",0,"SUGP","FILE")
^PARSUG
^W1REP("E","DPSP",0,"SUGP","OUT")
SUGP1
^W1REP("E","DPSP",0,"SUGP1")
dveaw xe`z;8
^W1REP("E","DPSP",0,"SUGP1","SH")
0
^W1REP("E","DPSP",0,"TRH")
jix`z;8D
^W1REP("E","DPSP",0,"TRH","SH")
1
^W1REP("E","DPSP",0,"x1")
zenk;5,0
^W1REP("E","DPSP",0,"x2")
mekq;8,2
^W1REP("E","DPSP",0,"x3")
dgpd;7,2
^W1REP("E","DPSP",0,"x4")
ehp k"dq;8,2
^W1REP("E","DPSP",0,"x5")
oexg` xign;7,2
^W1REP("E","DPSP",0,"x6")
dveawn %;5,2
^W1REP("E","DPSP",0,"x7")
ehp k"dqn%;8,2
^W1REP("E","DPSP",0,"x8")
;,
^W1REP("E","DPSP","COD")
SUGP*SUGP1*PRT*PRT1*x1*x2*x3*x4*x5*x6*x7
^W1REP("E","DPSP","CT")
2*0*0
^W1REP("E","DPSP","FLD")
SUGP*PRT*x1*x2*x3*x4*x5*x6*x7
^W1REP("E","DPSP","FLD0")
*******-*-
^W1REP("E","DPSP","GLOB1")
^VRM($J)
^W1REP("E","DPSP","GLOB2")
^VRM($J,SUGP,PRT)
^W1REP("E","DPSP","LPT")
B
^W1REP("E","DPSP","MIUN")
1*2*3
^W1REP("E","DPSP","SHP","KOD")
DPSP
^W1REP("E","DPSP","SIK")
1*1*1*1****
^W1REP("E","DPSP","SIK0")
1*0*0
^W1REP("E","DPSP","US",3)
D PRT^P1DPSP
^W1REP("E","HBMK")
dlaw 'qn zeipeayg g"ec
^W1REP("E","HBMK",0,"HB")
dlaw qn 'ayg;9
^W1REP("E","HBMK",0,"HB","SH")
1
^W1REP("E","HBMK",0,"HZM")
dpnfd;8
^W1REP("E","HBMK",0,"HZM","SH")
1
^W1REP("E","HBMK",0,"MLZ")
xvln 'qn;5
^W1REP("E","HBMK",0,"MLZ","FILE")
^NAME
^W1REP("E","HBMK",0,"MLZ","M2")
S MLZ1=$$^P1NAME(MLZ)
^W1REP("E","HBMK",0,"MLZ","OUT")
MLZ1
^W1REP("E","HBMK",0,"MLZ1")
xvln my;12H
^W1REP("E","HBMK",0,"MLZ1","SH")
1
^W1REP("E","HBMK",0,"NMB")
ogley;8
^W1REP("E","HBMK",0,"NMB","SH")
1
^W1REP("E","HBMK",0,"SHAA")
dry;5
^W1REP("E","HBMK",0,"SHAA","SH")
1
^W1REP("E","HBMK",0,"SHULH")
ogley;5
^W1REP("E","HBMK",0,"SHULH","SH")
1
^W1REP("E","HBMK",0,"SUGS")
ogley beq;5
^W1REP("E","HBMK",0,"SUGS","FILE")
^SUGS
^W1REP("E","HBMK",0,"SUGS","OUT")
SUGS1
^W1REP("E","HBMK",0,"SUGS1")
beq xe`z;6H
^W1REP("E","HBMK",0,"SUGS1","SH")
1
^W1REP("E","HBMK",0,"TRH")
jix`z;8D
^W1REP("E","HBMK",0,"TRH","SH")
1
^W1REP("E","HBMK",0,"TRHT")
jix`z;8D
^W1REP("E","HBMK",0,"TRHT","SH")
1
^W1REP("E","HBMK",0,"x1")
melyzl;8,2
^W1REP("E","HBMK",0,"x2")
onefn;8,2
^W1REP("E","HBMK",0,"x3")
wiy;8,2
^W1REP("E","HBMK",0,"x4")
`"k;8,2
^W1REP("E","HBMK",0,"x5")
dtwd;8,2
^W1REP("E","HBMK",0,"x6")
yelz;8,2
^W1REP("E","HBMK",0,"x7")
tih;7,2
^W1REP("E","HBMK",0,"x8")
;,
^W1REP("E","HBMK","COD")
TRHT*HB*HZM*x1*x2*x3*x4*x5*x6*x7
^W1REP("E","HBMK","CT")
2*0*0*0*0*0
^W1REP("E","HBMK","FLD")
TRHT*HB*HZM*x1*x2*x3*x4*x5*x6*x7
^W1REP("E","HBMK","FLD0")
********-*
^W1REP("E","HBMK","GLOB1")
^P1HBI
^W1REP("E","HBMK","GLOB2")
^P1HBI(DATH,HB)
^W1REP("E","HBMK","LPT")
B
^W1REP("E","HBMK","MIUN")
1*2*3*4*2*3
^W1REP("E","HBMK","QUERY","hxetn zepgleye zepgley ibeq itl","CT")
1*1*2*0*0*0
^W1REP("E","HBMK","QUERY","hxetn zepgleye zepgley ibeq itl","FLD0")
-***-********-*
^W1REP("E","HBMK","QUERY","hxetn zepgleye zepgley ibeq itl","MIUN")
1*1*2*4*3*4
^W1REP("E","HBMK","QUERY","hxetn zepgleye zepgley ibeq itl","SIK0")
1*1*1*0*0*0
^W1REP("E","HBMK","SIK")
1*1*1*1*1*1*1*
^W1REP("E","HBMK","SIK0")
1*0*0*0*0*0
^W1REP("E","HBMK","US",-1)
D DATH^P1HBMK
^W1REP("E","HBMK","US",1)
D DATH^P1HBMK
^W1REP("E","HBMK","US",2)
D HB^P1HBMK
^W1REP("E","HNHS")
zeaiq itl zegpd g"ec
^W1REP("E","HNHS",0,"HZM")
dpnfd;7
^W1REP("E","HNHS",0,"HZM","SET")
1
^W1REP("E","HNHS",0,"HZM","SH")
1
^W1REP("E","HNHS",0,"MLZR")
xvln;5
^W1REP("E","HNHS",0,"MLZR","FILE")
^NAME
^W1REP("E","HNHS",0,"MLZR","M2")
S MLZR1=$$^P1NAME(MLZR)
^W1REP("E","HNHS",0,"MLZR","OUT")
MLZR1
^W1REP("E","HNHS",0,"MLZR","SET")
1
^W1REP("E","HNHS",0,"MLZR1")
xvln my;10H
^W1REP("E","HNHS",0,"MLZR1","SET")
0
^W1REP("E","HNHS",0,"MLZR1","SH")
1
^W1REP("E","HNHS",0,"PAR")
hixt 'qn;8
^W1REP("E","HNHS",0,"PAR","FILE")
^PAR
^W1REP("E","HNHS",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("E","HNHS",0,"PAR","OUT")
PAR1
^W1REP("E","HNHS",0,"PAR","SET")
1
^W1REP("E","HNHS",0,"PAR1")
hixt xe`z;16H
^W1REP("E","HNHS",0,"PAR1","SET")
0
^W1REP("E","HNHS",0,"PAR1","SH")
1
^W1REP("E","HNHS",0,"SHAA")
dryl;5
^W1REP("E","HNHS",0,"SHAA","SET")
1
^W1REP("E","HNHS",0,"SHAA","SH")
1
^W1REP("E","HNHS",0,"SIBA")
daiq xe`z;12H
^W1REP("E","HNHS",0,"SIBA","SET")
1
^W1REP("E","HNHS",0,"SIBA","SH")
1
^W1REP("E","HNHS",0,"SIBA1")
daiq xe`z;10H
^W1REP("E","HNHS",0,"SIBA1","SET")
0
^W1REP("E","HNHS",0,"SIBA1","SH")
1
^W1REP("E","HNHS",0,"TRH")
jix`z;8D
^W1REP("E","HNHS",0,"TRH","SET")
0
^W1REP("E","HNHS",0,"TRH","SH")
1
^W1REP("E","HNHS",0,"x1")
dgpd iptl;9,2
^W1REP("E","HNHS",0,"x2")
dgpd;9,2
^W1REP("E","HNHS",0,"x3")
dgpd ixg`;9,2
^W1REP("E","HNHS",0,"x4")
%-a;6,2
^W1REP("E","HNHS",0,"x5")
;,
^W1REP("E","HNHS","COD")
SIBA*MLZR*MLZR1*TRH*SHAA*HZM*x1*x2*x3
^W1REP("E","HNHS","CT")
0*0*0*0*0*0
^W1REP("E","HNHS","FLD")
SIBA*MLZR*TRH*SHAA*HZM*x1*x2*x3
^W1REP("E","HNHS","FLD0")
*-**-****
^W1REP("E","HNHS","GLOB1")
^VRM($J)
^W1REP("E","HNHS","GLOB2")
^VRM($J,SIBA,MLZR,DT,SHAA,HZM)
^W1REP("E","HNHS","LPT")
B
^W1REP("E","HNHS","MIUN")
2*2*1*2*3*4
^W1REP("E","HNHS","MIUN","PROG")
TRH^P1DPHNHS
^W1REP("E","HNHS","QUERY","1.       mikix`z itl zeaiq","CT")
0*0*0*0*0*0
^W1REP("E","HNHS","QUERY","1.       mikix`z itl zeaiq","FLD0")
*-**-****
^W1REP("E","HNHS","QUERY","1.       mikix`z itl zeaiq","MIUN")
1*2*2*2*3*4
^W1REP("E","HNHS","QUERY","1.       mikix`z itl zeaiq","SIK0")
1*0*0*0*0*1
^W1REP("E","HNHS","QUERY","2.       zeaiq itl mikix`z","CT")
0*0*0*0*0*0
^W1REP("E","HNHS","QUERY","2.       zeaiq itl mikix`z","FLD0")
*-**-****
^W1REP("E","HNHS","QUERY","2.       zeaiq itl mikix`z","MIUN")
2*2*1*2*3*4
^W1REP("E","HNHS","QUERY","2.       zeaiq itl mikix`z","SIK0")
1*0*1*0*0*1
^W1REP("E","HNHS","QUERY","3.        mixvln itl zeaiq","CT")
2*0*0*0*0*0
^W1REP("E","HNHS","QUERY","3.        mixvln itl zeaiq","FLD0")
***-****
^W1REP("E","HNHS","QUERY","3.        mixvln itl zeaiq","MIUN")
1*2*3*2*4*5
^W1REP("E","HNHS","QUERY","3.        mixvln itl zeaiq","SIK0")
1*1*0*0*0*0
^W1REP("E","HNHS","QUERY","4.        zeaiq itl mixvln","CT")
0*2*0*0*0*0
^W1REP("E","HNHS","QUERY","4.        zeaiq itl mixvln","FLD0")
***-****
^W1REP("E","HNHS","QUERY","4.        zeaiq itl mixvln","MIUN")
2*1*3*2*4*5
^W1REP("E","HNHS","QUERY","4.        zeaiq itl mixvln","SIK0")
1*1*1*0*0*0
^W1REP("E","HNHS","SIK")
1*1*1**
^W1REP("E","HNHS","SIK0")
1*0*1*0*0*1
^W1REP("E","HNHS","US",4)
S TRH=$$^%L1DC(DT,1)
^W1REP("E","HNHS","US",6)
D HZM^P1DPHNHS
^W1REP("E","HZCA")
`"k itl zepnfd g"ec
^W1REP("E","HZCA",0,"HB")
zipeayg;8
^W1REP("E","HZCA",0,"HZM")
dpnfd;7
^W1REP("E","HZCA",0,"HZM","SH")
1
^W1REP("E","HZCA",0,"LKH")
gewl 'qn;10
^W1REP("E","HZCA",0,"LKH","FILE")
^LKH
^W1REP("E","HZCA",0,"LKH","OUT")
LKH1
^W1REP("E","HZCA",0,"LKH1")
gewl my;20H
^W1REP("E","HZCA",0,"MKBL")
xvln;5
^W1REP("E","HZCA",0,"MKBL","FILE")
^NAME
^W1REP("E","HZCA",0,"MKBL","M2")
S MKBL1=$$^P1NAME(MKBL)
^W1REP("E","HZCA",0,"MKBL","OUT")
MKBL1
^W1REP("E","HZCA",0,"MKBL1")
xvln my;12H
^W1REP("E","HZCA",0,"MKBL1","SH")
0
^W1REP("E","HZCA",0,"MLZR")
xvln 'qn;5
^W1REP("E","HZCA",0,"MLZR",2)
I MLZR S MLZR1=$G(^NAME(MLZR,1))
^W1REP("E","HZCA",0,"MLZR","OUT")
MLZR1
^W1REP("E","HZCA",0,"MLZR1")
xvln my;12H
^W1REP("E","HZCA",0,"MLZR1","SH")
1
^W1REP("E","HZCA",0,"NAME")
gewl my;12H
^W1REP("E","HZCA",0,"NAME","SH")
1
^W1REP("E","HZCA",0,"NCAB")
zipeayg;6
^W1REP("E","HZCA",0,"NCAB","SH")
0
^W1REP("E","HZCA",0,"NMB")
ogley;5
^W1REP("E","HZCA",0,"NMB","SH")
1
^W1REP("E","HZCA",0,"PSL")
gily cew;3
^W1REP("E","HZCA",0,"PSL","FILE")
^P1SL
^W1REP("E","HZCA",0,"PSL","OUT")
PSL1
^W1REP("E","HZCA",0,"PSL1")
gily my;10H
^W1REP("E","HZCA",0,"PSL1","SH")
1
^W1REP("E","HZCA",0,"SHAA")
dry;5
^W1REP("E","HZCA",0,"SHAA","SH")
1
^W1REP("E","HZCA",0,"SL")
gily cew;5
^W1REP("E","HZCA",0,"SL","FILE")
^P1SL
^W1REP("E","HZCA",0,"SL","OUT")
SL1
^W1REP("E","HZCA",0,"SL1")
gily my;12H
^W1REP("E","HZCA",0,"SOAD")
micreq;6
^W1REP("E","HZCA",0,"SOAD","SH")
1
^W1REP("E","HZCA",0,"SUGS")
ogley beq;8
^W1REP("E","HZCA",0,"SUGS","FILE")
^SUGS
^W1REP("E","HZCA",0,"SUGS","OUT")
SUGS1
^W1REP("E","HZCA",0,"SUGS1")
xe`z;12H
^W1REP("E","HZCA",0,"SUGS1","SH")
1
^W1REP("E","HZCA",0,"SUGT")
melyz beq;9
^W1REP("E","HZCA",0,"SUGT","SH")
1
^W1REP("E","HZCA",0,"TRH")
jix`z;8D
^W1REP("E","HZCA",0,"TRH","SH")
1
^W1REP("E","HZCA",0,"TS")
melyzl;8
^W1REP("E","HZCA",0,"TSHL")
melyzl;8
^W1REP("E","HZCA",0,"TSHL","OUT")
TSHL
^W1REP("E","HZCA",0,"x1")
milehia;9,2
^W1REP("E","HZCA",0,"x2")
zegpd;9,2
^W1REP("E","HZCA",0,"x3")
melyzl;9,2
^W1REP("E","HZCA",0,"x4")
micreq;6,0
^W1REP("E","HZCA",0,"x5")
;,
^W1REP("E","HZCA","COD")
TRH*HZM*SHAA*CA*x1
^W1REP("E","HZCA","CT")
0*0*0*0*0*0*0*0
^W1REP("E","HZCA","FLD")
MKBL*SUGS*NMB*TRH*SHAA*HZM*SUGT*x1*x2*x3*x4
^W1REP("E","HZCA","FLD0")
-*-*-*****-*-**-
^W1REP("E","HZCA","GLOB1")
^P1H
^W1REP("E","HZCA","GLOB2")
^P1H(DATH,HZM)
^W1REP("E","HZCA","LPT")
B
^W1REP("E","HZCA","MIUN")
2*3*4*2*4*3*1*7
^W1REP("E","HZCA","QUERY","dpnfd 'qn itl","CT")
0*0*0*0*0*0*0*0
^W1REP("E","HZCA","QUERY","dpnfd 'qn itl","FLD0")
*-*****-*-*-**
^W1REP("E","HZCA","QUERY","dpnfd 'qn itl","MIUN")
2*3*4*3*5*1*6*7
^W1REP("E","HZCA","QUERY","dpnfd 'qn itl","SIK0")
0*0*0*0*0*0*0*0
^W1REP("E","HZCA","QUERY","ogley beq itl","CT")
2*1*0*0*0*0*0
^W1REP("E","HZCA","QUERY","ogley beq itl","FLD0")
-******-****
^W1REP("E","HZCA","QUERY","ogley beq itl","MIUN")
3*1*2*3*4*5*6
^W1REP("E","HZCA","QUERY","ogley beq itl","SIK0")
0*1*1*0*0*0*0
^W1REP("E","HZCA","QUERY","xvln 'qn itl","CT")
1*0*0*0*0*0*0
^W1REP("E","HZCA","QUERY","xvln 'qn itl","FLD0")
*-*****-****
^W1REP("E","HZCA","QUERY","xvln 'qn itl","MIUN")
1*3*2*3*5*4*6
^W1REP("E","HZCA","QUERY","xvln 'qn itl","SIK0")
1*0*0*0*0*0*0
^W1REP("E","HZCA","SHP","KOD")
P1HZH
^W1REP("E","HZCA","SIK")
1*1*1*1*
^W1REP("E","HZCA","SIK0")
0*0*0*1*0*0*1*0
^W1REP("E","HZCA","US",-1)
D TRH^P1HZHC
^W1REP("E","HZCA","US",0)
D HZM^P1HZHC
^W1REP("E","HZCA","US",1)
D TRH^P1HZHC
^W1REP("E","HZCA","US",2)
D HZM^P1HZHC
^W1REP("E","HZH")
zepnfd g"ec
^W1REP("E","HZH",0,"HB")
zipeayg;8
^W1REP("E","HZH",0,"HZM")
dpnfd;7
^W1REP("E","HZH",0,"HZM","SH")
1
^W1REP("E","HZH",0,"LKH")
gewl 'qn;10
^W1REP("E","HZH",0,"LKH","FILE")
^LKH
^W1REP("E","HZH",0,"LKH","OUT")
LKH1
^W1REP("E","HZH",0,"LKH1")
gewl my;20H
^W1REP("E","HZH",0,"MKBL")
lawn 'qn;8
^W1REP("E","HZH",0,"MKBL","FILE")
^NAME
^W1REP("E","HZH",0,"MKBL","M2")
S MKBL1="" I $G(MKBL) S MKBL1=$G(^NAME(MKBL,1))
^W1REP("E","HZH",0,"MKBL","OUT")
MKBL1
^W1REP("E","HZH",0,"MKBL1")
lawnd my;12H
^W1REP("E","HZH",0,"MKBL1","SH")
1
^W1REP("E","HZH",0,"NAME")
gewl my;12H
^W1REP("E","HZH",0,"NAME","SH")
1
^W1REP("E","HZH",0,"NCAB")
zipeayg;6
^W1REP("E","HZH",0,"NCAB","SH")
0
^W1REP("E","HZH",0,"NMB")
gewl xtqn;10
^W1REP("E","HZH",0,"NMB","FILE")
^LKH
^W1REP("E","HZH",0,"NMB","OUT")
NAME
^W1REP("E","HZH",0,"PSL")
gily cew;3
^W1REP("E","HZH",0,"PSL","FILE")
^P1SL
^W1REP("E","HZH",0,"PSL","OUT")
PSL1
^W1REP("E","HZH",0,"PSL1")
gily my;10H
^W1REP("E","HZH",0,"PSL1","SH")
1
^W1REP("E","HZH",0,"SHAA")
dryl;5
^W1REP("E","HZH",0,"SHAA","SH")
1
^W1REP("E","HZH",0,"SL")
gily cew;5
^W1REP("E","HZH",0,"SL","FILE")
^P1SL
^W1REP("E","HZH",0,"SL","OUT")
SL1
^W1REP("E","HZH",0,"SL1")
gily my;12H
^W1REP("E","HZH",0,"SUGT")
melyz beq;8
^W1REP("E","HZH",0,"SUGT","SH")
1
^W1REP("E","HZH",0,"SUGT1")
xe`z;8H
^W1REP("E","HZH",0,"SUGT1","SH")
0
^W1REP("E","HZH",0,"TRH")
jix`z;8D
^W1REP("E","HZH",0,"TRH","SH")
1
^W1REP("E","HZH",0,"TS")
melyzl;8
^W1REP("E","HZH",0,"TSHL")
melyzl;8
^W1REP("E","HZH",0,"TSHL","OUT")
TSHL
^W1REP("E","HZH",0,"x1")
zexy inc;7,2
^W1REP("E","HZH",0,"x2")
melyzl;8,2
^W1REP("E","HZH",0,"x3")
;,
^W1REP("E","HZH","COD")
PSL*PSL1*MKBL*MKBL1*NMB*NAME*TRH*SHAA*HZM*SUGT*x1*x2
^W1REP("E","HZH","CT")
2*0*0*0*0*0*0
^W1REP("E","HZH","FLD")
PSL*MKBL*NMB*TRH*SHAA*HZM*SUGT*x1*x2
^W1REP("E","HZH","FLD0")
*-*******
^W1REP("E","HZH","GLOB1")
^P1H
^W1REP("E","HZH","GLOB2")
^P1H(DATH,HZM)
^W1REP("E","HZH","LPT")
B
^W1REP("E","HZH","MIUN")
1*5*4*2*3*5*6
^W1REP("E","HZH","QUERY","dpnfd ilawn itl oein","CT")
2*2*0*0*0*0*0
^W1REP("E","HZH","QUERY","dpnfd ilawn itl oein","FLD0")
-********
^W1REP("E","HZH","QUERY","dpnfd ilawn itl oein","MIUN")
1*1*2*3*4*5*6
^W1REP("E","HZH","QUERY","dpnfd ilawn itl oein","SIK0")
1*1*0*0*0*0*0
^W1REP("E","HZH","QUERY","migily itl oein","CT")
2*0*0*0*0*0*0
^W1REP("E","HZH","QUERY","migily itl oein","FLD0")
*-*******
^W1REP("E","HZH","QUERY","migily itl oein","MIUN")
1*5*4*2*3*5*6
^W1REP("E","HZH","QUERY","migily itl oein","SIK0")
1*0*0*1*0*0*0
^W1REP("E","HZH","QUERY","mikix`z itl oein","CT")
2*0*0*2*0*0*0
^W1REP("E","HZH","QUERY","mikix`z itl oein","FLD0")
-*-*******
^W1REP("E","HZH","QUERY","mikix`z itl oein","MIUN")
2*4*2*1*3*4*5
^W1REP("E","HZH","QUERY","mikix`z itl oein","SIK0")
0*0*0*1*0*0*0
^W1REP("E","HZH","QUERY","zegewl itl oein","CT")
2*0*2*0*0*0*0
^W1REP("E","HZH","QUERY","zegewl itl oein","FLD0")
-*-*******
^W1REP("E","HZH","QUERY","zegewl itl oein","MIUN")
1*5*1*2*3*4*5
^W1REP("E","HZH","QUERY","zegewl itl oein","SIK0")
1*0*1*0*0*0*0
^W1REP("E","HZH","QUERY","zerye mikix`z itl oein","CT")
2*0*0*2*0*0*0
^W1REP("E","HZH","QUERY","zerye mikix`z itl oein","FLD0")
-*-*******
^W1REP("E","HZH","QUERY","zerye mikix`z itl oein","MIUN")
2*4*3*1*2*4*5
^W1REP("E","HZH","QUERY","zerye mikix`z itl oein","SIK0")
0*0*0*1*0*0*0
^W1REP("E","HZH","SIK")
1*1*
^W1REP("E","HZH","SIK0")
1*0*0*1*0*0*0
^W1REP("E","HZH","US",0)
D HZM^P1HZHC
^W1REP("E","HZH","US",1)
D TRH^P1HZHC
^W1REP("E","HZH","US",2)
D HZM^P1HZHC
^W1REP("E","HZHL")
zepnfd itl dtwd zegewl g"ec
^W1REP("E","HZHL",0,"HB")
dtwd oeayg;8
^W1REP("E","HZHL",0,"HB","SET")
1
^W1REP("E","HZHL",0,"HB","SH")
1
^W1REP("E","HZHL",0,"HZM")
dpnfd;7
^W1REP("E","HZHL",0,"HZM","SET")
0
^W1REP("E","HZHL",0,"HZM","SH")
1
^W1REP("E","HZHL",0,"LKH")
gewl 'qn;11
^W1REP("E","HZHL",0,"LKH","FILE")
^LKH
^W1REP("E","HZHL",0,"LKH","OUT")
LKH1
^W1REP("E","HZHL",0,"LKH","SET")
0
^W1REP("E","HZHL",0,"LKH1")
ge'l my;12
^W1REP("E","HZHL",0,"LKH1","SET")
0
^W1REP("E","HZHL",0,"LKH1","SH")
1
^W1REP("E","HZHL",0,"LKHR")
iy`x gewl;10
^W1REP("E","HZHL",0,"LKHR","FILE")
^LKH
^W1REP("E","HZHL",0,"LKHR","OUT")
LKHR1
^W1REP("E","HZHL",0,"LKHR","SET")
0
^W1REP("E","HZHL",0,"LKHR1")
gewl my;12H
^W1REP("E","HZHL",0,"LKHR1","SET")
0
^W1REP("E","HZHL",0,"LKHR1","SH")
1
^W1REP("E","HZHL",0,"SUGL")
zegewl zveaw;8
^W1REP("E","HZHL",0,"SUGL","FILE")
^SUGL
^W1REP("E","HZHL",0,"SUGL","OUT")
SUGL1
^W1REP("E","HZHL",0,"SUGL","SET")
0
^W1REP("E","HZHL",0,"SUGL1")
dveaw xe`z;12H
^W1REP("E","HZHL",0,"SUGL1","SET")
0
^W1REP("E","HZHL",0,"SUGL1","SH")
1
^W1REP("E","HZHL",0,"TRH")
jix`z;8D
^W1REP("E","HZHL",0,"TRH","SET")
0
^W1REP("E","HZHL",0,"TRH","SH")
1
^W1REP("E","HZHL",0,"x1")
dgpd iptl;8,2
^W1REP("E","HZHL",0,"x2")
dgpd;7,2
^W1REP("E","HZHL",0,"x3")
dgpd ixg`;8,2
^W1REP("E","HZHL",0,"x4")
;,
^W1REP("E","HZHL","COD")
SUGL*SUGL1*LKHR*LKHR1*LKH*LKH1*TRH*HZM*HB*x1*x2*x3
^W1REP("E","HZHL","CT")
2*2*2*0*0*0
^W1REP("E","HZHL","FLD")
SUGL*LKHR*LKH*TRH*HZM*HB*x1*x2*x3
^W1REP("E","HZHL","FLD0")
-*-*******
^W1REP("E","HZHL","GLOB1")
^P1HB2I
^W1REP("E","HZHL","GLOB2")
^P1HB2I(DT,HB)
^W1REP("E","HZHL","LPT")
B
^W1REP("E","HZHL","MIUN")
2*3*1*2*3*4
^W1REP("E","HZHL","QUERY","mikix`ze zegewl itl","CT")
2*2*2*0*0*0
^W1REP("E","HZHL","QUERY","mikix`ze zegewl itl","FLD0")
-*-*******
^W1REP("E","HZHL","QUERY","mikix`ze zegewl itl","MIUN")
2*3*1*2*3*4
^W1REP("E","HZHL","QUERY","mikix`ze zegewl itl","SIK0")
1*1*1*1*0*0
^W1REP("E","HZHL","QUERY","zegewle mikix`z itl","CT")
2*2*2*2*0*0
^W1REP("E","HZHL","QUERY","zegewle mikix`z itl","FLD0")
-*-*******
^W1REP("E","HZHL","QUERY","zegewle mikix`z itl","MIUN")
2*3*1*2*3*4
^W1REP("E","HZHL","QUERY","zegewle mikix`z itl","SIK0")
1*1*1*1*0*0
^W1REP("E","HZHL","QUERY","zepnfde zegewl itl","CT")
1*1*2*0*0*0
^W1REP("E","HZHL","QUERY","zepnfde zegewl itl","FLD0")
********
^W1REP("E","HZHL","QUERY","zepnfde zegewl itl","MIUN")
1*2*3*4*5*6
^W1REP("E","HZHL","QUERY","zepnfde zegewl itl","SIK0")
1*1*1*0*0*0
^W1REP("E","HZHL","SIK")
1*1*1*
^W1REP("E","HZHL","SIK0")
1*1*1*1*0*0
^W1REP("E","HZHL","US",1)
D DT^P1HZHL
^W1REP("E","HZHL","US",2)
D HB^P1HZHL
^W1REP("E","HZHM")
dcrqnl zepnfd g"ec
^W1REP("E","HZHM",0,"HB")
zipeayg;8
^W1REP("E","HZHM",0,"HZM")
dpnfd;7
^W1REP("E","HZHM",0,"HZM","SH")
1
^W1REP("E","HZHM",0,"LKH")
gewl 'qn;10
^W1REP("E","HZHM",0,"LKH","FILE")
^LKH
^W1REP("E","HZHM",0,"LKH","OUT")
LKH1
^W1REP("E","HZHM",0,"LKH1")
gewl my;20H
^W1REP("E","HZHM",0,"MKBL")
xvln;5
^W1REP("E","HZHM",0,"MKBL","FILE")
^NAME
^W1REP("E","HZHM",0,"MKBL","M2")
S MKBL1=$$^P1NAME(MKBL)
^W1REP("E","HZHM",0,"MKBL","OUT")
MKBL1
^W1REP("E","HZHM",0,"MKBL1")
xvln my;12H
^W1REP("E","HZHM",0,"MKBL1","SH")
0
^W1REP("E","HZHM",0,"MLZR")
xvln 'qn;5
^W1REP("E","HZHM",0,"MLZR",2)
I MLZR S MLZR1=$G(^NAME(MLZR,1))
^W1REP("E","HZHM",0,"MLZR","OUT")
MLZR1
^W1REP("E","HZHM",0,"MLZR1")
xvln my;12H
^W1REP("E","HZHM",0,"MLZR1","SH")
1
^W1REP("E","HZHM",0,"NAME")
gewl my;12H
^W1REP("E","HZHM",0,"NAME","SH")
1
^W1REP("E","HZHM",0,"NCAB")
zipeayg;6
^W1REP("E","HZHM",0,"NCAB","SH")
0
^W1REP("E","HZHM",0,"NMB")
ogley;5
^W1REP("E","HZHM",0,"NMB","SH")
1
^W1REP("E","HZHM",0,"PSL")
gily cew;3
^W1REP("E","HZHM",0,"PSL","FILE")
^P1SL
^W1REP("E","HZHM",0,"PSL","OUT")
PSL1
^W1REP("E","HZHM",0,"PSL1")
gily my;10H
^W1REP("E","HZHM",0,"PSL1","SH")
1
^W1REP("E","HZHM",0,"SHAA")
dry;5
^W1REP("E","HZHM",0,"SHAA","SH")
1
^W1REP("E","HZHM",0,"SL")
gily cew;5
^W1REP("E","HZHM",0,"SL","FILE")
^P1SL
^W1REP("E","HZHM",0,"SL","OUT")
SL1
^W1REP("E","HZHM",0,"SL1")
gily my;12H
^W1REP("E","HZHM",0,"SOAD")
micreq;6
^W1REP("E","HZHM",0,"SOAD","SH")
1
^W1REP("E","HZHM",0,"SUGS")
ogley beq;8
^W1REP("E","HZHM",0,"SUGS","FILE")
^SUGS
^W1REP("E","HZHM",0,"SUGS","OUT")
SUGS1
^W1REP("E","HZHM",0,"SUGS1")
xe`z;12H
^W1REP("E","HZHM",0,"SUGS1","SH")
1
^W1REP("E","HZHM",0,"SUGT")
melyz beq;9
^W1REP("E","HZHM",0,"SUGT","SH")
1
^W1REP("E","HZHM",0,"TRH")
jix`z;8D
^W1REP("E","HZHM",0,"TRH","SH")
1
^W1REP("E","HZHM",0,"TS")
melyzl;8
^W1REP("E","HZHM",0,"TSHL")
melyzl;8
^W1REP("E","HZHM",0,"TSHL","OUT")
TSHL
^W1REP("E","HZHM",0,"x1")
milehia;8,2
^W1REP("E","HZHM",0,"x2")
zegpd;8,2
^W1REP("E","HZHM",0,"x3")
zexy;8,2
^W1REP("E","HZHM",0,"x4")
melyzl;9,2
^W1REP("E","HZHM",0,"x5")
micreq;6,0
^W1REP("E","HZHM",0,"x6")
;,
^W1REP("E","HZHM","COD")
MKBL*MKBL1*SUGS*SUGS1*NMB*TRH*SHAA*HZM*SUGT*x1*x2*x3*x4*x5
^W1REP("E","HZHM","CT")
2*1*0*2*0*0*0
^W1REP("E","HZHM","FLD")
MKBL*SUGS*NMB*TRH*SHAA*HZM*SUGT*x1*x2*x3*x4*x5
^W1REP("E","HZHM","FLD0")
-******-****
^W1REP("E","HZHM","GLOB1")
^P1H
^W1REP("E","HZHM","GLOB2")
^P1H(DATH,HZM)
^W1REP("E","HZHM","LPT")
B
^W1REP("E","HZHM","MIUN")
3*1*3*2*4*5*6
^W1REP("E","HZHM","QUERY","dpnfd 'qn itl","CT")
0*0*0*0*0*0*0*0
^W1REP("E","HZHM","QUERY","dpnfd 'qn itl","FLD0")
*-*****-*-*-**
^W1REP("E","HZHM","QUERY","dpnfd 'qn itl","MIUN")
2*3*4*3*5*1*6*7
^W1REP("E","HZHM","QUERY","dpnfd 'qn itl","SIK0")
0*0*0*0*0*0*0*0
^W1REP("E","HZHM","QUERY","fkexn ogley beq itl","CT")
2*2*0*0*0*0*0
^W1REP("E","HZHM","QUERY","fkexn ogley beq itl","FLD0")
-**-**-*-*-*****
^W1REP("E","HZHM","QUERY","fkexn ogley beq itl","MIUN")
3*1*3*2*4*5*6
^W1REP("E","HZHM","QUERY","fkexn ogley beq itl","SIK0")
0*1*1*0*0*0*0
^W1REP("E","HZHM","QUERY","hxetn ogley beq itl","CT")
2*1*0*2*0*0*0
^W1REP("E","HZHM","QUERY","hxetn ogley beq itl","FLD0")
-******-****
^W1REP("E","HZHM","QUERY","hxetn ogley beq itl","MIUN")
3*1*3*2*4*5*6
^W1REP("E","HZHM","QUERY","hxetn ogley beq itl","SIK0")
0*1*1*1*0*0*0
^W1REP("E","HZHM","QUERY","xvln 'qn itl","CT")
1*0*0*0*0*0*0
^W1REP("E","HZHM","QUERY","xvln 'qn itl","FLD0")
*-*****-****
^W1REP("E","HZHM","QUERY","xvln 'qn itl","MIUN")
1*3*2*3*5*4*6
^W1REP("E","HZHM","QUERY","xvln 'qn itl","SIK0")
1*0*0*0*0*0*0
^W1REP("E","HZHM","SHP","KOD")
P1HZH
^W1REP("E","HZHM","SIK")
1*1*1*1*1*
^W1REP("E","HZHM","SIK0")
0*1*1*1*0*0*0
^W1REP("E","HZHM","US",-1)
D TRH^P1HZHC
^W1REP("E","HZHM","US",0)
D HZM^P1HZHC
^W1REP("E","HZHM","US",1)
D TRH^P1HZHC
^W1REP("E","HZHM","US",2)
D HZM^P1HZHC
^W1REP("E","HZMM")
zecrqn itl itqk migelyn g"ec
^W1REP("E","HZMM",0,"HZM")
xtqn;7
^W1REP("E","HZMM",0,"HZM","SH")
0
^W1REP("E","HZMM",0,"MSD")
dcrqn;5
^W1REP("E","HZMM",0,"MSD","FILE")
^P1MSD
^W1REP("E","HZMM",0,"MSD","OUT")
MSD1
^W1REP("E","HZMM",0,"MSD1")
dcrqn my;12H
^W1REP("E","HZMM",0,"MSD1","SH")
1
^W1REP("E","HZMM",0,"TD")
dcerz;7
^W1REP("E","HZMM",0,"TD","SH")
1
^W1REP("E","HZMM",0,"TD1")
dcerz;7
^W1REP("E","HZMM",0,"TD1","SH")
0
^W1REP("E","HZMM",0,"TRH")
jix`z;8D
^W1REP("E","HZMM",0,"TRH","SH")
0
^W1REP("E","HZMM",0,"VT")
melyz beq;2
^W1REP("E","HZMM",0,"VT","SH")
1
^W1REP("E","HZMM",0,"VT1")
melyz beq;8
^W1REP("E","HZMM",0,"VT1","SH")
0
^W1REP("E","HZMM",0,"x1")
mley;8,2
^W1REP("E","HZMM",0,"x2")
zexy inc;8,2
^W1REP("E","HZMM",0,"x3")
dxzi;8,2
^W1REP("E","HZMM",0,"x4")
;0,0
^W1REP("E","HZMM",0,"x5")
;,
^W1REP("E","HZMM","COD")
MSD*MSD1*VT1*TRH*TD1*HZM*x1*x2*x3*x4
^W1REP("E","HZMM","CT")
1*2*0*0*0*
^W1REP("E","HZMM","FLD")
MSD*VT1*TRH*TD1*HZM*x1*x2*x3*x4
^W1REP("E","HZMM","GLOB1")
^VRM($J)
^W1REP("E","HZMM","GLOB2")
^VRM($J,MSD,DD,TD,HZM,VT)
^W1REP("E","HZMM","LPT")
B
^W1REP("E","HZMM","MIUN")
1*2*3*4*5*6
^W1REP("E","HZMM","SIK")
1*1*1**
^W1REP("E","HZMM","SIK0")
1*1*0*0*0*
^W1REP("E","HZMM","US",3)
D DD^P1SUMM
^W1REP("E","HZMM","US",4)
D TD^P1SUMM
^W1REP("E","HZMM","US",6)
D VT^P1SUMM
^W1REP("E","LEVD")
xvewn illk micaer g"ec
^W1REP("E","LEVD",0,"KV")
micaer zveaw;12
^W1REP("E","LEVD",0,"KV","FILE")
^|$$^%W1UCI(JB)|LEVSUG
^W1REP("E","LEVD",0,"KV","OUT")
KV1
^W1REP("E","LEVD",0,"KV","SET")
0
^W1REP("E","LEVD",0,"KV1")
dveaw my;12H
^W1REP("E","LEVD",0,"KV1","SET")
0
^W1REP("E","LEVD",0,"KV1","SH")
1
^W1REP("E","LEVD",0,"NOM")
dxey;5
^W1REP("E","LEVD",0,"NOM","SET")
0
^W1REP("E","LEVD",0,"NOM","SH")
1
^W1REP("E","LEVD",0,"STRING")
caer 'qn;8
^W1REP("E","LEVD",0,"STRING","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("E","LEVD",0,"STRING","M2")
S STRING1=$$^P1NAME(STRING)
^W1REP("E","LEVD",0,"STRING","OUT")
STRING1
^W1REP("E","LEVD",0,"STRING","SET")
0
^W1REP("E","LEVD",0,"STRING1")
caer my;16H
^W1REP("E","LEVD",0,"STRING1","SET")
0
^W1REP("E","LEVD",0,"STRING1","SH")
1
^W1REP("E","LEVD",0,"x1")
dqipk jix`z;11,0
^W1REP("E","LEVD",0,"x2")
mei;3,0
^W1REP("E","LEVD",0,"x3")
dry;5,0
^W1REP("E","LEVD",0,"x4")
d`ivi jix`z;11,0
^W1REP("E","LEVD",0,"x5")
mei;3,0
^W1REP("E","LEVD",0,"x6")
dry;5,0
^W1REP("E","LEVD",0,"x7")
zery k"dq;9,2
^W1REP("E","LEVD","COD")
KV*KV1*STRING*STRING1*NOM*x1*x2*x3*x4*x5*x6*x7
^W1REP("E","LEVD","CT")
2*0
^W1REP("E","LEVD","FLD")
KV*STRING*NOM*x1*x2*x3*x4*x5*x6*x7
^W1REP("E","LEVD","FLD0")
*****-*-**
^W1REP("E","LEVD","GLOB1")
^|$$^%W1UCI(JB)|TEMP($P)
^W1REP("E","LEVD","GLOB2")
^|$$^%W1UCI(JB)|TEMP($P,KV,STRING,NOM)
^W1REP("E","LEVD","LPT")
B
^W1REP("E","LEVD","MIUN")
1*2
^W1REP("E","LEVD","QUERY","inei micaer g""ec","CT")
2*0
^W1REP("E","LEVD","QUERY","inei micaer g""ec","FLD0")
*****-*-**
^W1REP("E","LEVD","QUERY","inei micaer g""ec","MIUN")
1*2
^W1REP("E","LEVD","QUERY","inei micaer g""ec","SIK0")
1*0
^W1REP("E","LEVD","QUERY","iztewz micaer g""ec","CT")
2*0
^W1REP("E","LEVD","QUERY","iztewz micaer g""ec","FLD0")
********
^W1REP("E","LEVD","QUERY","iztewz micaer g""ec","MIUN")
1*2
^W1REP("E","LEVD","QUERY","iztewz micaer g""ec","SIK0")
1*0
^W1REP("E","LEVD","SIK")
******1*
^W1REP("E","LEVD","SIK0")
1*0
^W1REP("E","LEVD","US",3)
S STRING1=$$^W4NAME(STRING)
^W1REP("E","LEVD","US",4)
D TM^W4LEVD
^W1REP("E","MBPR")
zepnfd ilawn itl mihixt g"ec
^W1REP("E","MBPR",0,"MLZR")
xvln;9
^W1REP("E","MBPR",0,"MLZR","M2")
S MLZR1=$$^P1NAME(MLZR)
^W1REP("E","MBPR",0,"MLZR","OUT")
MLZR1
^W1REP("E","MBPR",0,"MLZR1")
xvln my;12H
^W1REP("E","MBPR",0,"MLZR1","SH")
0
^W1REP("E","MBPR",0,"PAR")
hixt;8
^W1REP("E","MBPR",0,"PAR","FILE")
^PAR
^W1REP("E","MBPR",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("E","MBPR",0,"PAR","OUT")
PAR1
^W1REP("E","MBPR",0,"PAR1")
hixt xe`z;20H
^W1REP("E","MBPR",0,"PAR1","SH")
1
^W1REP("E","MBPR",0,"SUGP")
hixt beq;3
^W1REP("E","MBPR",0,"SUGP","FILE")
^PARSUG
^W1REP("E","MBPR",0,"SUGP","OUT")
SUGP1
^W1REP("E","MBPR",0,"SUGP1")
beq xe`z;10H
^W1REP("E","MBPR",0,"SUGP1","SH")
0
^W1REP("E","MBPR",0,"SUGS")
lawn;5.
^W1REP("E","MBPR",0,"SUGS","FILE")
^NAME
^W1REP("E","MBPR",0,"SUGS","M2")
S SUGS1=$G(^NAME(SUGS,1))
^W1REP("E","MBPR",0,"SUGS","OUT")
SUGS1
^W1REP("E","MBPR",0,"SUGS1")
lawnd my;12H
^W1REP("E","MBPR",0,"SUGS1","SH")
1
^W1REP("E","MBPR",0,"x1")
zenk;5,0
^W1REP("E","MBPR",0,"x2")
dgpd iptl;10,2
^W1REP("E","MBPR",0,"x3")
hixtl dgpd;10,2
^W1REP("E","MBPR",0,"x4")
k"dq;8,2
^W1REP("E","MBPR",0,"x5")
;,
^W1REP("E","MBPR",0,"x6")
;,
^W1REP("E","MBPR","COD")
SUGS*SUGS1*SUGP*SUGP1*PAR*PAR1*x1*x2*x3*x4
^W1REP("E","MBPR","CT")
1*2*0*0*0*0*0
^W1REP("E","MBPR","FLD")
SUGS*SUGP*PAR*x1*x2*x3*x4
^W1REP("E","MBPR","FLD0")
*******
^W1REP("E","MBPR","GLOB1")
^VRM(PRTN)
^W1REP("E","MBPR","GLOB2")
^VRM(PRTN,SUGS,SUGP,PAR)
^W1REP("E","MBPR","LPT")
S
^W1REP("E","MBPR","MIUN")
1*2*3*4*2*0*0
^W1REP("E","MBPR","QUERY","mihixt itl milawn","CT")
1*2*0*0*0*0*0
^W1REP("E","MBPR","QUERY","mihixt itl milawn","FLD0")
*******
^W1REP("E","MBPR","QUERY","mihixt itl milawn","MIUN")
1*2*3*4*2*0*0
^W1REP("E","MBPR","QUERY","mihixt itl milawn","SIK0")
1*0*0*0*0*0*0
^W1REP("E","MBPR","QUERY","milawn itl mihixt","CT")
0*1*2*0*0*0*0
^W1REP("E","MBPR","QUERY","milawn itl mihixt","FLD0")
*******
^W1REP("E","MBPR","QUERY","milawn itl mihixt","MIUN")
3*1*2*4*2*0*0
^W1REP("E","MBPR","QUERY","milawn itl mihixt","SIK0")
0*0*0*0*0*0*0
^W1REP("E","MBPR","SHP","KOD")
P1DPMKB
^W1REP("E","MBPR","SHP","PROG")
S MAS(5)=MEDAT,MAS(10)=ADDAT
^W1REP("E","MBPR","SIK")
1*1*1*1**
^W1REP("E","MBPR","SIK0")
1*0*0*0*0*0*0
^W1REP("E","MBPR","US",4)
D PAR^P1DPMKB
^W1REP("E","MDBL")
zeveaw itl zegewl zbvd
^W1REP("E","MDBL",0,"EMAIL")
E-MAIL;30
^W1REP("E","MDBL",0,"EMAIL","SET")
0
^W1REP("E","MDBL",0,"EMAIL","SH")
0
^W1REP("E","MDBL",0,"IR")
xir;12H
^W1REP("E","MDBL",0,"IR","SH")
0
^W1REP("E","MDBL",0,"KTV")
zaezk;20H
^W1REP("E","MDBL",0,"KTV","SH")
0
^W1REP("E","MDBL",0,"LKH")
gewl 'qn;10
^W1REP("E","MDBL",0,"LKH","FILE")
^LKH
^W1REP("E","MDBL",0,"LKH","OUT")
LKH1
^W1REP("E","MDBL",0,"LKH","SET")
1
^W1REP("E","MDBL",0,"LKH1")
gewl xe`z;32H
^W1REP("E","MDBL",0,"LKH1","SET")
0
^W1REP("E","MDBL",0,"LKH1","SH")
1
^W1REP("E","MDBL",0,"MANUJ")
dcil jix`z;8D
^W1REP("E","MDBL",0,"MANUJ","SH")
1
^W1REP("E","MDBL",0,"MIKUD")
cewin;5
^W1REP("E","MDBL",0,"MIKUD","SH")
1
^W1REP("E","MDBL",0,"SUGL")
gewl beq;8
^W1REP("E","MDBL",0,"SUGL","FILE")
^SUGL
^W1REP("E","MDBL",0,"SUGL","OUT")
SUGL1
^W1REP("E","MDBL",0,"SUGL","SET")
0
^W1REP("E","MDBL",0,"SUGL1")
xe`z;12H
^W1REP("E","MDBL",0,"SUGL1","SET")
0
^W1REP("E","MDBL",0,"SUGL1","SH")
1
^W1REP("E","MDBL",0,"TEL")
oetlh;10
^W1REP("E","MDBL",0,"TEL","SH")
0
^W1REP("E","MDBL",0,"x1")
oetlh;10,0
^W1REP("E","MDBL",0,"x2")
zaezk;22,0
^W1REP("E","MDBL",0,"x3")
xir;12,0
^W1REP("E","MDBL",0,"x4")
cewin;5,0
^W1REP("E","MDBL",0,"x5")
;,
^W1REP("E","MDBL",0,"x6")
cewin;5,0
^W1REP("E","MDBL",0,"x7")
;,
^W1REP("E","MDBL","COD")
SUGL*SUGL1*LKH*LKH1*x1*x2*x3*x4
^W1REP("E","MDBL","CT")
1*0*0*0*0*0
^W1REP("E","MDBL","FLD")
SUGL*LKH*x1*x2*x3*x4
^W1REP("E","MDBL","FLD0")
****
^W1REP("E","MDBL","GLOB1")
^LKH
^W1REP("E","MDBL","GLOB2")
^LKH(LKH)
^W1REP("E","MDBL","LPT")
B
^W1REP("E","MDBL","MIUN")
1*2*3*4*4*5
^W1REP("E","MDBL","QUERY","cewin itl ","CT")
1*0*0*0*0*0
^W1REP("E","MDBL","QUERY","cewin itl ","FLD0")
*****
^W1REP("E","MDBL","QUERY","cewin itl ","MIUN")
1*2*3*4*4*5
^W1REP("E","MDBL","QUERY","cewin itl ","SIK0")
0*0*0*0*0*0
^W1REP("E","MDBL","SIK")
****
^W1REP("E","MDBL","SIK0")
0*0*0*0*0*0
^W1REP("E","MDBL","US",-1)
D LKH^KLMADB
^W1REP("E","MDBL","US",1)
D LKH^KLMADB
^W1REP("E","MDBL0")
zeveaw itl zegewl zbvd
^W1REP("E","MDBL0",0,"IR")
xir;12H
^W1REP("E","MDBL0",0,"IR","SH")
0
^W1REP("E","MDBL0",0,"KTV")
zaezk;20H
^W1REP("E","MDBL0",0,"KTV","SH")
0
^W1REP("E","MDBL0",0,"LKH")
gewl 'qn;10
^W1REP("E","MDBL0",0,"LKH","FILE")
^LKH
^W1REP("E","MDBL0",0,"LKH","OUT")
LKH1
^W1REP("E","MDBL0",0,"LKH1")
gewl xe`z;32H
^W1REP("E","MDBL0",0,"LKH1","SH")
1
^W1REP("E","MDBL0",0,"MANUJ")
dcil jix`z;8D
^W1REP("E","MDBL0",0,"MANUJ","SH")
1
^W1REP("E","MDBL0",0,"MIKUD")
cewin;5
^W1REP("E","MDBL0",0,"MIKUD","SH")
1
^W1REP("E","MDBL0",0,"SUGL")
gewl beq;8
^W1REP("E","MDBL0",0,"SUGL","FILE")
^SUGL
^W1REP("E","MDBL0",0,"SUGL","OUT")
SUGL1
^W1REP("E","MDBL0",0,"SUGL1")
xe`z;12H
^W1REP("E","MDBL0",0,"SUGL1","SH")
1
^W1REP("E","MDBL0",0,"TEL")
oetlh;10
^W1REP("E","MDBL0",0,"TEL","SH")
0
^W1REP("E","MDBL0",0,"x1")
oetlh;10,0
^W1REP("E","MDBL0",0,"x2")
zaezk;22,0
^W1REP("E","MDBL0",0,"x3")
xir;12,0
^W1REP("E","MDBL0",0,"x4")
cewin;5,0
^W1REP("E","MDBL0",0,"x5")
;,
^W1REP("E","MDBL0","COD")
SUGL*SUGL1*LKH*LKH1*x1*x2*x3*x4
^W1REP("E","MDBL0","CT")
1*0*0*0*0*0
^W1REP("E","MDBL0","FLD")
SUGL*LKH*x1*x2*x3*x4
^W1REP("E","MDBL0","FLD0")
*****
^W1REP("E","MDBL0","GLOB1")
^LKH
^W1REP("E","MDBL0","GLOB2")
^LKH(LKH)
^W1REP("E","MDBL0","LPT")
B
^W1REP("E","MDBL0","MIUN")
1*2*3*4*4*5
^W1REP("E","MDBL0","QUERY","cewin itl ","CT")
1*0*0*0*0*0
^W1REP("E","MDBL0","QUERY","cewin itl ","FLD0")
*****
^W1REP("E","MDBL0","QUERY","cewin itl ","MIUN")
1*2*3*4*4*5
^W1REP("E","MDBL0","QUERY","cewin itl ","SIK0")
0*0*0*0*0*0
^W1REP("E","MDBL0","SIK")
****
^W1REP("E","MDBL0","SIK0")
0*0*0*0*0*0
^W1REP("E","MDBL0","US",-1)
D LKH^KLMADB
^W1REP("E","MDBL0","US",1)
D LKH^KLMADB
^W1REP("E","MHAL")
zelr xign mr zewlgn itl zexikn
^W1REP("E","MHAL",0,"DAT")
jix`z;8D
^W1REP("E","MHAL",0,"DAT","SH")
1
^W1REP("E","MHAL",0,"DATT")
jix`z;8D
^W1REP("E","MHAL",0,"DATT","SET")
0
^W1REP("E","MHAL",0,"DATT","SH")
1
^W1REP("E","MHAL",0,"MHL")
dwlgn;5
^W1REP("E","MHAL",0,"MHL","FILE")
^DEP
^W1REP("E","MHAL",0,"MHL","OUT")
MHL1
^W1REP("E","MHAL",0,"MHL","SET")
0
^W1REP("E","MHAL",0,"MHL1")
xe`z;12H
^W1REP("E","MHAL",0,"MHL1","SET")
0
^W1REP("E","MHAL",0,"MHL1","SH")
0
^W1REP("E","MHAL",0,"PAR")
hixt;8
^W1REP("E","MHAL",0,"PAR","FILE")
^PAR
^W1REP("E","MHAL",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("E","MHAL",0,"PAR","OUT")
PAR1
^W1REP("E","MHAL",0,"PAR","SET")
0
^W1REP("E","MHAL",0,"PAR1")
hixt my;12H
^W1REP("E","MHAL",0,"PAR1","SET")
0
^W1REP("E","MHAL",0,"PAR1","SH")
1
^W1REP("E","MHAL",0,"PARIT")
hixt cew;8.
^W1REP("E","MHAL",0,"PARIT","FILE")
^PAR
^W1REP("E","MHAL",0,"PARIT","M2")
D PAR1^L2MHIRA
^W1REP("E","MHAL",0,"PARIT","OUT")
PARIT1
^W1REP("E","MHAL",0,"PARIT1")
hixt xe`z;18H
^W1REP("E","MHAL",0,"PARIT1","SH")
0
^W1REP("E","MHAL",0,"SUGP")
dveaw;5
^W1REP("E","MHAL",0,"SUGP","FILE")
^PARSUG
^W1REP("E","MHAL",0,"SUGP","OUT")
SUGP1
^W1REP("E","MHAL",0,"SUGP","SET")
0
^W1REP("E","MHAL",0,"SUGP1")
dveaw xe`z;12H
^W1REP("E","MHAL",0,"SUGP1","SET")
0
^W1REP("E","MHAL",0,"SUGP1","SH")
0
^W1REP("E","MHAL",0,"x1")
zenk;7,1
^W1REP("E","MHAL",0,"x2")
dxikn xign;7,2
^W1REP("E","MHAL",0,"x3")
zelr xign;7,2
^W1REP("E","MHAL",0,"x4")
n"rn iptl;9,1
^W1REP("E","MHAL",0,"x5")
zelr;9,1
^W1REP("E","MHAL",0,"x6")
geex;8,1
^W1REP("E","MHAL",0,"x7")
;,
^W1REP("E","MHAL","COD")
MHL*MHL1*SUGP*SUGP1*PAR*PAR1*DATT*x1*x2*x3*x4*x5*x6
^W1REP("E","MHAL","CT")
1*2*0*2*2*0*0
^W1REP("E","MHAL","FLD")
MHL*SUGP*PAR*DATT*x1*x2*x3*x4*x5*x6
^W1REP("E","MHAL","FLD0")
*******
^W1REP("E","MHAL","GLOB1")
^PLUTOT
^W1REP("E","MHAL","GLOB2")
^PLUTOT(DAT,MRK,PARIT)
^W1REP("E","MHAL","LPT")
B
^W1REP("E","MHAL","MIUN")
1*3*4*2*3*4**0
^W1REP("E","MHAL","QUERY","mini itl fkexn","CT")
1*2*0*0*2*0*0
^W1REP("E","MHAL","QUERY","mini itl fkexn","FLD0")
-*-*-***-*-***
^W1REP("E","MHAL","QUERY","mini itl fkexn","MIUN")
1*3*4*1*3*4**0
^W1REP("E","MHAL","QUERY","mini itl fkexn","SIK0")
1*1*0*0*1*0*0
^W1REP("E","MHAL","QUERY","mini itl hxetn","CT")
1*2*0*2*2*0*0
^W1REP("E","MHAL","QUERY","mini itl hxetn","FLD0")
*******
^W1REP("E","MHAL","QUERY","mini itl hxetn","MIUN")
1*3*4*2*3*4**0
^W1REP("E","MHAL","QUERY","mini itl hxetn","SIK0")
1*1*0*1*1*0*0
^W1REP("E","MHAL","QUERY","zeveaw ila hxetn","CT")
1*2*0*0*2*0*0
^W1REP("E","MHAL","QUERY","zeveaw ila hxetn","FLD0")
*-**-****
^W1REP("E","MHAL","QUERY","zeveaw ila hxetn","MIUN")
1*2*3*4*3*4**0
^W1REP("E","MHAL","QUERY","zeveaw ila hxetn","SIK0")
1*1*0*0*1*0*0
^W1REP("E","MHAL","QUERY","zeveawe zewlgn itl fkexn","CT")
2*0*0*0*2*0*0
^W1REP("E","MHAL","QUERY","zeveawe zewlgn itl fkexn","FLD0")
**-*-****
^W1REP("E","MHAL","QUERY","zeveawe zewlgn itl fkexn","MIUN")
1*2*3*4*3*4**0
^W1REP("E","MHAL","QUERY","zeveawe zewlgn itl fkexn","SIK0")
1*0*0*0*1*0*0
^W1REP("E","MHAL","QUERY","zeveawe zewlgn itl hxetn","CT")
1*2*0*0*2*0*0
^W1REP("E","MHAL","QUERY","zeveawe zewlgn itl hxetn","FLD0")
***-****
^W1REP("E","MHAL","QUERY","zeveawe zewlgn itl hxetn","MIUN")
1*2*3*4*3*4**0
^W1REP("E","MHAL","QUERY","zeveawe zewlgn itl hxetn","SIK0")
1*1*0*0*1*0*0
^W1REP("E","MHAL","SIK")
1***1*1*1**
^W1REP("E","MHAL","SIK0")
1*1*0*1*1*0*0
^W1REP("E","MHAL","US",-1)
D DAT^L2MHIRA
^W1REP("E","MHAL","US",1)
D DAT^L2MHIRA
^W1REP("E","MHAL","US",3)
D PAR^L2MHIRA
^W1REP("E","MHMK")
mifkxn itl zexikn
^W1REP("E","MHMK",0,"DAT")
jix`z;8D
^W1REP("E","MHMK",0,"DAT","SH")
1
^W1REP("E","MHMK",0,"DATT")
jix`z;8D
^W1REP("E","MHMK",0,"DATT","SH")
1
^W1REP("E","MHMK",0,"MHL")
dwlgn;5
^W1REP("E","MHMK",0,"MHL","FILE")
^DEP
^W1REP("E","MHMK",0,"MHL","OUT")
MHL1
^W1REP("E","MHMK",0,"MHL1")
xe`z;12H
^W1REP("E","MHMK",0,"MHL1","SH")
0
^W1REP("E","MHMK",0,"MRKZ")
fkxn;4
^W1REP("E","MHMK",0,"MRKZ","FILE")
^MRKZ
^W1REP("E","MHMK",0,"MRKZ","OUT")
MRKZ1
^W1REP("E","MHMK",0,"MRKZ1")
fkxn my;12H
^W1REP("E","MHMK",0,"MRKZ1","SH")
1
^W1REP("E","MHMK",0,"PARIT")
hixt cew;8.
^W1REP("E","MHMK",0,"PARIT","FILE")
^PAR
^W1REP("E","MHMK",0,"PARIT","M2")
D PAR1^L2MHIRA
^W1REP("E","MHMK",0,"PARIT","OUT")
PARIT1
^W1REP("E","MHMK",0,"PARIT1")
hixt xe`z;18H
^W1REP("E","MHMK",0,"PARIT1","SH")
0
^W1REP("E","MHMK",0,"SUGP")
dveaw;5
^W1REP("E","MHMK",0,"SUGP","FILE")
^PARSUG
^W1REP("E","MHMK",0,"SUGP","OUT")
SUGP1
^W1REP("E","MHMK",0,"SUGP1")
dveaw xe`z;12H
^W1REP("E","MHMK",0,"SUGP1","SH")
0
^W1REP("E","MHMK",0,"x1")
zenk;7,2
^W1REP("E","MHMK",0,"x2")
mekq;10,2
^W1REP("E","MHMK",0,"x3")
dxikn xign;10,2
^W1REP("E","MHMK",0,"x4")
n"rn iptl;10,2
^W1REP("E","MHMK",0,"x5")
;,
^W1REP("E","MHMK","COD")
MRKZ*MRKZ1*MHL*MHL1*SUGP*SUGP1*PARIT*PARIT1*DATT*x1*x2*x3*x4
^W1REP("E","MHMK","CT")
0*2*2*2*2*0*0
^W1REP("E","MHMK","FLD")
MRKZ*MHL*SUGP*PARIT*DATT*x1*x2*x3*x4
^W1REP("E","MHMK","FLD0")
*-*-**-****
^W1REP("E","MHMK","GLOB1")
^PLUMRK
^W1REP("E","MHMK","GLOB2")
^PLUMRK(DAT,MRKZ,PARIT)
^W1REP("E","MHMK","LPT")
S
^W1REP("E","MHMK","MIUN")
2*1*2*1*3*4**0
^W1REP("E","MHMK","MIUN","PROG")
CP^L2MHIRA
^W1REP("E","MHMK","QUERY","fkexn mifkxn itl mihixt g""ec","CT")
0*2*2*0*2*0*0
^W1REP("E","MHMK","QUERY","fkexn mifkxn itl mihixt g""ec","FLD0")
-*-*-**-****
^W1REP("E","MHMK","QUERY","fkexn mifkxn itl mihixt g""ec","MIUN")
2*1*2*1*3*4**0
^W1REP("E","MHMK","QUERY","fkexn mifkxn itl mihixt g""ec","SIK0")
0*1*1*0*1*0*0
^W1REP("E","MHMK","QUERY","hxetn mifkxn itl mihixt g""ec","CT")
0*2*2*2*2*0*0
^W1REP("E","MHMK","QUERY","hxetn mifkxn itl mihixt g""ec","FLD0")
*-*-**-****
^W1REP("E","MHMK","QUERY","hxetn mifkxn itl mihixt g""ec","MIUN")
2*1*2*1*3*4**0
^W1REP("E","MHMK","QUERY","hxetn mifkxn itl mihixt g""ec","SIK0")
0*1*1*1*1*0*0
^W1REP("E","MHMK","QUERY","mihixte zeveaw ,zewlgn itl g""ec","CT")
1*2*2*0*2*0*0
^W1REP("E","MHMK","QUERY","mihixte zeveaw ,zewlgn itl g""ec","FLD0")
****-****
^W1REP("E","MHMK","QUERY","mihixte zeveaw ,zewlgn itl g""ec","MIUN")
1*2*3*4*3*4**0
^W1REP("E","MHMK","QUERY","mihixte zeveaw ,zewlgn itl g""ec","SIK0")
1*1*1*0*1*0*0
^W1REP("E","MHMK","QUERY","mini itl g""ec","CT")
1*2*0*0*2*0*0
^W1REP("E","MHMK","QUERY","mini itl g""ec","FLD0")
**-******
^W1REP("E","MHMK","QUERY","mini itl g""ec","MIUN")
1*3*3*4*2*4**0
^W1REP("E","MHMK","QUERY","mini itl g""ec","SIK0")
1*1*0*0*1*0*0
^W1REP("E","MHMK","QUERY","zeveawe zewlgn itl fkexn g""ec","CT")
1*2*0*0*2*0*0
^W1REP("E","MHMK","QUERY","zeveawe zewlgn itl fkexn g""ec","FLD0")
***-*-****
^W1REP("E","MHMK","QUERY","zeveawe zewlgn itl fkexn g""ec","MIUN")
1*2*3*4*3*4**0
^W1REP("E","MHMK","QUERY","zeveawe zewlgn itl fkexn g""ec","SIK0")
1*0*0*0*1*0*0
^W1REP("E","MHMK","QUERY","zewlgn `ll mini itl g""ec","CT")
1*2*0*0*2*0*0
^W1REP("E","MHMK","QUERY","zewlgn `ll mini itl g""ec","FLD0")
*-*-******
^W1REP("E","MHMK","QUERY","zewlgn `ll mini itl g""ec","MIUN")
1*3*3*3*2*4**0
^W1REP("E","MHMK","QUERY","zewlgn `ll mini itl g""ec","SIK0")
1*1*0*0*1*0*0
^W1REP("E","MHMK","QUERY","zewlgne mifkxn itl fkexn g""ec","CT")
2*0*0*0*2*0*0
^W1REP("E","MHMK","QUERY","zewlgne mifkxn itl fkexn g""ec","FLD0")
**-*-*-****
^W1REP("E","MHMK","QUERY","zewlgne mifkxn itl fkexn g""ec","MIUN")
1*2*3*4*3*4**0
^W1REP("E","MHMK","QUERY","zewlgne mifkxn itl fkexn g""ec","SIK0")
1*0*0*0*1*0*0
^W1REP("E","MHMK","SIK")
1*1*0*1**1*0*
^W1REP("E","MHMK","SIK0")
0*1*1*1*1*0*0
^W1REP("E","MHMK","US",1)
D DAT^L2MHIRA
^W1REP("E","MHMK","US",3)
D PAR^L2MHIRA
^W1REP("E","MHRA")
zewlgn itl zexikn
^W1REP("E","MHRA",0,"DAT")
jix`z;8D
^W1REP("E","MHRA",0,"DAT","SH")
1
^W1REP("E","MHRA",0,"DATT")
jix`z;8D
^W1REP("E","MHRA",0,"DATT","SET")
0
^W1REP("E","MHRA",0,"DATT","SH")
1
^W1REP("E","MHRA",0,"MHL")
dwlgn;5
^W1REP("E","MHRA",0,"MHL","FILE")
^DEP
^W1REP("E","MHRA",0,"MHL","OUT")
MHL1
^W1REP("E","MHRA",0,"MHL","SET")
0
^W1REP("E","MHRA",0,"MHL1")
xe`z;12H
^W1REP("E","MHRA",0,"MHL1","SET")
0
^W1REP("E","MHRA",0,"MHL1","SH")
0
^W1REP("E","MHRA",0,"PAR")
hixt;8
^W1REP("E","MHRA",0,"PAR","FILE")
^PAR
^W1REP("E","MHRA",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("E","MHRA",0,"PAR","OUT")
PAR1
^W1REP("E","MHRA",0,"PAR","SET")
0
^W1REP("E","MHRA",0,"PAR1")
hixt my;12H
^W1REP("E","MHRA",0,"PAR1","SET")
0
^W1REP("E","MHRA",0,"PAR1","SH")
1
^W1REP("E","MHRA",0,"PARIT")
hixt cew;8.
^W1REP("E","MHRA",0,"PARIT","FILE")
^PAR
^W1REP("E","MHRA",0,"PARIT","M2")
D PAR1^L2MHIRA
^W1REP("E","MHRA",0,"PARIT","OUT")
PARIT1
^W1REP("E","MHRA",0,"PARIT1")
hixt xe`z;18H
^W1REP("E","MHRA",0,"PARIT1","SH")
0
^W1REP("E","MHRA",0,"PRT")
;0
^W1REP("E","MHRA",0,"PRT","SET")
0
^W1REP("E","MHRA",0,"PRT","SH")
1
^W1REP("E","MHRA",0,"PRT1")
;0
^W1REP("E","MHRA",0,"PRT1","SET")
0
^W1REP("E","MHRA",0,"PRT1","SH")
1
^W1REP("E","MHRA",0,"SUGP")
dveaw;5
^W1REP("E","MHRA",0,"SUGP","FILE")
^PARSUG
^W1REP("E","MHRA",0,"SUGP","OUT")
SUGP1
^W1REP("E","MHRA",0,"SUGP","SET")
0
^W1REP("E","MHRA",0,"SUGP1")
dveaw xe`z;12H
^W1REP("E","MHRA",0,"SUGP1","SET")
0
^W1REP("E","MHRA",0,"SUGP1","SH")
0
^W1REP("E","MHRA",0,"x1")
zenk;7,2
^W1REP("E","MHRA",0,"x2")
mekq;10,2
^W1REP("E","MHRA",0,"x3")
dxikn xign;10,2
^W1REP("E","MHRA",0,"x4")
n"rn iptl;10,2
^W1REP("E","MHRA",0,"x5")
;,
^W1REP("E","MHRA","COD")
MHL*MHL1*SUGP*SUGP1*PAR*PAR1*DATT*x1*x2*x3*x4
^W1REP("E","MHRA","CT")
1*2*0*0*2*0*0
^W1REP("E","MHRA","FLD")
MHL*SUGP*PAR*DATT*x1*x2*x3*x4
^W1REP("E","MHRA","FLD0")
-*-*-****-*
^W1REP("E","MHRA","GLOB1")
^PLUTOT
^W1REP("E","MHRA","GLOB2")
^PLUTOT(DAT,MRK,PARIT)
^W1REP("E","MHRA","LPT")
S
^W1REP("E","MHRA","MIUN")
1*3*4*1*3*4**0
^W1REP("E","MHRA","QUERY","mini itl fkexn","CT")
1*2*0*0*2*0*0
^W1REP("E","MHRA","QUERY","mini itl fkexn","FLD0")
-*-*-****-*
^W1REP("E","MHRA","QUERY","mini itl fkexn","MIUN")
1*3*4*1*3*4**0
^W1REP("E","MHRA","QUERY","mini itl fkexn","SIK0")
1*1*0*0*1*0*0
^W1REP("E","MHRA","QUERY","mini itl hxetn","CT")
1*2*0*2*2*0*0
^W1REP("E","MHRA","QUERY","mini itl hxetn","FLD0")
*******
^W1REP("E","MHRA","QUERY","mini itl hxetn","MIUN")
1*3*4*2*3*4**0
^W1REP("E","MHRA","QUERY","mini itl hxetn","SIK0")
1*1*0*1*1*0*0
^W1REP("E","MHRA","QUERY","zeveaw ila hxetn","CT")
1*2*0*0*2*0*0
^W1REP("E","MHRA","QUERY","zeveaw ila hxetn","FLD0")
*-**-****
^W1REP("E","MHRA","QUERY","zeveaw ila hxetn","MIUN")
1*2*3*4*3*4**0
^W1REP("E","MHRA","QUERY","zeveaw ila hxetn","SIK0")
1*1*0*0*1*0*0
^W1REP("E","MHRA","QUERY","zeveawe zewlgn itl fkexn","CT")
2*0*0*0*2*0*0
^W1REP("E","MHRA","QUERY","zeveawe zewlgn itl fkexn","FLD0")
**-*-****
^W1REP("E","MHRA","QUERY","zeveawe zewlgn itl fkexn","MIUN")
1*2*3*4*3*4**0
^W1REP("E","MHRA","QUERY","zeveawe zewlgn itl fkexn","SIK0")
1*0*0*0*1*0*0
^W1REP("E","MHRA","QUERY","zeveawe zewlgn itl hxetn","CT")
1*2*0*0*2*0*0
^W1REP("E","MHRA","QUERY","zeveawe zewlgn itl hxetn","FLD0")
***-****
^W1REP("E","MHRA","QUERY","zeveawe zewlgn itl hxetn","MIUN")
1*2*3*4*3*4**0
^W1REP("E","MHRA","QUERY","zeveawe zewlgn itl hxetn","SIK0")
1*1*0*0*1*0*0
^W1REP("E","MHRA","SIK")
1*1*0*1**1*0*
^W1REP("E","MHRA","SIK0")
1*1*0*0*1*0*0
^W1REP("E","MHRA","US",1)
D DAT^L2MHIRA
^W1REP("E","MHRA","US",3)
D PAR^L2MHIRA
^W1REP("E","MLZT")
melyz ibeq itl g"ec
^W1REP("E","MLZT",0,"EMDA")
dcnr;4
^W1REP("E","MLZT",0,"EMDA","SET")
0
^W1REP("E","MLZT",0,"EMDA","SH")
1
^W1REP("E","MLZT",0,"HZM")
dpnfd;8
^W1REP("E","MLZT",0,"HZM","SET")
1
^W1REP("E","MLZT",0,"HZM","SH")
1
^W1REP("E","MLZT",0,"MLZ")
xvln 'qn;5
^W1REP("E","MLZT",0,"MLZ","FILE")
^NAME
^W1REP("E","MLZT",0,"MLZ","M2")
S MLZ1=$$^P1NAME(MLZ)
^W1REP("E","MLZT",0,"MLZ","OUT")
MLZ1
^W1REP("E","MLZT",0,"MLZ","SET")
0
^W1REP("E","MLZT",0,"MLZ1")
xvln my;12H
^W1REP("E","MLZT",0,"MLZ1","SET")
0
^W1REP("E","MLZT",0,"MLZ1","SH")
1
^W1REP("E","MLZT",0,"NMB")
ogley;8
^W1REP("E","MLZT",0,"NMB","SET")
0
^W1REP("E","MLZT",0,"NMB","SH")
1
^W1REP("E","MLZT",0,"PART")
dcnr;4
^W1REP("E","MLZT",0,"PART","FILE")
^PLUK
^W1REP("E","MLZT",0,"PART","SH")
1
^W1REP("E","MLZT",0,"SHAA")
dry;5
^W1REP("E","MLZT",0,"SHAA","SET")
0
^W1REP("E","MLZT",0,"SHAA","SH")
1
^W1REP("E","MLZT",0,"SHULH")
ogley;5
^W1REP("E","MLZT",0,"SHULH","SH")
1
^W1REP("E","MLZT",0,"SUGS")
ogley beq;5
^W1REP("E","MLZT",0,"SUGS","FILE")
^SUGS
^W1REP("E","MLZT",0,"SUGS","OUT")
SUGS1
^W1REP("E","MLZT",0,"SUGS","SET")
0
^W1REP("E","MLZT",0,"SUGS1")
beq xe`z;6H
^W1REP("E","MLZT",0,"SUGS1","SET")
0
^W1REP("E","MLZT",0,"SUGS1","SH")
1
^W1REP("E","MLZT",0,"TRH")
jix`z;8D
^W1REP("E","MLZT",0,"TRH","SH")
1
^W1REP("E","MLZT",0,"TRHT")
jix`z;8D
^W1REP("E","MLZT",0,"TRHT","SET")
0
^W1REP("E","MLZT",0,"TRHT","SH")
1
^W1REP("E","MLZT",0,"x1")
melyzl;8,2
^W1REP("E","MLZT",0,"x2")
onefn;8,2
^W1REP("E","MLZT",0,"x3")
wiy;8,2
^W1REP("E","MLZT",0,"x4")
`"k;8,2
^W1REP("E","MLZT",0,"x5")
dtwd;8,2
^W1REP("E","MLZT",0,"x6")
dpzn 'lz;8,2
^W1REP("E","MLZT",0,"x7")
tih;7,2
^W1REP("E","MLZT",0,"x8")
;,
^W1REP("E","MLZT","COD")
MLZ*MLZ1*SUGS*SUGS1*EMDA*NMB*SHAA*TRHT*HZM*x1*x2*x3*x4*x5*x6*x7
^W1REP("E","MLZT","CT")
1*2*0*0*0*2*0
^W1REP("E","MLZT","FLD")
MLZ*SUGS*EMDA*NMB*SHAA*TRHT*HZM*x1*x2*x3*x4*x5*x6*x7
^W1REP("E","MLZT","FLD0")
*-*-*-*-*********
^W1REP("E","MLZT","GLOB1")
^P1H
^W1REP("E","MLZT","GLOB2")
^P1H(DATH,HZM)
^W1REP("E","MLZT","LPT")
B
^W1REP("E","MLZT","MIUN")
1*2*3*4*2*2*3
^W1REP("E","MLZT","QUERY","1.                fkexn mixvln itl","CT")
2*2*0*0*2*0*0
^W1REP("E","MLZT","QUERY","1.                fkexn mixvln itl","FLD0")
*-*-*-*-**-*******
^W1REP("E","MLZT","QUERY","1.                fkexn mixvln itl","MIUN")
1*2*3*4*1*2*3
^W1REP("E","MLZT","QUERY","1.                fkexn mixvln itl","SIK0")
1*0*0*0*1*0*0
^W1REP("E","MLZT","QUERY","2.                hxetn mixvln itl","CT")
1*2*0*0*0*2*0
^W1REP("E","MLZT","QUERY","2.                hxetn mixvln itl","FLD0")
*-*-*-*-*********
^W1REP("E","MLZT","QUERY","2.                hxetn mixvln itl","MIUN")
1*2*3*4*2*2*3
^W1REP("E","MLZT","QUERY","2.                hxetn mixvln itl","SIK0")
1*0*0*0*0*1*0
^W1REP("E","MLZT","QUERY","3. fkexn zepgleye zepgley ibeq itl","CT")
1*1*0*2*2*0*0
^W1REP("E","MLZT","QUERY","3. fkexn zepgleye zepgley ibeq itl","FLD0")
-**-**-**-*******
^W1REP("E","MLZT","QUERY","3. fkexn zepgleye zepgley ibeq itl","MIUN")
1*1*3*2*1*3*3
^W1REP("E","MLZT","QUERY","3. fkexn zepgleye zepgley ibeq itl","SIK0")
1*1*0*1*1*0*0
^W1REP("E","MLZT","QUERY","4. hxetn zepgleye zepgley ibeq itl","CT")
1*1*2*0*0*2*0
^W1REP("E","MLZT","QUERY","4. hxetn zepgleye zepgley ibeq itl","FLD0")
-**-*-*-*********
^W1REP("E","MLZT","QUERY","4. hxetn zepgleye zepgley ibeq itl","MIUN")
1*1*2*4*4*2*3
^W1REP("E","MLZT","QUERY","4. hxetn zepgleye zepgley ibeq itl","SIK0")
1*1*1*0*0*1*0
^W1REP("E","MLZT","QUERY","5.        fkexn zecnre mikix`z itl","CT")
1*2*2*0*0*0*0
^W1REP("E","MLZT","QUERY","5.        fkexn zecnre mikix`z itl","FLD0")
-*-**-*-**-*******
^W1REP("E","MLZT","QUERY","5.        fkexn zecnre mikix`z itl","MIUN")
1*2*1*4*3*2*3
^W1REP("E","MLZT","QUERY","5.        fkexn zecnre mikix`z itl","SIK0")
1*0*1*0*0*0*0
^W1REP("E","MLZT","QUERY","6.        hxetn zecnre mikix`z itl","CT")
1*2*1*0*0*2*0
^W1REP("E","MLZT","QUERY","6.        hxetn zecnre mikix`z itl","FLD0")
-*-**-*-*********
^W1REP("E","MLZT","QUERY","6.        hxetn zecnre mikix`z itl","MIUN")
1*2*1*4*3*2*3
^W1REP("E","MLZT","QUERY","6.        hxetn zecnre mikix`z itl","SIK0")
1*0*1*0*0*1*0
^W1REP("E","MLZT","QUERY","7.               fkexn mikix`z itl","CT")
1*2*0*0*0*0*0
^W1REP("E","MLZT","QUERY","7.               fkexn mikix`z itl","FLD0")
-*-*-*-*-**-*******
^W1REP("E","MLZT","QUERY","7.               fkexn mikix`z itl","MIUN")
1*2*3*4*3*1*2
^W1REP("E","MLZT","QUERY","7.               fkexn mikix`z itl","SIK0")
1*0*0*0*0*0*0
^W1REP("E","MLZT","QUERY","8.               hxetn mikix`z itl","CT")
1*2*0*0*0*2*0
^W1REP("E","MLZT","QUERY","8.               hxetn mikix`z itl","FLD0")
-*-*-*-*-*********
^W1REP("E","MLZT","QUERY","8.               hxetn mikix`z itl","MIUN")
1*2*3*4*3*1*2
^W1REP("E","MLZT","QUERY","8.               hxetn mikix`z itl","SIK0")
1*0*0*0*0*1*0
^W1REP("E","MLZT","SIK")
1*1*1*1*1*1*1*
^W1REP("E","MLZT","SIK0")
1*0*0*0*0*1*0
^W1REP("E","MLZT","US",-1)
D DATH^P1MLZT
^W1REP("E","MLZT","US",1)
D DATH^P1MLZT
^W1REP("E","MLZT","US",2)
D HZM^P1MLZT
^W1REP("E","MMPR")
zecrqn itl mihixt g"ec
^W1REP("E","MMPR",0,"DAT1")
jix`z;8D
^W1REP("E","MMPR",0,"DAT1","SH")
1
^W1REP("E","MMPR",0,"HZM")
dpnfd;9
^W1REP("E","MMPR",0,"HZM","SH")
1
^W1REP("E","MMPR",0,"MLZR")
xvln;9
^W1REP("E","MMPR",0,"MLZR","M2")
S MLZR1=$$^P1NAME(MLZR)
^W1REP("E","MMPR",0,"MLZR","OUT")
MLZR1
^W1REP("E","MMPR",0,"MLZR1")
xvln my;12H
^W1REP("E","MMPR",0,"MLZR1","SH")
0
^W1REP("E","MMPR",0,"MSD")
dcrqn;5
^W1REP("E","MMPR",0,"MSD","FILE")
^P1MSD
^W1REP("E","MMPR",0,"MSD","OUT")
MSD1
^W1REP("E","MMPR",0,"MSD1")
dcrqn my;12
^W1REP("E","MMPR",0,"MSD1","SH")
1
^W1REP("E","MMPR",0,"PAR")
hixt;8
^W1REP("E","MMPR",0,"PAR","FILE")
^PAR
^W1REP("E","MMPR",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("E","MMPR",0,"PAR","OUT")
PAR1
^W1REP("E","MMPR",0,"PAR1")
hixt xe`z;20H
^W1REP("E","MMPR",0,"PAR1","SH")
1
^W1REP("E","MMPR",0,"SUGP")
mihixt zveaw;9
^W1REP("E","MMPR",0,"SUGP","FILE")
^PARSUG
^W1REP("E","MMPR",0,"SUGP","OUT")
SUGP1
^W1REP("E","MMPR",0,"SUGP1")
dveaw xe`z;12H
^W1REP("E","MMPR",0,"SUGP1","SH")
0
^W1REP("E","MMPR",0,"x1")
zenk;5,0
^W1REP("E","MMPR",0,"x2")
hixtl dgpd;10,2
^W1REP("E","MMPR",0,"x3")
ehp mekq;10,2
^W1REP("E","MMPR",0,"x4")
;,
^W1REP("E","MMPR","COD")
MSD*MSD1*DAT1*HZM*PAR*PAR1*x1*x2*x3
^W1REP("E","MMPR","CT")
0*0*0*0*0*0*0
^W1REP("E","MMPR","FLD")
MSD*DAT1*HZM*PAR*x1*x2*x3
^W1REP("E","MMPR","FLD0")
***-*-***
^W1REP("E","MMPR","GLOB1")
^VRM(PRTN)
^W1REP("E","MMPR","GLOB2")
^VRM(PRTN,MSD,HZM,PAR)
^W1REP("E","MMPR","LPT")
S
^W1REP("E","MMPR","MIUN")
1*2*3*4*2*0*0
^W1REP("E","MMPR","QUERY","zecrqn itl fekix","CT")
0*0*0*0*0*0*0
^W1REP("E","MMPR","QUERY","zecrqn itl fekix","FLD0")
*-*-*-*-***
^W1REP("E","MMPR","QUERY","zecrqn itl fekix","MIUN")
1*2*3*4*2*0*0
^W1REP("E","MMPR","QUERY","zecrqn itl fekix","SIK0")
0*0*0*0*0*0*0
^W1REP("E","MMPR","QUERY","zecrqn itl mihixt zxikn","CT")
2*0*0*0*0*0*0
^W1REP("E","MMPR","QUERY","zecrqn itl mihixt zxikn","FLD0")
*-*-***-*
^W1REP("E","MMPR","QUERY","zecrqn itl mihixt zxikn","MIUN")
1*2*3*2*2*0*0
^W1REP("E","MMPR","QUERY","zecrqn itl mihixt zxikn","SIK0")
1*1*0*0*0*0*0
^W1REP("E","MMPR","QUERY","zepnfd itl g""ec","CT")
0*0*0*0*0*0*0
^W1REP("E","MMPR","QUERY","zepnfd itl g""ec","FLD0")
***-*-***
^W1REP("E","MMPR","QUERY","zepnfd itl g""ec","MIUN")
1*2*3*4*2*0*0
^W1REP("E","MMPR","QUERY","zepnfd itl g""ec","SIK0")
0*1*0*0*0*0*0
^W1REP("E","MMPR","SHP","KOD")
P1DMZPR
^W1REP("E","MMPR","SHP","PROG")
S MAS(5)=MEDAT,MAS(10)=ADDAT
^W1REP("E","MMPR","SIK")
1*1*1*
^W1REP("E","MMPR","SIK0")
0*1*0*0*0*0*0
^W1REP("E","MMPR","US",3)
D DAT^P1DMM
^W1REP("E","MMPR","US",4)
D PAR^P1DMM
^W1REP("E","MSHT")
melyz ibeq itl migily g"ec
^W1REP("E","MSHT",0,"HZM")
dpnfd;7
^W1REP("E","MSHT",0,"HZM","SH")
1
^W1REP("E","MSHT",0,"MLZ")
xvln 'qn;5
^W1REP("E","MSHT",0,"MLZ","FILE")
^NAME
^W1REP("E","MSHT",0,"MLZ","M2")
S MLZ1=$$^P1NAME(MLZ)
^W1REP("E","MSHT",0,"MLZ","OUT")
MLZ1
^W1REP("E","MSHT",0,"MLZ1")
xvln my;12H
^W1REP("E","MSHT",0,"MLZ1","SH")
1
^W1REP("E","MSHT",0,"PSL")
gily 'qn;5
^W1REP("E","MSHT",0,"PSL","FILE")
^P1SL
^W1REP("E","MSHT",0,"PSL","OUT")
PSL1
^W1REP("E","MSHT",0,"PSL1")
gily my;12H
^W1REP("E","MSHT",0,"PSL1","SH")
1
^W1REP("E","MSHT",0,"TRH")
jix`z;8D
^W1REP("E","MSHT",0,"TRH","SH")
1
^W1REP("E","MSHT",0,"x1")
melyzl;8,2
^W1REP("E","MSHT",0,"x2")
onefn;8,2
^W1REP("E","MSHT",0,"x3")
wiy;8,2
^W1REP("E","MSHT",0,"x4")
`"k;8,2
^W1REP("E","MSHT",0,"x5")
dtwd;8,2
^W1REP("E","MSHT",0,"x6")
yelz;8,2
^W1REP("E","MSHT",0,"x7")
tih;7,2
^W1REP("E","MSHT",0,"x8")
;,
^W1REP("E","MSHT","COD")
PSL*PSL1*TRH*HZM*x1*x2*x3*x4*x5*x6
^W1REP("E","MSHT","CT")
0*2*0
^W1REP("E","MSHT","FLD")
PSL*TRH*HZM*x1*x2*x3*x4*x5*x6
^W1REP("E","MSHT","FLD0")
**-******
^W1REP("E","MSHT","GLOB1")
^P1H
^W1REP("E","MSHT","GLOB2")
^P1H(DATH,HZM)
^W1REP("E","MSHT","LPT")
B
^W1REP("E","MSHT","MIUN")
2*1*3
^W1REP("E","MSHT","QUERY","fkexn","CT")
0*2*0
^W1REP("E","MSHT","QUERY","fkexn","FLD0")
**-******
^W1REP("E","MSHT","QUERY","fkexn","MIUN")
2*1*3
^W1REP("E","MSHT","QUERY","fkexn","SIK0")
0*1*0
^W1REP("E","MSHT","QUERY","hxetn","CT")
1*0*0
^W1REP("E","MSHT","QUERY","hxetn","FLD0")

^W1REP("E","MSHT","QUERY","hxetn","MIUN")
1*2*3
^W1REP("E","MSHT","QUERY","hxetn","SIK0")
1*0*0
^W1REP("E","MSHT","SIK")
1*1*1*1*1*1*1*
^W1REP("E","MSHT","SIK0")
0*1*0
^W1REP("E","MSHT","US",-1)
D DATH^P1MSHT
^W1REP("E","MSHT","US",1)
D DATH^P1MSHT
^W1REP("E","MSHT","US",2)
D HZM^P1MSHT
^W1REP("E","MZP")
mihixt itl mixvln g"ec
^W1REP("E","MZP",0,"DAT")
jix`z;8D
^W1REP("E","MZP",0,"DAT","SH")
1
^W1REP("E","MZP",0,"HZM")
dpnfd;7
^W1REP("E","MZP",0,"HZM","SH")
1
^W1REP("E","MZP",0,"MLZ")
xvln 'qn;8
^W1REP("E","MZP",0,"MLZ","FILE")
^NAME
^W1REP("E","MZP",0,"MLZ","M2")
S MLZ1=$$^P1NAME(MLZ)
^W1REP("E","MZP",0,"MLZ","OUT")
MLZ1
^W1REP("E","MZP",0,"MLZ1")
xvln my;16H
^W1REP("E","MZP",0,"MLZ1","SH")
1
^W1REP("E","MZP",0,"PAR")
hixt 'qn;8
^W1REP("E","MZP",0,"PAR","FILE")
^PAR
^W1REP("E","MZP",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("E","MZP",0,"PAR","OUT")
PAR1
^W1REP("E","MZP",0,"PAR1")
hixt xe`z;20H
^W1REP("E","MZP",0,"PAR1","SH")
1
^W1REP("E","MZP",0,"x1")
zenk;5,0
^W1REP("E","MZP",0,"x2")
mekq;8,2
^W1REP("E","MZP",0,"x3")
dgpd;7,2
^W1REP("E","MZP",0,"x4")
k"dq;8,2
^W1REP("E","MZP",0,"x5")
;,
^W1REP("E","MZP","COD")
MLZ*MLZ1*DAT*HZM*PAR*PAR1*x1*x2*x3*x4
^W1REP("E","MZP","CT")
1*2*0*0
^W1REP("E","MZP","FLD")
MLZ*DAT*HZM*PAR*x1*x2*x3*x4
^W1REP("E","MZP","FLD0")
**-*****
^W1REP("E","MZP","GLOB1")
^P1MLZ
^W1REP("E","MZP","GLOB2")
^P1MLZ(HZM,MLZ,PAR)
^W1REP("E","MZP","LPT")
B
^W1REP("E","MZP","MIUN")
1*2*3*3
^W1REP("E","MZP","QUERY","hxetn","CT")
1*2*0*0
^W1REP("E","MZP","QUERY","hxetn","FLD0")

^W1REP("E","MZP","QUERY","hxetn","MIUN")
1*2*3*4
^W1REP("E","MZP","QUERY","hxetn","SIK0")
1*0*1*0
^W1REP("E","MZP","QUERY","mihixt itl fkexn","CT")
1*2*0*0
^W1REP("E","MZP","QUERY","mihixt itl fkexn","FLD0")
**-*****
^W1REP("E","MZP","QUERY","mihixt itl fkexn","MIUN")
1*2*3*3
^W1REP("E","MZP","QUERY","mihixt itl fkexn","SIK0")
1*0*1*0
^W1REP("E","MZP","SIK")
1*1*1*1*
^W1REP("E","MZP","SIK0")
1*0*1*0
^W1REP("E","MZP","US",-1)
D DAT^P1MZP
^W1REP("E","MZP","US",1)
D DAT^P1MZP
^W1REP("E","MZP","US",3)
D PAR^P1MZP
^W1REP("E","MZPR")
mixvln itl mihixt g"ec
^W1REP("E","MZPR",0,"MLZR")
xvln;5.
^W1REP("E","MZPR",0,"MLZR","FILE")
^NAME
^W1REP("E","MZPR",0,"MLZR","M2")
S MLZR1=$$^P1NAME(MLZR)
^W1REP("E","MZPR",0,"MLZR","OUT")
MLZR1
^W1REP("E","MZPR",0,"MLZR1")
xvln my;12H
^W1REP("E","MZPR",0,"MLZR1","SH")
1
^W1REP("E","MZPR",0,"PAR")
hixt;8
^W1REP("E","MZPR",0,"PAR","FILE")
^PAR
^W1REP("E","MZPR",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("E","MZPR",0,"PAR","OUT")
PAR1
^W1REP("E","MZPR",0,"PAR1")
hixt xe`z;20H
^W1REP("E","MZPR",0,"PAR1","SH")
0
^W1REP("E","MZPR",0,"SUGP")
hixt beq;3
^W1REP("E","MZPR",0,"SUGP","FILE")
^PARSUG
^W1REP("E","MZPR",0,"SUGP","OUT")
SUGP1
^W1REP("E","MZPR",0,"SUGP1")
beq xe`z;10H
^W1REP("E","MZPR",0,"SUGP1","SH")
1
^W1REP("E","MZPR",0,"x1")
zenk;5,0
^W1REP("E","MZPR",0,"x2")
hixtl dgpd;10,2
^W1REP("E","MZPR",0,"x3")
ehp mekq;10,2
^W1REP("E","MZPR",0,"x4")
;,
^W1REP("E","MZPR","COD")
MLZR*MLZR1*SUGP*SUGP1*PAR*PAR1*x1*x2*x3
^W1REP("E","MZPR","CT")
1*2*0*0*0*0*0
^W1REP("E","MZPR","FLD")
MLZR*SUGP*PAR*x1*x2*x3
^W1REP("E","MZPR","FLD0")
******
^W1REP("E","MZPR","GLOB1")
^VRM(PRTN)
^W1REP("E","MZPR","GLOB2")
^VRM(PRTN,MLZR,SUGP,PAR)
^W1REP("E","MZPR","LPT")
S
^W1REP("E","MZPR","MIUN")
1*2*3*4*2*0*0
^W1REP("E","MZPR","QUERY","mihixt itl mixvln","CT")
1*2*0*0*0*0*0
^W1REP("E","MZPR","QUERY","mihixt itl mixvln","FLD0")
******
^W1REP("E","MZPR","QUERY","mihixt itl mixvln","MIUN")
1*2*3*4*2*0*0
^W1REP("E","MZPR","QUERY","mihixt itl mixvln","SIK0")
1*0*0*0*0*0*0
^W1REP("E","MZPR","QUERY","mixvln itl mihixt","CT")
0*2*0*0*0*0*0
^W1REP("E","MZPR","QUERY","mixvln itl mihixt","FLD0")
*****
^W1REP("E","MZPR","QUERY","mixvln itl mihixt","MIUN")
3*1*2*4*2*0*0
^W1REP("E","MZPR","QUERY","mixvln itl mihixt","SIK0")
0*1*1*0*0*0*0
^W1REP("E","MZPR","SHP","KOD")
P1DMZPR
^W1REP("E","MZPR","SHP","PROG")
S MAS(5)=MEDAT,MAS(10)=ADDAT
^W1REP("E","MZPR","SIK")
1*1*1*
^W1REP("E","MZPR","SIK0")
1*0*0*0*0*0*0
^W1REP("E","MZPR","US",4)
D PAR^P1DMZPR
^W1REP("E","MZPS")
zerye mixvln itl mihixt g"ec
^W1REP("E","MZPS",0,"MLZR")
xvln;5.
^W1REP("E","MZPS",0,"MLZR","FILE")
^NAME
^W1REP("E","MZPS",0,"MLZR","M2")
S MLZR1=$$^P1NAME(MLZR)
^W1REP("E","MZPS",0,"MLZR","OUT")
MLZR1
^W1REP("E","MZPS",0,"MLZR1")
xvln my;12H
^W1REP("E","MZPS",0,"MLZR1","SH")
1
^W1REP("E","MZPS",0,"PAR")
hixt;8
^W1REP("E","MZPS",0,"PAR","FILE")
^PAR
^W1REP("E","MZPS",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("E","MZPS",0,"PAR","OUT")
PAR1
^W1REP("E","MZPS",0,"PAR1")
hixt xe`z;20H
^W1REP("E","MZPS",0,"PAR1","SH")
1
^W1REP("E","MZPS",0,"SHAA")
dry;5
^W1REP("E","MZPS",0,"SHAA","SH")
1
^W1REP("E","MZPS",0,"SHAA1")
dry;7
^W1REP("E","MZPS",0,"SHAA1","SH")
1
^W1REP("E","MZPS",0,"SUGP")
hixt beq;3
^W1REP("E","MZPS",0,"SUGP","FILE")
^PARSUG
^W1REP("E","MZPS",0,"SUGP","OUT")
SUGP1
^W1REP("E","MZPS",0,"SUGP1")
beq xe`z;10H
^W1REP("E","MZPS",0,"SUGP1","SH")
1
^W1REP("E","MZPS",0,"x1")
zenk;5,0
^W1REP("E","MZPS",0,"x2")
hixtl dgpd;10,2
^W1REP("E","MZPS",0,"x3")
ehp mekq;10,2
^W1REP("E","MZPS",0,"x4")
;,
^W1REP("E","MZPS","COD")
MLZR*MLZR1*SHAA1*SUGP*SUGP1*PAR*PAR1*x1*x2*x3
^W1REP("E","MZPS","CT")
1*2*0*0*0*0*0
^W1REP("E","MZPS","FLD")
MLZR*SHAA1*SUGP*PAR*x1*x2*x3
^W1REP("E","MZPS","FLD0")
*-*****
^W1REP("E","MZPS","GLOB1")
^VRM(PRTN)
^W1REP("E","MZPS","GLOB2")
^VRM(PRTN,MLZR,SHAA,SUGP,PAR)
^W1REP("E","MZPS","LPT")
S
^W1REP("E","MZPS","MIUN")
1*2*2*3*2*0*0
^W1REP("E","MZPS","SHP","KOD")
P1DMZPRS
^W1REP("E","MZPS","SHP","PROG")
S MAS(5)=MEDAT,MAS(10)=ADDAT,MAS(15)=MESHAA1,MAS(20)=ADSHAA1
^W1REP("E","MZPS","SIK")
1*1*1*
^W1REP("E","MZPS","SIK0")
1*1*0*0*0*0*0
^W1REP("E","MZPS","US",3)
D SHAA^P1DMZPRS
^W1REP("E","MZPS","US",5)
D PAR^P1DMZPRS
^W1REP("E","OTH")
OTH zepnfd g"ec
^W1REP("E","OTH",0,"HB")
zipeayg;8
^W1REP("E","OTH",0,"HZM")
dpnfd;5
^W1REP("E","OTH",0,"HZM","SH")
1
^W1REP("E","OTH",0,"LKH")
gewl 'qn;10
^W1REP("E","OTH",0,"LKH","FILE")
^LKH
^W1REP("E","OTH",0,"LKH","OUT")
LKH1
^W1REP("E","OTH",0,"LKH1")
gewl my;20H
^W1REP("E","OTH",0,"MKBL")
xvln 'qn;8
^W1REP("E","OTH",0,"MKBL","M2")
S MKBL1=$$^P1NAME(MKBL)
^W1REP("E","OTH",0,"MKBL","OUT")
MKBL1
^W1REP("E","OTH",0,"MKBL1")
xvln my;12H
^W1REP("E","OTH",0,"MKBL1","SH")
0
^W1REP("E","OTH",0,"MLZR")
xvln 'qn;5
^W1REP("E","OTH",0,"MLZR",2)
I MLZR S MLZR1=$G(^NAME(MLZR,1))
^W1REP("E","OTH",0,"MLZR","OUT")
MLZR1
^W1REP("E","OTH",0,"MLZR1")
xvln my;12H
^W1REP("E","OTH",0,"MLZR1","SH")
1
^W1REP("E","OTH",0,"NAME")
gewl my;12H
^W1REP("E","OTH",0,"NAME","SH")
1
^W1REP("E","OTH",0,"NCAB")
zipeayg;6
^W1REP("E","OTH",0,"NCAB","SH")
0
^W1REP("E","OTH",0,"NMB")
ogley;5
^W1REP("E","OTH",0,"NMB","SH")
1
^W1REP("E","OTH",0,"PSL")
gily cew;3
^W1REP("E","OTH",0,"PSL","FILE")
^P1SL
^W1REP("E","OTH",0,"PSL","OUT")
PSL1
^W1REP("E","OTH",0,"PSL1")
gily my;10H
^W1REP("E","OTH",0,"PSL1","SH")
1
^W1REP("E","OTH",0,"SHAA")
dry;5
^W1REP("E","OTH",0,"SHAA","SH")
1
^W1REP("E","OTH",0,"SL")
gily cew;5
^W1REP("E","OTH",0,"SL","FILE")
^P1SL
^W1REP("E","OTH",0,"SL","OUT")
SL1
^W1REP("E","OTH",0,"SL1")
gily my;12H
^W1REP("E","OTH",0,"SUGT")
melyz beq;9
^W1REP("E","OTH",0,"SUGT","SH")
1
^W1REP("E","OTH",0,"TRH")
jix`z;8D
^W1REP("E","OTH",0,"TRH","SH")
1
^W1REP("E","OTH",0,"TS")
melyzl;8
^W1REP("E","OTH",0,"TSHL")
melyzl;8
^W1REP("E","OTH",0,"TSHL","OUT")
TSHL
^W1REP("E","OTH",0,"x1")
dgpd iptl;9,2
^W1REP("E","OTH",0,"x2")
dgpd;9,2
^W1REP("E","OTH",0,"x3")
dgpd ixg`;9,2
^W1REP("E","OTH",0,"x4")
;,
^W1REP("E","OTH","COD")
NMB*MKBL*MKBL1*TRH*SHAA*HZM*x1*x2*x3
^W1REP("E","OTH","CT")
0*0*0*0*0*0*0
^W1REP("E","OTH","FLD")
NMB*MKBL*TRH*SHAA*HZM*x1*x2*x3
^W1REP("E","OTH","FLD0")
**-*-****
^W1REP("E","OTH","GLOB1")
^P1H
^W1REP("E","OTH","GLOB2")
^P1H(DATH,HZM)
^W1REP("E","OTH","LPT")
S
^W1REP("E","OTH","MIUN")
1*2*3*4*3*6*0
^W1REP("E","OTH","SIK")
1*1*1*
^W1REP("E","OTH","SIK0")
1*1*0*0*0*0*0
^W1REP("E","OTH","US",0)
D HZM^P1OTH
^W1REP("E","OTH","US",1)
D TRH^P1OTH
^W1REP("E","OTH","US",2)
D HZM^P1OTH
^W1REP("E","P1Z")
Z fekix
^W1REP("E","P1Z",0,"TRH")
jix`z;8D
^W1REP("E","P1Z",0,"TRH","SH")
0
^W1REP("E","P1Z",0,"x1")
onefn;8,2
^W1REP("E","P1Z",0,"x10")
dtwd;8,2
^W1REP("E","P1Z",0,"x11")
n"rn;8,2
^W1REP("E","P1Z",0,"x12")
;,
^W1REP("E","P1Z",0,"x2")
wiy;8,2
^W1REP("E","P1Z",0,"x3")
hxk`xyi;8,2
^W1REP("E","P1Z",0,"x4")
dfie;8,2
^W1REP("E","P1Z",0,"x5")
qxpiic;8,2
^W1REP("E","P1Z",0,"x6")
AM.EX.;8,2
^W1REP("E","P1Z",0,"x7")
`"k k"dq;8,2
^W1REP("E","P1Z",0,"x8")
tih;8,2
^W1REP("E","P1Z",0,"x9")
oeict k"dq;10,2
^W1REP("E","P1Z","COD")
TRH*x1*x2*x3*x4*x5*x6*x7*x8*x9*x10*x11
^W1REP("E","P1Z","CT")

^W1REP("E","P1Z","FLD")
TRH*x1*x2*x3*x4*x5*x6*x7*x8*x9*x10*x11
^W1REP("E","P1Z","FLD0")
*******-**-**-
^W1REP("E","P1Z","GLOB1")
^TEMP($P)
^W1REP("E","P1Z","GLOB2")
^TEMP($P,I)
^W1REP("E","P1Z","LPT")
B
^W1REP("E","P1Z","MIUN")
1
^W1REP("E","P1Z","SIK")
1*1*1*1*1*1*1*1*1*1*1*
^W1REP("E","P1Z","SIK0")

^W1REP("E","P1Z","US",2)
D Z^P1Z
^W1REP("E","PAR")
mihixt gec
^W1REP("E","PAR",0,"DAT")
jix`z;8D
^W1REP("E","PAR",0,"PAR")
hixt cew;4
^W1REP("E","PAR",0,"PAR",2)
S PAR1=$P($G(^PAR(PAR)),"**")
^W1REP("E","PAR",0,"PAR","OUT")
PAR1
^W1REP("E","PAR",0,"PAR1")
hixt xe`z;20H
^W1REP("E","PAR",0,"x1")
zenk;6,0
^W1REP("E","PAR",0,"x2")
mekq;8,2
^W1REP("E","PAR",0,"x3")
xign;7,2
^W1REP("E","PAR",0,"x4")
;,
^W1REP("E","PAR","COD")
DAT*PAR*PAR1*x1*x2*x3
^W1REP("E","PAR","CT")
0*0
^W1REP("E","PAR","FLD")
DAT*PAR*x1*x2*x3
^W1REP("E","PAR","GLOB1")
^PLUTOT
^W1REP("E","PAR","GLOB2")
^PLUTOT(DAT,MRK,PAR)
^W1REP("E","PAR","LPT")
B
^W1REP("E","PAR","MIUN")
2*1
^W1REP("E","PAR","SHP","KOD")
PAR
^W1REP("E","PAR","SIK")
1*1*0*
^W1REP("E","PAR","SIK0")
1*1
^W1REP("E","PAR","US",-1)
B  S x1=$P(@GLOB,"*"),x2=$P(@GLOB,"*",2),x3=$P(@GLOB,"*",3)
^W1REP("E","PAR","US",3)
D PAR^P1DP
^W1REP("E","PARK")
zeveaw itl mihixt zxikn gec
^W1REP("E","PARK",0,"PAR")
hixt;8
^W1REP("E","PARK",0,"PAR","FILE")
^PAR
^W1REP("E","PARK",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("E","PARK",0,"PAR","OUT")
PAR1
^W1REP("E","PARK",0,"PAR1")
hixt xe`z;20H
^W1REP("E","PARK",0,"PAR1","SH")
1
^W1REP("E","PARK",0,"SUGP")
dveaw;5
^W1REP("E","PARK",0,"SUGP","FILE")
^PARSUG
^W1REP("E","PARK",0,"SUGP","OUT")
SUGP1
^W1REP("E","PARK",0,"SUGP1")
dveaw xe`z;14H
^W1REP("E","PARK",0,"SUGP1","SH")
1
^W1REP("E","PARK",0,"TRH")
jix`z;8D
^W1REP("E","PARK",0,"TRH","SH")
1
^W1REP("E","PARK",0,"x1")
zenk;5,0
^W1REP("E","PARK",0,"x2")
oexg` xign;7,2
^W1REP("E","PARK",0,"x3")
mekq;8,2
^W1REP("E","PARK",0,"x4")
dgpd;7,2
^W1REP("E","PARK",0,"x5")
k"dq;9,2
^W1REP("E","PARK",0,"x6")
;,
^W1REP("E","PARK","COD")
SUGP*SUGP1*PAR*PAR1*TRH*x1*x2*x3*x4*x5
^W1REP("E","PARK","CT")
2*0
^W1REP("E","PARK","FLD")
SUGP*PAR*TRH*x1*x2*x3*x4*x5
^W1REP("E","PARK","FLD0")
**-*****
^W1REP("E","PARK","GLOB1")
^PLUTOT
^W1REP("E","PARK","GLOB2")
^PLUTOT(DAT,MRK,PAR)
^W1REP("E","PARK","LPT")
B
^W1REP("E","PARK","MIUN")
1*2
^W1REP("E","PARK","SIK")
1**1*1*1*
^W1REP("E","PARK","SIK0")
1*0
^W1REP("E","PARK","US",-1)
D DAT^P1DPARK
^W1REP("E","PARK","US",1)
D DAT^P1DPARK
^W1REP("E","PARK","US",3)
D PAR^P1DPARK
^W1REP("E","PARS")
zery itl mihixt g"ec
^W1REP("E","PARS",0,"DAT")
;0
^W1REP("E","PARS",0,"DAT","SH")
1
^W1REP("E","PARS",0,"DEP")
dwlgn;5
^W1REP("E","PARS",0,"DEP","FILE")
^DEP
^W1REP("E","PARS",0,"DEP","OUT")
DEP1
^W1REP("E","PARS",0,"DEP","SET")
0
^W1REP("E","PARS",0,"DEP1")
dwlgn my;12H
^W1REP("E","PARS",0,"DEP1","SET")
0
^W1REP("E","PARS",0,"DEP1","SH")
1
^W1REP("E","PARS",0,"PAR")
hixt;8
^W1REP("E","PARS",0,"PAR","FILE")
^PAR
^W1REP("E","PARS",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("E","PARS",0,"PAR","OUT")
PAR1
^W1REP("E","PARS",0,"PAR","SET")
1
^W1REP("E","PARS",0,"PAR1")
hixt xe`z;20H
^W1REP("E","PARS",0,"PAR1","SET")
0
^W1REP("E","PARS",0,"PAR1","SH")
0
^W1REP("E","PARS",0,"SHAA")
dry;5
^W1REP("E","PARS",0,"SHAA","SH")
1
^W1REP("E","PARS",0,"SHAA1")
dry;6
^W1REP("E","PARS",0,"SHAA1","SET")
0
^W1REP("E","PARS",0,"SHAA1","SH")
1
^W1REP("E","PARS",0,"SUGP")
dveaw;5
^W1REP("E","PARS",0,"SUGP","FILE")
^PARSUG
^W1REP("E","PARS",0,"SUGP","OUT")
SUGP1
^W1REP("E","PARS",0,"SUGP","SET")
0
^W1REP("E","PARS",0,"SUGP1")
dveaw xe`z;11H
^W1REP("E","PARS",0,"SUGP1","SET")
0
^W1REP("E","PARS",0,"SUGP1","SH")
1
^W1REP("E","PARS",0,"TRH")
jix`z;8D
^W1REP("E","PARS",0,"TRH","SET")
0
^W1REP("E","PARS",0,"TRH","SH")
1
^W1REP("E","PARS",0,"x1")
zenk;6,0
^W1REP("E","PARS",0,"x2")
mekq;9,2
^W1REP("E","PARS",0,"x3")
dgpd;8,2
^W1REP("E","PARS",0,"x4")
k"dq;9,2
^W1REP("E","PARS",0,"x5")
;,
^W1REP("E","PARS","COD")
DEP*DEP1*SHAA1*TRH*SUGP*SUGP1*PAR*PAR1*x1*x2*x3*x4
^W1REP("E","PARS","CT")
2*2*2*2*0
^W1REP("E","PARS","FLD")
DEP*SHAA1*TRH*SUGP*PAR*x1*x2*x3*x4
^W1REP("E","PARS","FLD0")
**-******
^W1REP("E","PARS","GLOB1")
^PLUTOT
^W1REP("E","PARS","GLOB2")
^PLUTOT(DAT,MRK,PAR,SHAA)
^W1REP("E","PARS","LPT")
B
^W1REP("E","PARS","MIUN")
2*1*2*3*4
^W1REP("E","PARS","QUERY",".mihixte zery itl hxetn","CT")
2*2*2*2*0
^W1REP("E","PARS","QUERY",".mihixte zery itl hxetn","FLD0")
**-******
^W1REP("E","PARS","QUERY",".mihixte zery itl hxetn","MIUN")
2*1*2*3*4
^W1REP("E","PARS","QUERY",".mihixte zery itl hxetn","SIK0")
1*1*1*1*0
^W1REP("E","PARS","QUERY",".zerye mihixt itl hxetn","CT")
1*1*2*2*0
^W1REP("E","PARS","QUERY",".zerye mihixt itl hxetn","FLD0")
**-******
^W1REP("E","PARS","QUERY",".zerye mihixt itl hxetn","MIUN")
1*2*2*3*4
^W1REP("E","PARS","QUERY",".zerye mihixt itl hxetn","SIK0")
1*1*1*1*0
^W1REP("E","PARS","QUERY","fkexn","CT")
1*0*2*2*0
^W1REP("E","PARS","QUERY","fkexn","FLD0")
-**-*-*-*-***
^W1REP("E","PARS","QUERY","fkexn","MIUN")
1*1*1*2*3
^W1REP("E","PARS","QUERY","fkexn","SIK0")
1*0*1*1*0
^W1REP("E","PARS","QUERY","fkexn mihixt itl g""ec","CT")
1*0*2*2*0
^W1REP("E","PARS","QUERY","fkexn mihixt itl g""ec","FLD0")
*-*-******
^W1REP("E","PARS","QUERY","fkexn mihixt itl g""ec","MIUN")
1*2*1*2*3
^W1REP("E","PARS","QUERY","fkexn mihixt itl g""ec","SIK0")
1*0*1*1*0
^W1REP("E","PARS","QUERY","mikix`z itl hxetn","CT")
1*1*2*2*0
^W1REP("E","PARS","QUERY","mikix`z itl hxetn","FLD0")
*******
^W1REP("E","PARS","QUERY","mikix`z itl hxetn","MIUN")
1*2*3*4*5
^W1REP("E","PARS","QUERY","mikix`z itl hxetn","SIK0")
1*1*1*1*0
^W1REP("E","PARS","SHP","KOD")
PARS
^W1REP("E","PARS","SHP","PROG")
S MAS(5)=$$^%L1DC(METRH,1),MAS(10)=$$^%L1DC(ADTRH,1),MAS(15)=MESHAA1#24,MAS(20)=$S(ADSHAA1<40:ADSHAA1#24,1:ADSHAA1)
^W1REP("E","PARS","SIK")
1*1*1*1*
^W1REP("E","PARS","SIK0")
1*1*1*1*0
^W1REP("E","PARS","US",-1)
D DAT^P1DPARS
^W1REP("E","PARS","US",1)
D DAT^P1DPARS
^W1REP("E","PARS","US",3)
D PAR^P1DPARS
^W1REP("E","PARS","US",4)
D SHAA^P1DPARS
^W1REP("E","PRER")
mihixt jxr g"ec
^W1REP("E","PRER",0,"DEP")
dwlgn;5
^W1REP("E","PRER",0,"DEP","FILE")
^DEP
^W1REP("E","PRER",0,"DEP","OUT")
DEP1
^W1REP("E","PRER",0,"DEP","SET")
0
^W1REP("E","PRER",0,"DEP1")
dwlgn my;15H
^W1REP("E","PRER",0,"DEP1","SET")
0
^W1REP("E","PRER",0,"DEP1","SH")
1
^W1REP("E","PRER",0,"HB")
zipeayg;8
^W1REP("E","PRER",0,"HZM")
dpnfd;7
^W1REP("E","PRER",0,"HZM","SET")
1
^W1REP("E","PRER",0,"HZM","SH")
1
^W1REP("E","PRER",0,"LKH")
gewl 'qn;10
^W1REP("E","PRER",0,"LKH","FILE")
^LKH
^W1REP("E","PRER",0,"LKH","OUT")
LKH1
^W1REP("E","PRER",0,"LKH1")
gewl my;20H
^W1REP("E","PRER",0,"MRK")
sipq;4
^W1REP("E","PRER",0,"MRK","FILE")
^["MLY"]YZRN
^W1REP("E","PRER",0,"MRK","OUT")
MRK1
^W1REP("E","PRER",0,"MRK1")
sipq my;15H
^W1REP("E","PRER",0,"MRK1","SH")
1
^W1REP("E","PRER",0,"NAME")
gewl my;12H
^W1REP("E","PRER",0,"NAME","SH")
1
^W1REP("E","PRER",0,"NCAB")
zipeayg;6
^W1REP("E","PRER",0,"NCAB","SH")
0
^W1REP("E","PRER",0,"NMB")
gewl xtqn;10
^W1REP("E","PRER",0,"NMB","FILE")
^LKH
^W1REP("E","PRER",0,"NMB","OUT")
NAME
^W1REP("E","PRER",0,"PAR")
hixt 'qn;8
^W1REP("E","PRER",0,"PAR","FILE")
^PAR
^W1REP("E","PRER",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("E","PRER",0,"PAR","OUT")
PAR1
^W1REP("E","PRER",0,"PAR","SET")
1
^W1REP("E","PRER",0,"PAR1")
hixt xe`z;16H
^W1REP("E","PRER",0,"PAR1","SET")
0
^W1REP("E","PRER",0,"PAR1","SH")
1
^W1REP("E","PRER",0,"PSL")
gily cew;3
^W1REP("E","PRER",0,"PSL","FILE")
^P1SL
^W1REP("E","PRER",0,"PSL","OUT")
PSL1
^W1REP("E","PRER",0,"PSL1")
gily my;10H
^W1REP("E","PRER",0,"PSL1","SH")
1
^W1REP("E","PRER",0,"SHAA")
dryl;7
^W1REP("E","PRER",0,"SHAA","SH")
1
^W1REP("E","PRER",0,"SHL")
ogley;3
^W1REP("E","PRER",0,"SHL","SET")
1
^W1REP("E","PRER",0,"SHL","SH")
1
^W1REP("E","PRER",0,"SL")
gily cew;5
^W1REP("E","PRER",0,"SL","FILE")
^P1SL
^W1REP("E","PRER",0,"SL","OUT")
SL1
^W1REP("E","PRER",0,"SL1")
gily my;12H
^W1REP("E","PRER",0,"SUGL")
gewl beq;8
^W1REP("E","PRER",0,"SUGL","FILE")
^SUGL
^W1REP("E","PRER",0,"SUGL","OUT")
SUGL1
^W1REP("E","PRER",0,"SUGL1")
gewl beq xe`z;15H
^W1REP("E","PRER",0,"SUGL1","SH")
1
^W1REP("E","PRER",0,"SUGP")
mihixt zveaw;12
^W1REP("E","PRER",0,"SUGP","FILE")
^PARSUG
^W1REP("E","PRER",0,"SUGP","OUT")
SUGP1
^W1REP("E","PRER",0,"SUGP","SET")
0
^W1REP("E","PRER",0,"SUGP1")
mihixt zveaw my;15H
^W1REP("E","PRER",0,"SUGP1","SET")
0
^W1REP("E","PRER",0,"SUGP1","SH")
1
^W1REP("E","PRER",0,"SUGS")
ogley beq;5
^W1REP("E","PRER",0,"SUGS","FILE")
^SUGS
^W1REP("E","PRER",0,"SUGS","OUT")
SUGS1
^W1REP("E","PRER",0,"SUGS","SET")
0
^W1REP("E","PRER",0,"SUGS1")
'ley beq xe`z;12
^W1REP("E","PRER",0,"SUGS1","OUT")
1
^W1REP("E","PRER",0,"SUGS1","SET")
0
^W1REP("E","PRER",0,"SUGT")
melyz beq;5
^W1REP("E","PRER",0,"SUGT","SH")
1
^W1REP("E","PRER",0,"TRH")
jix`z;8D
^W1REP("E","PRER",0,"TRH","M2")
S TRH=$ZD(DT,3)
^W1REP("E","PRER",0,"TRH","SET")
0
^W1REP("E","PRER",0,"TRH","SH")
1
^W1REP("E","PRER",0,"TRH1")
YYYYMMDD;8
^W1REP("E","PRER",0,"TRH1","SH")
1
^W1REP("E","PRER",0,"TS")
melyzl;8
^W1REP("E","PRER",0,"TSHL")
melyzl;8
^W1REP("E","PRER",0,"TSHL","OUT")
TSHL
^W1REP("E","PRER",0,"x1")
zenk;4,0
^W1REP("E","PRER",0,"x2")
mekq;8,2
^W1REP("E","PRER",0,"x3")
`ln xign;8,2
^W1REP("E","PRER",0,"x4")
yxtd;8,2
^W1REP("E","PRER",0,"x5")
;,
^W1REP("E","PRER","COD")
TRH*SUGS*SUGS1*DEP*DEP1*SUGP*SUGP1*PAR*PAR1*HZM*x1*x2*x3*x4
^W1REP("E","PRER","CT")
1*1*1*2*0*0*1*2*0*0
^W1REP("E","PRER","FLD")
TRH*SUGS*DEP*SUGP*PAR*HZM*x1*x2*x3*x4
^W1REP("E","PRER","FLD0")
*******
^W1REP("E","PRER","GLOB1")
^VRM($J)
^W1REP("E","PRER","GLOB2")
^VRM($J,DT,HZM,PAR)
^W1REP("E","PRER","LPT")
B
^W1REP("E","PRER","MIUN")
1*2*3*4*5*6*3*4*8*5
^W1REP("E","PRER","MIUN","PROG")
TRH^P1PRER
^W1REP("E","PRER","QUERY","fkexn iztewz zewlgne ogley ibeq itl","CT")
0*1*1*2*0*0*1*2*0*0
^W1REP("E","PRER","QUERY","fkexn iztewz zewlgne ogley ibeq itl","FLD0")
*****-**
^W1REP("E","PRER","QUERY","fkexn iztewz zewlgne ogley ibeq itl","MIUN")
5*1*2*3*4*6*3*4*8*5
^W1REP("E","PRER","QUERY","fkexn iztewz zewlgne ogley ibeq itl","SIK0")
0*1*1*1*0*0*0*0*0*0
^W1REP("E","PRER","QUERY","fkexn mihixt zeveawe zewlgn itl","CT")
0*0*1*2*0*0*1*2*0*0
^W1REP("E","PRER","QUERY","fkexn mihixt zeveawe zewlgn itl","FLD0")
*-****-**
^W1REP("E","PRER","QUERY","fkexn mihixt zeveawe zewlgn itl","MIUN")
4*4*1*2*3*5*2*3*5*6
^W1REP("E","PRER","QUERY","fkexn mihixt zeveawe zewlgn itl","SIK0")
0*1*1*1*0*0*1*1*1*0
^W1REP("E","PRER","QUERY","fkexn zewlgne ogley ibeq , mikix`z itl","CT")
1*1*1*2*0*0*1*2*0*0
^W1REP("E","PRER","QUERY","fkexn zewlgne ogley ibeq , mikix`z itl","FLD0")
*****-**
^W1REP("E","PRER","QUERY","fkexn zewlgne ogley ibeq , mikix`z itl","MIUN")
1*2*3*4*5*6*3*4*8*5
^W1REP("E","PRER","QUERY","fkexn zewlgne ogley ibeq , mikix`z itl","SIK0")
1*1*1*1*0*0*0*0*0*0
^W1REP("E","PRER","QUERY","hxetn iztewz zewlgne ogley ibeq itl","CT")
0*1*1*2*0*0*1*2*0*0
^W1REP("E","PRER","QUERY","hxetn iztewz zewlgne ogley ibeq itl","FLD0")
*******
^W1REP("E","PRER","QUERY","hxetn iztewz zewlgne ogley ibeq itl","MIUN")
5*1*2*3*4*6*3*4*8*5
^W1REP("E","PRER","QUERY","hxetn iztewz zewlgne ogley ibeq itl","SIK0")
0*1*1*1*0*0*0*0*0*0
^W1REP("E","PRER","QUERY","hxetn mihixt zeveawe zewlgn itl","CT")
0*0*1*2*0*0*1*2*0*0
^W1REP("E","PRER","QUERY","hxetn mihixt zeveawe zewlgn itl","FLD0")
*-******
^W1REP("E","PRER","QUERY","hxetn mihixt zeveawe zewlgn itl","MIUN")
4*4*1*2*3*5*2*3*5*6
^W1REP("E","PRER","QUERY","hxetn mihixt zeveawe zewlgn itl","SIK0")
0*1*1*1*0*0*1*1*1*0
^W1REP("E","PRER","QUERY","hxetn zewlgne ogley ibeq , mikix`z itl","CT")
1*1*1*2*0*0*1*2*0*0
^W1REP("E","PRER","QUERY","hxetn zewlgne ogley ibeq , mikix`z itl","FLD0")
*******
^W1REP("E","PRER","QUERY","hxetn zewlgne ogley ibeq , mikix`z itl","MIUN")
1*2*3*4*5*6*3*4*8*5
^W1REP("E","PRER","QUERY","hxetn zewlgne ogley ibeq , mikix`z itl","SIK0")
1*1*1*1*0*0*0*0*0*0
^W1REP("E","PRER","SIK")
1*1**1*
^W1REP("E","PRER","SIK0")
1*1*1*1*0*0*0*0*0*0
^W1REP("E","PRER","US",2)
D DT^P1PRER
^W1REP("E","PRER","US",3)
D HZM1^P1PRER
^W1REP("E","PRER","US",4)
D PAR^P1PRER
^W1REP("E","PRER","US",5)
D PAR^P1PRBT
^W1REP("E","PRER","US",6)
D PAR^P1PRPP
^W1REP("E","PRHZ")
zepnfd itl mihixt zxikn g"ec 
^W1REP("E","PRHZ",0,"HB")
zipeayg;8
^W1REP("E","PRHZ",0,"HZM")
dpnfd;7
^W1REP("E","PRHZ",0,"HZM","SET")
1
^W1REP("E","PRHZ",0,"HZM","SH")
1
^W1REP("E","PRHZ",0,"LKH")
gewl 'qn;10
^W1REP("E","PRHZ",0,"LKH","FILE")
^LKH
^W1REP("E","PRHZ",0,"LKH","OUT")
LKH1
^W1REP("E","PRHZ",0,"LKH1")
gewl my;20H
^W1REP("E","PRHZ",0,"LKHN")
gewl 'qn;11
^W1REP("E","PRHZ",0,"LKHN","FILE")
^LKH
^W1REP("E","PRHZ",0,"LKHN","OUT")
LKHN1
^W1REP("E","PRHZ",0,"LKHN","SET")
1
^W1REP("E","PRHZ",0,"LKHN1")
gewl my;14H
^W1REP("E","PRHZ",0,"LKHN1","SET")
0
^W1REP("E","PRHZ",0,"LKHN1","SH")
1
^W1REP("E","PRHZ",0,"NAME")
gewl my;12H
^W1REP("E","PRHZ",0,"NAME","SH")
1
^W1REP("E","PRHZ",0,"NCAB")
zipeayg;6
^W1REP("E","PRHZ",0,"NCAB","SH")
0
^W1REP("E","PRHZ",0,"NMB")
gewl xtqn;10
^W1REP("E","PRHZ",0,"NMB","FILE")
^LKH
^W1REP("E","PRHZ",0,"NMB","OUT")
NAME
^W1REP("E","PRHZ",0,"PAR")
hixt 'qn;8
^W1REP("E","PRHZ",0,"PAR","FILE")
^PAR
^W1REP("E","PRHZ",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("E","PRHZ",0,"PAR","OUT")
PAR1
^W1REP("E","PRHZ",0,"PAR","SET")
1
^W1REP("E","PRHZ",0,"PAR1")
hixt xe`z;16H
^W1REP("E","PRHZ",0,"PAR1","SET")
0
^W1REP("E","PRHZ",0,"PAR1","SH")
1
^W1REP("E","PRHZ",0,"PSL")
gily cew;3
^W1REP("E","PRHZ",0,"PSL","FILE")
^P1SL
^W1REP("E","PRHZ",0,"PSL","OUT")
PSL1
^W1REP("E","PRHZ",0,"PSL1")
gily my;10H
^W1REP("E","PRHZ",0,"PSL1","SH")
1
^W1REP("E","PRHZ",0,"SHAA")
dryl;7
^W1REP("E","PRHZ",0,"SHAA","SET")
1
^W1REP("E","PRHZ",0,"SHAA","SH")
1
^W1REP("E","PRHZ",0,"SL")
gily cew;5
^W1REP("E","PRHZ",0,"SL","FILE")
^P1SL
^W1REP("E","PRHZ",0,"SL","OUT")
SL1
^W1REP("E","PRHZ",0,"SL1")
gily my;12H
^W1REP("E","PRHZ",0,"SUGL")
zegewl zveaw;8
^W1REP("E","PRHZ",0,"SUGL","FILE")
^SUGL
^W1REP("E","PRHZ",0,"SUGL","OUT")
SUGL1
^W1REP("E","PRHZ",0,"SUGL","SET")
1
^W1REP("E","PRHZ",0,"SUGL1")
dveaw my;12H
^W1REP("E","PRHZ",0,"SUGL1","SET")
0
^W1REP("E","PRHZ",0,"SUGL1","SH")
1
^W1REP("E","PRHZ",0,"SUGT")
melyz beq;5
^W1REP("E","PRHZ",0,"SUGT","SH")
1
^W1REP("E","PRHZ",0,"TRH")
jix`z;8D
^W1REP("E","PRHZ",0,"TRH","M2")
S TRH=$ZD(DT,"DD.MM.YY")
^W1REP("E","PRHZ",0,"TRH","SET")
0
^W1REP("E","PRHZ",0,"TRH","SH")
1
^W1REP("E","PRHZ",0,"TS")
melyzl;8
^W1REP("E","PRHZ",0,"TSHL")
melyzl;8
^W1REP("E","PRHZ",0,"TSHL","OUT")
TSHL
^W1REP("E","PRHZ",0,"x1")
zenk;4,0
^W1REP("E","PRHZ",0,"x2")
mekq;8,2
^W1REP("E","PRHZ",0,"x3")
hixtl dgpd;8,2
^W1REP("E","PRHZ",0,"x4")
dgpd ixg`;8,2
^W1REP("E","PRHZ",0,"x5")
;,
^W1REP("E","PRHZ","COD")
TRH*SHAA*SUGL*SUGL1*LKHN*LKHN1*HZM*PAR*PAR1*x1*x2*x3*x4
^W1REP("E","PRHZ","CT")
0*0*0*0*0*2
^W1REP("E","PRHZ","FLD")
TRH*SHAA*SUGL*LKHN*HZM*PAR*x1*x2*x3*x4
^W1REP("E","PRHZ","FLD0")
**-*-******
^W1REP("E","PRHZ","GLOB1")
^VRM($J)
^W1REP("E","PRHZ","GLOB2")
^VRM($J,DT,SHAA,SUGL,LKHN,HZM,PAR)
^W1REP("E","PRHZ","LPT")
B
^W1REP("E","PRHZ","MIUN")
3*4*3*1*2*1
^W1REP("E","PRHZ","MIUN","PROG")
TRH^P1PRHZ
^W1REP("E","PRHZ","QUERY","(mihixt itl oein) hxetn","CT")
0*0*0*0*2*0
^W1REP("E","PRHZ","QUERY","(mihixt itl oein) hxetn","FLD0")
**-*-****
^W1REP("E","PRHZ","QUERY","(mihixt itl oein) hxetn","MIUN")
3*4*3*2*1*2
^W1REP("E","PRHZ","QUERY","(mihixt itl oein) hxetn","SIK0")
0*0*0*0*1*0
^W1REP("E","PRHZ","QUERY","(mikix`z itl oein) hxetn","CT")
2*0*0*0*0*0
^W1REP("E","PRHZ","QUERY","(mikix`z itl oein) hxetn","FLD0")
*-*-*-******
^W1REP("E","PRHZ","QUERY","(mikix`z itl oein) hxetn","MIUN")
1*3*1*3*2*4
^W1REP("E","PRHZ","QUERY","(mikix`z itl oein) hxetn","SIK0")
1*0*0*0*0*0
^W1REP("E","PRHZ","QUERY","(zepnfd itl oein) hxetn","CT")
0*0*0*0*0*2
^W1REP("E","PRHZ","QUERY","(zepnfd itl oein) hxetn","FLD0")
**-*-******
^W1REP("E","PRHZ","QUERY","(zepnfd itl oein) hxetn","MIUN")
3*4*3*1*2*1
^W1REP("E","PRHZ","QUERY","(zepnfd itl oein) hxetn","SIK0")
0*0*0*1*0*1
^W1REP("E","PRHZ","SHP","KOD")
P1HZH
^W1REP("E","PRHZ","SHP","PROG")
S MAS(5)="zepnfd itl mihixt g""ec"
^W1REP("E","PRHZ","SIK")
1*1*1*1*
^W1REP("E","PRHZ","SIK0")
0*0*0*1*0*1
^W1REP("E","PRHZ","US",2)
S TRH=$ZD(DT,"DD.MM.YY")
^W1REP("E","PRHZ","US",7)
D PAR^P1PRHZ
^W1REP("E","PROT")
OTH ihixt zexikn g"ec
^W1REP("E","PROT",0,"HB")
zipeayg;8
^W1REP("E","PROT",0,"HZM")
dpnfd;7
^W1REP("E","PROT",0,"HZM","SH")
1
^W1REP("E","PROT",0,"LKH")
gewl 'qn;10
^W1REP("E","PROT",0,"LKH","FILE")
^LKH
^W1REP("E","PROT",0,"LKH","OUT")
LKH1
^W1REP("E","PROT",0,"LKH1")
gewl my;20H
^W1REP("E","PROT",0,"LKHN")
gewl 'qn;11
^W1REP("E","PROT",0,"LKHN","FILE")
^LKH
^W1REP("E","PROT",0,"LKHN","OUT")
LKHN1
^W1REP("E","PROT",0,"LKHN1")
gewl my;14H
^W1REP("E","PROT",0,"LKHN1","SH")
1
^W1REP("E","PROT",0,"NAME")
gewl my;12H
^W1REP("E","PROT",0,"NAME","SH")
1
^W1REP("E","PROT",0,"NCAB")
zipeayg;6
^W1REP("E","PROT",0,"NCAB","SH")
0
^W1REP("E","PROT",0,"NMB")
gewl xtqn;10
^W1REP("E","PROT",0,"NMB","FILE")
^LKH
^W1REP("E","PROT",0,"NMB","OUT")
NAME
^W1REP("E","PROT",0,"PAR")
hixt 'qn;8
^W1REP("E","PROT",0,"PAR","FILE")
^PAR
^W1REP("E","PROT",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("E","PROT",0,"PAR","OUT")
PAR1
^W1REP("E","PROT",0,"PAR1")
hixt xe`z;16H
^W1REP("E","PROT",0,"PAR1","SH")
1
^W1REP("E","PROT",0,"PSL")
gily cew;3
^W1REP("E","PROT",0,"PSL","FILE")
^P1SL
^W1REP("E","PROT",0,"PSL","OUT")
PSL1
^W1REP("E","PROT",0,"PSL1")
gily my;10H
^W1REP("E","PROT",0,"PSL1","SH")
1
^W1REP("E","PROT",0,"SHAA")
dryl;7
^W1REP("E","PROT",0,"SHAA","SH")
1
^W1REP("E","PROT",0,"SL")
gily cew;5
^W1REP("E","PROT",0,"SL","FILE")
^P1SL
^W1REP("E","PROT",0,"SL","OUT")
SL1
^W1REP("E","PROT",0,"SL1")
gily my;12H
^W1REP("E","PROT",0,"SUGL")
zegewl zveaw;8
^W1REP("E","PROT",0,"SUGL","FILE")
^SUGL
^W1REP("E","PROT",0,"SUGL","OUT")
SUGL1
^W1REP("E","PROT",0,"SUGL1")
dveaw my;12H
^W1REP("E","PROT",0,"SUGL1","SH")
1
^W1REP("E","PROT",0,"SUGT")
melyz beq;5
^W1REP("E","PROT",0,"SUGT","SH")
1
^W1REP("E","PROT",0,"TRH")
jix`z;8D
^W1REP("E","PROT",0,"TRH","M2")
S TRH=$ZD(DT,"DD.MM.YY")
^W1REP("E","PROT",0,"TRH","SH")
1
^W1REP("E","PROT",0,"TS")
melyzl;8
^W1REP("E","PROT",0,"TSHL")
melyzl;8
^W1REP("E","PROT",0,"TSHL","OUT")
TSHL
^W1REP("E","PROT",0,"x1")
zenk;4,0
^W1REP("E","PROT",0,"x2")
mekq;8,2
^W1REP("E","PROT",0,"x3")
`ln mekq;8,2
^W1REP("E","PROT",0,"x4")
;,
^W1REP("E","PROT","COD")
TRH*SHAA*SUGL*SUGL1*LKHN*LKHN1*HZM*PAR*PAR1*x1*x2*x3
^W1REP("E","PROT","CT")
0*0*0*0*2*0
^W1REP("E","PROT","FLD")
TRH*SHAA*SUGL*LKHN*HZM*PAR*x1*x2*x3
^W1REP("E","PROT","FLD0")
**-*-*****
^W1REP("E","PROT","GLOB1")
^VRM($J)
^W1REP("E","PROT","GLOB2")
^VRM($J,DT,SHAA,SUGL,LKHN,HZM,PAR)
^W1REP("E","PROT","LPT")
B
^W1REP("E","PROT","MIUN")
3*4*3*2*1*2
^W1REP("E","PROT","MIUN","PROG")
TRH^P1PRHZ
^W1REP("E","PROT","QUERY","(mihixt itl oein) hxetn","CT")
0*0*0*0*2*0
^W1REP("E","PROT","QUERY","(mihixt itl oein) hxetn","FLD0")
**-*-*****
^W1REP("E","PROT","QUERY","(mihixt itl oein) hxetn","MIUN")
3*4*3*2*1*2
^W1REP("E","PROT","QUERY","(mihixt itl oein) hxetn","SIK0")
0*0*0*0*1*0
^W1REP("E","PROT","QUERY","(mikix`z itl oein) hxetn","CT")
2*0*0*0*0*0
^W1REP("E","PROT","QUERY","(mikix`z itl oein) hxetn","FLD0")
*-*-*-*****
^W1REP("E","PROT","QUERY","(mikix`z itl oein) hxetn","MIUN")
1*3*1*3*2*3
^W1REP("E","PROT","QUERY","(mikix`z itl oein) hxetn","SIK0")
1*0*0*0*0*0
^W1REP("E","PROT","QUERY","(zegewl zveaw itl oein) hxetn","CT")
0*0*1*2*0*0
^W1REP("E","PROT","QUERY","(zegewl zveaw itl oein) hxetn","FLD0")
-*-***-****
^W1REP("E","PROT","QUERY","(zegewl zveaw itl oein) hxetn","MIUN")
2*5*1*2*4*3
^W1REP("E","PROT","QUERY","(zegewl zveaw itl oein) hxetn","SIK0")
1*0*1*0*0*0
^W1REP("E","PROT","QUERY","(zepnfd itl oein) hxetn","CT")
0*0*0*0*0*2
^W1REP("E","PROT","QUERY","(zepnfd itl oein) hxetn","FLD0")
**-*-*****
^W1REP("E","PROT","QUERY","(zepnfd itl oein) hxetn","MIUN")
3*4*3*1*2*1
^W1REP("E","PROT","QUERY","(zepnfd itl oein) hxetn","SIK0")
0*0*0*1*0*1
^W1REP("E","PROT","SHP","KOD")
P1HZH
^W1REP("E","PROT","SHP","PROG")
S MAS(5)=$S($D(PAROTH):"zepnfd itl OTH ihixt g""ec",1:"zepnfd mihixt g""ec")
^W1REP("E","PROT","SIK")
1*1*1*
^W1REP("E","PROT","SIK0")
0*0*0*0*1*0
^W1REP("E","PROT","US",2)
S TRH=$ZD(DT,"DD.MM.YY")
^W1REP("E","PROT","US",7)
D PAR^P1PRHZ
^W1REP("E","PRPP")
hxetn hixt zxikn g"ec
^W1REP("E","PRPP",0,"DEP")
dwlgn;5
^W1REP("E","PRPP",0,"DEP","FILE")
^DEP
^W1REP("E","PRPP",0,"DEP","OUT")
DEP1
^W1REP("E","PRPP",0,"DEP1")
dwlgn my;15H
^W1REP("E","PRPP",0,"DEP1","SH")
1
^W1REP("E","PRPP",0,"HB")
zipeayg;8
^W1REP("E","PRPP",0,"HZM")
dpnfd;7
^W1REP("E","PRPP",0,"HZM","SH")
1
^W1REP("E","PRPP",0,"LKH")
gewl 'qn;10
^W1REP("E","PRPP",0,"LKH","FILE")
^LKH
^W1REP("E","PRPP",0,"LKH","OUT")
LKH1
^W1REP("E","PRPP",0,"LKH1")
gewl my;20H
^W1REP("E","PRPP",0,"MRK")
sipq;4
^W1REP("E","PRPP",0,"MRK","FILE")
^[^UCI("MLG")]YZRN
^W1REP("E","PRPP",0,"MRK","OUT")
MRK1
^W1REP("E","PRPP",0,"MRK1")
sipq my;15H
^W1REP("E","PRPP",0,"MRK1","SH")
1
^W1REP("E","PRPP",0,"NAME")
gewl my;12H
^W1REP("E","PRPP",0,"NAME","SH")
1
^W1REP("E","PRPP",0,"NCAB")
zipeayg;6
^W1REP("E","PRPP",0,"NCAB","SH")
0
^W1REP("E","PRPP",0,"NMB")
gewl xtqn;10
^W1REP("E","PRPP",0,"NMB","FILE")
^LKH
^W1REP("E","PRPP",0,"NMB","OUT")
NAME
^W1REP("E","PRPP",0,"PAR")
hixt 'qn;8
^W1REP("E","PRPP",0,"PAR","FILE")
^PAR
^W1REP("E","PRPP",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("E","PRPP",0,"PAR","OUT")
PAR1
^W1REP("E","PRPP",0,"PAR1")
hixt xe`z;16H
^W1REP("E","PRPP",0,"PAR1","SH")
1
^W1REP("E","PRPP",0,"PSL")
gily cew;3
^W1REP("E","PRPP",0,"PSL","FILE")
^P1SL
^W1REP("E","PRPP",0,"PSL","OUT")
PSL1
^W1REP("E","PRPP",0,"PSL1")
gily my;10H
^W1REP("E","PRPP",0,"PSL1","SH")
1
^W1REP("E","PRPP",0,"SHAA")
dryl;7
^W1REP("E","PRPP",0,"SHAA","SH")
1
^W1REP("E","PRPP",0,"SL")
gily cew;5
^W1REP("E","PRPP",0,"SL","FILE")
^P1SL
^W1REP("E","PRPP",0,"SL","OUT")
SL1
^W1REP("E","PRPP",0,"SL1")
gily my;12H
^W1REP("E","PRPP",0,"SUGL")
gewl beq;8
^W1REP("E","PRPP",0,"SUGL","FILE")
^SUGL
^W1REP("E","PRPP",0,"SUGL","OUT")
SUGL1
^W1REP("E","PRPP",0,"SUGL1")
gewl beq xe`z;15H
^W1REP("E","PRPP",0,"SUGL1","SH")
1
^W1REP("E","PRPP",0,"SUGP")
mihixt zveaw;12
^W1REP("E","PRPP",0,"SUGP","FILE")
^PARSUG
^W1REP("E","PRPP",0,"SUGP","OUT")
SUGP1
^W1REP("E","PRPP",0,"SUGP1")
mihixt zveaw my;15H
^W1REP("E","PRPP",0,"SUGP1","SH")
1
^W1REP("E","PRPP",0,"SUGS")
ogley beq;5
^W1REP("E","PRPP",0,"SUGS","FILE")
^SUGS
^W1REP("E","PRPP",0,"SUGS","OUT")
SUGS1
^W1REP("E","PRPP",0,"SUGS1")
'ley beq xe`z;12
^W1REP("E","PRPP",0,"SUGS1","OUT")
1
^W1REP("E","PRPP",0,"SUGT")
melyz beq;5
^W1REP("E","PRPP",0,"SUGT","SH")
1
^W1REP("E","PRPP",0,"TRH")
jix`z;8D
^W1REP("E","PRPP",0,"TRH","M2")
S TRH=$ZD(DT,3)
^W1REP("E","PRPP",0,"TRH","SH")
1
^W1REP("E","PRPP",0,"TRH1")
YYYYMMDD;8
^W1REP("E","PRPP",0,"TRH1","SH")
1
^W1REP("E","PRPP",0,"TS")
melyzl;8
^W1REP("E","PRPP",0,"TSHL")
melyzl;8
^W1REP("E","PRPP",0,"TSHL","OUT")
TSHL
^W1REP("E","PRPP",0,"x1")
zenk;4,0
^W1REP("E","PRPP",0,"x2")
mekq;8,2
^W1REP("E","PRPP",0,"x3")
;,
^W1REP("E","PRPP","COD")
MRK*MRK1*TRH*TRH1*SHAA*SUGL*SUGL1*SUGS*SUGS1*DEP*DEP1*SUGP*SUGP1*PAR*PAR1*HZM*x1*x2
^W1REP("E","PRPP","CT")
0*0*0*0*0*1*1*2*0*0
^W1REP("E","PRPP","FLD")
MRK*TRH*TRH1*SHAA*SUGL*SUGS*DEP*SUGP*PAR*HZM*x1*x2
^W1REP("E","PRPP","FLD0")
*-****-******
^W1REP("E","PRPP","GLOB1")
^VRM($J)
^W1REP("E","PRPP","GLOB2")
^VRM($J,DT,SHAA,SUGL,HZM,PAR)
^W1REP("E","PRPP","LPT")
B
^W1REP("E","PRPP","MIUN")
1*4*6*7*2*1*3*4*8*5
^W1REP("E","PRPP","MIUN","PROG")
TRH^P1PRPP
^W1REP("E","PRPP","QUERY","zewlgne zegewl ibeq , mitipq itl","CT")
0*0*0*0*0*1*1*2*0*0
^W1REP("E","PRPP","QUERY","zewlgne zegewl ibeq , mitipq itl","FLD0")
*-****-******
^W1REP("E","PRPP","QUERY","zewlgne zegewl ibeq , mitipq itl","MIUN")
1*5*6*7*2*3*3*4*8*5
^W1REP("E","PRPP","QUERY","zewlgne zegewl ibeq , mitipq itl","SIK0")
0*0*0*0*0*0*0*0*0*0
^W1REP("E","PRPP","SHP","KOD")
P1HZH
^W1REP("E","PRPP","SIK")
1*1*
^W1REP("E","PRPP","SIK0")
0*1*0*0*0*1*0*0*0*0
^W1REP("E","PRPP","US",2)
D DT^P1PRPP
^W1REP("E","PRPP","US",5)
D HZM1^P1PRPP
^W1REP("E","PRPP","US",6)
D PAR^P1PRPP
^W1REP("E","PRTH")
iz`eeyd mihixt zxikn g"ec
^W1REP("E","PRTH",0,"DEP")
dwlgn;5
^W1REP("E","PRTH",0,"DEP","FILE")
^DEP
^W1REP("E","PRTH",0,"DEP","OUT")
DEP1
^W1REP("E","PRTH",0,"DEP","SET")
0
^W1REP("E","PRTH",0,"DEP1")
dwlgn my;12H
^W1REP("E","PRTH",0,"DEP1","SET")
0
^W1REP("E","PRTH",0,"DEP1","SH")
1
^W1REP("E","PRTH",0,"KVZ")
dveaw;5
^W1REP("E","PRTH",0,"KVZ","FILE")
^PARSUG
^W1REP("E","PRTH",0,"KVZ","OUT")
KVZ1
^W1REP("E","PRTH",0,"KVZ","SET")
1
^W1REP("E","PRTH",0,"KVZ1")
dveaw xe`z;12H
^W1REP("E","PRTH",0,"KVZ1","SET")
0
^W1REP("E","PRTH",0,"KVZ1","SH")
1
^W1REP("E","PRTH",0,"PRT")
hixt cew;8
^W1REP("E","PRTH",0,"PRT","FILE")
^PAR
^W1REP("E","PRTH",0,"PRT","M2")
S PRT1=$$SHEM^P1P(PRT)
^W1REP("E","PRTH",0,"PRT","OUT")
PRT1
^W1REP("E","PRTH",0,"PRT","SET")
1
^W1REP("E","PRTH",0,"PRT1")
hixt my;16H
^W1REP("E","PRTH",0,"PRT1","SET")
0
^W1REP("E","PRTH",0,"PRT1","SH")
1
^W1REP("E","PRTH",0,"x1")
1 zenk;6,0
^W1REP("E","PRTH",0,"x2")
2 zenk;6,0
^W1REP("E","PRTH",0,"x3")
zenka yxtd;10S,0
^W1REP("E","PRTH",0,"x4")
%-a yxtd;10S,2
^W1REP("E","PRTH",0,"x5")
1 mekq;9,2
^W1REP("E","PRTH",0,"x6")
2 mekq;9,2
^W1REP("E","PRTH",0,"x7")
mekqa yxtd;10S,2
^W1REP("E","PRTH",0,"x8")
%-a yxtd;8S,2
^W1REP("E","PRTH",0,"x9")
;,
^W1REP("E","PRTH","COD")
DEP*DEP1*KVZ*KVZ1*PRT*PRT1*x1*x2*x3*x4*x5*x6*x7*x8
^W1REP("E","PRTH","CT")
1*2*0
^W1REP("E","PRTH","FLD")
DEP*KVZ*PRT*x1*x2*x3*x4*x5*x6*x7*x8
^W1REP("E","PRTH","FLD0")
**********
^W1REP("E","PRTH","GLOB1")
^VRM($J)
^W1REP("E","PRTH","GLOB2")
^VRM($J,KVZ,PRT)
^W1REP("E","PRTH","LPT")
S
^W1REP("E","PRTH","MIUN")
1*2*3
^W1REP("E","PRTH","QUERY","fkexn","CT")
2*0*0
^W1REP("E","PRTH","QUERY","fkexn","FLD0")
**-********
^W1REP("E","PRTH","QUERY","fkexn","MIUN")
1*2*3
^W1REP("E","PRTH","QUERY","fkexn","SIK0")
1*0*0
^W1REP("E","PRTH","QUERY","hxetn","CT")
1*2*0
^W1REP("E","PRTH","QUERY","hxetn","FLD0")
**********
^W1REP("E","PRTH","QUERY","hxetn","MIUN")
1*2*3
^W1REP("E","PRTH","QUERY","hxetn","SIK0")
1*1*0
^W1REP("E","PRTH","SHP","KOD")
PRTH
^W1REP("E","PRTH","SHP","PROG")
S MAS(1)=YY1,MAS(2)=MM10,MAS(3)=MM11,MAS(5)=YY2,MAS(7)=MM20,MAS(8)=MM21
^W1REP("E","PRTH","SIK")
1*1*1*0*1*1*1**
^W1REP("E","PRTH","SIK0")
1*1*0
^W1REP("E","PRTH","SIX")
S SUM(K,4)="" S:SUM(K,1) SUM(K,4)=$J(SUM(K,3)/SUM(K,1)*100,2,2) S SUM(K,8)="" I SUM(K,5) S SUM(K,8)=$J(SUM(K,7)/SUM(K,5)*100,2,2)
^W1REP("E","PRTH","US",2)
D KVZ^P1DPSV
^W1REP("E","PRTH","US",3)
D PRT^P1DPSV
^W1REP("E","SHPM")
mixvlne 'gley itl mihixt g"ec
^W1REP("E","SHPM",0,"DEP")
dwlgn;5
^W1REP("E","SHPM",0,"DEP","FILE")
^DEP
^W1REP("E","SHPM",0,"DEP","OUT")
DEP1
^W1REP("E","SHPM",0,"DEP1")
xe`z;12H
^W1REP("E","SHPM",0,"DEP1","SH")
1
^W1REP("E","SHPM",0,"MLZ")
xvln 'qn;5.
^W1REP("E","SHPM",0,"MLZ","FILE")
^NAME
^W1REP("E","SHPM",0,"MLZ","M2")
S MLZ1=$$^P1NAME(MLZ)
^W1REP("E","SHPM",0,"MLZ","OUT")
MLZ1
^W1REP("E","SHPM",0,"MLZ1")
xvln my;12H
^W1REP("E","SHPM",0,"MLZ1","SH")
1
^W1REP("E","SHPM",0,"MLZR")
xvln;9
^W1REP("E","SHPM",0,"MLZR","M2")
S MLZR1=$$^P1NAME(MLZR)
^W1REP("E","SHPM",0,"MLZR","OUT")
MLZR1
^W1REP("E","SHPM",0,"MLZR1")
xvln my;12H
^W1REP("E","SHPM",0,"MLZR1","SH")
0
^W1REP("E","SHPM",0,"PAR")
hixt;8
^W1REP("E","SHPM",0,"PAR","FILE")
^PAR
^W1REP("E","SHPM",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("E","SHPM",0,"PAR","OUT")
PAR1
^W1REP("E","SHPM",0,"PAR1")
hixt xe`z;20H
^W1REP("E","SHPM",0,"PAR1","SH")
1
^W1REP("E","SHPM",0,"SHULH")
ogley;3
^W1REP("E","SHPM",0,"SHULH","SH")
1
^W1REP("E","SHPM",0,"SUGP")
hixt beq;3
^W1REP("E","SHPM",0,"SUGP","FILE")
^PARSUG
^W1REP("E","SHPM",0,"SUGP","OUT")
SUGP1
^W1REP("E","SHPM",0,"SUGP1")
beq xe`z;10H
^W1REP("E","SHPM",0,"SUGP1","SH")
0
^W1REP("E","SHPM",0,"SUGS")
ogley beq;8
^W1REP("E","SHPM",0,"SUGS","FILE")
^SUGS
^W1REP("E","SHPM",0,"SUGS","OUT")
SUGS1
^W1REP("E","SHPM",0,"SUGS1")
xe`z;12H
^W1REP("E","SHPM",0,"SUGS1","SH")
1
^W1REP("E","SHPM",0,"x1")
zenk;7,0
^W1REP("E","SHPM",0,"x2")
dgpd iptl;9,2
^W1REP("E","SHPM",0,"x3")
dgpd;8,2
^W1REP("E","SHPM",0,"x4")
dgpd ixg`;9,2
^W1REP("E","SHPM",0,"x5")
;,
^W1REP("E","SHPM",0,"x6")
;,
^W1REP("E","SHPM","COD")
SUGS*SUGS1*MLZ*MLZ1*SHULH*DEP*DEP1*SUGP*SUGP1*PAR*PAR1*x1*x2*x3*x4
^W1REP("E","SHPM","CT")
1*2*0*2*0*0*0
^W1REP("E","SHPM","FLD")
SUGS*MLZ*SHULH*DEP*SUGP*PAR*x1*x2*x3*x4
^W1REP("E","SHPM","FLD0")
**-*-*-******
^W1REP("E","SHPM","GLOB1")
^VRM(PRTN)
^W1REP("E","SHPM","GLOB2")
^VRM(PRTN,SUGS,MLZ,SHULH,DEP,SUGP,PAR)
^W1REP("E","SHPM","LPT")
S
^W1REP("E","SHPM","MIUN")
1*2*3*2*3*3*0
^W1REP("E","SHPM","SHP","KOD")
P1DPMS
^W1REP("E","SHPM","SHP","PROG")
S MAS(5)=MEDAT,MAS(10)=ADDAT
^W1REP("E","SHPM","SIK")
1*1*1*1**
^W1REP("E","SHPM","SIK0")
1*1*0*1*0*0*0
^W1REP("E","SHPM","US",7)
D PAR^P1DPSHLM
^W1REP("E","SHPR")
ogley beq itl mihixt g"ec
^W1REP("E","SHPR",0,"DEP")
dwlgn;5
^W1REP("E","SHPR",0,"DEP","FILE")
^DEP
^W1REP("E","SHPR",0,"DEP","OUT")
DEP1
^W1REP("E","SHPR",0,"DEP1")
xe`z;12H
^W1REP("E","SHPR",0,"DEP1","SH")
1
^W1REP("E","SHPR",0,"MLZR")
xvln;9
^W1REP("E","SHPR",0,"MLZR","M2")
S MLZR1=$$^P1NAME(MLZR)
^W1REP("E","SHPR",0,"MLZR","OUT")
MLZR1
^W1REP("E","SHPR",0,"MLZR1")
xvln my;12H
^W1REP("E","SHPR",0,"MLZR1","SH")
0
^W1REP("E","SHPR",0,"PAR")
hixt;8
^W1REP("E","SHPR",0,"PAR","FILE")
^PAR
^W1REP("E","SHPR",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("E","SHPR",0,"PAR","OUT")
PAR1
^W1REP("E","SHPR",0,"PAR1")
hixt xe`z;20H
^W1REP("E","SHPR",0,"PAR1","SH")
1
^W1REP("E","SHPR",0,"SHULH")
ogley;3
^W1REP("E","SHPR",0,"SHULH","SH")
1
^W1REP("E","SHPR",0,"SUGP")
hixt beq;3
^W1REP("E","SHPR",0,"SUGP","FILE")
^PARSUG
^W1REP("E","SHPR",0,"SUGP","OUT")
SUGP1
^W1REP("E","SHPR",0,"SUGP1")
beq xe`z;10H
^W1REP("E","SHPR",0,"SUGP1","SH")
0
^W1REP("E","SHPR",0,"SUGS")
ogley beq;8
^W1REP("E","SHPR",0,"SUGS","FILE")
^SUGS
^W1REP("E","SHPR",0,"SUGS","OUT")
SUGS1
^W1REP("E","SHPR",0,"SUGS1")
xe`z;12H
^W1REP("E","SHPR",0,"SUGS1","SH")
1
^W1REP("E","SHPR",0,"x1")
zenk;5,0
^W1REP("E","SHPR",0,"x2")
dgpd iptl;10,2
^W1REP("E","SHPR",0,"x3")
hixtl dgpd;10,2
^W1REP("E","SHPR",0,"x4")
OTH dgpd;8,2
^W1REP("E","SHPR",0,"x5")
zegpd ixg`;10,2
^W1REP("E","SHPR",0,"x6")
;,
^W1REP("E","SHPR","COD")
SUGS*SUGS1*SHULH*DEP*DEP1*SUGP*SUGP1*PAR*PAR1*x1*x2*x3*x4*x5
^W1REP("E","SHPR","CT")
1*2*2*2*0*0*0
^W1REP("E","SHPR","FLD")
SUGS*SHULH*DEP*SUGP*PAR*x1*x2*x3*x4*x5
^W1REP("E","SHPR","FLD0")
*-*-*******
^W1REP("E","SHPR","GLOB1")
^VRM(PRTN)
^W1REP("E","SHPR","GLOB2")
^VRM(PRTN,SUGS,SHULH,DEP,SUGP,PAR)
^W1REP("E","SHPR","LPT")
S
^W1REP("E","SHPR","MIUN")
1*2*2*2*3*0*0
^W1REP("E","SHPR","SHP","KOD")
P1DMZPR
^W1REP("E","SHPR","SHP","PROG")
S MAS(5)=MEDAT,MAS(10)=ADDAT
^W1REP("E","SHPR","SIK")
1*1*1*1*1*
^W1REP("E","SHPR","SIK0")
1*0*1*1*0*0*0
^W1REP("E","SHPR","US",6)
D PAR^P1DPSHL
^W1REP("E","SUGM")
zerahn ixry dixehqid
^W1REP("E","SUGM",0,"DAT1")
jix`z;8D
^W1REP("E","SUGM",0,"DAT1","SH")
1
^W1REP("E","SUGM",0,"SUGM")
rahn beq;8
^W1REP("E","SUGM",0,"SUGM","FILE")
^P1SUGM
^W1REP("E","SUGM",0,"SUGM","M2")
D SUGM^PLMATBS
^W1REP("E","SUGM",0,"SUGM","OUT")
SUGM1
^W1REP("E","SUGM",0,"SUGM1")
beq xe`z;8H
^W1REP("E","SUGM",0,"SUGM1","SH")
1
^W1REP("E","SUGM",0,"x1")
rahn xry;8,3
^W1REP("E","SUGM",0,"x2")
;,
^W1REP("E","SUGM","COD")
DAT1*SUGM*SUGM1*x1
^W1REP("E","SUGM","CT")
2*0
^W1REP("E","SUGM","FLD")
DAT1*SUGM*x1
^W1REP("E","SUGM","GLOB1")
^P1SUGM("H")
^W1REP("E","SUGM","GLOB2")
^P1SUGM("H",DT,SUGM)
^W1REP("E","SUGM","LPT")
B
^W1REP("E","SUGM","MIUN")
1*2
^W1REP("E","SUGM","SIK")
*
^W1REP("E","SUGM","SIK0")
0*0
^W1REP("E","SUGM","US",2)
S DAT1=$$^%L1DC(DT,1)
^W1REP("E","SUGM","US",3)
D SUGM^PLMATBS
^W1REP("E","SUGP")
zeveaw itl mihixt zniyx
^W1REP("E","SUGP",0,"PAR")
hixt 'qn;8
^W1REP("E","SUGP",0,"PAR","FILE")
^PAR
^W1REP("E","SUGP",0,"PAR","M2")
D PAR1^P1DSUGP
^W1REP("E","SUGP",0,"PAR","OUT")
PAR1
^W1REP("E","SUGP",0,"PAR1")
hixt xe`z;24H
^W1REP("E","SUGP",0,"PAR1","SH")
0
^W1REP("E","SUGP",0,"SUGP")
dveaw;5
^W1REP("E","SUGP",0,"SUGP","FILE")
^PARSUG
^W1REP("E","SUGP",0,"SUGP","OUT")
SUGP1
^W1REP("E","SUGP",0,"SUGP1")
dveaw xe`z;18H
^W1REP("E","SUGP",0,"SUGP1","SH")
0
^W1REP("E","SUGP",0,"x1")
dxikn xign;10,2
^W1REP("E","SUGP",0,"x2")
;,
^W1REP("E","SUGP","COD")
SUGP*SUGP1*PAR*PAR1*x1
^W1REP("E","SUGP","CT")
2*0*
^W1REP("E","SUGP","FLD")
SUGP*PAR*x1
^W1REP("E","SUGP","FLD0")
***
^W1REP("E","SUGP","GLOB1")
^PAR
^W1REP("E","SUGP","GLOB2")
^PAR(PAR)
^W1REP("E","SUGP","LPT")
B
^W1REP("E","SUGP","MIUN")
1*2*3
^W1REP("E","SUGP","SIK")
*
^W1REP("E","SUGP","SIK0")
0*0*
^W1REP("E","SUGP","US",-1)
S x1=$$MH^P1P(PAR)
^W1REP("E","SUGP","US",1)
D PAR^P1DSUGP
^W1REP("E","TIPM")
mixvlnl mitih g"ec
^W1REP("E","TIPM",0,"MLZ")
xvln;5.
^W1REP("E","TIPM",0,"MLZ","FILE")
^NAME
^W1REP("E","TIPM",0,"MLZ","M2")
S MLZ1=$$^P1NAME(MLZ)
^W1REP("E","TIPM",0,"MLZ","OUT")
MLZ1
^W1REP("E","TIPM",0,"MLZ1")
xvln my;20H
^W1REP("E","TIPM",0,"MLZ1","SH")
1
^W1REP("E","TIPM",0,"TRH")
jix`z;8D
^W1REP("E","TIPM",0,"TRH","SH")
1
^W1REP("E","TIPM",0,"x1")
xky;8,2
^W1REP("E","TIPM",0,"x2")
i`xy`a tih;9,2
^W1REP("E","TIPM",0,"x3")
k"dq;8,2
^W1REP("E","TIPM",0,"x4")
;,
^W1REP("E","TIPM","COD")
MLZ*MLZ1*TRH*x1*x2*x3
^W1REP("E","TIPM","CT")
0*0
^W1REP("E","TIPM","FLD")
MLZ*TRH*x1*x2*x3
^W1REP("E","TIPM","GLOB1")
^P1TIPM
^W1REP("E","TIPM","GLOB2")
^P1TIPM(DT,MLZ)
^W1REP("E","TIPM","LPT")
B
^W1REP("E","TIPM","MIUN")
1*2
^W1REP("E","TIPM","SIK")
1*1*1*
^W1REP("E","TIPM","SIK0")
1*0
^W1REP("E","TIPM","US",-1)
S TRH=$$^%L1DC(TIP,1)
^W1REP("E","TIPM","US",1)
D REPTRH^P1TIPM
^W1REP("E","TIPM","US",2)
D REPMLZ^P1TIPM
^W1REP("E","TMSH")
zery itl migelyn gec
^W1REP("E","TMSH",0,"SHAA")
dry;8
^W1REP("E","TMSH",0,"SHAA","SH")
1
^W1REP("E","TMSH",0,"TRH")
jix`z;8D
^W1REP("E","TMSH",0,"TRH","SH")
1
^W1REP("E","TMSH",0,"x1")
zepnfd zenk;12,0
^W1REP("E","TMSH",0,"x2")
melyzl k"dq;12,2
^W1REP("E","TMSH",0,"x3")
;,
^W1REP("E","TMSH",0,"x4")
;,
^W1REP("E","TMSH","COD")
TRH*SHAA*x1*x2
^W1REP("E","TMSH","CT")
0*0
^W1REP("E","TMSH","FLD")
TRH*SHAA*x1*x2
^W1REP("E","TMSH","FLD0")

^W1REP("E","TMSH","GLOB1")
^P1TMI
^W1REP("E","TMSH","GLOB2")
^P1TMI(DT,TM)
^W1REP("E","TMSH","LPT")
B
^W1REP("E","TMSH","MIUN")
1*2
^W1REP("E","TMSH","QUERY","zery itl fkexn migelyn g""ec","CT")
0*0
^W1REP("E","TMSH","QUERY","zery itl fkexn migelyn g""ec","FLD0")
-***
^W1REP("E","TMSH","QUERY","zery itl fkexn migelyn g""ec","MIUN")
1*1
^W1REP("E","TMSH","QUERY","zery itl fkexn migelyn g""ec","SIK0")
1*0
^W1REP("E","TMSH","QUERY","zerye migix`z itl fkexn migelyn g""ec","CT")
0*0
^W1REP("E","TMSH","QUERY","zerye migix`z itl fkexn migelyn g""ec","FLD0")

^W1REP("E","TMSH","QUERY","zerye migix`z itl fkexn migelyn g""ec","MIUN")
1*2
^W1REP("E","TMSH","QUERY","zerye migix`z itl fkexn migelyn g""ec","SIK0")
1*0
^W1REP("E","TMSH","SIK")
1*1**
^W1REP("E","TMSH","SIK0")
1*0
^W1REP("E","TMSH","US",-1)
D DT^P1DTMSH
^W1REP("E","TMSH","US",1)
D DT^P1DTMSH
^W1REP("E","TMSH","US",2)
D SHAA^P1DTMSH
^W1REP("E","TPDH")
mitih aeyig g"ec
^W1REP("E","TPDH",0,"MISHM")
zxnyn;5
^W1REP("E","TPDH",0,"MISHM","SH")
1
^W1REP("E","TPDH",0,"OV")
xtqn;5.
^W1REP("E","TPDH",0,"OV","FILE")
^NAME
^W1REP("E","TPDH",0,"OV","M2")
S OV1=$$^P1NAME(OV)
^W1REP("E","TPDH",0,"OV","OUT")
OV1
^W1REP("E","TPDH",0,"OV1")
caer my;12H
^W1REP("E","TPDH",0,"OV1","SH")
1
^W1REP("E","TPDH",0,"TRH")
jix`z;8D
^W1REP("E","TPDH",0,"TRH","SH")
1
^W1REP("E","TPDH",0,"x1")
tih;8,2
^W1REP("E","TPDH",0,"x2")
zexy inc;8,2
^W1REP("E","TPDH",0,"x3")
zery;8,2
^W1REP("E","TPDH",0,"x4")
ehp;8,2
^W1REP("E","TPDH",0,"x5")
zxekyn;8,2
^W1REP("E","TPDH",0,"x6")
dnlyd;8,2
^W1REP("E","TPDH",0,"x7")
dtewa cwted;8,2
^W1REP("E","TPDH",0,"x8")
;,
^W1REP("E","TPDH","COD")
OV*OV1*TRH*MISHM*x1*x2*x3*x4*x5*x6*x7
^W1REP("E","TPDH","CT")
1*2*0
^W1REP("E","TPDH","FLD")
OV*TRH*MISHM*x1*x2*x3*x4*x5*x6*x7
^W1REP("E","TPDH","FLD0")

^W1REP("E","TPDH","GLOB1")
^TEMP($P)
^W1REP("E","TPDH","GLOB2")
^TEMP($P,I)
^W1REP("E","TPDH","LPT")
B
^W1REP("E","TPDH","MIUN")
1*2*3
^W1REP("E","TPDH","MIUN","PROG")
PREP^P1TIPDOH
^W1REP("E","TPDH","QUERY","fkexn g""ec","CT")
2*2*0
^W1REP("E","TPDH","QUERY","fkexn g""ec","FLD0")
*-*-*******
^W1REP("E","TPDH","QUERY","fkexn g""ec","MIUN")
1*2*3
^W1REP("E","TPDH","QUERY","fkexn g""ec","SIK0")
1*0*0
^W1REP("E","TPDH","QUERY","micaer itl mikix`z g""ec","CT")
2*1*0
^W1REP("E","TPDH","QUERY","micaer itl mikix`z g""ec","FLD0")

^W1REP("E","TPDH","QUERY","micaer itl mikix`z g""ec","MIUN")
2*1*3
^W1REP("E","TPDH","QUERY","micaer itl mikix`z g""ec","SIK0")
0*0*0
^W1REP("E","TPDH","QUERY","mikix`z itl micaer g""ec","CT")
1*2*0
^W1REP("E","TPDH","QUERY","mikix`z itl micaer g""ec","FLD0")

^W1REP("E","TPDH","QUERY","mikix`z itl micaer g""ec","MIUN")
1*2*3
^W1REP("E","TPDH","QUERY","mikix`z itl micaer g""ec","SIK0")
1*0*0
^W1REP("E","TPDH","SIK")
1*1*1*1*1*1*1*
^W1REP("E","TPDH","SIK0")
1*0*0
^W1REP("E","TPDH","US",2)
D FRM^P1TIPDOH
^W1REP("E","TRRD")
excey `l oiicry  mihixt zniyx
^W1REP("E","TRRD",0,"MRK")
fkxn 'qn;4
^W1REP("E","TRRD",0,"MRK","FILE")
^PARSEND
^W1REP("E","TRRD",0,"MRK","M2")
D MRK^P1TR
^W1REP("E","TRRD",0,"MRK","OUT")
MRK1
^W1REP("E","TRRD",0,"MRK1")
fkxn my;16H
^W1REP("E","TRRD",0,"MRK1","SH")
1
^W1REP("E","TRRD",0,"PAR")
hixt 'qn;8
^W1REP("E","TRRD",0,"PAR","FILE")
^PAR
^W1REP("E","TRRD",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("E","TRRD",0,"PAR","OUT")
PAR1
^W1REP("E","TRRD",0,"PAR1")
hixt xe`z;20H
^W1REP("E","TRRD",0,"PAR1","SH")
1
^W1REP("E","TRRD",0,"ZMAN")
dpkd onf;14
^W1REP("E","TRRD",0,"ZMAN","SH")
1
^W1REP("E","TRRD",0,"x1")
xign;8,2
^W1REP("E","TRRD",0,"x2")
;,
^W1REP("E","TRRD","COD")
MRK*MRK1*PAR*PAR1*x1
^W1REP("E","TRRD","CT")
2*0*0
^W1REP("E","TRRD","FLD")
MRK*PAR*x1
^W1REP("E","TRRD","GLOB1")
^PARSEND
^W1REP("E","TRRD","GLOB2")
^PARSEND(MRK,PAR)
^W1REP("E","TRRD","LPT")
B
^W1REP("E","TRRD","MIUN")
1*2*3
^W1REP("E","TRRD","SHP","KOD")
TRRD
^W1REP("E","TRRD","SHP","PROG")
N A S A=$G(^PARSEND) I A S MAS(5)=$$^%L1DC(A,1)_" "_$$T^%L1TIME($P(A,",",2))
^W1REP("E","TRRD","SIK")
*
^W1REP("E","TRRD","SIK0")
0*0*0
^W1REP("E","TRRD","US",1)
D ZMAN^P1TR
^W1REP("E","TRRD","US",2)
D PAR^P1TR
^W1REP("E","TRRL")
excey `l oiicry  zegewl zniyx
^W1REP("E","TRRL",0,"LKH")
gewl 'qn;10
^W1REP("E","TRRL",0,"LKH","FILE")
^LKH
^W1REP("E","TRRL",0,"LKH","OUT")
LKH1
^W1REP("E","TRRL",0,"LKH1")
gewl my;30H
^W1REP("E","TRRL",0,"LKH1","SH")
1
^W1REP("E","TRRL",0,"MRK")
fkxn 'qn;4
^W1REP("E","TRRL",0,"MRK","FILE")
^LKHSEND
^W1REP("E","TRRL",0,"MRK","M2")
D MRK^P1TR
^W1REP("E","TRRL",0,"MRK","OUT")
MRK1
^W1REP("E","TRRL",0,"MRK1")
fkxn my;16H
^W1REP("E","TRRL",0,"MRK1","SH")
1
^W1REP("E","TRRL",0,"PAR")
hixt 'qn;8
^W1REP("E","TRRL",0,"PAR","FILE")
^PAR
^W1REP("E","TRRL",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("E","TRRL",0,"PAR","OUT")
PAR1
^W1REP("E","TRRL",0,"PAR1")
hixt xe`z;20H
^W1REP("E","TRRL",0,"PAR1","SH")
1
^W1REP("E","TRRL",0,"ZMAN")
dpkd onf;14
^W1REP("E","TRRL",0,"ZMAN","SH")
1
^W1REP("E","TRRL",0,"x1")
xign;8,2
^W1REP("E","TRRL",0,"x2")
;,
^W1REP("E","TRRL","COD")
MRK*MRK1*LKH*LKH1
^W1REP("E","TRRL","CT")
2*0*0
^W1REP("E","TRRL","FLD")
MRK*LKH
^W1REP("E","TRRL","GLOB1")
^LKHSEND
^W1REP("E","TRRL","GLOB2")
^LKHSEND(MRK,LKH)
^W1REP("E","TRRL","LPT")
B
^W1REP("E","TRRL","MIUN")
1*2*3
^W1REP("E","TRRL","SHP","KOD")
TRRL
^W1REP("E","TRRL","SHP","PROG")
N A S A=$G(^LKHSEND) I A S MAS(5)=$$^%L1DC(A,1)_" "_$$T^%L1TIME($P(A,",",2))
^W1REP("E","TRRL","SIK")
*
^W1REP("E","TRRL","SIK0")
0*0*0
^W1REP("E","TRRL","US",-1)
D ZMAN^P1TR
^W1REP("E","TRRL","US",1)
D ZMAN^P1TR
^W1REP("E","TRRM")
excey `l oiicry zerced zniyx
^W1REP("E","TRRM",0,"DAT")
oekcr jix`z;11D
^W1REP("E","TRRM",0,"DAT","SH")
0
^W1REP("E","TRRM",0,"MRK")
fkxn 'qn;4
^W1REP("E","TRRM",0,"MRK","FILE")
^PARSEND
^W1REP("E","TRRM",0,"MRK","M2")
D MRK^P1TR
^W1REP("E","TRRM",0,"MRK","OUT")
MRK1
^W1REP("E","TRRM",0,"MRK1")
fkxn my;16H
^W1REP("E","TRRM",0,"MRK1","SH")
1
^W1REP("E","TRRM",0,"MSG")
drced cew;9
^W1REP("E","TRRM",0,"MSG","FILE")
^SC
^W1REP("E","TRRM",0,"MSG","M2")
D MSG^P1TR
^W1REP("E","TRRM",0,"MSG","OUT")
MSG1
^W1REP("E","TRRM",0,"MSG1")
drced xe`z;22H
^W1REP("E","TRRM",0,"MSG1","SH")
1
^W1REP("E","TRRM",0,"PAR")
hixt 'qn;8
^W1REP("E","TRRM",0,"PAR","FILE")
^PAR
^W1REP("E","TRRM",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("E","TRRM",0,"PAR","OUT")
PAR1
^W1REP("E","TRRM",0,"PAR1")
hixt xe`z;20H
^W1REP("E","TRRM",0,"PAR1","SH")
1
^W1REP("E","TRRM",0,"ZMAN")
dpkd onf;14
^W1REP("E","TRRM",0,"ZMAN","SH")
1
^W1REP("E","TRRM",0,"x1")
xign;8,2
^W1REP("E","TRRM",0,"x2")
;,
^W1REP("E","TRRM","COD")
MRK*MRK1*MSG*MSG1*DAT
^W1REP("E","TRRM","CT")
2*0*0
^W1REP("E","TRRM","FLD")
MRK*MSG*DAT
^W1REP("E","TRRM","GLOB1")
^MSGSEND
^W1REP("E","TRRM","GLOB2")
^MSGSEND(MRK,MSG)
^W1REP("E","TRRM","LPT")
B
^W1REP("E","TRRM","MIUN")
1*2*3
^W1REP("E","TRRM","SHP","KOD")
TRRD
^W1REP("E","TRRM","SHP","PROG")
N A S A=$G(^PARSEND) I A S MAS(5)=$$^%L1DC(A,1)_" "_$$T^%L1TIME($P(A,",",2))
^W1REP("E","TRRM","SIK")
*
^W1REP("E","TRRM","SIK0")
0*0*0
^W1REP("E","TRRM","US",1)
S MRK1=$G(^MRKZ(MRK))
^W1REP("E","TRRM","US",2)
D MSG^P1TR
^W1REP("E","W3DPAR")
Items sales report
^W1REP("E","W3DPAR",0,"IR")
City;12H
^W1REP("E","W3DPAR",0,"IR","SET")
1
^W1REP("E","W3DPAR",0,"IR","SH")
1
^W1REP("E","W3DPAR",0,"LKH")
Customer Code;11
^W1REP("E","W3DPAR",0,"LKH","FILE")
^|$$^W3MAIN|LKH
^W1REP("E","W3DPAR",0,"LKH","OUT")
LKH1
^W1REP("E","W3DPAR",0,"LKH","SET")
1
^W1REP("E","W3DPAR",0,"LKH1")
Customer Name;20
^W1REP("E","W3DPAR",0,"LKH1","SET")
0
^W1REP("E","W3DPAR",0,"LKH1","SH")
1
^W1REP("E","W3DPAR",0,"PAR")
Item Code;8
^W1REP("E","W3DPAR",0,"PAR","FILE")
^PAR
^W1REP("E","W3DPAR",0,"PAR","M2")
S PAR1=$$SHEM^W3P(PAR)
^W1REP("E","W3DPAR",0,"PAR","OUT")
PAR1
^W1REP("E","W3DPAR",0,"PAR","SET")
1
^W1REP("E","W3DPAR",0,"PAR1")
Item Name;20H
^W1REP("E","W3DPAR",0,"PAR1","SET")
0
^W1REP("E","W3DPAR",0,"PAR1","SH")
1
^W1REP("E","W3DPAR",0,"REST")
Rest. Code;5
^W1REP("E","W3DPAR",0,"REST","FILE")
^|$$^W3MAIN|W3MSD
^W1REP("E","W3DPAR",0,"REST","OUT")
REST1
^W1REP("E","W3DPAR",0,"REST","SET")
1
^W1REP("E","W3DPAR",0,"REST1")
Rest. Name;12
^W1REP("E","W3DPAR",0,"REST1","SET")
0
^W1REP("E","W3DPAR",0,"REST1","SH")
1
^W1REP("E","W3DPAR",0,"SNIF")
Branch Code;3
^W1REP("E","W3DPAR",0,"SNIF","FILE")
^W3SNIF
^W1REP("E","W3DPAR",0,"SNIF","OUT")
SNIF1
^W1REP("E","W3DPAR",0,"SNIF","SET")
1
^W1REP("E","W3DPAR",0,"SNIF1")
Branch Name;12
^W1REP("E","W3DPAR",0,"SNIF1","SET")
0
^W1REP("E","W3DPAR",0,"SNIF1","SH")
1
^W1REP("E","W3DPAR",0,"x1")
Qn.;5,0
^W1REP("E","W3DPAR",0,"x2")
Sum.;8,2
^W1REP("E","W3DPAR",0,"x3")
Last Price;7,2
^W1REP("E","W3DPAR",0,"x4")
;,
^W1REP("E","W3DPAR","COD")
REST*REST1*SNIF*SNIF1*IR*LKH*LKH1*PAR*PAR1*x1*x2*x3
^W1REP("E","W3DPAR","CT")
1*1*2*2*0*0
^W1REP("E","W3DPAR","FLD")
REST*SNIF*IR*LKH*PAR*x1*x2*x3
^W1REP("E","W3DPAR","FLD0")
-*-*-*-****
^W1REP("E","W3DPAR","GLOB1")
^VRM(PRTN)
^W1REP("E","W3DPAR","GLOB2")
^VRM(PRTN,REST,SNIF,IR,LKH,PAR)
^W1REP("E","W3DPAR","LPT")
S
^W1REP("E","W3DPAR","MIUN")
1*2*3*4*5*6
^W1REP("E","W3DPAR","QUERY","By cities","CT")
1*1*2*2*0*0
^W1REP("E","W3DPAR","QUERY","By cities","FLD0")
*-**-****
^W1REP("E","W3DPAR","QUERY","By cities","MIUN")
1*2*2*4*3*6
^W1REP("E","W3DPAR","QUERY","By cities","SIK0")
1*1*1*1*0*0
^W1REP("E","W3DPAR","QUERY","By customers","CT")
1*1*2*2*0*0
^W1REP("E","W3DPAR","QUERY","By customers","FLD0")
-*-*-*****
^W1REP("E","W3DPAR","QUERY","By customers","MIUN")
1*2*3*1*2*6
^W1REP("E","W3DPAR","QUERY","By customers","SIK0")
1*1*1*1*0*0
^W1REP("E","W3DPAR","QUERY","By items only","CT")
1*1*2*2*0*0
^W1REP("E","W3DPAR","QUERY","By items only","FLD0")
-*-*-*-****
^W1REP("E","W3DPAR","QUERY","By items only","MIUN")
1*2*3*4*5*6
^W1REP("E","W3DPAR","QUERY","By items only","SIK0")
1*1*1*1*0*0
^W1REP("E","W3DPAR","QUERY","By rest-s","CT")
1*1*2*2*0*0
^W1REP("E","W3DPAR","QUERY","By rest-s","FLD0")
*-*-*-****
^W1REP("E","W3DPAR","QUERY","By rest-s","MIUN")
1*2*3*4*5*6
^W1REP("E","W3DPAR","QUERY","By rest-s","SIK0")
1*1*1*1*0*0
^W1REP("E","W3DPAR","QUERY","By rest-s and branches","CT")
1*1*2*2*0*0
^W1REP("E","W3DPAR","QUERY","By rest-s and branches","FLD0")
**-*-****
^W1REP("E","W3DPAR","QUERY","By rest-s and branches","MIUN")
1*2*3*4*3*6
^W1REP("E","W3DPAR","QUERY","By rest-s and branches","SIK0")
1*1*1*1*0*0
^W1REP("E","W3DPAR","QUERY","By rest-s, branches, cities & customers","CT")
1*1*2*2*0*0
^W1REP("E","W3DPAR","QUERY","By rest-s, branches, cities & customers","FLD0")

^W1REP("E","W3DPAR","QUERY","By rest-s, branches, cities & customers","MIUN")
1*2*3*4*5*6
^W1REP("E","W3DPAR","QUERY","By rest-s, branches, cities & customers","SIK0")
1*1*1*1*0*0
^W1REP("E","W3DPAR","SIK")
1*1**
^W1REP("E","W3DPAR","SIK0")
1*1*1*1*0*0
^W1REP("E","W3DPAR","US",6)
D PAR^W3DPAR
^W1REP("E","W4CSPR")
(ze)mi`tew itl mihixt g"ec
^W1REP("E","W4CSPR",0,"MLZR")
(z)i`tew;5.
^W1REP("E","W4CSPR",0,"MLZR","FILE")
^NAME
^W1REP("E","W4CSPR",0,"MLZR","M2")
S MLZR1=$$^P1NAME(MLZR)
^W1REP("E","W4CSPR",0,"MLZR","OUT")
MLZR1
^W1REP("E","W4CSPR",0,"MLZR","SET")
1
^W1REP("E","W4CSPR",0,"MLZR1")
(z)i`tew my;12H
^W1REP("E","W4CSPR",0,"MLZR1","SET")
0
^W1REP("E","W4CSPR",0,"MLZR1","SH")
1
^W1REP("E","W4CSPR",0,"PAR")
hixt;8
^W1REP("E","W4CSPR",0,"PAR","FILE")
^PAR
^W1REP("E","W4CSPR",0,"PAR","M2")
S PAR1=$$SHEM^W4P(PAR)
^W1REP("E","W4CSPR",0,"PAR","OUT")
PAR1
^W1REP("E","W4CSPR",0,"PAR","SET")
1
^W1REP("E","W4CSPR",0,"PAR1")
hixt xe`z;20H
^W1REP("E","W4CSPR",0,"PAR1","SET")
0
^W1REP("E","W4CSPR",0,"PAR1","SH")
0
^W1REP("E","W4CSPR",0,"SUGP")
hixt beq;3
^W1REP("E","W4CSPR",0,"SUGP","FILE")
^PARSUG
^W1REP("E","W4CSPR",0,"SUGP","OUT")
SUGP1
^W1REP("E","W4CSPR",0,"SUGP","SET")
1
^W1REP("E","W4CSPR",0,"SUGP1")
beq xe`z;10H
^W1REP("E","W4CSPR",0,"SUGP1","SET")
0
^W1REP("E","W4CSPR",0,"SUGP1","SH")
1
^W1REP("E","W4CSPR",0,"x1")
zenk;5,0
^W1REP("E","W4CSPR",0,"x2")
hixtl dgpd;10,2
^W1REP("E","W4CSPR",0,"x3")
ehp mekq;10,2
^W1REP("E","W4CSPR",0,"x4")
;,
^W1REP("E","W4CSPR","COD")
MLZR*MLZR1*SUGP*SUGP1*PAR*PAR1*x1*x2*x3
^W1REP("E","W4CSPR","CT")
1*2*0*0*0*0*0
^W1REP("E","W4CSPR","FLD")
MLZR*SUGP*PAR*x1*x2*x3
^W1REP("E","W4CSPR","FLD0")
******
^W1REP("E","W4CSPR","GLOB1")
^VRM(PRTN)
^W1REP("E","W4CSPR","GLOB2")
^VRM(PRTN,MLZR,SUGP,PAR)
^W1REP("E","W4CSPR","LPT")
S
^W1REP("E","W4CSPR","MIUN")
1*2*3*4*2*0*0
^W1REP("E","W4CSPR","QUERY","mihixt itl ze|mi`tew","CT")
1*2*0*0*0*0*0
^W1REP("E","W4CSPR","QUERY","mihixt itl ze|mi`tew","FLD0")
******
^W1REP("E","W4CSPR","QUERY","mihixt itl ze|mi`tew","MIUN")
1*2*3*4*2*0*0
^W1REP("E","W4CSPR","QUERY","mihixt itl ze|mi`tew","SIK0")
1*0*0*0*0*0*0
^W1REP("E","W4CSPR","QUERY","ze|mi`tew itl mihixt","CT")
0*2*0*0*0*0*0
^W1REP("E","W4CSPR","QUERY","ze|mi`tew itl mihixt","FLD0")
*****
^W1REP("E","W4CSPR","QUERY","ze|mi`tew itl mihixt","MIUN")
3*1*2*4*2*0*0
^W1REP("E","W4CSPR","QUERY","ze|mi`tew itl mihixt","SIK0")
0*1*1*0*0*0*0
^W1REP("E","W4CSPR","SHP","KOD")
P1DMZPR
^W1REP("E","W4CSPR","SHP","PROG")
S MAS(5)=MEDAT,MAS(10)=ADDAT
^W1REP("E","W4CSPR","SIK")
1*1*1*
^W1REP("E","W4CSPR","SIK0")
1*0*0*0*0*0*0
^W1REP("E","W4CSPR","US",4)
D PAR^W4DMZPR
^W1REP("E","W4DCIB")
qeaiq zegewl ly minelyz g"ec 
^W1REP("E","W4DCIB",0,"CARD")
'qn;0
^W1REP("E","W4DCIB",0,"CARD","SET")
1
^W1REP("E","W4DCIB",0,"CARD","SH")
1
^W1REP("E","W4DCIB",0,"CMP")
dxag 'qn;8
^W1REP("E","W4DCIB",0,"CMP","SET")
1
^W1REP("E","W4DCIB",0,"CMP","SH")
1
^W1REP("E","W4DCIB",0,"HZ")
dpnfd 'qn;9
^W1REP("E","W4DCIB",0,"HZ","SET")
1
^W1REP("E","W4DCIB",0,"HZ","SH")
1
^W1REP("E","W4DCIB",0,"HZLK")
gewl zpnfd;10
^W1REP("E","W4DCIB",0,"HZLK","SET")
1
^W1REP("E","W4DCIB",0,"HZLK","SH")
1
^W1REP("E","W4DCIB",0,"TRH")
melyz jix`z;8D
^W1REP("E","W4DCIB",0,"TRH","SET")
0
^W1REP("E","W4DCIB",0,"TRH","SH")
1
^W1REP("E","W4DCIB",0,"x1")
qihxk 'qn;22,0
^W1REP("E","W4DCIB",0,"x2")
melyz mekq;10,2
^W1REP("E","W4DCIB",0,"x3")
;,
^W1REP("E","W4DCIB","COD")
TRH*HZ*CMP*HZLK*x1*x2
^W1REP("E","W4DCIB","CT")
0*0*0*0
^W1REP("E","W4DCIB","FLD")
TRH*HZ*CMP*HZLK*x1*x2
^W1REP("E","W4DCIB","FLD0")

^W1REP("E","W4DCIB","GLOB1")
^|$$^%W1UCI(JB)|VRM(PRTN)
^W1REP("E","W4DCIB","GLOB2")
^|$$^%W1UCI(JB)|VRM(PRTN,DT,HZ,CMP,HZLK)
^W1REP("E","W4DCIB","LPT")
B
^W1REP("E","W4DCIB","MIUN")
1*2*3*4
^W1REP("E","W4DCIB","QUERY","fkexn mikix`z itl","CT")
0*0*0*0
^W1REP("E","W4DCIB","QUERY","fkexn mikix`z itl","FLD0")
*-*-*-*-*
^W1REP("E","W4DCIB","QUERY","fkexn mikix`z itl","MIUN")
1*2*3*4
^W1REP("E","W4DCIB","QUERY","fkexn mikix`z itl","SIK0")
0*0*0*0
^W1REP("E","W4DCIB","QUERY","fkexn zexag itl","CT")
0*0*0*0
^W1REP("E","W4DCIB","QUERY","fkexn zexag itl","FLD0")
*-**-*-*
^W1REP("E","W4DCIB","QUERY","fkexn zexag itl","MIUN")
2*3*1*4
^W1REP("E","W4DCIB","QUERY","fkexn zexag itl","SIK0")
0*0*1*0
^W1REP("E","W4DCIB","QUERY","hxetn mikix`z itl","CT")
0*0*0*0
^W1REP("E","W4DCIB","QUERY","hxetn mikix`z itl","FLD0")

^W1REP("E","W4DCIB","QUERY","hxetn mikix`z itl","MIUN")
1*2*3*4
^W1REP("E","W4DCIB","QUERY","hxetn mikix`z itl","SIK0")
1*0*0*0
^W1REP("E","W4DCIB","QUERY","hxetn zexag itl","CT")
0*0*0*0
^W1REP("E","W4DCIB","QUERY","hxetn zexag itl","FLD0")

^W1REP("E","W4DCIB","QUERY","hxetn zexag itl","MIUN")
2*3*1*4
^W1REP("E","W4DCIB","QUERY","hxetn zexag itl","SIK0")
1*0*1*0
^W1REP("E","W4DCIB","SIK")
0*1*
^W1REP("E","W4DCIB","SIK0")
1*0*0*0
^W1REP("E","W4DCIB","US",2)
S TRH=$$^%L1DC(DT,1)
^W1REP("E","W4DCIB","US",5)
D HZLK^W4DCIB
^W1REP("E","W4LEVD")
xvewn micaer g"ec
^W1REP("E","W4LEVD",0,"KV")
dveaw 'qn;9
^W1REP("E","W4LEVD",0,"KV","FILE")
^|$$^%W1UCI(JB)|LEVKVZ
^W1REP("E","W4LEVD",0,"KV","M2")
S KV1=$G(@$$^W4GL("LEVKVZ")@(KV))
^W1REP("E","W4LEVD",0,"KV","OUT")
KV1
^W1REP("E","W4LEVD",0,"KV","SET")
0
^W1REP("E","W4LEVD",0,"KV1")
dveaw my;12H
^W1REP("E","W4LEVD",0,"KV1","SET")
0
^W1REP("E","W4LEVD",0,"KV1","SH")
1
^W1REP("E","W4LEVD",0,"NOM")
dxey;5
^W1REP("E","W4LEVD",0,"NOM","SET")
1
^W1REP("E","W4LEVD",0,"NOM","SH")
1
^W1REP("E","W4LEVD",0,"STRING")
caer 'qn;8
^W1REP("E","W4LEVD",0,"STRING","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("E","W4LEVD",0,"STRING","M2")
S STRING1=$$^W4NAME(STRING)
^W1REP("E","W4LEVD",0,"STRING","OUT")
STRING1
^W1REP("E","W4LEVD",0,"STRING","SET")
1
^W1REP("E","W4LEVD",0,"STRING1")
caer my;16H
^W1REP("E","W4LEVD",0,"STRING1","SET")
0
^W1REP("E","W4LEVD",0,"STRING1","SH")
1
^W1REP("E","W4LEVD",0,"x1")
dqipk jix`z;11,0
^W1REP("E","W4LEVD",0,"x2")
mei;3,0
^W1REP("E","W4LEVD",0,"x3")
dry;5,0
^W1REP("E","W4LEVD",0,"x4")
d`ivi jix`z;11,0
^W1REP("E","W4LEVD",0,"x5")
mei;3,0
^W1REP("E","W4LEVD",0,"x6")
dry;5,0
^W1REP("E","W4LEVD",0,"x7")
zery k"dq;9,2
^W1REP("E","W4LEVD",0,"x8")
;,
^W1REP("E","W4LEVD","COD")
KV*KV1*STRING*STRING1*NOM*x1*x2*x3*x4*x5*x6*x7
^W1REP("E","W4LEVD","CT")
2*0
^W1REP("E","W4LEVD","FLD")
KV*STRING*NOM*x1*x2*x3*x4*x5*x6*x7
^W1REP("E","W4LEVD","GLOB1")
^|$$^%W1UCI(JB)|TEMP(PRTN)
^W1REP("E","W4LEVD","GLOB2")
^|$$^%W1UCI(JB)|TEMP(PRTN,KV,STRING,NOM)
^W1REP("E","W4LEVD","LPT")
B
^W1REP("E","W4LEVD","MIUN")
1*2
^W1REP("E","W4LEVD","SIK")
******1*
^W1REP("E","W4LEVD","SIK0")
1*0
^W1REP("E","W4LEVD","US",2)
S KV1=$G(@$$^W4GL("LEVKVZ")@(KV))
^W1REP("E","W4LEVD","US",4)
D TM^W4LEVD
^W1REP("E","W4MHRA")
zewlgn itl zexikn
^W1REP("E","W4MHRA",0,"DAT")
jix`z;8D
^W1REP("E","W4MHRA",0,"DAT","SH")
1
^W1REP("E","W4MHRA",0,"DATT")
jix`z;8D
^W1REP("E","W4MHRA",0,"DATT","SET")
0
^W1REP("E","W4MHRA",0,"DATT","SH")
1
^W1REP("E","W4MHRA",0,"MHL")
dwlgn;5
^W1REP("E","W4MHRA",0,"MHL","FILE")
^DEP
^W1REP("E","W4MHRA",0,"MHL","OUT")
MHL1
^W1REP("E","W4MHRA",0,"MHL","SET")
0
^W1REP("E","W4MHRA",0,"MHL1")
xe`z;12H
^W1REP("E","W4MHRA",0,"MHL1","SET")
0
^W1REP("E","W4MHRA",0,"MHL1","SH")
0
^W1REP("E","W4MHRA",0,"PAR")
hixt;8
^W1REP("E","W4MHRA",0,"PAR","FILE")
^PAR
^W1REP("E","W4MHRA",0,"PAR","M2")
S PAR1=$$SHEM^W4P(PAR)
^W1REP("E","W4MHRA",0,"PAR","OUT")
PAR1
^W1REP("E","W4MHRA",0,"PAR","SET")
0
^W1REP("E","W4MHRA",0,"PAR1")
hixt my;12H
^W1REP("E","W4MHRA",0,"PAR1","SET")
0
^W1REP("E","W4MHRA",0,"PAR1","SH")
1
^W1REP("E","W4MHRA",0,"PARIT")
hixt cew;8.
^W1REP("E","W4MHRA",0,"PARIT","FILE")
^PAR
^W1REP("E","W4MHRA",0,"PARIT","M2")
D PAR1^L2MHIRA
^W1REP("E","W4MHRA",0,"PARIT","OUT")
PARIT1
^W1REP("E","W4MHRA",0,"PARIT1")
hixt xe`z;18H
^W1REP("E","W4MHRA",0,"PARIT1","SH")
0
^W1REP("E","W4MHRA",0,"SUGP")
dveaw;5
^W1REP("E","W4MHRA",0,"SUGP","FILE")
^PARSUG
^W1REP("E","W4MHRA",0,"SUGP","OUT")
SUGP1
^W1REP("E","W4MHRA",0,"SUGP","SET")
0
^W1REP("E","W4MHRA",0,"SUGP1")
dveaw xe`z;12H
^W1REP("E","W4MHRA",0,"SUGP1","SET")
0
^W1REP("E","W4MHRA",0,"SUGP1","SH")
0
^W1REP("E","W4MHRA",0,"x1")
zenk;7,2
^W1REP("E","W4MHRA",0,"x2")
mekq;10,2
^W1REP("E","W4MHRA",0,"x3")
dxikn xign;10,2
^W1REP("E","W4MHRA",0,"x4")
n"rn iptl;10,2
^W1REP("E","W4MHRA",0,"x5")
;,
^W1REP("E","W4MHRA","COD")
MHL*MHL1*SUGP*SUGP1*PAR*PAR1*DATT*x1*x2*x3*x4
^W1REP("E","W4MHRA","CT")
1*2*0*0*2*0*0
^W1REP("E","W4MHRA","FLD")
MHL*SUGP*PAR*DATT*x1*x2*x3*x4
^W1REP("E","W4MHRA","FLD0")
-*-*-****-*
^W1REP("E","W4MHRA","GLOB1")
^PLUTOT
^W1REP("E","W4MHRA","GLOB2")
^PLUTOT(DAT,MRK,PARIT)
^W1REP("E","W4MHRA","LPT")
S
^W1REP("E","W4MHRA","MIUN")
1*3*4*1*3*4**0
^W1REP("E","W4MHRA","QUERY","mini itl fkexn","CT")
1*2*0*0*2*0*0
^W1REP("E","W4MHRA","QUERY","mini itl fkexn","FLD0")
-*-*-****-*
^W1REP("E","W4MHRA","QUERY","mini itl fkexn","MIUN")
1*3*4*1*3*4**0
^W1REP("E","W4MHRA","QUERY","mini itl fkexn","SIK0")
1*1*0*0*1*0*0
^W1REP("E","W4MHRA","QUERY","mini itl hxetn","CT")
1*2*0*2*2*0*0
^W1REP("E","W4MHRA","QUERY","mini itl hxetn","FLD0")
*******
^W1REP("E","W4MHRA","QUERY","mini itl hxetn","MIUN")
1*3*4*2*3*4**0
^W1REP("E","W4MHRA","QUERY","mini itl hxetn","SIK0")
1*1*0*1*1*0*0
^W1REP("E","W4MHRA","QUERY","zeveaw ila hxetn","CT")
1*2*0*0*2*0*0
^W1REP("E","W4MHRA","QUERY","zeveaw ila hxetn","FLD0")
*-**-****
^W1REP("E","W4MHRA","QUERY","zeveaw ila hxetn","MIUN")
1*2*3*4*3*4**0
^W1REP("E","W4MHRA","QUERY","zeveaw ila hxetn","SIK0")
1*1*0*0*1*0*0
^W1REP("E","W4MHRA","QUERY","zeveawe zewlgn itl fkexn","CT")
2*0*0*0*2*0*0
^W1REP("E","W4MHRA","QUERY","zeveawe zewlgn itl fkexn","FLD0")
**-*-****
^W1REP("E","W4MHRA","QUERY","zeveawe zewlgn itl fkexn","MIUN")
1*2*3*4*3*4**0
^W1REP("E","W4MHRA","QUERY","zeveawe zewlgn itl fkexn","SIK0")
1*0*0*0*1*0*0
^W1REP("E","W4MHRA","QUERY","zeveawe zewlgn itl hxetn","CT")
1*2*0*0*2*0*0
^W1REP("E","W4MHRA","QUERY","zeveawe zewlgn itl hxetn","FLD0")
***-****
^W1REP("E","W4MHRA","QUERY","zeveawe zewlgn itl hxetn","MIUN")
1*2*3*4*3*4**0
^W1REP("E","W4MHRA","QUERY","zeveawe zewlgn itl hxetn","SIK0")
1*1*0*0*1*0*0
^W1REP("E","W4MHRA","SIK")
1*1*0*1**1*0*
^W1REP("E","W4MHRA","SIK0")
1*1*0*0*1*0*0
^W1REP("E","W4MHRA","US",1)
D DAT^W4DEPGR
^W1REP("E","W4MHRA","US",3)
D PAR^W4DEPGR
^W1REP("E","W4MZPR")
mixvln itl mihixt g"ec
^W1REP("E","W4MZPR",0,"MLZR")
xvln;5.
^W1REP("E","W4MZPR",0,"MLZR","FILE")
^NAME
^W1REP("E","W4MZPR",0,"MLZR","M2")
S MLZR1=$$^P1NAME(MLZR)
^W1REP("E","W4MZPR",0,"MLZR","OUT")
MLZR1
^W1REP("E","W4MZPR",0,"MLZR","SET")
1
^W1REP("E","W4MZPR",0,"MLZR1")
xvln my;12H
^W1REP("E","W4MZPR",0,"MLZR1","SET")
0
^W1REP("E","W4MZPR",0,"MLZR1","SH")
1
^W1REP("E","W4MZPR",0,"PAR")
hixt;8
^W1REP("E","W4MZPR",0,"PAR","FILE")
^PAR
^W1REP("E","W4MZPR",0,"PAR","M2")
S PAR1=$$SHEM^W4P(PAR)
^W1REP("E","W4MZPR",0,"PAR","OUT")
PAR1
^W1REP("E","W4MZPR",0,"PAR","SET")
1
^W1REP("E","W4MZPR",0,"PAR1")
hixt xe`z;20H
^W1REP("E","W4MZPR",0,"PAR1","SET")
0
^W1REP("E","W4MZPR",0,"PAR1","SH")
0
^W1REP("E","W4MZPR",0,"SUGP")
hixt beq;3
^W1REP("E","W4MZPR",0,"SUGP","FILE")
^PARSUG
^W1REP("E","W4MZPR",0,"SUGP","OUT")
SUGP1
^W1REP("E","W4MZPR",0,"SUGP","SET")
1
^W1REP("E","W4MZPR",0,"SUGP1")
beq xe`z;10H
^W1REP("E","W4MZPR",0,"SUGP1","SET")
0
^W1REP("E","W4MZPR",0,"SUGP1","SH")
1
^W1REP("E","W4MZPR",0,"x1")
zenk;5,0
^W1REP("E","W4MZPR",0,"x2")
hixtl dgpd;10,2
^W1REP("E","W4MZPR",0,"x3")
ehp mekq;10,2
^W1REP("E","W4MZPR",0,"x4")
;,
^W1REP("E","W4MZPR","COD")
MLZR*MLZR1*SUGP*SUGP1*PAR*PAR1*x1*x2*x3
^W1REP("E","W4MZPR","CT")
1*2*0*0*0*0*0
^W1REP("E","W4MZPR","FLD")
MLZR*SUGP*PAR*x1*x2*x3
^W1REP("E","W4MZPR","FLD0")
******
^W1REP("E","W4MZPR","GLOB1")
^VRM(PRTN)
^W1REP("E","W4MZPR","GLOB2")
^VRM(PRTN,MLZR,SUGP,PAR)
^W1REP("E","W4MZPR","LPT")
S
^W1REP("E","W4MZPR","MIUN")
1*2*3*4*2*0*0
^W1REP("E","W4MZPR","QUERY","mihixt itl mixvln","CT")
1*2*0*0*0*0*0
^W1REP("E","W4MZPR","QUERY","mihixt itl mixvln","FLD0")
******
^W1REP("E","W4MZPR","QUERY","mihixt itl mixvln","MIUN")
1*2*3*4*2*0*0
^W1REP("E","W4MZPR","QUERY","mihixt itl mixvln","SIK0")
1*0*0*0*0*0*0
^W1REP("E","W4MZPR","QUERY","mixvln itl mihixt","CT")
0*2*0*0*0*0*0
^W1REP("E","W4MZPR","QUERY","mixvln itl mihixt","FLD0")
*****
^W1REP("E","W4MZPR","QUERY","mixvln itl mihixt","MIUN")
3*1*2*4*2*0*0
^W1REP("E","W4MZPR","QUERY","mixvln itl mihixt","SIK0")
0*1*1*0*0*0*0
^W1REP("E","W4MZPR","SHP","KOD")
P1DMZPR
^W1REP("E","W4MZPR","SHP","PROG")
S MAS(5)=MEDAT,MAS(10)=ADDAT
^W1REP("E","W4MZPR","SIK")
1*1*1*
^W1REP("E","W4MZPR","SIK0")
1*0*0*0*0*0*0
^W1REP("E","W4MZPR","US",4)
D PAR^W4DMZPR
^W1REP("E","W4PARS")
zery itl mihixt g"ec
^W1REP("E","W4PARS",0,"DAT")
;0
^W1REP("E","W4PARS",0,"DAT","SH")
1
^W1REP("E","W4PARS",0,"DEP")
dwlgn;5
^W1REP("E","W4PARS",0,"DEP","FILE")
^DEP
^W1REP("E","W4PARS",0,"DEP","OUT")
DEP1
^W1REP("E","W4PARS",0,"DEP","SET")
0
^W1REP("E","W4PARS",0,"DEP1")
dwlgn my;12H
^W1REP("E","W4PARS",0,"DEP1","SET")
0
^W1REP("E","W4PARS",0,"DEP1","SH")
1
^W1REP("E","W4PARS",0,"PAR")
hixt;8
^W1REP("E","W4PARS",0,"PAR","FILE")
^PAR
^W1REP("E","W4PARS",0,"PAR","M2")
S PAR1=$$SHEM^W4P(PAR)
^W1REP("E","W4PARS",0,"PAR","OUT")
PAR1
^W1REP("E","W4PARS",0,"PAR","SET")
1
^W1REP("E","W4PARS",0,"PAR1")
hixt xe`z;20H
^W1REP("E","W4PARS",0,"PAR1","SET")
0
^W1REP("E","W4PARS",0,"PAR1","SH")
0
^W1REP("E","W4PARS",0,"SHAA")
dry;5
^W1REP("E","W4PARS",0,"SHAA","SH")
1
^W1REP("E","W4PARS",0,"SHAA1")
dry;6
^W1REP("E","W4PARS",0,"SHAA1","SET")
0
^W1REP("E","W4PARS",0,"SHAA1","SH")
1
^W1REP("E","W4PARS",0,"SUGP")
dveaw;5
^W1REP("E","W4PARS",0,"SUGP","FILE")
^PARSUG
^W1REP("E","W4PARS",0,"SUGP","OUT")
SUGP1
^W1REP("E","W4PARS",0,"SUGP","SET")
0
^W1REP("E","W4PARS",0,"SUGP1")
dveaw xe`z;11H
^W1REP("E","W4PARS",0,"SUGP1","SET")
0
^W1REP("E","W4PARS",0,"SUGP1","SH")
1
^W1REP("E","W4PARS",0,"TRH")
jix`z;8D
^W1REP("E","W4PARS",0,"TRH","SET")
0
^W1REP("E","W4PARS",0,"TRH","SH")
1
^W1REP("E","W4PARS",0,"x1")
zenk;6,0
^W1REP("E","W4PARS",0,"x2")
mekq;9,2
^W1REP("E","W4PARS",0,"x3")
dgpd;8,2
^W1REP("E","W4PARS",0,"x4")
k"dq;9,2
^W1REP("E","W4PARS",0,"x5")
;,
^W1REP("E","W4PARS","COD")
DEP*DEP1*SHAA1*TRH*SUGP*SUGP1*PAR*PAR1*x1*x2*x3*x4
^W1REP("E","W4PARS","CT")
2*2*2*2*0
^W1REP("E","W4PARS","FLD")
DEP*SHAA1*TRH*SUGP*PAR*x1*x2*x3*x4
^W1REP("E","W4PARS","FLD0")
**-******
^W1REP("E","W4PARS","GLOB1")
^PLUTOT
^W1REP("E","W4PARS","GLOB2")
^PLUTOT(DAT,MRK,PAR,SHAA)
^W1REP("E","W4PARS","LPT")
B
^W1REP("E","W4PARS","MIUN")
2*1*2*3*4
^W1REP("E","W4PARS","QUERY",".mihixte zery itl hxetn","CT")
2*2*2*2*0
^W1REP("E","W4PARS","QUERY",".mihixte zery itl hxetn","FLD0")
**-******
^W1REP("E","W4PARS","QUERY",".mihixte zery itl hxetn","MIUN")
2*1*2*3*4
^W1REP("E","W4PARS","QUERY",".mihixte zery itl hxetn","SIK0")
1*1*1*1*0
^W1REP("E","W4PARS","QUERY",".zerye mihixt itl hxetn","CT")
1*1*2*2*0
^W1REP("E","W4PARS","QUERY",".zerye mihixt itl hxetn","FLD0")
**-******
^W1REP("E","W4PARS","QUERY",".zerye mihixt itl hxetn","MIUN")
1*2*2*3*4
^W1REP("E","W4PARS","QUERY",".zerye mihixt itl hxetn","SIK0")
1*1*1*1*0
^W1REP("E","W4PARS","QUERY","fkexn","CT")
1*0*2*2*0
^W1REP("E","W4PARS","QUERY","fkexn","FLD0")
-**-*-*-*-***
^W1REP("E","W4PARS","QUERY","fkexn","MIUN")
1*1*1*2*3
^W1REP("E","W4PARS","QUERY","fkexn","SIK0")
1*0*1*1*0
^W1REP("E","W4PARS","QUERY","fkexn mihixt itl g""ec","CT")
1*0*2*2*0
^W1REP("E","W4PARS","QUERY","fkexn mihixt itl g""ec","FLD0")
*-*-******
^W1REP("E","W4PARS","QUERY","fkexn mihixt itl g""ec","MIUN")
1*2*1*2*3
^W1REP("E","W4PARS","QUERY","fkexn mihixt itl g""ec","SIK0")
1*0*1*1*0
^W1REP("E","W4PARS","QUERY","mikix`z itl hxetn","CT")
1*1*2*2*0
^W1REP("E","W4PARS","QUERY","mikix`z itl hxetn","FLD0")
*******
^W1REP("E","W4PARS","QUERY","mikix`z itl hxetn","MIUN")
1*2*3*4*5
^W1REP("E","W4PARS","QUERY","mikix`z itl hxetn","SIK0")
1*1*1*1*0
^W1REP("E","W4PARS","SHP","KOD")
PARS
^W1REP("E","W4PARS","SHP","PROG")
S MAS(5)=$$^%L1DC(METRH,1),MAS(10)=$$^%L1DC(ADTRH,1),MAS(15)=MESHAA1#24,MAS(20)=$S(ADSHAA1<40:ADSHAA1#24,1:ADSHAA1)
^W1REP("E","W4PARS","SIK")
1*1*1*1*
^W1REP("E","W4PARS","SIK0")
1*1*1*1*0
^W1REP("E","W4PARS","US",1)
D DAT^W4DPARS
^W1REP("E","W4PARS","US",3)
D PAR^W4DPARS
^W1REP("E","W4PARS","US",4)
D SHAA^W4DPARS
^W1REP("E","W4PRHZ")
zepnfd itl mihixt zxikn g"ec 
^W1REP("E","W4PRHZ",0,"HB")
zipeayg;8
^W1REP("E","W4PRHZ",0,"HZM")
dpnfd;7
^W1REP("E","W4PRHZ",0,"HZM","SET")
1
^W1REP("E","W4PRHZ",0,"HZM","SH")
1
^W1REP("E","W4PRHZ",0,"LKH")
gewl 'qn;10
^W1REP("E","W4PRHZ",0,"LKH","FILE")
^LKH
^W1REP("E","W4PRHZ",0,"LKH","OUT")
LKH1
^W1REP("E","W4PRHZ",0,"LKH1")
gewl my;20H
^W1REP("E","W4PRHZ",0,"LKHN")
gewl 'qn;11
^W1REP("E","W4PRHZ",0,"LKHN","FILE")
^LKH
^W1REP("E","W4PRHZ",0,"LKHN","OUT")
LKHN1
^W1REP("E","W4PRHZ",0,"LKHN","SET")
1
^W1REP("E","W4PRHZ",0,"LKHN1")
gewl my;14H
^W1REP("E","W4PRHZ",0,"LKHN1","SET")
0
^W1REP("E","W4PRHZ",0,"LKHN1","SH")
1
^W1REP("E","W4PRHZ",0,"NAME")
gewl my;12H
^W1REP("E","W4PRHZ",0,"NAME","SH")
1
^W1REP("E","W4PRHZ",0,"NCAB")
zipeayg;6
^W1REP("E","W4PRHZ",0,"NCAB","SH")
0
^W1REP("E","W4PRHZ",0,"NMB")
gewl xtqn;10
^W1REP("E","W4PRHZ",0,"NMB","FILE")
^LKH
^W1REP("E","W4PRHZ",0,"NMB","OUT")
NAME
^W1REP("E","W4PRHZ",0,"PAR")
hixt 'qn;8
^W1REP("E","W4PRHZ",0,"PAR","FILE")
^PAR
^W1REP("E","W4PRHZ",0,"PAR","M2")
S PAR1=$$SHEM^W4P(PAR)
^W1REP("E","W4PRHZ",0,"PAR","OUT")
PAR1
^W1REP("E","W4PRHZ",0,"PAR","SET")
1
^W1REP("E","W4PRHZ",0,"PAR1")
hixt xe`z;16H
^W1REP("E","W4PRHZ",0,"PAR1","SET")
0
^W1REP("E","W4PRHZ",0,"PAR1","SH")
1
^W1REP("E","W4PRHZ",0,"PSL")
gily cew;3
^W1REP("E","W4PRHZ",0,"PSL","FILE")
^P1SL
^W1REP("E","W4PRHZ",0,"PSL","OUT")
PSL1
^W1REP("E","W4PRHZ",0,"PSL1")
gily my;10H
^W1REP("E","W4PRHZ",0,"PSL1","SH")
1
^W1REP("E","W4PRHZ",0,"SHAA")
dryl;7
^W1REP("E","W4PRHZ",0,"SHAA","SET")
1
^W1REP("E","W4PRHZ",0,"SHAA","SH")
1
^W1REP("E","W4PRHZ",0,"SL")
gily cew;5
^W1REP("E","W4PRHZ",0,"SL","FILE")
^P1SL
^W1REP("E","W4PRHZ",0,"SL","OUT")
SL1
^W1REP("E","W4PRHZ",0,"SL1")
gily my;12H
^W1REP("E","W4PRHZ",0,"SUGL")
zegewl zveaw;8
^W1REP("E","W4PRHZ",0,"SUGL","FILE")
^SUGL
^W1REP("E","W4PRHZ",0,"SUGL","OUT")
SUGL1
^W1REP("E","W4PRHZ",0,"SUGL","SET")
1
^W1REP("E","W4PRHZ",0,"SUGL1")
dveaw my;12H
^W1REP("E","W4PRHZ",0,"SUGL1","SET")
0
^W1REP("E","W4PRHZ",0,"SUGL1","SH")
1
^W1REP("E","W4PRHZ",0,"SUGT")
melyz beq;5
^W1REP("E","W4PRHZ",0,"SUGT","SH")
1
^W1REP("E","W4PRHZ",0,"TRH")
jix`z;8D
^W1REP("E","W4PRHZ",0,"TRH","M2")
S TRH=$ZD(DT,"DD.MM.YY")
^W1REP("E","W4PRHZ",0,"TRH","SET")
0
^W1REP("E","W4PRHZ",0,"TRH","SH")
1
^W1REP("E","W4PRHZ",0,"TS")
melyzl;8
^W1REP("E","W4PRHZ",0,"TSHL")
melyzl;8
^W1REP("E","W4PRHZ",0,"TSHL","OUT")
TSHL
^W1REP("E","W4PRHZ",0,"x1")
zenk;4,0
^W1REP("E","W4PRHZ",0,"x2")
mekq;8,2
^W1REP("E","W4PRHZ",0,"x3")
hixtl dgpd;8,2
^W1REP("E","W4PRHZ",0,"x4")
dgpd ixg`;8,2
^W1REP("E","W4PRHZ",0,"x5")
;,
^W1REP("E","W4PRHZ","COD")
TRH*SHAA*SUGL*SUGL1*LKHN*LKHN1*HZM*PAR*PAR1*x1*x2*x3*x4
^W1REP("E","W4PRHZ","CT")
0*0*0*0*0*2
^W1REP("E","W4PRHZ","FLD")
TRH*SHAA*SUGL*LKHN*HZM*PAR*x1*x2*x3*x4
^W1REP("E","W4PRHZ","FLD0")
**-*-****
^W1REP("E","W4PRHZ","GLOB1")
^VRM(PRTN)
^W1REP("E","W4PRHZ","GLOB2")
^VRM(PRTN,DT,SHAA,SUGL,LKHN,HZM,PAR)
^W1REP("E","W4PRHZ","LPT")
B
^W1REP("E","W4PRHZ","MIUN")
3*4***2*1
^W1REP("E","W4PRHZ","MIUN","PROG")
TRH^W4PRHZ
^W1REP("E","W4PRHZ","QUERY","mihixt itl oein -  hxetn","CT")
0*0*0*0*0*2
^W1REP("E","W4PRHZ","QUERY","mihixt itl oein -  hxetn","FLD0")
**-*-****
^W1REP("E","W4PRHZ","QUERY","mihixt itl oein -  hxetn","MIUN")
3*4***2*1
^W1REP("E","W4PRHZ","QUERY","mihixt itl oein -  hxetn","SIK0")
0*0*0*0*0*1
^W1REP("E","W4PRHZ","QUERY","mikix`z itl oein -  hxetn","CT")
2*0*0*0*0*0
^W1REP("E","W4PRHZ","QUERY","mikix`z itl oein -  hxetn","FLD0")
*-*-*-******
^W1REP("E","W4PRHZ","QUERY","mikix`z itl oein -  hxetn","MIUN")
1****2*3
^W1REP("E","W4PRHZ","QUERY","mikix`z itl oein -  hxetn","SIK0")
1*0*0*0*0*0
^W1REP("E","W4PRHZ","QUERY","zepnfd itl oein -  hxetn","CT")
0*0*0*0*2*0
^W1REP("E","W4PRHZ","QUERY","zepnfd itl oein -  hxetn","FLD0")
**-*-******
^W1REP("E","W4PRHZ","QUERY","zepnfd itl oein -  hxetn","MIUN")
3*4***1*2
^W1REP("E","W4PRHZ","QUERY","zepnfd itl oein -  hxetn","SIK0")
0*0*0*0*1*0
^W1REP("E","W4PRHZ","SHP","KOD")
P1HZH
^W1REP("E","W4PRHZ","SHP","PROG")
S MAS(5)="zepnfd itl mihixt g""ec"
^W1REP("E","W4PRHZ","SIK")
1*1*1*1*
^W1REP("E","W4PRHZ","SIK0")
0*0*0*0*0*1
^W1REP("E","W4PRHZ","US",2)
S TRH=$ZD(DT,"DD.MM.YY")
^W1REP("E","W4PRHZ","US",7)
D PAR^W4PRHZ
^W1REP("E","W4SHPR")
ogley beq itl mihixt g"ec
^W1REP("E","W4SHPR",0,"DEP")
dwlgn;5
^W1REP("E","W4SHPR",0,"DEP","FILE")
^DEP
^W1REP("E","W4SHPR",0,"DEP","OUT")
DEP1
^W1REP("E","W4SHPR",0,"DEP","SET")
1
^W1REP("E","W4SHPR",0,"DEP1")
xe`z;12H
^W1REP("E","W4SHPR",0,"DEP1","SET")
0
^W1REP("E","W4SHPR",0,"DEP1","SH")
1
^W1REP("E","W4SHPR",0,"MLZR")
xvln;9
^W1REP("E","W4SHPR",0,"MLZR","M2")
S MLZR1=$$^P1NAME(MLZR)
^W1REP("E","W4SHPR",0,"MLZR","OUT")
MLZR1
^W1REP("E","W4SHPR",0,"MLZR1")
xvln my;12H
^W1REP("E","W4SHPR",0,"MLZR1","SH")
0
^W1REP("E","W4SHPR",0,"PAR")
hixt;8
^W1REP("E","W4SHPR",0,"PAR","FILE")
^PAR
^W1REP("E","W4SHPR",0,"PAR","M2")
S PAR1=$$SHEM^W4P(PAR)
^W1REP("E","W4SHPR",0,"PAR","OUT")
PAR1
^W1REP("E","W4SHPR",0,"PAR","SET")
1
^W1REP("E","W4SHPR",0,"PAR1")
hixt xe`z;20H
^W1REP("E","W4SHPR",0,"PAR1","SET")
0
^W1REP("E","W4SHPR",0,"PAR1","SH")
1
^W1REP("E","W4SHPR",0,"SHULH")
ogley;3
^W1REP("E","W4SHPR",0,"SHULH","SET")
1
^W1REP("E","W4SHPR",0,"SHULH","SH")
1
^W1REP("E","W4SHPR",0,"SUGP")
hixt beq;3
^W1REP("E","W4SHPR",0,"SUGP","FILE")
^PARSUG
^W1REP("E","W4SHPR",0,"SUGP","OUT")
SUGP1
^W1REP("E","W4SHPR",0,"SUGP","SET")
1
^W1REP("E","W4SHPR",0,"SUGP1")
beq xe`z;10H
^W1REP("E","W4SHPR",0,"SUGP1","SET")
0
^W1REP("E","W4SHPR",0,"SUGP1","SH")
0
^W1REP("E","W4SHPR",0,"SUGS")
ogley beq;8
^W1REP("E","W4SHPR",0,"SUGS","FILE")
^SUGS
^W1REP("E","W4SHPR",0,"SUGS","OUT")
SUGS1
^W1REP("E","W4SHPR",0,"SUGS","SET")
1
^W1REP("E","W4SHPR",0,"SUGS1")
xe`z;12H
^W1REP("E","W4SHPR",0,"SUGS1","SET")
0
^W1REP("E","W4SHPR",0,"SUGS1","SH")
1
^W1REP("E","W4SHPR",0,"x1")
zenk;5,0
^W1REP("E","W4SHPR",0,"x2")
dgpd iptl;10,2
^W1REP("E","W4SHPR",0,"x3")
hixtl dgpd;10,2
^W1REP("E","W4SHPR",0,"x4")
OTH dgpd;8,2
^W1REP("E","W4SHPR",0,"x5")
zegpd ixg`;10,2
^W1REP("E","W4SHPR",0,"x6")
;,
^W1REP("E","W4SHPR","COD")
SUGS*SUGS1*SHULH*DEP*DEP1*SUGP*SUGP1*PAR*PAR1*x1*x2*x3*x4*x5
^W1REP("E","W4SHPR","CT")
1*2*2*2*0*0*0
^W1REP("E","W4SHPR","FLD")
SUGS*SHULH*DEP*SUGP*PAR*x1*x2*x3*x4*x5
^W1REP("E","W4SHPR","FLD0")
*-*-*******
^W1REP("E","W4SHPR","GLOB1")
^VRM(PRTN)
^W1REP("E","W4SHPR","GLOB2")
^VRM(PRTN,SUGS,SHULH,DEP,SUGP,PAR)
^W1REP("E","W4SHPR","LPT")
S
^W1REP("E","W4SHPR","MIUN")
1*2*2*2*3*0*0
^W1REP("E","W4SHPR","SHP","KOD")
P1DMZPR
^W1REP("E","W4SHPR","SHP","PROG")
S MAS(5)=MEDAT,MAS(10)=ADDAT
^W1REP("E","W4SHPR","SIK")
1*1*1*1*1*
^W1REP("E","W4SHPR","SIK0")
1*0*1*1*0*0*0
^W1REP("E","W4SHPR","US",6)
D PAR^W4DPSHL
^W1REP("E","ZMRK")
mifkxn itl Z-im fekix
^W1REP("E","ZMRK",0,"DAT")
jix`z;8D
^W1REP("E","ZMRK",0,"DAT","SH")
1
^W1REP("E","ZMRK",0,"MRK")
fkxn;4
^W1REP("E","ZMRK",0,"MRK","FILE")
^MRKZ
^W1REP("E","ZMRK",0,"MRK","OUT")
MRKZ1
^W1REP("E","ZMRK",0,"MRK1")
fkxn my;12H
^W1REP("E","ZMRK",0,"MRKZ")
fkxn;6
^W1REP("E","ZMRK",0,"MRKZ","FILE")
^MRKZ
^W1REP("E","ZMRK",0,"MRKZ","OUT")
MRKZ1
^W1REP("E","ZMRK",0,"MRKZ1")
fkxn my;12H
^W1REP("E","ZMRK",0,"MRKZ1","SH")
1
^W1REP("E","ZMRK",0,"TRH")
jix`z;8D
^W1REP("E","ZMRK",0,"TRH","SH")
1
^W1REP("E","ZMRK",0,"x1")
onefn;9,1
^W1REP("E","ZMRK",0,"x2")
scer;9,1
^W1REP("E","ZMRK",0,"x3")
wiy;9,1
^W1REP("E","ZMRK",0,"x4")
`"k;9,1
^W1REP("E","ZMRK",0,"x5")
oeict k"dq;9,1
^W1REP("E","ZMRK",0,"x6")
dtwd;9,1
^W1REP("E","ZMRK",0,"x7")
zexiknd k"dq;9,1
^W1REP("E","ZMRK",0,"x8")
;,
^W1REP("E","ZMRK","COD")
TRH*MRKZ*MRKZ1*x1*x2*x3*x4*x5*x6*x7
^W1REP("E","ZMRK","CT")
2*2
^W1REP("E","ZMRK","FLD")
TRH*MRKZ*x1*x2*x3*x4*x5*x6*x7
^W1REP("E","ZMRK","FLD0")
-********
^W1REP("E","ZMRK","GLOB1")
^Z1MRK
^W1REP("E","ZMRK","GLOB2")
^Z1MRK(DAT,MRKZ,NM,VT)
^W1REP("E","ZMRK","LPT")
B
^W1REP("E","ZMRK","MIUN")
2*1
^W1REP("E","ZMRK","MIUN","PROG")
CP^P1ZMRK
^W1REP("E","ZMRK","QUERY","iztewz mekiq mifkxn","CT")
2*2
^W1REP("E","ZMRK","QUERY","iztewz mekiq mifkxn","FLD0")
-********
^W1REP("E","ZMRK","QUERY","iztewz mekiq mifkxn","MIUN")
2*1
^W1REP("E","ZMRK","QUERY","iztewz mekiq mifkxn","SIK0")
1*1
^W1REP("E","ZMRK","QUERY","mifkxn itl mikix`z","CT")
2*2
^W1REP("E","ZMRK","QUERY","mifkxn itl mikix`z","FLD0")

^W1REP("E","ZMRK","QUERY","mifkxn itl mikix`z","MIUN")
1*2
^W1REP("E","ZMRK","QUERY","mifkxn itl mikix`z","SIK0")
1*0
^W1REP("E","ZMRK","QUERY","mikix`z itl mifkxn","CT")
2*2
^W1REP("E","ZMRK","QUERY","mikix`z itl mifkxn","FLD0")
********
^W1REP("E","ZMRK","QUERY","mikix`z itl mifkxn","MIUN")
2*1
^W1REP("E","ZMRK","QUERY","mikix`z itl mifkxn","SIK0")
1*1
^W1REP("E","ZMRK","SIK")
1*1*1*1*1*1*1*
^W1REP("E","ZMRK","SIK0")
1*1
^W1REP("E","ZMRK","US",1)
D DAT^P1ZMRK
^W1REP("E","ZMRK","US",4)
D VT^P1ZMRK
^W1REP("H")
mixvln itl mihixt g"ec
^W1REP("H","AA1")
 daeh dwica mzq
^W1REP("H","AA1",0,"A1")
```;1
^W1REP("H","AA1",0,"A1","OUT")
A11
^W1REP("H","AA1",0,"A1*A11*A2*A3*A4*A5*A6*x1*x2*x3*x4*x5*x6*x7*x8*x9*x10")
;
^W1REP("H","AA1",0,"A1*A11*A2*A3*A4*A5*A6*x1*x2*x3*x4*x5*x6*x7*x8*x9*x10","SH")
1
^W1REP("H","AA1",0,"A11")
aaa;2
^W1REP("H","AA1",0,"A11","SH")
1
^W1REP("H","AA1",0,"A2")
bbb;3
^W1REP("H","AA1",0,"A2","OUT")
A22
^W1REP("H","AA1",0,"A21")
ccc;4
^W1REP("H","AA1",0,"A21","SH")
1
^W1REP("H","AA1",0,"A3")
ycg;8
^W1REP("H","AA1",0,"A3","SH")
1
^W1REP("H","AA1",0,"A4")
jjj;0
^W1REP("H","AA1",0,"A4","SH")
1
^W1REP("H","AA1",0,"A5")
ccc;0
^W1REP("H","AA1",0,"A5","SH")
1
^W1REP("H","AA1",0,"A6")
eee;0
^W1REP("H","AA1",0,"A6","SH")
1
^W1REP("H","AA1",0,"^AAA(A1,A2,A3,A4,A5)")
;
^W1REP("H","AA1",0,"^AAA(A1,A2,A3,A4,A5)","SH")
1
^W1REP("H","AA1",0,"qzm aciwd")
;
^W1REP("H","AA1",0,"qzm aciwd","SH")
1
^W1REP("H","AA1",0,"qzm aciwd head")
;
^W1REP("H","AA1",0,"qzm aciwd head","SH")
1
^W1REP("H","AA1",0,"x1")
XX1;0,0
^W1REP("H","AA1",0,"x10")
ggg;0,0
^W1REP("H","AA1",0,"x2")
XX2;4,2
^W1REP("H","AA1",0,"x3")
XX3;4,2
^W1REP("H","AA1",0,"x4")
iii;3,0
^W1REP("H","AA1",0,"x5")
iii;3,0
^W1REP("H","AA1",0,"x6")
iii;3,0
^W1REP("H","AA1",0,"x7")
iii;3,0
^W1REP("H","AA1",0,"x8")
iii;3,0
^W1REP("H","AA1",0,"x9")
fff;0,0
^W1REP("H","AA1","BASE","CT")
0*0*0*0*0
^W1REP("H","AA1","BASE","FLD0")
*****-*-*
^W1REP("H","AA1","BASE","MIUN")
1*2*3*4*5
^W1REP("H","AA1","BASE","SIK0")
0*0*0*0*0
^W1REP("H","AA1","COD")
A1*A2*A21*A3*A4*x1*x2*x3
^W1REP("H","AA1","FLD")
A1*A2*A21*A3*A4*x1*x2*x3
^W1REP("H","AA1","GLOB1")
^AAA
^W1REP("H","AA1","GLOB2")
^AAA(A1,A2,A3,A4)
^W1REP("H","AA1","MAM")
0*1*1*0*0*0*0*0*0*0*0<>ggg*0<>ggg*0<>ggg
^W1REP("H","AA1","QUERY","AA11","CT")
0*0*0*0*0
^W1REP("H","AA1","QUERY","AA11","FLD0")
*****-*-*
^W1REP("H","AA1","QUERY","AA11","MIUN")
1*2*3*4*5
^W1REP("H","AA1","QUERY","AA11","SIK0")
0*0*0*0*0
^W1REP("H","AA1","QUERY","ce`n aeh","FLD0")
*-*-***
^W1REP("H","AA1","QUERY","ce`n oievn","CT")
0*0*0*0*2
^W1REP("H","AA1","QUERY","ce`n oievn","FLD0")
*****-
^W1REP("H","AA1","QUERY","ce`n oievn","MIUN")
5*2*3*4*1
^W1REP("H","AA1","QUERY","ce`n oievn","SIK0")
0*0*0*0*0
^W1REP("H","AA1","QUERY","dwica","CT")
2**0
^W1REP("H","AA1","QUERY","dwica","FLD0")
*-*
^W1REP("H","AA1","QUERY","dwica","MIUN")
1**2
^W1REP("H","AA1","QUERY","dwica","SIK0")
1**0
^W1REP("H","AA1","QUERY","dwica mzq","FLD0")
-****-*
^W1REP("H","AA1","QUERY","dycg dwica","FLD0")
-**-*-*-*
^W1REP("H","AA1","QUERY","oievn","CT")
0**0*1**0
^W1REP("H","AA1","QUERY","oievn","FLD0")
*-***-*
^W1REP("H","AA1","QUERY","oievn","MIUN")
3**2*1**4
^W1REP("H","AA1","QUERY","oievn","SIK0")
0**0*0**0
^W1REP("H","AA1","QUERY","ycg cer","CT")
0**0**0*1
^W1REP("H","AA1","QUERY","ycg cer","FLD0")
*-**-**
^W1REP("H","AA1","QUERY","ycg cer","MIUN")
4**3**2*1
^W1REP("H","AA1","QUERY","ycg cer","SIK0")
0**0**0*0
^W1REP("H","AA1","QUERY","ycg edyn","FLD0")
**-*-**
^W1REP("H","AA1","SIK")
1*0*0*1*1*1*1*1*0*0*1*1*1
^W1REP("H","AA1","US",1)
D ^AAA
^W1REP("H","AA1","US",2)
S A2=2
^W1REP("H","AA1","US",3)
S A3=3
^W1REP("H","AA1","US",4)

^W1REP("H","AA1","US",5)

^W1REP("H","AAA")
 daeh dwica mzq
^W1REP("H","AAA",0,"A1")
```;1
^W1REP("H","AAA",0,"A1","OUT")
A11
^W1REP("H","AAA",0,"A1*A11*A2*A3*A4*A5*A6*x1*x2*x3*x4*x5*x6*x7*x8*x9*x10")
;
^W1REP("H","AAA",0,"A1*A11*A2*A3*A4*A5*A6*x1*x2*x3*x4*x5*x6*x7*x8*x9*x10","SH")
1
^W1REP("H","AAA",0,"A11")
aaa;2
^W1REP("H","AAA",0,"A11","SH")
1
^W1REP("H","AAA",0,"A2")
bbb;3
^W1REP("H","AAA",0,"A2","OUT")
A22
^W1REP("H","AAA",0,"A21")
ccc;4
^W1REP("H","AAA",0,"A21","SH")
1
^W1REP("H","AAA",0,"A3")
ycg;8
^W1REP("H","AAA",0,"A3","SH")
1
^W1REP("H","AAA",0,"A4")
jjj;0
^W1REP("H","AAA",0,"A4","SH")
1
^W1REP("H","AAA",0,"A5")
ccc;0
^W1REP("H","AAA",0,"A5","SH")
1
^W1REP("H","AAA",0,"A6")
eee;0
^W1REP("H","AAA",0,"A6","SH")
1
^W1REP("H","AAA",0,"^AAA(A1,A2,A3,A4,A5)")
;
^W1REP("H","AAA",0,"^AAA(A1,A2,A3,A4,A5)","SH")
1
^W1REP("H","AAA",0,"qzm aciwd")
;
^W1REP("H","AAA",0,"qzm aciwd","SH")
1
^W1REP("H","AAA",0,"qzm aciwd head")
;
^W1REP("H","AAA",0,"qzm aciwd head","SH")
1
^W1REP("H","AAA",0,"x1")
iii;3,0
^W1REP("H","AAA",0,"x10")
ggg;0,0
^W1REP("H","AAA",0,"x2")
ggg;4,2
^W1REP("H","AAA",0,"x3")
ggg;4,2
^W1REP("H","AAA",0,"x4")
iii;3,0
^W1REP("H","AAA",0,"x5")
iii;3,0
^W1REP("H","AAA",0,"x6")
iii;3,0
^W1REP("H","AAA",0,"x7")
iii;3,0
^W1REP("H","AAA",0,"x8")
iii;3,0
^W1REP("H","AAA",0,"x9")
fff;0,0
^W1REP("H","AAA","BASE","CT")

^W1REP("H","AAA","BASE","FLD0")

^W1REP("H","AAA","BASE","MIUN")

^W1REP("H","AAA","BASE","SIK0")

^W1REP("H","AAA","COD")
A1*A11*A2*A21*A3*A4*x1*x2*x3*x4
^W1REP("H","AAA","FLD")
A1*A2*A21*A3*A4*x1*x2*x3*x4
^W1REP("H","AAA","GLOB1")
^|$$^%W1UCI(JB)|AAA
^W1REP("H","AAA","GLOB2")
^|$$^%W1UCI(JB)|AAA(A1,A2,A3,A4)
^W1REP("H","AAA","MAM")
0*1*1*0*0*0*0*0*0*0*0<>ggg*0<>ggg*0<>ggg
^W1REP("H","AAA","QUERY","ce`n aeh","FLD0")
*-*-***
^W1REP("H","AAA","QUERY","ce`n oievn","CT")
0*0*0*0*2
^W1REP("H","AAA","QUERY","ce`n oievn","FLD0")
*****-
^W1REP("H","AAA","QUERY","ce`n oievn","MIUN")
5*2*3*4*1
^W1REP("H","AAA","QUERY","ce`n oievn","SIK0")
0*0*0*0*0
^W1REP("H","AAA","QUERY","dwica","CT")
2**0
^W1REP("H","AAA","QUERY","dwica","FLD0")
*-*
^W1REP("H","AAA","QUERY","dwica","MIUN")
1**2
^W1REP("H","AAA","QUERY","dwica","SIK0")
1**0
^W1REP("H","AAA","QUERY","dwica mzq","FLD0")
-****-*
^W1REP("H","AAA","QUERY","dycg dwica","FLD0")
-**-*-*-*
^W1REP("H","AAA","QUERY","oievn","CT")
0**0*1**0
^W1REP("H","AAA","QUERY","oievn","FLD0")
*-***-*
^W1REP("H","AAA","QUERY","oievn","MIUN")
3**2*1**4
^W1REP("H","AAA","QUERY","oievn","SIK0")
0**0*0**0
^W1REP("H","AAA","QUERY","ycg cer","CT")
0**0**0*1
^W1REP("H","AAA","QUERY","ycg cer","FLD0")
*-**-**
^W1REP("H","AAA","QUERY","ycg cer","MIUN")
4**3**2*1
^W1REP("H","AAA","QUERY","ycg cer","SIK0")
0**0**0*0
^W1REP("H","AAA","QUERY","ycg edyn","FLD0")
**-*-**
^W1REP("H","AAA","SIK")
1*0*0*1*1*1*1*1*0*0*1*1*1
^W1REP("H","AAA","US",1)
D ^AAA
^W1REP("H","AAA","US",2)
S A2=2
^W1REP("H","AAA","US",3)
S A3=3
^W1REP("H","AAA","US",4)

^W1REP("H","AAA","US",5)

^W1REP("H","AH")
zegex` g"ec
^W1REP("H","AH",0,"OVED")
caer xtqn;5.
^W1REP("H","AH",0,"OVED","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","AH",0,"OVED","M2")
S OVED1=$G(^NAME(OVED,1))
^W1REP("H","AH",0,"OVED","OUT")
OVED1
^W1REP("H","AH",0,"OVED","SET")
0
^W1REP("H","AH",0,"OVED1")
caer my;12H
^W1REP("H","AH",0,"OVED1","SET")
0
^W1REP("H","AH",0,"OVED1","SH")
0
^W1REP("H","AH",0,"SUG")
dgex` beq;10
^W1REP("H","AH",0,"SUG","SET")
1
^W1REP("H","AH",0,"SUG","SH")
1
^W1REP("H","AH",0,"TRH")
jix`z;8D
^W1REP("H","AH",0,"TRH","SET")
1
^W1REP("H","AH",0,"TRH","SH")
1
^W1REP("H","AH",0,"x1")
zenk;5,0
^W1REP("H","AH",0,"x2")
zenk;5,0
^W1REP("H","AH",0,"x3")
zenk;5,0
^W1REP("H","AH",0,"x4")
zenk;5,0
^W1REP("H","AH",0,"x5")
zenk;5,0
^W1REP("H","AH","BASE","CT")

^W1REP("H","AH","BASE","FLD0")

^W1REP("H","AH","BASE","MIUN")

^W1REP("H","AH","BASE","SIK0")

^W1REP("H","AH","COD")
TRH*OVED*OVED1*SUG*x1
^W1REP("H","AH","FLD")
TRH*OVED*SUG*x1
^W1REP("H","AH","GLOB1")
^|$$^%W1UCI(JB)|AH
^W1REP("H","AH","GLOB2")
^|$$^%W1UCI(JB)|AH(OVED,DT,IND)
^W1REP("H","AH","LPT")
B
^W1REP("H","AH","MAM")
0*0*0*0*0
^W1REP("H","AH","QUERY","aehe ycg edyn","CT")
0**1
^W1REP("H","AH","QUERY","aehe ycg edyn","FLD0")
*-*
^W1REP("H","AH","QUERY","aehe ycg edyn","MIUN")
2**1
^W1REP("H","AH","QUERY","aehe ycg edyn","SIK0")
0**1
^W1REP("H","AH","QUERY","micaer itl g""ec","CT")
1**0
^W1REP("H","AH","QUERY","micaer itl g""ec","FLD0")
*-*
^W1REP("H","AH","QUERY","micaer itl g""ec","MIUN")
1**2
^W1REP("H","AH","QUERY","micaer itl g""ec","SIK0")
1**0
^W1REP("H","AH","QUERY","mikix`z itl g""ec","CT")
0*0*0
^W1REP("H","AH","QUERY","mikix`z itl g""ec","FLD0")

^W1REP("H","AH","QUERY","mikix`z itl g""ec","MIUN")
1*2*3
^W1REP("H","AH","QUERY","mikix`z itl g""ec","SIK0")
1*0*0
^W1REP("H","AH","QUERY","ycg edyn","CT")
0*2*1
^W1REP("H","AH","QUERY","ycg edyn","MIUN")
3*2*1
^W1REP("H","AH","QUERY","ycg edyn","SIK0")
0*1*1
^W1REP("H","AH","SIK")
1*1*1*1*1
^W1REP("H","AH","US",1)
S A=1
^W1REP("H","AH","US",2)
S TRH=$$^%L1DC(DT,1)
^W1REP("H","AH","US",3)
S SUG=$G(^AHSUG(IND)),x1=1
^W1REP("H","AH","micaer itl g""ec","FLD0")

^W1REP("H","BIT")
mihixt milehia g"ec
^W1REP("H","BIT",0,"HB")
zipeayg;8
^W1REP("H","BIT",0,"HZM")
dpnfd;7
^W1REP("H","BIT",0,"HZM","SET")
0
^W1REP("H","BIT",0,"HZM","SH")
1
^W1REP("H","BIT",0,"LKH")
gewl 'qn;10
^W1REP("H","BIT",0,"LKH","FILE")
^LKH
^W1REP("H","BIT",0,"LKH","OUT")
LKH1
^W1REP("H","BIT",0,"LKH1")
gewl my;20H
^W1REP("H","BIT",0,"NAME")
gewl my;12H
^W1REP("H","BIT",0,"NAME","SH")
1
^W1REP("H","BIT",0,"NCAB")
zipeayg;6
^W1REP("H","BIT",0,"NCAB","SH")
0
^W1REP("H","BIT",0,"NMB")
gewl xtqn;10
^W1REP("H","BIT",0,"NMB","FILE")
^LKH
^W1REP("H","BIT",0,"NMB","OUT")
NAME
^W1REP("H","BIT",0,"PAR")
hixt 'qn;8
^W1REP("H","BIT",0,"PAR","FILE")
^|$$^%W1UCI(JB)|PAR
^W1REP("H","BIT",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("H","BIT",0,"PAR","OUT")
PAR1
^W1REP("H","BIT",0,"PAR","SET")
0
^W1REP("H","BIT",0,"PAR1")
hixt xe`z;16H
^W1REP("H","BIT",0,"PAR1","SET")
0
^W1REP("H","BIT",0,"PAR1","SH")
1
^W1REP("H","BIT",0,"PSL")
gily cew;3
^W1REP("H","BIT",0,"PSL","FILE")
^P1SL
^W1REP("H","BIT",0,"PSL","OUT")
PSL1
^W1REP("H","BIT",0,"PSL1")
gily my;10H
^W1REP("H","BIT",0,"PSL1","SH")
1
^W1REP("H","BIT",0,"SHAA")
dryl;5
^W1REP("H","BIT",0,"SHAA","SET")
0
^W1REP("H","BIT",0,"SHAA","SH")
1
^W1REP("H","BIT",0,"SL")
gily cew;5
^W1REP("H","BIT",0,"SL","FILE")
^P1SL
^W1REP("H","BIT",0,"SL","OUT")
SL1
^W1REP("H","BIT",0,"SL1")
gily my;12H
^W1REP("H","BIT",0,"SUGT")
melyz beq;5
^W1REP("H","BIT",0,"SUGT","SH")
1
^W1REP("H","BIT",0,"TRH")
jix`z;8D
^W1REP("H","BIT",0,"TRH","M2")
S TRH=$$^%L1DC(DT,1)
^W1REP("H","BIT",0,"TRH","SET")
0
^W1REP("H","BIT",0,"TRH","SH")
1
^W1REP("H","BIT",0,"TS")
melyzl;8
^W1REP("H","BIT",0,"TSHL")
melyzl;8
^W1REP("H","BIT",0,"TSHL","OUT")
TSHL
^W1REP("H","BIT",0,"x1")
lhea;4,0
^W1REP("H","BIT",0,"x2")
mekqa;8,2
^W1REP("H","BIT",0,"x3")
;,
^W1REP("H","BIT","COD")
TRH*SHAA*HZM*PAR*PAR1*x1*x2
^W1REP("H","BIT","CT")
0*0*0*0*0*0
^W1REP("H","BIT","FLD")
TRH*SHAA*HZM*PAR*x1*x2
^W1REP("H","BIT","FLD0")
*-*-***
^W1REP("H","BIT","GLOB1")
^|$$^%W1UCI(JB)|VRM($J)
^W1REP("H","BIT","GLOB2")
^|$$^%W1UCI(JB)|VRM($J,DT,SHAA,HZM,PAR)
^W1REP("H","BIT","LPT")
B
^W1REP("H","BIT","MIUN")
1*3*1*2*0*0
^W1REP("H","BIT","MIUN","PROG")
TRH^P1DPBIT
^W1REP("H","BIT","QUERY","(gahndn e`vi `ly mihixt itl) fkexn","CT")
0*0*0*0*0*0
^W1REP("H","BIT","QUERY","(gahndn e`vi `ly mihixt itl) fkexn","FLD0")
*-*-***
^W1REP("H","BIT","QUERY","(gahndn e`vi `ly mihixt itl) fkexn","MIUN")
1*3*1*2*0*0
^W1REP("H","BIT","QUERY","(gahndn e`vi `ly mihixt itl) fkexn","SIK0")
1*0*0*0*0*0
^W1REP("H","BIT","QUERY","(gahndn e`vi `ly mihixt itl) hxetn","CT")
0*0*0*0*0*0
^W1REP("H","BIT","QUERY","(gahndn e`vi `ly mihixt itl) hxetn","FLD0")
*****
^W1REP("H","BIT","QUERY","(gahndn e`vi `ly mihixt itl) hxetn","MIUN")
2*4*3*1*0*0
^W1REP("H","BIT","QUERY","(gahndn e`vi `ly mihixt itl) hxetn","SIK0")
0*0*0*1*0*0
^W1REP("H","BIT","QUERY","(gahndn e`viy mihixt itl) fkexn","CT")
0*0*0*0*0*0
^W1REP("H","BIT","QUERY","(gahndn e`viy mihixt itl) fkexn","FLD0")
*-*-***
^W1REP("H","BIT","QUERY","(gahndn e`viy mihixt itl) fkexn","MIUN")
1*3*1*2*0*0
^W1REP("H","BIT","QUERY","(gahndn e`viy mihixt itl) fkexn","SIK0")
1*0*0*0*0*0
^W1REP("H","BIT","QUERY","(gahndn e`viy mihixt itl) hxetn","CT")
0*0*0*0*0*0
^W1REP("H","BIT","QUERY","(gahndn e`viy mihixt itl) hxetn","FLD0")
*****
^W1REP("H","BIT","QUERY","(gahndn e`viy mihixt itl) hxetn","MIUN")
2*4*3*1*0*0
^W1REP("H","BIT","QUERY","(gahndn e`viy mihixt itl) hxetn","SIK0")
0*0*0*1*0*0
^W1REP("H","BIT","SHP","KOD")
P1HZH
^W1REP("H","BIT","SIK")
1*1*
^W1REP("H","BIT","SIK0")
1*0*0*0*0*0
^W1REP("H","BIT","US",2)
S TRH=$$^%L1DC(DT,1)
^W1REP("H","BIT","US",5)
D PAR^P1DPBIT
^W1REP("H","BITS")
zeaiq itl mihixt milehia g"ec
^W1REP("H","BITS",0,"HZM")
dpnfd;7
^W1REP("H","BITS",0,"HZM","SET")
0
^W1REP("H","BITS",0,"HZM","SH")
1
^W1REP("H","BITS",0,"MLZR")
xvln;5
^W1REP("H","BITS",0,"MLZR","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","BITS",0,"MLZR","M2")
S MLZR1=$$^P1NAME(MLZR)
^W1REP("H","BITS",0,"MLZR","OUT")
MLZR1
^W1REP("H","BITS",0,"MLZR","SET")
0
^W1REP("H","BITS",0,"MLZR1")
xvln my;10H
^W1REP("H","BITS",0,"MLZR1","SET")
0
^W1REP("H","BITS",0,"MLZR1","SH")
1
^W1REP("H","BITS",0,"PAR")
hixt 'qn;8
^W1REP("H","BITS",0,"PAR","FILE")
^|$$^%W1UCI(JB)|PAR
^W1REP("H","BITS",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("H","BITS",0,"PAR","OUT")
PAR1
^W1REP("H","BITS",0,"PAR","SET")
0
^W1REP("H","BITS",0,"PAR1")
hixt xe`z;16H
^W1REP("H","BITS",0,"PAR1","SET")
0
^W1REP("H","BITS",0,"PAR1","SH")
1
^W1REP("H","BITS",0,"SHAA")
dryl;5
^W1REP("H","BITS",0,"SHAA","SET")
0
^W1REP("H","BITS",0,"SHAA","SH")
1
^W1REP("H","BITS",0,"SIBA")
daiq;4
^W1REP("H","BITS",0,"SIBA","FILE")
^P1SBIT
^W1REP("H","BITS",0,"SIBA","OUT")
SIBA1
^W1REP("H","BITS",0,"SIBA1")
daiq xe`z;18H
^W1REP("H","BITS",0,"SIBA1","SET")
0
^W1REP("H","BITS",0,"SIBA1","SH")
1
^W1REP("H","BITS",0,"TRH")
jix`z;8D
^W1REP("H","BITS",0,"TRH","SET")
0
^W1REP("H","BITS",0,"TRH","SH")
1
^W1REP("H","BITS",0,"x1")
lhea;4,0
^W1REP("H","BITS",0,"x2")
mekqa;8,2
^W1REP("H","BITS",0,"x3")
;,
^W1REP("H","BITS","COD")
SIBA1*MLZR*MLZR1*TRH*SHAA*HZM*PAR*PAR1*x1*x2
^W1REP("H","BITS","CT")
2*0*0*0*0*0
^W1REP("H","BITS","FLD")
SIBA1*MLZR*TRH*SHAA*HZM*PAR*x1*x2
^W1REP("H","BITS","FLD0")
*-**-****
^W1REP("H","BITS","GLOB1")
^|$$^%W1UCI(JB)|VRM($J)
^W1REP("H","BITS","GLOB2")
^|$$^%W1UCI(JB)|VRM($J,SIBA1,MLZR,DT,SHAA,HZM,PAR)
^W1REP("H","BITS","LPT")
B
^W1REP("H","BITS","MIUN")
1*2*3*2*4*2
^W1REP("H","BITS","MIUN","PROG")
TRH^P1DPBITS
^W1REP("H","BITS","QUERY","1.  hxetn mihixt itl zeaiq","CT")
2*0*0*0*0*0
^W1REP("H","BITS","QUERY","1.  hxetn mihixt itl zeaiq","FLD0")
*-**-****
^W1REP("H","BITS","QUERY","1.  hxetn mihixt itl zeaiq","MIUN")
1*2*3*2*4*2
^W1REP("H","BITS","QUERY","1.  hxetn mihixt itl zeaiq","SIK0")
1*0*0*0*0*1
^W1REP("H","BITS","QUERY","2.  fkexn mihixt itl zeaiq","CT")
0*0*0*0*0*0
^W1REP("H","BITS","QUERY","2.  fkexn mihixt itl zeaiq","FLD0")
*-*-*-*-***
^W1REP("H","BITS","QUERY","2.  fkexn mihixt itl zeaiq","MIUN")
1*2*3*2*4*2
^W1REP("H","BITS","QUERY","2.  fkexn mihixt itl zeaiq","SIK0")
1*0*0*0*0*1
^W1REP("H","BITS","QUERY","3.       mikix`z itl zeaiq","CT")
2*0*0*0*0*0
^W1REP("H","BITS","QUERY","3.       mikix`z itl zeaiq","FLD0")
*-**-****
^W1REP("H","BITS","QUERY","3.       mikix`z itl zeaiq","MIUN")
1*2*2*2*3*4
^W1REP("H","BITS","QUERY","3.       mikix`z itl zeaiq","SIK0")
1*0*0*0*0*1
^W1REP("H","BITS","QUERY","4.       zeaiq itl mikix`z","CT")
0*0*2*0*0*0
^W1REP("H","BITS","QUERY","4.       zeaiq itl mikix`z","FLD0")
*-**-****
^W1REP("H","BITS","QUERY","4.       zeaiq itl mikix`z","MIUN")
2*2*1*2*3*4
^W1REP("H","BITS","QUERY","4.       zeaiq itl mikix`z","SIK0")
1*0*1*0*0*1
^W1REP("H","BITS","QUERY","5.        mixvln itl zeaiq","CT")
2*0*0*0*0*0
^W1REP("H","BITS","QUERY","5.        mixvln itl zeaiq","FLD0")
***-****
^W1REP("H","BITS","QUERY","5.        mixvln itl zeaiq","MIUN")
1*2*3*2*4*5
^W1REP("H","BITS","QUERY","5.        mixvln itl zeaiq","SIK0")
1*1*0*0*0*0
^W1REP("H","BITS","QUERY","6.        zeaiq itl mixvln","CT")
2*1*0*0*0*0
^W1REP("H","BITS","QUERY","6.        zeaiq itl mixvln","FLD0")
***-****
^W1REP("H","BITS","QUERY","6.        zeaiq itl mixvln","MIUN")
2*1*3*2*4*5
^W1REP("H","BITS","QUERY","6.        zeaiq itl mixvln","SIK0")
1*1*1*0*0*0
^W1REP("H","BITS","SHP","KOD")
P1HZH
^W1REP("H","BITS","SHP","PROG")
S MAS(5)=$S($G(EXIT)=1:"gahndn e`viy mihixt",$G(EXIT)=2:"gahndn e`vi `ly mihixt",1:" mihixtd lk")_" itl g""ec"
^W1REP("H","BITS","SIK")
1*1*
^W1REP("H","BITS","SIK0")
1*0*0*0*0*1
^W1REP("H","BITS","US",4)
S TRH=$$^%L1DC(DT,1)
^W1REP("H","BITS","US",7)
D PAR^P1DPBITS
^W1REP("H","CHMA")
miwiy ihxt 
^W1REP("H","CHMA",0,"ASMA")
`zknq`;6
^W1REP("H","CHMA",0,"ASMA","SH")
1
^W1REP("H","CHMA",0,"BANK")
wpa;3
^W1REP("H","CHMA",0,"BANK","SH")
1
^W1REP("H","CHMA",0,"CHEK")
wiy 'qn;9
^W1REP("H","CHMA",0,"CHEK","SH")
1
^W1REP("H","CHMA",0,"DAT")
dlaw jix`z;8D
^W1REP("H","CHMA",0,"DAT","SH")
1
^W1REP("H","CHMA",0,"DATE")
dlaw jix`z;8D
^W1REP("H","CHMA",0,"HESH")
oeayg 'qn;10
^W1REP("H","CHMA",0,"HESH","SH")
1
^W1REP("H","CHMA",0,"LPR")
oerxtl;8D
^W1REP("H","CHMA",0,"LPR","SH")
1
^W1REP("H","CHMA",0,"SNIF")
sipq;4
^W1REP("H","CHMA",0,"SNIF","SH")
1
^W1REP("H","CHMA",0,"SUM")
mekq;7
^W1REP("H","CHMA",0,"TZ")
zedf 'qn;9
^W1REP("H","CHMA",0,"TZ","SH")
1
^W1REP("H","CHMA",0,"x1")
mekq;7,2
^W1REP("H","CHMA",0,"x2")
;,
^W1REP("H","CHMA","COD")
DAT*LPR*HESH*SNIF*BANK*CHEK*TZ*ASMA*x1
^W1REP("H","CHMA","CT")
0*0*0*0*0*0*0*0
^W1REP("H","CHMA","FLD")
DAT*LPR*HESH*SNIF*BANK*CHEK*TZ*ASMA*x1
^W1REP("H","CHMA","FLD0")
********
^W1REP("H","CHMA","GLOB1")
^CHECK
^W1REP("H","CHMA","GLOB2")
^CHECK(DAT,KUP,MSHM,NSID)
^W1REP("H","CHMA","LPT")
B
^W1REP("H","CHMA","MIUN")
1*2*3*4*5*6*7*8
^W1REP("H","CHMA","QUERY","dlaw jix`z itl","CT")
0*0*0*0*0*0*0*0
^W1REP("H","CHMA","QUERY","dlaw jix`z itl","FLD0")
********
^W1REP("H","CHMA","QUERY","dlaw jix`z itl","MIUN")
1*2*3*4*5*6*7*8
^W1REP("H","CHMA","QUERY","dlaw jix`z itl","SIK0")
1*0*0*0*0*0*0*0
^W1REP("H","CHMA","QUERY","oerxtl jix`z itl","CT")
0*0*0*0*0*0*0*0
^W1REP("H","CHMA","QUERY","oerxtl jix`z itl","FLD0")

^W1REP("H","CHMA","QUERY","oerxtl jix`z itl","MIUN")
2*1*3*4*5*6*7*8
^W1REP("H","CHMA","QUERY","oerxtl jix`z itl","SIK0")
0*1*0*0*0*0*0*0
^W1REP("H","CHMA","SIK")
1*
^W1REP("H","CHMA","SIK0")
1*0*0*0*0*0*0*0
^W1REP("H","CHMA","US",1)
D DAT^PLCHMA ; S OK=1 I DAT<MEDAT!(DAT>ADDAT) S OK=0
^W1REP("H","CHMA","US",2)
S OK=1
^W1REP("H","CHMA","US",3)
S OK=1
^W1REP("H","CHMA","US",4)
D SET^PLCHMA
^W1REP("H","DCIB")
qeaiq zegewl ly ninelyz g"ec
^W1REP("H","DCIB",0,"CARD")
'qn;0
^W1REP("H","DCIB",0,"CARD","SET")
1
^W1REP("H","DCIB",0,"CARD","SH")
1
^W1REP("H","DCIB",0,"CMP")
dxag 'qn;8
^W1REP("H","DCIB",0,"CMP","SET")
1
^W1REP("H","DCIB",0,"CMP","SH")
1
^W1REP("H","DCIB",0,"HZ")
dpnfd 'qn;9
^W1REP("H","DCIB",0,"HZ","SET")
1
^W1REP("H","DCIB",0,"HZ","SH")
1
^W1REP("H","DCIB",0,"HZLK")
gewl zpnfd;10
^W1REP("H","DCIB",0,"HZLK","SET")
1
^W1REP("H","DCIB",0,"HZLK","SH")
1
^W1REP("H","DCIB",0,"TRH")
melyz jix`z;8D
^W1REP("H","DCIB",0,"TRH","SET")
0
^W1REP("H","DCIB",0,"TRH","SH")
1
^W1REP("H","DCIB",0,"x1")
qihxk 'qn;22,0
^W1REP("H","DCIB",0,"x2")
melyz mekq;10,2
^W1REP("H","DCIB",0,"x3")
;,
^W1REP("H","DCIB","COD")
TRH*HZ*CMP*HZLK*x1*x2
^W1REP("H","DCIB","CT")
0*0*0*0
^W1REP("H","DCIB","FLD")
TRH*HZ*CMP*HZLK*x1*x2
^W1REP("H","DCIB","FLD0")

^W1REP("H","DCIB","GLOB1")
^VRM($J)
^W1REP("H","DCIB","GLOB2")
^VRM($J,DT,HZ,CMP,HZLK)
^W1REP("H","DCIB","LPT")
B
^W1REP("H","DCIB","MIUN")
2*3*1*4
^W1REP("H","DCIB","QUERY","fkexn mikix`z itl","CT")
0*0*0*0
^W1REP("H","DCIB","QUERY","fkexn mikix`z itl","FLD0")
*-*-*-*-*
^W1REP("H","DCIB","QUERY","fkexn mikix`z itl","MIUN")
1*2*3*4
^W1REP("H","DCIB","QUERY","fkexn mikix`z itl","SIK0")
0*0*0*0
^W1REP("H","DCIB","QUERY","fkexn zexag itl","CT")
0*0*0*0
^W1REP("H","DCIB","QUERY","fkexn zexag itl","FLD0")
*-**-*-*
^W1REP("H","DCIB","QUERY","fkexn zexag itl","MIUN")
2*3*1*4
^W1REP("H","DCIB","QUERY","fkexn zexag itl","SIK0")
0*0*1*0
^W1REP("H","DCIB","QUERY","hxetn mikix`z itl","CT")
0*0*0*0
^W1REP("H","DCIB","QUERY","hxetn mikix`z itl","FLD0")

^W1REP("H","DCIB","QUERY","hxetn mikix`z itl","MIUN")
1*2*3*4
^W1REP("H","DCIB","QUERY","hxetn mikix`z itl","SIK0")
1*0*0*0
^W1REP("H","DCIB","QUERY","hxetn zexag itl","CT")
0*0*0*0
^W1REP("H","DCIB","QUERY","hxetn zexag itl","FLD0")

^W1REP("H","DCIB","QUERY","hxetn zexag itl","MIUN")
2*3*1*4
^W1REP("H","DCIB","QUERY","hxetn zexag itl","SIK0")
1*0*1*0
^W1REP("H","DCIB","SIK")
0*1*
^W1REP("H","DCIB","SIK0")
1*0*1*0
^W1REP("H","DCIB","US",2)
S TRH=$$^%L1DC(DT,1)
^W1REP("H","DCIB","US",5)
D HZLK^P1DCIB
^W1REP("H","DCIB","US",6)
D HZLK^P1DCIB
^W1REP("H","DHBN")
qn zeipeayg g"ec
^W1REP("H","DHBN",0,"HB")
zipeayg;8
^W1REP("H","DHBN",0,"HB","SET")
0
^W1REP("H","DHBN",0,"HB","SH")
1
^W1REP("H","DHBN",0,"HB1")
zipeayg;8
^W1REP("H","DHBN",0,"HB1","SET")
0
^W1REP("H","DHBN",0,"HB1","SH")
1
^W1REP("H","DHBN",0,"KVL")
'wl zveaw;7
^W1REP("H","DHBN",0,"KVL","FILE")
^|$$^%W1UCI(JB)|P1SUGL
^W1REP("H","DHBN",0,"KVL","OUT")
KVL1
^W1REP("H","DHBN",0,"KVL","SET")
0
^W1REP("H","DHBN",0,"KVL1")
dveaw my;10H
^W1REP("H","DHBN",0,"KVL1","SET")
0
^W1REP("H","DHBN",0,"KVL1","SH")
1
^W1REP("H","DHBN",0,"LK")
gewl 'qn;10
^W1REP("H","DHBN",0,"LK","FILE")
^|$$^%W1UCI(JB)|LKH
^W1REP("H","DHBN",0,"LK","OUT")
LK1
^W1REP("H","DHBN",0,"LK","SET")
0
^W1REP("H","DHBN",0,"LK1")
gewl my;22H
^W1REP("H","DHBN",0,"LK1","SET")
0
^W1REP("H","DHBN",0,"LK1","SH")
1
^W1REP("H","DHBN",0,"LKH")
gewl 'qn;11
^W1REP("H","DHBN",0,"LKH","FILE")
^|$$^%W1UCI(JB)|LKH
^W1REP("H","DHBN",0,"LKH","OUT")
LKH1
^W1REP("H","DHBN",0,"LKH","SET")
0
^W1REP("H","DHBN",0,"LKH1")
gewl my;20H
^W1REP("H","DHBN",0,"LKH1","SET")
0
^W1REP("H","DHBN",0,"LKH1","SH")
1
^W1REP("H","DHBN",0,"SUGH")
'yg beq;5
^W1REP("H","DHBN",0,"SUGH","FILE")
^|$$^%W1UCI(JB)|W4SUGH
^W1REP("H","DHBN",0,"SUGH","OUT")
SUGH1
^W1REP("H","DHBN",0,"SUGH","SET")
0
^W1REP("H","DHBN",0,"SUGH1")
beq xe`z;10H
^W1REP("H","DHBN",0,"SUGH1","SET")
0
^W1REP("H","DHBN",0,"SUGH1","SH")
1
^W1REP("H","DHBN",0,"SUGL")
gewl beq;5
^W1REP("H","DHBN",0,"SUGL","FILE")
^|$$^%W1UCI(JB)|SUGL
^W1REP("H","DHBN",0,"SUGL","OUT")
SUGL1
^W1REP("H","DHBN",0,"SUGL","SET")
0
^W1REP("H","DHBN",0,"SUGL1")
beq xe`z;12H
^W1REP("H","DHBN",0,"SUGL1","SET")
0
^W1REP("H","DHBN",0,"SUGL1","SH")
1
^W1REP("H","DHBN",0,"TRH")
jix`zl;8D
^W1REP("H","DHBN",0,"TRH","SET")
0
^W1REP("H","DHBN",0,"TRH","SH")
1
^W1REP("H","DHBN",0,"TZ")
n.r/t.g/f.z;9
^W1REP("H","DHBN",0,"TZ","SET")
0
^W1REP("H","DHBN",0,"TZ","SH")
1
^W1REP("H","DHBN",0,"VD")
'yg beq;5
^W1REP("H","DHBN",0,"VD","FILE")
^|$$^%W1UCI(JB)|W4VDHB
^W1REP("H","DHBN",0,"VD","OUT")
VD1
^W1REP("H","DHBN",0,"VD","SET")
0
^W1REP("H","DHBN",0,"VD1")
xe`z;5H
^W1REP("H","DHBN",0,"VD1","SET")
0
^W1REP("H","DHBN",0,"VD1","SH")
1
^W1REP("H","DHBN",0,"x1")
n"rn iptl;9,1
^W1REP("H","DHBN",0,"x2")
n"rn;8,1
^W1REP("H","DHBN",0,"x3")
n"rn llek;9,1
^W1REP("H","DHBN",0,"x4")
+ / -;8,1
^W1REP("H","DHBN",0,"x5")
xg` yceg ly zepnfd;8,1
^W1REP("H","DHBN",0,"x6")
;,
^W1REP("H","DHBN","COD")
TRH*VD*VD1*SUGL*SUGL1*HB1*LKH*LKH1*x1*x2*x3*x4*x5
^W1REP("H","DHBN","CT")
0*0**0*0*0****
^W1REP("H","DHBN","FLD")
TRH*VD*SUGL*HB1*LKH*x1*x2*x3*x4*x5
^W1REP("H","DHBN","FLD0")
**-*******
^W1REP("H","DHBN","GLOB1")
^|$$^%W1UCI(JB)|KLIN
^W1REP("H","DHBN","GLOB2")
^|$$^%W1UCI(JB)|KLIN(VDKL,HB)
^W1REP("H","DHBN","LPT")
B
^W1REP("H","DHBN","MAM")
*****
^W1REP("H","DHBN","MIUN")
3*2**1*4*5****
^W1REP("H","DHBN","QUERY","gewl beq itl","CT")
0*0*2*0*0*0****
^W1REP("H","DHBN","QUERY","gewl beq itl","FLD0")
*********
^W1REP("H","DHBN","QUERY","gewl beq itl","MIUN")
3*5*1*4*2*6****
^W1REP("H","DHBN","QUERY","gewl beq itl","SIK0")
0*0*1*0*1*0****
^W1REP("H","DHBN","QUERY","zipeayg 'qn itl","CT")
0*0**0*0*0****
^W1REP("H","DHBN","QUERY","zipeayg 'qn itl","FLD0")
**-*******
^W1REP("H","DHBN","QUERY","zipeayg 'qn itl","MIUN")
3*2**1*4*5****
^W1REP("H","DHBN","QUERY","zipeayg 'qn itl","SIK0")
0*0**0*0*0****
^W1REP("H","DHBN","QUERY","zipeayg 'qne jix`z itl","CT")
2*0**0*0*0****
^W1REP("H","DHBN","QUERY","zipeayg 'qne jix`z itl","FLD0")
**-*******
^W1REP("H","DHBN","QUERY","zipeayg 'qne jix`z itl","MIUN")
1*3**2*4*5****
^W1REP("H","DHBN","QUERY","zipeayg 'qne jix`z itl","SIK0")
1*0**0*0*0****
^W1REP("H","DHBN","QUERY","zipeayg beq itl","CT")
0*2**0*0*0****
^W1REP("H","DHBN","QUERY","zipeayg beq itl","FLD0")
**-*******
^W1REP("H","DHBN","QUERY","zipeayg beq itl","MIUN")
3*1**2*4*5****
^W1REP("H","DHBN","QUERY","zipeayg beq itl","SIK0")
0*1**0*0*0****
^W1REP("H","DHBN","QUERY","zipeayg beqe jix`z itl","CT")
2*0**0*0*0****
^W1REP("H","DHBN","QUERY","zipeayg beqe jix`z itl","FLD0")
**-*******
^W1REP("H","DHBN","QUERY","zipeayg beqe jix`z itl","MIUN")
1*2**3*4*5****
^W1REP("H","DHBN","QUERY","zipeayg beqe jix`z itl","SIK0")
1*1**0*0*0****
^W1REP("H","DHBN","SIK")
1*1*1*1*1*
^W1REP("H","DHBN","SIK0")
0*0**0*0*0****
^W1REP("H","DHBN","US",1)
D VD^W4DHBN
^W1REP("H","DHBN","US",2)
D HB^W4DHBN
^W1REP("H","DHNH")

^W1REP("H","DLVLK")
zegewl itl migelyn g"ec 
^W1REP("H","DLVLK",0,"HB")
zipeayg;8
^W1REP("H","DLVLK",0,"HZM")
dpnfd;7
^W1REP("H","DLVLK",0,"HZM","SET")
1
^W1REP("H","DLVLK",0,"HZM","SH")
1
^W1REP("H","DLVLK",0,"KTV")
zaezk;24H
^W1REP("H","DLVLK",0,"KTV","SET")
0
^W1REP("H","DLVLK",0,"KTV","SH")
1
^W1REP("H","DLVLK",0,"LKH")
gewl 'qn;10
^W1REP("H","DLVLK",0,"LKH","FILE")
^LKH
^W1REP("H","DLVLK",0,"LKH","OUT")
LKH1
^W1REP("H","DLVLK",0,"LKH1")
gewl my;20H
^W1REP("H","DLVLK",0,"LKHN")
gewl 'qn;12
^W1REP("H","DLVLK",0,"LKHN","FILE")
^|$$^%W1UCI(JB)|LKH
^W1REP("H","DLVLK",0,"LKHN","OUT")
LKHN1
^W1REP("H","DLVLK",0,"LKHN","SET")
1
^W1REP("H","DLVLK",0,"LKHN1")
gewl my;14H
^W1REP("H","DLVLK",0,"LKHN1","SET")
0
^W1REP("H","DLVLK",0,"LKHN1","SH")
1
^W1REP("H","DLVLK",0,"NAME")
gewl my;12H
^W1REP("H","DLVLK",0,"NAME","SH")
1
^W1REP("H","DLVLK",0,"NCAB")
zipeayg;6
^W1REP("H","DLVLK",0,"NCAB","SH")
0
^W1REP("H","DLVLK",0,"NMB")
gewl xtqn;10
^W1REP("H","DLVLK",0,"NMB","FILE")
^LKH
^W1REP("H","DLVLK",0,"NMB","OUT")
NAME
^W1REP("H","DLVLK",0,"PAR")
hixt 'qn;8
^W1REP("H","DLVLK",0,"PAR","FILE")
^|$$^%W1UCI(JB)|PAR
^W1REP("H","DLVLK",0,"PAR","M2")
S PAR1=$$SHEM^W4P(PAR)
^W1REP("H","DLVLK",0,"PAR","OUT")
PAR1
^W1REP("H","DLVLK",0,"PAR","SET")
1
^W1REP("H","DLVLK",0,"PAR1")
hixt xe`z;16H
^W1REP("H","DLVLK",0,"PAR1","SET")
0
^W1REP("H","DLVLK",0,"PAR1","SH")
1
^W1REP("H","DLVLK",0,"PSL")
gily cew;3
^W1REP("H","DLVLK",0,"PSL","FILE")
^P1SL
^W1REP("H","DLVLK",0,"PSL","OUT")
PSL1
^W1REP("H","DLVLK",0,"PSL1")
gily my;10H
^W1REP("H","DLVLK",0,"PSL1","SH")
1
^W1REP("H","DLVLK",0,"SHAA")
dryl;7
^W1REP("H","DLVLK",0,"SHAA","SET")
1
^W1REP("H","DLVLK",0,"SHAA","SH")
1
^W1REP("H","DLVLK",0,"SL")
gily cew;5
^W1REP("H","DLVLK",0,"SL","FILE")
^P1SL
^W1REP("H","DLVLK",0,"SL","OUT")
SL1
^W1REP("H","DLVLK",0,"SL1")
gily my;12H
^W1REP("H","DLVLK",0,"SUGL")
zegewl zveaw;8
^W1REP("H","DLVLK",0,"SUGL","FILE")
^|$$^%W1UCI(JB)|SUGL
^W1REP("H","DLVLK",0,"SUGL","OUT")
SUGL1
^W1REP("H","DLVLK",0,"SUGL","SET")
1
^W1REP("H","DLVLK",0,"SUGL1")
dveaw my;12H
^W1REP("H","DLVLK",0,"SUGL1","SET")
0
^W1REP("H","DLVLK",0,"SUGL1","SH")
1
^W1REP("H","DLVLK",0,"SUGT")
melyz beq;5
^W1REP("H","DLVLK",0,"SUGT","SH")
1
^W1REP("H","DLVLK",0,"TEL")
;0
^W1REP("H","DLVLK",0,"TEL","SET")
0
^W1REP("H","DLVLK",0,"TEL","SH")
1
^W1REP("H","DLVLK",0,"TEL1")
oetlh;10
^W1REP("H","DLVLK",0,"TEL1","SET")
0
^W1REP("H","DLVLK",0,"TEL1","SH")
1
^W1REP("H","DLVLK",0,"TEL2")
ciip 'lh;10
^W1REP("H","DLVLK",0,"TEL2","SET")
0
^W1REP("H","DLVLK",0,"TEL2","SH")
1
^W1REP("H","DLVLK",0,"TRH")
jix`z;8D
^W1REP("H","DLVLK",0,"TRH","M2")
S TRH=$ZD(DT,"DD.MM.YY")
^W1REP("H","DLVLK",0,"TRH","SET")
0
^W1REP("H","DLVLK",0,"TRH","SH")
1
^W1REP("H","DLVLK",0,"TS")
melyzl;8
^W1REP("H","DLVLK",0,"TSHL")
melyzl;8
^W1REP("H","DLVLK",0,"TSHL","OUT")
TSHL
^W1REP("H","DLVLK",0,"x1")
zenk;5,0
^W1REP("H","DLVLK",0,"x2")
mekq;8,2
^W1REP("H","DLVLK",0,"x3")
hixtl dgpd;8,2
^W1REP("H","DLVLK",0,"x4")
dgpd ixg`;8,2
^W1REP("H","DLVLK",0,"x5")
;,
^W1REP("H","DLVLK","COD")
LKHN*LKHN1*KTV*TEL1*TEL2*SUGL*SUGL1*TRH*HZM*x1*x2
^W1REP("H","DLVLK","CT")
0*0*0*0*1****
^W1REP("H","DLVLK","FLD")
LKHN*KTV*TEL1*TEL2*SUGL*TRH*HZM*x1*x2
^W1REP("H","DLVLK","FLD0")
*****-*-**
^W1REP("H","DLVLK","GLOB1")
^|$$^%W1UCI(JB)|VRM(PRTN)
^W1REP("H","DLVLK","GLOB2")
^|$$^%W1UCI(JB)|VRM(PRTN,LKHN,DT,HZM)
^W1REP("H","DLVLK","LPT")
B
^W1REP("H","DLVLK","MIUN")
2*3*4*5*1****
^W1REP("H","DLVLK","MIUN","PROG")
TRH^W4DLVLK
^W1REP("H","DLVLK","QUERY","fkexn zegewl itl g""ec","CT")
0*0*0*0*****
^W1REP("H","DLVLK","QUERY","fkexn zegewl itl g""ec","FLD0")
****-*-*-**
^W1REP("H","DLVLK","QUERY","fkexn zegewl itl g""ec","MIUN")
1********
^W1REP("H","DLVLK","QUERY","fkexn zegewl itl g""ec","SIK0")
0*0*0*0*****
^W1REP("H","DLVLK","QUERY","mikix`ze zegewl itl zepnfd g""ec","CT")
0*0*0*0*1****
^W1REP("H","DLVLK","QUERY","mikix`ze zegewl itl zepnfd g""ec","FLD0")
********
^W1REP("H","DLVLK","QUERY","mikix`ze zegewl itl zepnfd g""ec","MIUN")
2*3*4*5*1****
^W1REP("H","DLVLK","QUERY","mikix`ze zegewl itl zepnfd g""ec","SIK0")
1*0*0*0*1****
^W1REP("H","DLVLK","QUERY","zegewle zegewl zeveaw itl migelyn g""ec","CT")
0*0*0*0*1****
^W1REP("H","DLVLK","QUERY","zegewle zegewl zeveaw itl migelyn g""ec","FLD0")
*****-*-**
^W1REP("H","DLVLK","QUERY","zegewle zegewl zeveaw itl migelyn g""ec","MIUN")
2*3*4*5*1****
^W1REP("H","DLVLK","QUERY","zegewle zegewl zeveaw itl migelyn g""ec","SIK0")
0*0*0*0*1****
^W1REP("H","DLVLK","SHP","KOD")
DLVLK
^W1REP("H","DLVLK","SHP","PROG")
S MAS(1)=$S($$GETP^%W1PRM("KINDDAT")=1:"dpnfd zlaw jix`z itl",$$GETP^%W1PRM("KINDDAT")=2:"melyz jix`z itl",1:"xebiy jix`z itl")
^W1REP("H","DLVLK","SIK")
1*1*1*1*
^W1REP("H","DLVLK","SIK0")
0*0*0*0*1****
^W1REP("H","DLVLK","US",2)
D LKHN^W4DLVLK
^W1REP("H","DLVLK","US",3)
S TRH=$ZD(DT,"DD.MM.YY")
^W1REP("H","DLVLK","US",4)
D HZM^W4DLVLK
^W1REP("H","DLVLK","US",5)
D HZM^W4DLVLK
^W1REP("H","DLVLK","US",6)
D PAR^W4PRHL
^W1REP("H","DMVC")
rvana zeipw zxiav g"ec
^W1REP("H","DMVC",0,"JOMH")
dcil 'z;8
^W1REP("H","DMVC",0,"JOMH","SH")
1
^W1REP("H","DMVC",0,"KTV")
zaezk;20H
^W1REP("H","DMVC",0,"KTV","SH")
0
^W1REP("H","DMVC",0,"LKH")
gewl;10
^W1REP("H","DMVC",0,"LKH","FILE")
^LKH
^W1REP("H","DMVC",0,"LKH","OUT")
LKH1
^W1REP("H","DMVC",0,"LKH1")
gewl my;16H
^W1REP("H","DMVC",0,"LKH1","SH")
0
^W1REP("H","DMVC",0,"MVC")
rvan;4
^W1REP("H","DMVC",0,"MVC","SH")
1
^W1REP("H","DMVC",0,"PRT")
hixt;8
^W1REP("H","DMVC",0,"PRT","FILE")
^PAR
^W1REP("H","DMVC",0,"PRT","M2")
S PRT1=$$SHEM^P1P(PRT)
^W1REP("H","DMVC",0,"PRT","OUT")
PRT1
^W1REP("H","DMVC",0,"PRT1")
hixt my;16
^W1REP("H","DMVC",0,"PRT1","SH")
0
^W1REP("H","DMVC",0,"SHR")
dxey;4
^W1REP("H","DMVC",0,"SHR","SH")
1
^W1REP("H","DMVC",0,"SHURA")
dxey;3
^W1REP("H","DMVC",0,"SHURA","SH")
1
^W1REP("H","DMVC",0,"TRH")
jix`z;8D
^W1REP("H","DMVC",0,"TRH","SH")
1
^W1REP("H","DMVC",0,"x1")
zenk;4,0
^W1REP("H","DMVC",0,"x2")
mekq;8,2
^W1REP("H","DMVC",0,"x3")
;,
^W1REP("H","DMVC","COD")
MVC*LKH*LKH1*TRH*PRT*PRT1*SHR*x1*x2
^W1REP("H","DMVC","CT")
0*0*0*0*0
^W1REP("H","DMVC","FLD")
MVC*LKH*TRH*PRT*SHR*x1*x2
^W1REP("H","DMVC","FLD0")
*-*-****
^W1REP("H","DMVC","GLOB1")
^P1MVCL1
^W1REP("H","DMVC","GLOB2")
^P1MVCL1(MVC,LKH,SHR,DT,PRT)
^W1REP("H","DMVC","LPT")
B
^W1REP("H","DMVC","MIUN")
1*4*5*2*3
^W1REP("H","DMVC","QUERY","gewl itl oein","CT")
0*0*0*0*0
^W1REP("H","DMVC","QUERY","gewl itl oein","FLD0")
**-***
^W1REP("H","DMVC","QUERY","gewl itl oein","MIUN")
1*2*5*3*4
^W1REP("H","DMVC","QUERY","gewl itl oein","SIK0")
1*1*0*0*0
^W1REP("H","DMVC","QUERY","hixt itl oein","CT")
0*0*0*0*0
^W1REP("H","DMVC","QUERY","hixt itl oein","FLD0")
*-*-****
^W1REP("H","DMVC","QUERY","hixt itl oein","MIUN")
1*4*5*2*3
^W1REP("H","DMVC","QUERY","hixt itl oein","SIK0")
1*0*0*1*0
^W1REP("H","DMVC","SIK")
1*1*
^W1REP("H","DMVC","SIK0")
1*0*0*1*0
^W1REP("H","DMVC","US",-1)
I MVC'=1,MVC'=3 S OK=0
^W1REP("H","DMVC","US",1)
I MVC'=1,MVC'=3 S OK=0
^W1REP("H","DMVC","US",4)
S TRH=$$^%L1DC(DT,1)
^W1REP("H","DMVC","US",5)
D PRT^P1DMVC1
^W1REP("H","DNHB")

^W1REP("H","DOHMSD")
iztewz zepnfd g"ec
^W1REP("H","DOHMSD",0,"HZ")
dpnfd 'qn;9
^W1REP("H","DOHMSD",0,"HZ","SET")
0
^W1REP("H","DOHMSD",0,"HZ","SH")
1
^W1REP("H","DOHMSD",0,"NMB")
gewl / ogley ;11
^W1REP("H","DOHMSD",0,"NMB","SET")
0
^W1REP("H","DOHMSD",0,"NMB","SH")
1
^W1REP("H","DOHMSD",0,"TRH")
jix`z;8D
^W1REP("H","DOHMSD",0,"TRH","SET")
0
^W1REP("H","DOHMSD",0,"TRH","SH")
1
^W1REP("H","DOHMSD",0,"x1")
dnly dpnfd lehia;7,2
^W1REP("H","DOHMSD",0,"x10")
tih;7,2
^W1REP("H","DOHMSD",0,"x11")
tih+mley;7,2
^W1REP("H","DOHMSD",0,"x12")
`"ka iekif;7,2
^W1REP("H","DOHMSD",0,"x13")
onefna iekif;7,2
^W1REP("H","DOHMSD",0,"x14")
;,
^W1REP("H","DOHMSD",0,"x2")
zegpd k"dq;7,2
^W1REP("H","DOHMSD",0,"x3")
dgpd %;5,2
^W1REP("H","DOHMSD",0,"x4")
%-a dgpd k"dq;7,2
^W1REP("H","DOHMSD",0,"x5")
e`vi `ly milehia;7,2
^W1REP("H","DOHMSD",0,"x6")
e`viy milehia;7,2
^W1REP("H","DOHMSD",0,"x7")
mihixtl zegpd k"dq;7,2
^W1REP("H","DOHMSD",0,"x8")
melyzl;7,2
^W1REP("H","DOHMSD",0,"x9")
mley;7,2
^W1REP("H","DOHMSD","COD")
TRH*HZ*NMB*x1*x2*x3*x4*x5*x6*x7*x8*x9*x10*x11*x12*x13
^W1REP("H","DOHMSD","CT")
2*0*0
^W1REP("H","DOHMSD","FLD")
TRH*HZ*NMB*x1*x2*x3*x4*x5*x6*x7*x8*x9*x10*x11*x12*x13
^W1REP("H","DOHMSD","FLD0")
TRH*HZ*NMB
^W1REP("H","DOHMSD","GLOB1")
^|$$^%W1UCI(JB)|P1H
^W1REP("H","DOHMSD","GLOB2")
^|$$^%W1UCI(JB)|P1H(DT,HZ)
^W1REP("H","DOHMSD","LPT")
B
^W1REP("H","DOHMSD","MAM")
************
^W1REP("H","DOHMSD","MIUN")
1*2*3
^W1REP("H","DOHMSD","QUERY","zepnfd itl oein","CT")
2*0*0
^W1REP("H","DOHMSD","QUERY","zepnfd itl oein","FLD0")
TRH*HZ*NMB
^W1REP("H","DOHMSD","QUERY","zepnfd itl oein","MIUN")
1*2*3
^W1REP("H","DOHMSD","QUERY","zepnfd itl oein","SIK0")
1*0*0
^W1REP("H","DOHMSD","SIK")
1*1**1*1*1*1*1*1*1*1*1*1*
^W1REP("H","DOHMSD","SIK0")
1*0*0
^W1REP("H","DOHMSD","US",1)
D DT^W4DOHMSD
^W1REP("H","DOHMSD","US",2)
D HZ^W4DOHMSD
^W1REP("H","DOHT")
mitih g"ec
^W1REP("H","DOHT",0,"HZ")
dpnfd;7
^W1REP("H","DOHT",0,"HZ","SET")
1
^W1REP("H","DOHT",0,"HZ","SH")
1
^W1REP("H","DOHT",0,"HZM")
dpnfd;7
^W1REP("H","DOHT",0,"HZM","SET")
1
^W1REP("H","DOHT",0,"HZM","SH")
1
^W1REP("H","DOHT",0,"MLZ")
xvln;5
^W1REP("H","DOHT",0,"MLZ","SET")
1
^W1REP("H","DOHT",0,"MLZ","SH")
1
^W1REP("H","DOHT",0,"MLZ1")
xvln my;12H
^W1REP("H","DOHT",0,"MLZ1","SET")
0
^W1REP("H","DOHT",0,"MLZ1","SH")
1
^W1REP("H","DOHT",0,"TRH")
jix`z;8D
^W1REP("H","DOHT",0,"TRH","SET")
0
^W1REP("H","DOHT",0,"TRH","SH")
1
^W1REP("H","DOHT",0,"x1")
`"ka mitih;10,2
^W1REP("H","DOHT",0,"x2")
dtwda mitih;10,2
^W1REP("H","DOHT",0,"x3")
w'v mitih;10,2
^W1REP("H","DOHT",0,"x4")
onefna mitih;10,2
^W1REP("H","DOHT",0,"x5")
mitih k"dq;10,2
^W1REP("H","DOHT",0,"x6")
;,
^W1REP("H","DOHT","COD")
MLZ*MLZ1*TRH*HZ*x1*x2*x3*x4*x5
^W1REP("H","DOHT","CT")
2*2*0*0
^W1REP("H","DOHT","FLD")
MLZ*MLZ1*TRH*HZ*x1*x2*x3*x4*x5
^W1REP("H","DOHT","GLOB1")
^VRM($J)
^W1REP("H","DOHT","GLOB2")
^VRM($J,DT,MLZ,HZ)
^W1REP("H","DOHT","LPT")
B
^W1REP("H","DOHT","MIUN")
1*2*3*4
^W1REP("H","DOHT","SIK")
1*1*1*1*1*
^W1REP("H","DOHT","SIK0")
1*0*0*0
^W1REP("H","DOHT","US",0)
D HZM^P1DOHTIP
^W1REP("H","DOHT","US",2)
D DT^P1DOHTIP
^W1REP("H","DOHT","US",3)
D MLZ1^P1DOHTIP
^W1REP("H","DOHT","US",4)
D HZ^P1DOHTIP
^W1REP("H","DPAR")
mihixt zexikn g"ec
^W1REP("H","DPAR",0,"IR")
xir;12H
^W1REP("H","DPAR",0,"IR","SET")
1
^W1REP("H","DPAR",0,"IR","SH")
1
^W1REP("H","DPAR",0,"LKH")
gewl cew;11
^W1REP("H","DPAR",0,"LKH","FILE")
^|$$^W3MAIN|LKH
^W1REP("H","DPAR",0,"LKH","OUT")
LKH1
^W1REP("H","DPAR",0,"LKH","SET")
1
^W1REP("H","DPAR",0,"LKH1")
gewl my;20
^W1REP("H","DPAR",0,"LKH1","SET")
0
^W1REP("H","DPAR",0,"LKH1","SH")
1
^W1REP("H","DPAR",0,"PAR")
hixt cew;8
^W1REP("H","DPAR",0,"PAR","FILE")
^|$$^%W1UCI(JB)|PAR
^W1REP("H","DPAR",0,"PAR","M2")
S PAR1=$$SHEM^W3P(PAR)
^W1REP("H","DPAR",0,"PAR","OUT")
PAR1
^W1REP("H","DPAR",0,"PAR","SET")
1
^W1REP("H","DPAR",0,"PAR1")
hixt my;20H
^W1REP("H","DPAR",0,"PAR1","SET")
0
^W1REP("H","DPAR",0,"PAR1","SH")
1
^W1REP("H","DPAR",0,"REST")
dcrqn cew;5
^W1REP("H","DPAR",0,"REST","FILE")
^|$$^W3MAIN|W3MSD
^W1REP("H","DPAR",0,"REST","OUT")
REST1
^W1REP("H","DPAR",0,"REST","SET")
1
^W1REP("H","DPAR",0,"REST1")
dcrqn my;12
^W1REP("H","DPAR",0,"REST1","SET")
0
^W1REP("H","DPAR",0,"REST1","SH")
1
^W1REP("H","DPAR",0,"SNIF")
sipq cew;3
^W1REP("H","DPAR",0,"SNIF","FILE")
^|$$^%W1UCI(JB)|W3SNIF
^W1REP("H","DPAR",0,"SNIF","OUT")
SNIF1
^W1REP("H","DPAR",0,"SNIF","SET")
1
^W1REP("H","DPAR",0,"SNIF1")
sipq my;12
^W1REP("H","DPAR",0,"SNIF1","SET")
0
^W1REP("H","DPAR",0,"SNIF1","SH")
1
^W1REP("H","DPAR",0,"x1")
zenk;5,0
^W1REP("H","DPAR",0,"x2")
mekq;8,2
^W1REP("H","DPAR",0,"x3")
oexg` xign;7,2
^W1REP("H","DPAR",0,"x4")
;,
^W1REP("H","DPAR","COD")
REST*REST1*SNIF*SNIF1*IR*LKH*LKH1*PAR*PAR1*x1*x2*x3
^W1REP("H","DPAR","CT")
1*1*2*2*0*0
^W1REP("H","DPAR","FLD")
REST*SNIF*IR*LKH*PAR*x1*x2*x3
^W1REP("H","DPAR","FLD0")
*-*-*-****
^W1REP("H","DPAR","GLOB1")
^|$$^%W1UCI(JB)|VRM(PRTN)
^W1REP("H","DPAR","GLOB2")
^|$$^%W1UCI(JB)|VRM(PRTN,REST,SNIF,IR,LKH,PAR)
^W1REP("H","DPAR","LPT")
B
^W1REP("H","DPAR","MAM")
*1*
^W1REP("H","DPAR","MIUN")
1*2*3*4*5*6
^W1REP("H","DPAR","QUERY","cala mihixt itl","CT")
1*1*2*2*0*0
^W1REP("H","DPAR","QUERY","cala mihixt itl","FLD0")
-*-*-*-****
^W1REP("H","DPAR","QUERY","cala mihixt itl","MIUN")
1*2*3*4*5*6
^W1REP("H","DPAR","QUERY","cala mihixt itl","SIK0")
1*1*1*1*0*0
^W1REP("H","DPAR","QUERY","mitipqe zecrqn itl","CT")
1*1*2*2*0*0
^W1REP("H","DPAR","QUERY","mitipqe zecrqn itl","FLD0")
**-*-****
^W1REP("H","DPAR","QUERY","mitipqe zecrqn itl","MIUN")
1*2*3*4*3*6
^W1REP("H","DPAR","QUERY","mitipqe zecrqn itl","SIK0")
1*1*1*1*0*0
^W1REP("H","DPAR","QUERY","mixr itl","CT")
1*1*2*2*0*0
^W1REP("H","DPAR","QUERY","mixr itl","FLD0")
*-**-****
^W1REP("H","DPAR","QUERY","mixr itl","MIUN")
1*2*2*4*3*6
^W1REP("H","DPAR","QUERY","mixr itl","SIK0")
1*1*1*1*0*0
^W1REP("H","DPAR","QUERY","zecrqn itl","CT")
1*1*2*2*0*0
^W1REP("H","DPAR","QUERY","zecrqn itl","FLD0")
*-*-*-****
^W1REP("H","DPAR","QUERY","zecrqn itl","MIUN")
1*2*3*4*5*6
^W1REP("H","DPAR","QUERY","zecrqn itl","SIK0")
1*1*1*1*0*0
^W1REP("H","DPAR","QUERY","zegewl itl","CT")
1*1*2*2*0*0
^W1REP("H","DPAR","QUERY","zegewl itl","FLD0")
-*-*-*****
^W1REP("H","DPAR","QUERY","zegewl itl","MIUN")
1*2*3*1*2*6
^W1REP("H","DPAR","QUERY","zegewl itl","SIK0")
1*1*1*1*0*0
^W1REP("H","DPAR","QUERY","zegewle mixr ,mitipq,zecrqn itl","CT")
1*1*2*2*0*0
^W1REP("H","DPAR","QUERY","zegewle mixr ,mitipq,zecrqn itl","FLD0")

^W1REP("H","DPAR","QUERY","zegewle mixr ,mitipq,zecrqn itl","MIUN")
1*2*3*4*5*6
^W1REP("H","DPAR","QUERY","zegewle mixr ,mitipq,zecrqn itl","SIK0")
1*1*1*1*0*0
^W1REP("H","DPAR","SIK")
1*1**
^W1REP("H","DPAR","SIK0")
1*1*1*1*0*0
^W1REP("H","DPAR","US",6)
D PAR^P1DPAR
^W1REP("H","DPARC")
mihixt zxikn g"ec
^W1REP("H","DPARC",0,"LKH")
gewl 'qn;11
^W1REP("H","DPARC",0,"LKH","FILE")
^|$$^%W1UCI(JB)|LKH
^W1REP("H","DPARC",0,"LKH","OUT")
LKH1
^W1REP("H","DPARC",0,"LKH","SET")
1
^W1REP("H","DPARC",0,"LKH1")
gewl my;20
^W1REP("H","DPARC",0,"LKH1","SET")
0
^W1REP("H","DPARC",0,"LKH1","SH")
1
^W1REP("H","DPARC",0,"PRT")
hixt 'qn;8
^W1REP("H","DPARC",0,"PRT","FILE")
^|$$^%W1UCI(JB)|PAR
^W1REP("H","DPARC",0,"PRT","M2")
S PRT1=$$SHEM^W4P(PRT)
^W1REP("H","DPARC",0,"PRT","OUT")
PRT1
^W1REP("H","DPARC",0,"PRT","SET")
1
^W1REP("H","DPARC",0,"PRT1")
hixt my;20H
^W1REP("H","DPARC",0,"PRT1","SET")
0
^W1REP("H","DPARC",0,"PRT1","SH")
1
^W1REP("H","DPARC",0,"TRH")
jix`z;8D
^W1REP("H","DPARC",0,"TRH","SET")
0
^W1REP("H","DPARC",0,"TRH","SH")
1
^W1REP("H","DPARC",0,"x1")
zenk;5,0
^W1REP("H","DPARC",0,"x2")
n"rn iptl mekq;9,2
^W1REP("H","DPARC",0,"x3")
n"rn llek mekq;9,2
^W1REP("H","DPARC",0,"x4")
igkep xign;7,2
^W1REP("H","DPARC",0,"x5")
;,
^W1REP("H","DPARC","COD")
LKH*LKH1*PRT*PRT1*x1*x2*x3*x4
^W1REP("H","DPARC","CT")
2*0
^W1REP("H","DPARC","DPARC","LPT")
B
^W1REP("H","DPARC","FLD")
LKH*PRT*x1*x2*x3*x4
^W1REP("H","DPARC","FLD0")
*****
^W1REP("H","DPARC","GLOB1")
^|$$^W3MAIN|VRM($$^%W1JB)
^W1REP("H","DPARC","GLOB2")
^|$$^W3MAIN|VRM($$^%W1JB,LKH,PRT)
^W1REP("H","DPARC","LPT")
B
^W1REP("H","DPARC","MIUN")
1*2
^W1REP("H","DPARC","QUERY","cala mihixt itl g""ec","CT")
0
^W1REP("H","DPARC","QUERY","cala mihixt itl g""ec","FLD0")
-*****
^W1REP("H","DPARC","QUERY","cala mihixt itl g""ec","MIUN")

^W1REP("H","DPARC","QUERY","cala mihixt itl g""ec","SIK0")
0
^W1REP("H","DPARC","QUERY","mihixte zegewl itl g""ec","CT")
2*0
^W1REP("H","DPARC","QUERY","mihixte zegewl itl g""ec","FLD0")
*****
^W1REP("H","DPARC","QUERY","mihixte zegewl itl g""ec","MIUN")
1*2
^W1REP("H","DPARC","QUERY","mihixte zegewl itl g""ec","SIK0")
1*0
^W1REP("H","DPARC","SIK")
1*1*1**
^W1REP("H","DPARC","SIK0")
1*0
^W1REP("H","DPARC","US",3)
D PRT^W3DPARC
^W1REP("H","DPAYD")
melyz ibeq itl migily g"ec
^W1REP("H","DPAYD",0,"HZM")
dpnfd;7
^W1REP("H","DPAYD",0,"HZM","SET")
0
^W1REP("H","DPAYD",0,"HZM","SH")
1
^W1REP("H","DPAYD",0,"MLZ")
xvln 'qn;5
^W1REP("H","DPAYD",0,"MLZ","FILE")
^NAME
^W1REP("H","DPAYD",0,"MLZ","M2")
S MLZ1=$$^P1NAME(MLZ)
^W1REP("H","DPAYD",0,"MLZ","OUT")
MLZ1
^W1REP("H","DPAYD",0,"MLZ1")
xvln my;12H
^W1REP("H","DPAYD",0,"MLZ1","SH")
1
^W1REP("H","DPAYD",0,"PSL")
gily 'qn;5
^W1REP("H","DPAYD",0,"PSL","FILE")
^|$$^%W1UCI(JB)|P1SL
^W1REP("H","DPAYD",0,"PSL","OUT")
PSL1
^W1REP("H","DPAYD",0,"PSL","SET")
0
^W1REP("H","DPAYD",0,"PSL1")
gily my;12H
^W1REP("H","DPAYD",0,"PSL1","SET")
0
^W1REP("H","DPAYD",0,"PSL1","SH")
1
^W1REP("H","DPAYD",0,"TRH")
jix`z;8D
^W1REP("H","DPAYD",0,"TRH","SET")
0
^W1REP("H","DPAYD",0,"TRH","SH")
1
^W1REP("H","DPAYD",0,"x1")
melyzl;8,2
^W1REP("H","DPAYD",0,"x2")
onefn;8,2
^W1REP("H","DPAYD",0,"x3")
wiy;8,2
^W1REP("H","DPAYD",0,"x4")
`"k;8,2
^W1REP("H","DPAYD",0,"x5")
htib;8,2
^W1REP("H","DPAYD",0,"x6")
dtwd;8,2
^W1REP("H","DPAYD",0,"x7")
zexy inc;8,2
^W1REP("H","DPAYD",0,"x8")
tih;8,2
^W1REP("H","DPAYD",0,"x9")
;,
^W1REP("H","DPAYD","COD")
PSL*PSL1*TRH*HZM*x1*x2*x3*x4*x5*x6*x7*x8
^W1REP("H","DPAYD","CT")
1*0*0
^W1REP("H","DPAYD","FLD")
PSL*TRH*HZM*x1*x2*x3*x4*x5*x6*x7*x8
^W1REP("H","DPAYD","FLD0")
PSL*TRH*HZM
^W1REP("H","DPAYD","GLOB1")
^P1H
^W1REP("H","DPAYD","GLOB2")
^P1H(DATH,HZM)
^W1REP("H","DPAYD","LPT")
B
^W1REP("H","DPAYD","MAM")
0*0*0*0*0*0*0*0*
^W1REP("H","DPAYD","MIUN")
1*2*3
^W1REP("H","DPAYD","QUERY","fkexn","CT")
0*2*0
^W1REP("H","DPAYD","QUERY","fkexn","FLD0")
**-******
^W1REP("H","DPAYD","QUERY","fkexn","MIUN")
2*1*3
^W1REP("H","DPAYD","QUERY","fkexn","SIK0")
0*1*0
^W1REP("H","DPAYD","QUERY","migily itl hxetn","CT")
1*0*0
^W1REP("H","DPAYD","QUERY","migily itl hxetn","FLD0")
PSL*TRH*HZM
^W1REP("H","DPAYD","QUERY","migily itl hxetn","MIUN")
1*2*3
^W1REP("H","DPAYD","QUERY","migily itl hxetn","SIK0")
1*0*0
^W1REP("H","DPAYD","QUERY","zepnfde mikix`z itl hxetn","CT")
0*2*0
^W1REP("H","DPAYD","QUERY","zepnfde mikix`z itl hxetn","FLD0")
PSL*TRH*HZM
^W1REP("H","DPAYD","QUERY","zepnfde mikix`z itl hxetn","MIUN")
3*1*2
^W1REP("H","DPAYD","QUERY","zepnfde mikix`z itl hxetn","SIK0")
0*1*0
^W1REP("H","DPAYD","SIK")
1*1*1*1*1*1*1*1*
^W1REP("H","DPAYD","SIK0")
1*0*0
^W1REP("H","DPAYD","US",-1)
D DATH^P1MSHT
^W1REP("H","DPAYD","US",1)
D DATH^W4DPAYD
^W1REP("H","DPAYD","US",2)
D HZM^W4DPAYD
^W1REP("H","DPAYM")
melyz ibeq itl g"ec
^W1REP("H","DPAYM",0,"ATAR")
xz` 'qn;2
^W1REP("H","DPAYM",0,"ATAR","FILE")
^|$$^%W1UCI(JB)|W4ATAR
^W1REP("H","DPAYM",0,"ATAR","OUT")
ATAR1
^W1REP("H","DPAYM",0,"ATAR","SET")
0
^W1REP("H","DPAYM",0,"ATAR1")
xz` my;12H
^W1REP("H","DPAYM",0,"ATAR1","SET")
0
^W1REP("H","DPAYM",0,"ATAR1","SH")
1
^W1REP("H","DPAYM",0,"EMDA")
dcnr;4
^W1REP("H","DPAYM",0,"EMDA","SET")
0
^W1REP("H","DPAYM",0,"EMDA","SH")
1
^W1REP("H","DPAYM",0,"HZM")
dpnfd;8
^W1REP("H","DPAYM",0,"HZM","SET")
1
^W1REP("H","DPAYM",0,"HZM","SH")
1
^W1REP("H","DPAYM",0,"MLZ")
xvln 'qn;5
^W1REP("H","DPAYM",0,"MLZ","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","DPAYM",0,"MLZ","M2")
S MLZ1=$$^W4NAME(MLZ)
^W1REP("H","DPAYM",0,"MLZ","OUT")
MLZ1
^W1REP("H","DPAYM",0,"MLZ","SET")
0
^W1REP("H","DPAYM",0,"MLZ1")
xvln my;12H
^W1REP("H","DPAYM",0,"MLZ1","SET")
0
^W1REP("H","DPAYM",0,"MLZ1","SH")
1
^W1REP("H","DPAYM",0,"NMB")
ogley;8
^W1REP("H","DPAYM",0,"NMB","SET")
0
^W1REP("H","DPAYM",0,"NMB","SH")
1
^W1REP("H","DPAYM",0,"PART")
dcnr;4
^W1REP("H","DPAYM",0,"PART","FILE")
^PLUK
^W1REP("H","DPAYM",0,"PART","SH")
1
^W1REP("H","DPAYM",0,"SHAA")
dry;5
^W1REP("H","DPAYM",0,"SHAA","SET")
0
^W1REP("H","DPAYM",0,"SHAA","SH")
1
^W1REP("H","DPAYM",0,"SHULH")
ogley;5
^W1REP("H","DPAYM",0,"SHULH","SH")
1
^W1REP("H","DPAYM",0,"SUGS")
ogley beq;5
^W1REP("H","DPAYM",0,"SUGS","FILE")
^|$$^%W1UCI(JB)|SUGS
^W1REP("H","DPAYM",0,"SUGS","OUT")
SUGS1
^W1REP("H","DPAYM",0,"SUGS","SET")
0
^W1REP("H","DPAYM",0,"SUGS1")
beq xe`z;6H
^W1REP("H","DPAYM",0,"SUGS1","SET")
0
^W1REP("H","DPAYM",0,"SUGS1","SH")
1
^W1REP("H","DPAYM",0,"TRH")
jix`z;8D
^W1REP("H","DPAYM",0,"TRH","SH")
1
^W1REP("H","DPAYM",0,"TRHT")
jix`z;8D
^W1REP("H","DPAYM",0,"TRHT","SET")
0
^W1REP("H","DPAYM",0,"TRHT","SH")
1
^W1REP("H","DPAYM",0,"x1")
melyzl;8,2
^W1REP("H","DPAYM",0,"x2")
onefn;8,2
^W1REP("H","DPAYM",0,"x3")
wiy;8,2
^W1REP("H","DPAYM",0,"x4")
`"k;8,2
^W1REP("H","DPAYM",0,"x5")
htib;8,2
^W1REP("H","DPAYM",0,"x6")
dtwd;8,2
^W1REP("H","DPAYM",0,"x7")
dpzn 'lz;7,2
^W1REP("H","DPAYM",0,"x8")
tih;7,2
^W1REP("H","DPAYM",0,"x9")
;,
^W1REP("H","DPAYM","COD")
MLZ*MLZ1*SUGS*SUGS1*NMB*ATAR*ATAR1*EMDA*SHAA*TRHT*HZM*x1*x2*x3*x4*x5*x6*x7*x8
^W1REP("H","DPAYM","CT")
******2*0*******
^W1REP("H","DPAYM","FLD")
MLZ*SUGS*NMB*ATAR*EMDA*SHAA*TRHT*HZM*x1*x2*x3*x4*x5*x6*x7*x8
^W1REP("H","DPAYM","FLD0")
-*-*-*-*-*-*********
^W1REP("H","DPAYM","GLOB1")
^P1H
^W1REP("H","DPAYM","GLOB2")
^P1H(DATH,HZM)
^W1REP("H","DPAYM","LPT")
B
^W1REP("H","DPAYM","MAM")
0*0*0*0*0*0*0*0*
^W1REP("H","DPAYM","MIUN")
******1*2*******
^W1REP("H","DPAYM","QUERY","fkexn mikix`z itl","CT")
******0********
^W1REP("H","DPAYM","QUERY","fkexn mikix`z itl","FLD0")
-*-*-*-*-*-**-*******
^W1REP("H","DPAYM","QUERY","fkexn mikix`z itl","MIUN")
******1********
^W1REP("H","DPAYM","QUERY","fkexn mikix`z itl","SIK0")
******0**0*0*****
^W1REP("H","DPAYM","QUERY","fkexn mixvln itl","CT")
2******0********
^W1REP("H","DPAYM","QUERY","fkexn mixvln itl","FLD0")
*-*-*-*-*-**-*******
^W1REP("H","DPAYM","QUERY","fkexn mixvln itl","MIUN")
1**************
^W1REP("H","DPAYM","QUERY","fkexn mixvln itl","SIK0")
1******0********
^W1REP("H","DPAYM","QUERY","fkexn mixz`e mikix`z itl","CT")
***2***0********
^W1REP("H","DPAYM","QUERY","fkexn mixz`e mikix`z itl","FLD0")
-*-*-**-*-**-*******
^W1REP("H","DPAYM","QUERY","fkexn mixz`e mikix`z itl","MIUN")
***1***2********
^W1REP("H","DPAYM","QUERY","fkexn mixz`e mikix`z itl","SIK0")
***1***0********
^W1REP("H","DPAYM","QUERY","fkexn zecnre mikix`z itl","CT")
****2**0********
^W1REP("H","DPAYM","QUERY","fkexn zecnre mikix`z itl","FLD0")
-*-*-*-**-**-*******
^W1REP("H","DPAYM","QUERY","fkexn zecnre mikix`z itl","MIUN")
****1**2********
^W1REP("H","DPAYM","QUERY","fkexn zecnre mikix`z itl","SIK0")
****1**0********
^W1REP("H","DPAYM","QUERY","fkexn zecnre mixz` itl","CT")
***1*2**0********
^W1REP("H","DPAYM","QUERY","fkexn zecnre mixz` itl","FLD0")
-*-*-***-**-*******
^W1REP("H","DPAYM","QUERY","fkexn zecnre mixz` itl","MIUN")
***1*2**3********
^W1REP("H","DPAYM","QUERY","fkexn zecnre mixz` itl","SIK0")
***1*1**0********
^W1REP("H","DPAYM","QUERY","fkexn zecnre mixz` mikix`z itl","CT")
***2*0**2********
^W1REP("H","DPAYM","QUERY","fkexn zecnre mixz` mikix`z itl","FLD0")
-*-*-***-**-*******
^W1REP("H","DPAYM","QUERY","fkexn zecnre mixz` mikix`z itl","MIUN")
***2*3**1********
^W1REP("H","DPAYM","QUERY","fkexn zecnre mixz` mikix`z itl","SIK0")
***1*0**0********
^W1REP("H","DPAYM","QUERY","fkexn zepgleye zepgley ibeq itl","CT")
*1*0****0********
^W1REP("H","DPAYM","QUERY","fkexn zepgleye zepgley ibeq itl","FLD0")
-***-*-*-**-*******
^W1REP("H","DPAYM","QUERY","fkexn zepgleye zepgley ibeq itl","MIUN")
*1*2****3********
^W1REP("H","DPAYM","QUERY","fkexn zepgleye zepgley ibeq itl","SIK0")
*1*1****0********
^W1REP("H","DPAYM","QUERY","hxetn mikix`z itl","CT")
******2*0*******
^W1REP("H","DPAYM","QUERY","hxetn mikix`z itl","FLD0")
-*-*-*-*-*-*********
^W1REP("H","DPAYM","QUERY","hxetn mikix`z itl","MIUN")
******1*2*******
^W1REP("H","DPAYM","QUERY","hxetn mikix`z itl","SIK0")
******1*0*******
^W1REP("H","DPAYM","QUERY","hxetn mixvln itl","CT")
1******0*0*******
^W1REP("H","DPAYM","QUERY","hxetn mixvln itl","FLD0")
*-*-*-*-*-*********
^W1REP("H","DPAYM","QUERY","hxetn mixvln itl","MIUN")
1******2*3*******
^W1REP("H","DPAYM","QUERY","hxetn mixvln itl","SIK0")
1******2*0*******
^W1REP("H","DPAYM","QUERY","hxetn zecnre mikix`z itl","CT")
**0**2*0*1*0*******
^W1REP("H","DPAYM","QUERY","hxetn zecnre mikix`z itl","FLD0")
-*-**-***********
^W1REP("H","DPAYM","QUERY","hxetn zecnre mikix`z itl","MIUN")
**3**2*5*1*4*******
^W1REP("H","DPAYM","QUERY","hxetn zecnre mikix`z itl","SIK0")
**0**1*0*1*0*******
^W1REP("H","DPAYM","QUERY","hxetn zecnre mixz`e mikix`z itl","CT")
***2*2**2*0*******
^W1REP("H","DPAYM","QUERY","hxetn zecnre mixz`e mikix`z itl","FLD0")
-*-*-***-*********
^W1REP("H","DPAYM","QUERY","hxetn zecnre mixz`e mikix`z itl","MIUN")
***2*3**1*4*******
^W1REP("H","DPAYM","QUERY","hxetn zecnre mixz`e mikix`z itl","SIK0")
***1*1**1*0*******
^W1REP("H","DPAYM","QUERY","hxetn zepgleye zepgley ibeq itl","CT")
*1*2***0*0*0*******
^W1REP("H","DPAYM","QUERY","hxetn zepgleye zepgley ibeq itl","FLD0")
-***-*-**********
^W1REP("H","DPAYM","QUERY","hxetn zepgleye zepgley ibeq itl","MIUN")
*1*2***5*3*4*******
^W1REP("H","DPAYM","QUERY","hxetn zepgleye zepgley ibeq itl","SIK0")
*1*1***0*1*0*******
^W1REP("H","DPAYM","QUERY","hxetn zerye mikix`z itl","CT")
*****0*2*0*******
^W1REP("H","DPAYM","QUERY","hxetn zerye mikix`z itl","FLD0")
-*-*-*-*-**********
^W1REP("H","DPAYM","QUERY","hxetn zerye mikix`z itl","MIUN")
*****2*1*3*******
^W1REP("H","DPAYM","QUERY","hxetn zerye mikix`z itl","SIK0")
*****1*1*0*******
^W1REP("H","DPAYM","SIK")
1*1*1*1*1*1*1*1*
^W1REP("H","DPAYM","SIK0")
******1*0*******
^W1REP("H","DPAYM","US",-1)
D DATH^W4DPAYM
^W1REP("H","DPAYM","US",1)
D DATH^W4DPAYM
^W1REP("H","DPAYM","US",2)
D HZM^W4DPAYM
^W1REP("H","DPMH")
mixign itl zexikn
^W1REP("H","DPMH",0,"DAT")
jix`z;8D
^W1REP("H","DPMH",0,"DAT","SH")
1
^W1REP("H","DPMH",0,"DATT")
jix`z;8D
^W1REP("H","DPMH",0,"DATT","SET")
0
^W1REP("H","DPMH",0,"DATT","SH")
1
^W1REP("H","DPMH",0,"MH")
xign;7
^W1REP("H","DPMH",0,"MH","SH")
1
^W1REP("H","DPMH",0,"MH1")
xign;8
^W1REP("H","DPMH",0,"MH1","SET")
0
^W1REP("H","DPMH",0,"MH1","SH")
1
^W1REP("H","DPMH",0,"MHL")
dwlgn;5
^W1REP("H","DPMH",0,"MHL","FILE")
^|$$^%W1UCI(JB)|DEP
^W1REP("H","DPMH",0,"MHL","OUT")
MHL1
^W1REP("H","DPMH",0,"MHL","SET")
0
^W1REP("H","DPMH",0,"MHL1")
xe`z;12H
^W1REP("H","DPMH",0,"MHL1","SET")
0
^W1REP("H","DPMH",0,"MHL1","SH")
0
^W1REP("H","DPMH",0,"PARIT")
hixt cew;8
^W1REP("H","DPMH",0,"PARIT","FILE")
^|$$^%W1UCI(JB)|PAR
^W1REP("H","DPMH",0,"PARIT","M2")
D PAR1^P1DPMH
^W1REP("H","DPMH",0,"PARIT","OUT")
PARIT1
^W1REP("H","DPMH",0,"PARIT","SET")
1
^W1REP("H","DPMH",0,"PARIT1")
hixt xe`z;18H
^W1REP("H","DPMH",0,"PARIT1","SET")
0
^W1REP("H","DPMH",0,"PARIT1","SH")
0
^W1REP("H","DPMH",0,"SUGP")
dveaw;5
^W1REP("H","DPMH",0,"SUGP","FILE")
^|$$^%W1UCI(JB)|PARSUG
^W1REP("H","DPMH",0,"SUGP","OUT")
SUGP1
^W1REP("H","DPMH",0,"SUGP","SET")
0
^W1REP("H","DPMH",0,"SUGP1")
dveaw xe`z;12H
^W1REP("H","DPMH",0,"SUGP1","SET")
0
^W1REP("H","DPMH",0,"SUGP1","SH")
0
^W1REP("H","DPMH",0,"x1")
zenk;7,0
^W1REP("H","DPMH",0,"x2")
hixtl dgpd;6,1
^W1REP("H","DPMH",0,"x3")
zillk dgpd;9,1
^W1REP("H","DPMH",0,"x4")
mekq;9,1
^W1REP("H","DPMH",0,"x5")
n"rn iptl;9,1
^W1REP("H","DPMH",0,"x6")
;,
^W1REP("H","DPMH","COD")
MHL*MHL1*SUGP*SUGP1*PARIT*PARIT1*MH1*DATT*x1*x2*x3*x4*x5
^W1REP("H","DPMH","CT")
1*2*0*0*2*0*0
^W1REP("H","DPMH","FLD")
MHL*SUGP*PARIT*MH1*DATT*x1*x2*x3*x4*x5
^W1REP("H","DPMH","FLD0")
****-***
^W1REP("H","DPMH","GLOB1")
^|$$^%W1UCI(JB)|TEMPMH($P)
^W1REP("H","DPMH","GLOB2")
^|$$^%W1UCI(JB)|TEMPMH($P,DAT,MRK,PARIT,MH)
^W1REP("H","DPMH","LPT")
B
^W1REP("H","DPMH","MIUN")
1*2*3*4*3*4**0
^W1REP("H","DPMH","QUERY","iztewz","CT")
1*2*0*0*2*0*0
^W1REP("H","DPMH","QUERY","iztewz","FLD0")
****-***
^W1REP("H","DPMH","QUERY","iztewz","MIUN")
1*2*3*4*3*4**0
^W1REP("H","DPMH","QUERY","iztewz","SIK0")
1*1*0*0*1*0*0
^W1REP("H","DPMH","QUERY","mini itl hxetn","CT")
1*1*0*0*2*0*0
^W1REP("H","DPMH","QUERY","mini itl hxetn","FLD0")
*******
^W1REP("H","DPMH","QUERY","mini itl hxetn","MIUN")
1*2*4*5*3*4**0
^W1REP("H","DPMH","QUERY","mini itl hxetn","SIK0")
1*1*0*0*1*0*0
^W1REP("H","DPMH","QUERY","zeveaw `ll iztewz","CT")
1*2*0*0*2*0*0
^W1REP("H","DPMH","QUERY","zeveaw `ll iztewz","FLD0")
*-***-***
^W1REP("H","DPMH","QUERY","zeveaw `ll iztewz","MIUN")
1*2*2*3*3*4**0
^W1REP("H","DPMH","QUERY","zeveaw `ll iztewz","SIK0")
1*1*0*0*1*0*0
^W1REP("H","DPMH","QUERY","zewlgne zeveaw `ll iztewz","CT")
1*2*0*0*2*0*0
^W1REP("H","DPMH","QUERY","zewlgne zeveaw `ll iztewz","FLD0")
-*-***-***
^W1REP("H","DPMH","QUERY","zewlgne zeveaw `ll iztewz","MIUN")
1*2*1*2*3*4**0
^W1REP("H","DPMH","QUERY","zewlgne zeveaw `ll iztewz","SIK0")
1*1*0*0*1*0*0
^W1REP("H","DPMH","SHP","KOD")
DPMH
^W1REP("H","DPMH","SHP","PROG")
S MAS(5)=SSOAD
^W1REP("H","DPMH","SIK")
1*1*1*1*1**0*
^W1REP("H","DPMH","SIK0")
1*1*0*0*1*0*0
^W1REP("H","DPMH","US",-1)
D MH^P1DPMH
^W1REP("H","DPMH","US",0)
D PAR^P1DPMH
^W1REP("H","DPMH","US",1)
D MH^P1DPMH
^W1REP("H","DPMH","US",2)
D PAR^P1DPMH
^W1REP("H","DPMH","US",3)
D MH^P1DPMH
^W1REP("H","DPMH","US",4)
D PAR^P1DPMH
^W1REP("H","DPMH","US",5)
D MH^P1DPMH
^W1REP("H","DPMN")
mihixt zeny itl zexikn
^W1REP("H","DPMN",0,"DAT")
jix`z;8D
^W1REP("H","DPMN",0,"DAT","SH")
1
^W1REP("H","DPMN",0,"DATT")
jix`z;8D
^W1REP("H","DPMN",0,"DATT","SET")
0
^W1REP("H","DPMN",0,"DATT","SH")
1
^W1REP("H","DPMN",0,"MH")
xign;7
^W1REP("H","DPMN",0,"MH","SH")
1
^W1REP("H","DPMN",0,"MH1")
xign;8
^W1REP("H","DPMN",0,"MH1","SET")
0
^W1REP("H","DPMN",0,"MH1","SH")
1
^W1REP("H","DPMN",0,"MHL")
dwlgn;5
^W1REP("H","DPMN",0,"MHL","FILE")
^DEP
^W1REP("H","DPMN",0,"MHL","OUT")
MHL1
^W1REP("H","DPMN",0,"MHL","SET")
0
^W1REP("H","DPMN",0,"MHL1")
xe`z;12H
^W1REP("H","DPMN",0,"MHL1","SET")
0
^W1REP("H","DPMN",0,"MHL1","SH")
0
^W1REP("H","DPMN",0,"PARIT")
hixt cew;8
^W1REP("H","DPMN",0,"PARIT","FILE")
^PAR
^W1REP("H","DPMN",0,"PARIT","SET")
1
^W1REP("H","DPMN",0,"PARIT","SH")
1
^W1REP("H","DPMN",0,"PARIT1")
hixt xe`z;18H
^W1REP("H","DPMN",0,"PARIT1","SET")
1
^W1REP("H","DPMN",0,"PARIT1","SH")
1
^W1REP("H","DPMN",0,"SUGP")
dveaw;5
^W1REP("H","DPMN",0,"SUGP","FILE")
^PARSUG
^W1REP("H","DPMN",0,"SUGP","OUT")
SUGP1
^W1REP("H","DPMN",0,"SUGP","SET")
0
^W1REP("H","DPMN",0,"SUGP1")
dveaw xe`z;12H
^W1REP("H","DPMN",0,"SUGP1","SET")
0
^W1REP("H","DPMN",0,"SUGP1","SH")
0
^W1REP("H","DPMN",0,"x1")
zenk;7,0
^W1REP("H","DPMN",0,"x2")
dgpd;6,1
^W1REP("H","DPMN",0,"x3")
mekq;9,1
^W1REP("H","DPMN",0,"x4")
n"rn iptl;9,1
^W1REP("H","DPMN",0,"x5")
;,
^W1REP("H","DPMN","COD")
MHL*MHL1*SUGP*SUGP1*PARIT1*PARIT*MH1*DATT*x1*x2*x3*x4
^W1REP("H","DPMN","CT")
1*2*0*0*0*0*0
^W1REP("H","DPMN","FLD")
MHL*SUGP*PARIT1*PARIT*MH1*DATT*x1*x2*x3*x4
^W1REP("H","DPMN","FLD0")
*****-****
^W1REP("H","DPMN","GLOB1")
^TEMPMH($P)
^W1REP("H","DPMN","GLOB2")
^TEMPMH($P,DAT,MRK,PARIT1,PARIT,MH)
^W1REP("H","DPMN","LPT")
B
^W1REP("H","DPMN","MIUN")
1*2*3*4*5*4**0
^W1REP("H","DPMN","QUERY","iztewz","CT")
1*2*0*0*0*0*0
^W1REP("H","DPMN","QUERY","iztewz","FLD0")
*****-****
^W1REP("H","DPMN","QUERY","iztewz","MIUN")
1*2*3*4*5*4**0
^W1REP("H","DPMN","QUERY","iztewz","SIK0")
1*1*1*0*0*0*0
^W1REP("H","DPMN","QUERY","mini itl hxetn","CT")
1*2*0*0*0*0*0
^W1REP("H","DPMN","QUERY","mini itl hxetn","FLD0")
*******
^W1REP("H","DPMN","QUERY","mini itl hxetn","MIUN")
1*3*4*5*6*2**0
^W1REP("H","DPMN","QUERY","mini itl hxetn","SIK0")
1*1*1*0*0*0*0
^W1REP("H","DPMN","QUERY","zeveaw `ll iztewz","CT")
1*2*2*0*0*0*0
^W1REP("H","DPMN","QUERY","zeveaw `ll iztewz","FLD0")
*-****-****
^W1REP("H","DPMN","QUERY","zeveaw `ll iztewz","MIUN")
1*2*2*3*4*4**0
^W1REP("H","DPMN","QUERY","zeveaw `ll iztewz","SIK0")
1*1*1*0*0*0*0
^W1REP("H","DPMN","QUERY","zewlgne zeveaw `ll iztewz","CT")
1*2*0*0*0*0*0
^W1REP("H","DPMN","QUERY","zewlgne zeveaw `ll iztewz","FLD0")
-*-****-****
^W1REP("H","DPMN","QUERY","zewlgne zeveaw `ll iztewz","MIUN")
1*2*1*2*3*4**0
^W1REP("H","DPMN","QUERY","zewlgne zeveaw `ll iztewz","SIK0")
1*1*1*0*0*0*0
^W1REP("H","DPMN","SHP","KOD")
DPMH
^W1REP("H","DPMN","SHP","PROG")
S MAS(5)=SSOAD
^W1REP("H","DPMN","SIK")
1*1*1*1**1*0*
^W1REP("H","DPMN","SIK0")
1*1*1*0*0*0*0
^W1REP("H","DPMN","US",2)
D DAT^P1DPMH
^W1REP("H","DPMN","US",6)
D MH^P1DPMN
^W1REP("H","DPNO")
exknp `ly mihixt g"ec
^W1REP("H","DPNO",0,"PAR")
hixt 'qn;8
^W1REP("H","DPNO",0,"PAR","FILE")
^PAR
^W1REP("H","DPNO",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("H","DPNO",0,"PAR","OUT")
PAR1
^W1REP("H","DPNO",0,"PAR1")
hixt my;24H
^W1REP("H","DPNO",0,"PAR1","SH")
1
^W1REP("H","DPNO",0,"TRH")
jix`z;8D
^W1REP("H","DPNO",0,"TRH","SH")
1
^W1REP("H","DPNO",0,"x1")
xign;8,2
^W1REP("H","DPNO",0,"x2")
;,
^W1REP("H","DPNO","COD")
TRH*PAR*PAR1*x1
^W1REP("H","DPNO","CT")
0*0
^W1REP("H","DPNO","FLD")
TRH*PAR*x1
^W1REP("H","DPNO","FLD0")
-**
^W1REP("H","DPNO","GLOB1")
^PAR
^W1REP("H","DPNO","GLOB2")
^PAR(PAR)
^W1REP("H","DPNO","LPT")
B
^W1REP("H","DPNO","MIUN")
1*1
^W1REP("H","DPNO","SIK")
*
^W1REP("H","DPNO","SIK0")
0*0
^W1REP("H","DPNO","US",-1)
D PAR^P1DPNO
^W1REP("H","DPNO","US",1)
D PAR^P1DPNO
^W1REP("H","DPSP")
zeveaw itl mihixt g"ec
^W1REP("H","DPSP",0,"PAR")
hixt cew;8
^W1REP("H","DPSP",0,"PAR","M2")
S PRT1=$$SHEM^P1P(PAR)
^W1REP("H","DPSP",0,"PAR","OUT")
PRT1
^W1REP("H","DPSP",0,"PRT")
hixt 'qn;8
^W1REP("H","DPSP",0,"PRT","FILE")
^PAR
^W1REP("H","DPSP",0,"PRT","M2")
D PRT1^P1DPSP
^W1REP("H","DPSP",0,"PRT","OUT")
PRT1
^W1REP("H","DPSP",0,"PRT1")
hixt xe`z;20H
^W1REP("H","DPSP",0,"PRT1","SH")
0
^W1REP("H","DPSP",0,"SUGP")
mihixt zveaw;5
^W1REP("H","DPSP",0,"SUGP","FILE")
^PARSUG
^W1REP("H","DPSP",0,"SUGP","OUT")
SUGP1
^W1REP("H","DPSP",0,"SUGP1")
dveaw xe`z;8
^W1REP("H","DPSP",0,"SUGP1","SH")
0
^W1REP("H","DPSP",0,"TRH")
jix`z;8D
^W1REP("H","DPSP",0,"TRH","SH")
1
^W1REP("H","DPSP",0,"x1")
zenk;5,0
^W1REP("H","DPSP",0,"x2")
mekq;8,2
^W1REP("H","DPSP",0,"x3")
dgpd;7,2
^W1REP("H","DPSP",0,"x4")
ehp k"dq;8,2
^W1REP("H","DPSP",0,"x5")
oexg` xign;7,2
^W1REP("H","DPSP",0,"x6")
dveawn %;5,2
^W1REP("H","DPSP",0,"x7")
ehp k"dqn%;8,2
^W1REP("H","DPSP",0,"x8")
;,
^W1REP("H","DPSP","COD")
SUGP*SUGP1*PRT*PRT1*x1*x2*x3*x4*x5*x6*x7
^W1REP("H","DPSP","CT")
2*0*0
^W1REP("H","DPSP","FLD")
SUGP*PRT*x1*x2*x3*x4*x5*x6*x7
^W1REP("H","DPSP","FLD0")
*******-*-
^W1REP("H","DPSP","GLOB1")
^VRM($J)
^W1REP("H","DPSP","GLOB2")
^VRM($J,SUGP,PRT)
^W1REP("H","DPSP","LPT")
B
^W1REP("H","DPSP","MIUN")
1*2*3
^W1REP("H","DPSP","SHP","KOD")
DPSP
^W1REP("H","DPSP","SIK")
1*1*1*1****
^W1REP("H","DPSP","SIK0")
1*0*0
^W1REP("H","DPSP","US",3)
D PRT^P1DPSP
^W1REP("H","HBMK")
dlaw 'qn zeipeayg g"ec
^W1REP("H","HBMK",0,"HB")
dlaw qn 'ayg;9
^W1REP("H","HBMK",0,"HB","SH")
1
^W1REP("H","HBMK",0,"HZM")
dpnfd;8
^W1REP("H","HBMK",0,"HZM","SH")
1
^W1REP("H","HBMK",0,"MLZ")
xvln 'qn;5
^W1REP("H","HBMK",0,"MLZ","FILE")
^NAME
^W1REP("H","HBMK",0,"MLZ","M2")
S MLZ1=$$^P1NAME(MLZ)
^W1REP("H","HBMK",0,"MLZ","OUT")
MLZ1
^W1REP("H","HBMK",0,"MLZ1")
xvln my;12H
^W1REP("H","HBMK",0,"MLZ1","SH")
1
^W1REP("H","HBMK",0,"NMB")
ogley;8
^W1REP("H","HBMK",0,"NMB","SH")
1
^W1REP("H","HBMK",0,"SHAA")
dry;5
^W1REP("H","HBMK",0,"SHAA","SH")
1
^W1REP("H","HBMK",0,"SHULH")
ogley;5
^W1REP("H","HBMK",0,"SHULH","SH")
1
^W1REP("H","HBMK",0,"SUGS")
ogley beq;5
^W1REP("H","HBMK",0,"SUGS","FILE")
^SUGS
^W1REP("H","HBMK",0,"SUGS","OUT")
SUGS1
^W1REP("H","HBMK",0,"SUGS1")
beq xe`z;6H
^W1REP("H","HBMK",0,"SUGS1","SH")
1
^W1REP("H","HBMK",0,"TRH")
jix`z;8D
^W1REP("H","HBMK",0,"TRH","SH")
1
^W1REP("H","HBMK",0,"TRHT")
jix`z;8D
^W1REP("H","HBMK",0,"TRHT","SH")
1
^W1REP("H","HBMK",0,"x1")
melyzl;8,2
^W1REP("H","HBMK",0,"x2")
onefn;8,2
^W1REP("H","HBMK",0,"x3")
wiy;8,2
^W1REP("H","HBMK",0,"x4")
`"k;8,2
^W1REP("H","HBMK",0,"x5")
dtwd;8,2
^W1REP("H","HBMK",0,"x6")
yelz;8,2
^W1REP("H","HBMK",0,"x7")
tih;7,2
^W1REP("H","HBMK",0,"x8")
;,
^W1REP("H","HBMK","COD")
TRHT*HB*HZM*x1*x2*x3*x4*x5*x6*x7
^W1REP("H","HBMK","CT")
2*0*0*0*0*0
^W1REP("H","HBMK","FLD")
TRHT*HB*HZM*x1*x2*x3*x4*x5*x6*x7
^W1REP("H","HBMK","FLD0")
********-*
^W1REP("H","HBMK","GLOB1")
^P1HBI
^W1REP("H","HBMK","GLOB2")
^P1HBI(DATH,HB)
^W1REP("H","HBMK","LPT")
B
^W1REP("H","HBMK","MIUN")
1*2*3*4*2*3
^W1REP("H","HBMK","QUERY","hxetn zepgleye zepgley ibeq itl","CT")
1*1*2*0*0*0
^W1REP("H","HBMK","QUERY","hxetn zepgleye zepgley ibeq itl","FLD0")
-***-********-*
^W1REP("H","HBMK","QUERY","hxetn zepgleye zepgley ibeq itl","MIUN")
1*1*2*4*3*4
^W1REP("H","HBMK","QUERY","hxetn zepgleye zepgley ibeq itl","SIK0")
1*1*1*0*0*0
^W1REP("H","HBMK","SIK")
1*1*1*1*1*1*1*
^W1REP("H","HBMK","SIK0")
1*0*0*0*0*0
^W1REP("H","HBMK","US",-1)
D DATH^P1HBMK
^W1REP("H","HBMK","US",1)
D DATH^P1HBMK
^W1REP("H","HBMK","US",2)
D HB^P1HBMK
^W1REP("H","HNHS")
zeaiq itl zegpd g"ec
^W1REP("H","HNHS",0,"HZM")
dpnfd;7
^W1REP("H","HNHS",0,"HZM","SET")
1
^W1REP("H","HNHS",0,"HZM","SH")
1
^W1REP("H","HNHS",0,"MLZR")
xvln;5
^W1REP("H","HNHS",0,"MLZR","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","HNHS",0,"MLZR","M2")
S MLZR1=$$^P1NAME(MLZR)
^W1REP("H","HNHS",0,"MLZR","OUT")
MLZR1
^W1REP("H","HNHS",0,"MLZR","SET")
1
^W1REP("H","HNHS",0,"MLZR1")
xvln my;10H
^W1REP("H","HNHS",0,"MLZR1","SET")
0
^W1REP("H","HNHS",0,"MLZR1","SH")
1
^W1REP("H","HNHS",0,"PAR")
hixt 'qn;8
^W1REP("H","HNHS",0,"PAR","FILE")
^PAR
^W1REP("H","HNHS",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("H","HNHS",0,"PAR","OUT")
PAR1
^W1REP("H","HNHS",0,"PAR","SET")
1
^W1REP("H","HNHS",0,"PAR1")
hixt xe`z;16H
^W1REP("H","HNHS",0,"PAR1","SET")
0
^W1REP("H","HNHS",0,"PAR1","SH")
1
^W1REP("H","HNHS",0,"SHAA")
dryl;5
^W1REP("H","HNHS",0,"SHAA","SET")
1
^W1REP("H","HNHS",0,"SHAA","SH")
1
^W1REP("H","HNHS",0,"SIBA")
daiq xe`z;24H
^W1REP("H","HNHS",0,"SIBA","SET")
1
^W1REP("H","HNHS",0,"SIBA","SH")
1
^W1REP("H","HNHS",0,"SIBA1")
daiq xe`z;10H
^W1REP("H","HNHS",0,"SIBA1","SET")
0
^W1REP("H","HNHS",0,"SIBA1","SH")
1
^W1REP("H","HNHS",0,"TRH")
jix`z;8D
^W1REP("H","HNHS",0,"TRH","SET")
0
^W1REP("H","HNHS",0,"TRH","SH")
1
^W1REP("H","HNHS",0,"x1")
dgpd iptl;9,2
^W1REP("H","HNHS",0,"x2")
dgpd;9,2
^W1REP("H","HNHS",0,"x3")
dgpd ixg`;9,2
^W1REP("H","HNHS",0,"x4")
%-a;6,2
^W1REP("H","HNHS",0,"x5")
;,
^W1REP("H","HNHS","COD")
SIBA*MLZR*MLZR1*TRH*SHAA*HZM*x1*x2*x3
^W1REP("H","HNHS","CT")
0*0*0*0*0*0
^W1REP("H","HNHS","FLD")
SIBA*MLZR*TRH*SHAA*HZM*x1*x2*x3
^W1REP("H","HNHS","FLD0")
*-**-****
^W1REP("H","HNHS","GLOB1")
^|$$^%W1UCI(JB)|VRM($J)
^W1REP("H","HNHS","GLOB2")
^|$$^%W1UCI(JB)|VRM($J,SIBA,MLZR,DT,SHAA,HZM)
^W1REP("H","HNHS","LPT")
B
^W1REP("H","HNHS","MIUN")
2*2*1*2*3*4
^W1REP("H","HNHS","MIUN","PROG")
TRH^P1DPHNHS
^W1REP("H","HNHS","QUERY","1.       mikix`z itl zeaiq","CT")
0*0*0*0*0*0
^W1REP("H","HNHS","QUERY","1.       mikix`z itl zeaiq","FLD0")
*-**-****
^W1REP("H","HNHS","QUERY","1.       mikix`z itl zeaiq","MIUN")
1*2*2*2*3*4
^W1REP("H","HNHS","QUERY","1.       mikix`z itl zeaiq","SIK0")
1*0*0*0*0*1
^W1REP("H","HNHS","QUERY","2.       zeaiq itl mikix`z","CT")
0*0*0*0*0*0
^W1REP("H","HNHS","QUERY","2.       zeaiq itl mikix`z","FLD0")
*-**-****
^W1REP("H","HNHS","QUERY","2.       zeaiq itl mikix`z","MIUN")
2*2*1*2*3*4
^W1REP("H","HNHS","QUERY","2.       zeaiq itl mikix`z","SIK0")
1*0*1*0*0*1
^W1REP("H","HNHS","QUERY","3.        mixvln itl zeaiq","CT")
2*0*0*0*0*0
^W1REP("H","HNHS","QUERY","3.        mixvln itl zeaiq","FLD0")
***-****
^W1REP("H","HNHS","QUERY","3.        mixvln itl zeaiq","MIUN")
1*2*3*2*4*5
^W1REP("H","HNHS","QUERY","3.        mixvln itl zeaiq","SIK0")
1*1*0*0*0*0
^W1REP("H","HNHS","QUERY","4.        zeaiq itl mixvln","CT")
0*2*0*0*0*0
^W1REP("H","HNHS","QUERY","4.        zeaiq itl mixvln","FLD0")
***-****
^W1REP("H","HNHS","QUERY","4.        zeaiq itl mixvln","MIUN")
2*1*3*2*4*5
^W1REP("H","HNHS","QUERY","4.        zeaiq itl mixvln","SIK0")
1*1*1*0*0*0
^W1REP("H","HNHS","SIK")
1*1*1**
^W1REP("H","HNHS","SIK0")
1*0*1*0*0*1
^W1REP("H","HNHS","US",4)
S TRH=$$^%L1DC(DT,1)
^W1REP("H","HNHS","US",6)
D HZM^P1DPHNHS
^W1REP("H","HZCA")
`"k itl zepnfd g"ec
^W1REP("H","HZCA",0,"HB")
zipeayg;8
^W1REP("H","HZCA",0,"HZM")
dpnfd;7
^W1REP("H","HZCA",0,"HZM","SH")
1
^W1REP("H","HZCA",0,"LKH")
gewl 'qn;10
^W1REP("H","HZCA",0,"LKH","FILE")
^LKH
^W1REP("H","HZCA",0,"LKH","OUT")
LKH1
^W1REP("H","HZCA",0,"LKH1")
gewl my;20H
^W1REP("H","HZCA",0,"MKBL")
xvln;5
^W1REP("H","HZCA",0,"MKBL","FILE")
^NAME
^W1REP("H","HZCA",0,"MKBL","M2")
S MKBL1=$$^P1NAME(MKBL)
^W1REP("H","HZCA",0,"MKBL","OUT")
MKBL1
^W1REP("H","HZCA",0,"MKBL1")
xvln my;12H
^W1REP("H","HZCA",0,"MKBL1","SH")
0
^W1REP("H","HZCA",0,"MLZR")
xvln 'qn;5
^W1REP("H","HZCA",0,"MLZR",2)
I MLZR S MLZR1=$G(^NAME(MLZR,1))
^W1REP("H","HZCA",0,"MLZR","OUT")
MLZR1
^W1REP("H","HZCA",0,"MLZR1")
xvln my;12H
^W1REP("H","HZCA",0,"MLZR1","SH")
1
^W1REP("H","HZCA",0,"NAME")
gewl my;12H
^W1REP("H","HZCA",0,"NAME","SH")
1
^W1REP("H","HZCA",0,"NCAB")
zipeayg;6
^W1REP("H","HZCA",0,"NCAB","SH")
0
^W1REP("H","HZCA",0,"NMB")
ogley;5
^W1REP("H","HZCA",0,"NMB","SH")
1
^W1REP("H","HZCA",0,"PSL")
gily cew;3
^W1REP("H","HZCA",0,"PSL","FILE")
^P1SL
^W1REP("H","HZCA",0,"PSL","OUT")
PSL1
^W1REP("H","HZCA",0,"PSL1")
gily my;10H
^W1REP("H","HZCA",0,"PSL1","SH")
1
^W1REP("H","HZCA",0,"SHAA")
dry;5
^W1REP("H","HZCA",0,"SHAA","SH")
1
^W1REP("H","HZCA",0,"SL")
gily cew;5
^W1REP("H","HZCA",0,"SL","FILE")
^P1SL
^W1REP("H","HZCA",0,"SL","OUT")
SL1
^W1REP("H","HZCA",0,"SL1")
gily my;12H
^W1REP("H","HZCA",0,"SOAD")
micreq;6
^W1REP("H","HZCA",0,"SOAD","SH")
1
^W1REP("H","HZCA",0,"SUGS")
ogley beq;8
^W1REP("H","HZCA",0,"SUGS","FILE")
^SUGS
^W1REP("H","HZCA",0,"SUGS","OUT")
SUGS1
^W1REP("H","HZCA",0,"SUGS1")
xe`z;12H
^W1REP("H","HZCA",0,"SUGS1","SH")
1
^W1REP("H","HZCA",0,"SUGT")
melyz beq;9
^W1REP("H","HZCA",0,"SUGT","SH")
1
^W1REP("H","HZCA",0,"TRH")
jix`z;8D
^W1REP("H","HZCA",0,"TRH","SH")
1
^W1REP("H","HZCA",0,"TS")
melyzl;8
^W1REP("H","HZCA",0,"TSHL")
melyzl;8
^W1REP("H","HZCA",0,"TSHL","OUT")
TSHL
^W1REP("H","HZCA",0,"x1")
milehia;9,2
^W1REP("H","HZCA",0,"x2")
zegpd;9,2
^W1REP("H","HZCA",0,"x3")
melyzl;9,2
^W1REP("H","HZCA",0,"x4")
micreq;6,0
^W1REP("H","HZCA",0,"x5")
;,
^W1REP("H","HZCA","COD")
TRH*HZM*SHAA*CA*x1
^W1REP("H","HZCA","CT")
0*0*0*0*0*0*0*0
^W1REP("H","HZCA","FLD")
MKBL*SUGS*NMB*TRH*SHAA*HZM*SUGT*x1*x2*x3*x4
^W1REP("H","HZCA","FLD0")
-*-*-*****-*-**-
^W1REP("H","HZCA","GLOB1")
^|$$^%W1UCI(JB)|P1H
^W1REP("H","HZCA","GLOB2")
^|$$^%W1UCI(JB)|P1H(DATH,HZM)
^W1REP("H","HZCA","LPT")
B
^W1REP("H","HZCA","MIUN")
2*3*4*2*4*3*1*7
^W1REP("H","HZCA","QUERY","dpnfd 'qn itl","CT")
0*0*0*0*0*0*0*0
^W1REP("H","HZCA","QUERY","dpnfd 'qn itl","FLD0")
*-*****-*-*-**
^W1REP("H","HZCA","QUERY","dpnfd 'qn itl","MIUN")
2*3*4*3*5*1*6*7
^W1REP("H","HZCA","QUERY","dpnfd 'qn itl","SIK0")
0*0*0*0*0*0*0*0
^W1REP("H","HZCA","QUERY","ogley beq itl","CT")
2*1*0*0*0*0*0
^W1REP("H","HZCA","QUERY","ogley beq itl","FLD0")
-******-****
^W1REP("H","HZCA","QUERY","ogley beq itl","MIUN")
3*1*2*3*4*5*6
^W1REP("H","HZCA","QUERY","ogley beq itl","SIK0")
0*1*1*0*0*0*0
^W1REP("H","HZCA","QUERY","xvln 'qn itl","CT")
1*0*0*0*0*0*0
^W1REP("H","HZCA","QUERY","xvln 'qn itl","FLD0")
*-*****-****
^W1REP("H","HZCA","QUERY","xvln 'qn itl","MIUN")
1*3*2*3*5*4*6
^W1REP("H","HZCA","QUERY","xvln 'qn itl","SIK0")
1*0*0*0*0*0*0
^W1REP("H","HZCA","SHP","KOD")
P1HZH
^W1REP("H","HZCA","SIK")
1*1*1*1*
^W1REP("H","HZCA","SIK0")
0*0*0*1*0*0*1*0
^W1REP("H","HZCA","US",-1)
D TRH^P1HZHC
^W1REP("H","HZCA","US",0)
D HZM^P1HZHC
^W1REP("H","HZCA","US",1)
D TRH^P1HZHC
^W1REP("H","HZCA","US",2)
D HZM^P1HZHC
^W1REP("H","HZH")
migelyn zepnfd g"ec
^W1REP("H","HZH",0,"AZOR")
xef`;4
^W1REP("H","HZH",0,"AZOR","FILE")
^|$$^W3MAIN|TMPAZ
^W1REP("H","HZH",0,"AZOR","OUT")
AZOR1
^W1REP("H","HZH",0,"AZOR","SET")
0
^W1REP("H","HZH",0,"AZOR1")
xef` xe`z;12H
^W1REP("H","HZH",0,"AZOR1","SET")
0
^W1REP("H","HZH",0,"AZOR1","SH")
1
^W1REP("H","HZH",0,"HB")
zipeayg;8
^W1REP("H","HZH",0,"HZM")
dpnfd;7
^W1REP("H","HZH",0,"HZM","SET")
0
^W1REP("H","HZH",0,"HZM","SH")
1
^W1REP("H","HZH",0,"HZMLAK")
dzknq`;10
^W1REP("H","HZH",0,"HZMLAK","SET")
0
^W1REP("H","HZH",0,"HZMLAK","SH")
1
^W1REP("H","HZH",0,"HZMMKR")
xewn zpnfd 'qn;9
^W1REP("H","HZH",0,"HZMMKR","SET")
0
^W1REP("H","HZH",0,"HZMMKR","SH")
1
^W1REP("H","HZH",0,"IR")
xir;12H
^W1REP("H","HZH",0,"IR","FILE")
^|$$^%W1UCI(JB)|P1IR
^W1REP("H","HZH",0,"IR","SET")
0
^W1REP("H","HZH",0,"IR","SH")
1
^W1REP("H","HZH",0,"LKH")
gewl 'qn;10
^W1REP("H","HZH",0,"LKH","FILE")
^LKH
^W1REP("H","HZH",0,"LKH","OUT")
LKH1
^W1REP("H","HZH",0,"LKH1")
gewl my;20H
^W1REP("H","HZH",0,"MKBL")
lawn 'qn;8
^W1REP("H","HZH",0,"MKBL","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","HZH",0,"MKBL","M2")
S MKBL1=$$^W4NAME(MKBL)
^W1REP("H","HZH",0,"MKBL","OUT")
MKBL1
^W1REP("H","HZH",0,"MKBL","SET")
0
^W1REP("H","HZH",0,"MKBL1")
lawnd my;12H
^W1REP("H","HZH",0,"MKBL1","SET")
0
^W1REP("H","HZH",0,"MKBL1","SH")
1
^W1REP("H","HZH",0,"MKR")
xewn;2
^W1REP("H","HZH",0,"MKR","FILE")
^|$$^%W1UCI(JB)|W3MKR
^W1REP("H","HZH",0,"MKR","OUT")
MKR1
^W1REP("H","HZH",0,"MKR","SET")
0
^W1REP("H","HZH",0,"MKR1")
xewn xe`z;10H
^W1REP("H","HZH",0,"MKR1","SET")
0
^W1REP("H","HZH",0,"MKR1","SH")
1
^W1REP("H","HZH",0,"NAME")
gewl my;12H
^W1REP("H","HZH",0,"NAME","SET")
0
^W1REP("H","HZH",0,"NAME","SH")
1
^W1REP("H","HZH",0,"NCAB")
zipeayg;6
^W1REP("H","HZH",0,"NCAB","SH")
0
^W1REP("H","HZH",0,"NMB")
gewl xtqn;12
^W1REP("H","HZH",0,"NMB","FILE")
^|$$^%W1UCI(JB)|LKH
^W1REP("H","HZH",0,"NMB","OUT")
NAME
^W1REP("H","HZH",0,"NMB","SET")
0
^W1REP("H","HZH",0,"PSL")
gily cew;4
^W1REP("H","HZH",0,"PSL","FILE")
^|$$^%W1UCI(JB)|P1SL
^W1REP("H","HZH",0,"PSL","OUT")
PSL1
^W1REP("H","HZH",0,"PSL","SET")
0
^W1REP("H","HZH",0,"PSL1")
gily my;10H
^W1REP("H","HZH",0,"PSL1","SET")
0
^W1REP("H","HZH",0,"PSL1","SH")
1
^W1REP("H","HZH",0,"SHAA")
dryl;5
^W1REP("H","HZH",0,"SHAA","SET")
0
^W1REP("H","HZH",0,"SHAA","SH")
1
^W1REP("H","HZH",0,"SL")
gily cew;5
^W1REP("H","HZH",0,"SL","FILE")
^P1SL
^W1REP("H","HZH",0,"SL","OUT")
SL1
^W1REP("H","HZH",0,"SL1")
gily my;12H
^W1REP("H","HZH",0,"SUGH")
dpnfd beq;1
^W1REP("H","HZH",0,"SUGH","FILE")
^|$$^%W1UCI(JB)|W4SUGHZM
^W1REP("H","HZH",0,"SUGH","OUT")
SUGH1
^W1REP("H","HZH",0,"SUGH","SET")
0
^W1REP("H","HZH",0,"SUGH1")
beq xe`z;10H
^W1REP("H","HZH",0,"SUGH1","SET")
0
^W1REP("H","HZH",0,"SUGH1","SH")
1
^W1REP("H","HZH",0,"SUGT")
melyz cew;4
^W1REP("H","HZH",0,"SUGT","FILE")
^|$$^%W1UCI(JB)|W3SUGTS
^W1REP("H","HZH",0,"SUGT","M2")
S SUGT1=$$SUGT1^W4HZHC(SUGT)
^W1REP("H","HZH",0,"SUGT","OUT")
SUGT1
^W1REP("H","HZH",0,"SUGT","SET")
0
^W1REP("H","HZH",0,"SUGT1")
melyz beq;8H
^W1REP("H","HZH",0,"SUGT1","SET")
0
^W1REP("H","HZH",0,"SUGT1","SH")
1
^W1REP("H","HZH",0,"TRH")
jix`z;8D
^W1REP("H","HZH",0,"TRH","SET")
0
^W1REP("H","HZH",0,"TRH","SH")
1
^W1REP("H","HZH",0,"TS")
melyzl;8
^W1REP("H","HZH",0,"TSHL")
melyzl;8
^W1REP("H","HZH",0,"TSHL","OUT")
TSHL
^W1REP("H","HZH",0,"x1")
zexy inc   ;7,2
^W1REP("H","HZH",0,"x2")
melyzl;8,2
^W1REP("H","HZH",0,"x3")
zenk;5,0
^W1REP("H","HZH",0,"x4")
tih;6,2
^W1REP("H","HZH",0,"x5")
zaezk;14,0
^W1REP("H","HZH",0,"x6")
dxrd;14,0
^W1REP("H","HZH",0,"x7")
;,
^W1REP("H","HZH","BASE","CT")

^W1REP("H","HZH","BASE","FLD0")

^W1REP("H","HZH","BASE","MIUN")

^W1REP("H","HZH","BASE","SIK0")

^W1REP("H","HZH","COD")
SUGH*SUGH1*PSL*PSL1*MKBL*MKBL1*MKR*MKR1*NMB*NAME*IR*AZOR*AZOR1*TRH*SHAA*HZM*HZMLAK*HZMMKR*SUGT*SUGT1*x1*x2*x3*x4
^W1REP("H","HZH","FLD")
SUGH*PSL*MKBL*MKR*NMB*IR*AZOR*TRH*SHAA*HZM*HZMLAK*HZMMKR*SUGT*x1*x2*x3*x4
^W1REP("H","HZH","GLOB1")
^W4LINKD
^W1REP("H","HZH","GLOB2")
^W4LINKD(DATH,HZM)
^W1REP("H","HZH","LPT")
B
^W1REP("H","HZH","MAM")
1*1**1***
^W1REP("H","HZH","QUERY","dpnfd ilawn itl oein","CT")
**2**0*0*0*0*0*0*0*0*0*0***
^W1REP("H","HZH","QUERY","dpnfd ilawn itl oein","FLD0")
-*-**-*************
^W1REP("H","HZH","QUERY","dpnfd ilawn itl oein","MIUN")
**1**7*6*5*2*4*3*8*9*10****
^W1REP("H","HZH","QUERY","dpnfd ilawn itl oein","SIK0")
**1**0*0*0*1*0*0*0*0*0*0***
^W1REP("H","HZH","QUERY","migily itl oein","CT")
*2***0*0*0*0*0*0*0*0*0*0***
^W1REP("H","HZH","QUERY","migily itl oein","FLD0")
-**-*-*************
^W1REP("H","HZH","QUERY","migily itl oein","MIUN")
*1***7*6*5*2*3*4*8*9*10****
^W1REP("H","HZH","QUERY","migily itl oein","SIK0")
*1***0*0*0*1*0*0*0*0*0*0***
^W1REP("H","HZH","QUERY","mixef`e mixr mikix`z itl oein","CT")
*0***0*0*2*0*0*0*0*0*0****
^W1REP("H","HZH","QUERY","mixef`e mixr mikix`z itl oein","FLD0")
-**-*-*************
^W1REP("H","HZH","QUERY","mixef`e mixr mikix`z itl oein","MIUN")
*4***2*3*1*5*6*7*8*9*****
^W1REP("H","HZH","QUERY","mixef`e mixr mikix`z itl oein","SIK0")
*0***1*1*1*0*0*0*0*0*0*0***
^W1REP("H","HZH","QUERY","mixr itl oein","CT")
****0*2*0*0*0*0*0*0*0*0***
^W1REP("H","HZH","QUERY","mixr itl oein","FLD0")
-*-*-*-*************
^W1REP("H","HZH","QUERY","mixr itl oein","MIUN")
****4*1*2*3*5*6*7*8*9****
^W1REP("H","HZH","QUERY","mixr itl oein","SIK0")
****0*1*1*1*0*0*0*0*0*0*0**
^W1REP("H","HZH","QUERY","mixre migily itl oein","CT")
*2***0*0*0*0*0*0*0*0*0*0***
^W1REP("H","HZH","QUERY","mixre migily itl oein","FLD0")
-**-*-*************
^W1REP("H","HZH","QUERY","mixre migily itl oein","MIUN")
*1***7*2*3*4*5*6*8*9*10****
^W1REP("H","HZH","QUERY","mixre migily itl oein","SIK0")
*1***0*1*1*1*0*0*0*0*0*0***
^W1REP("H","HZH","QUERY","xewn itl oein","CT")
***2*0*0*0*0*0*0*0*0*0*0***
^W1REP("H","HZH","QUERY","xewn itl oein","FLD0")
-*-*-**************
^W1REP("H","HZH","QUERY","xewn itl oein","MIUN")
***1*5*7*6*2*3*4*8*9*10****
^W1REP("H","HZH","QUERY","xewn itl oein","SIK0")
***1*0*0*0*1*0*0*0*0*0*0***
^W1REP("H","HZH","QUERY","zegewl itl oein","CT")
****2*0*0*0*0*0*0*0*0*0***
^W1REP("H","HZH","QUERY","zegewl itl oein","FLD0")
-*-*-*-*************
^W1REP("H","HZH","QUERY","zegewl itl oein","MIUN")
****1*4*3*2*5*6*7*8*9****
^W1REP("H","HZH","QUERY","zegewl itl oein","SIK0")
****1*0*0*1*0*0*0*0*0*0*0**
^W1REP("H","HZH","QUERY","zepnfde mikix`z itl oein","CT")
****0*0*0*2*0*0*0*0*0*0***
^W1REP("H","HZH","QUERY","zepnfde mikix`z itl oein","FLD0")
-*-*-*-*************
^W1REP("H","HZH","QUERY","zepnfde mikix`z itl oein","MIUN")
****4*5*6*1*3*2*7*8*9****
^W1REP("H","HZH","QUERY","zepnfde mikix`z itl oein","SIK0")
****0*0*0*1*0*0*0*0*0*0*0**
^W1REP("H","HZH","QUERY","zerye mikix`z itl oein","CT")
****0*0*0*0*0*0*0*0*0*0***
^W1REP("H","HZH","QUERY","zerye mikix`z itl oein","FLD0")
-*-*-*-*************
^W1REP("H","HZH","QUERY","zerye mikix`z itl oein","MIUN")
****6*5*4*1*2*3*7*8*9****
^W1REP("H","HZH","QUERY","zerye mikix`z itl oein","SIK0")
****0*0*0*1*1*0*0*0*0*0*0**
^W1REP("H","HZH","SIK")
1*1*1*1***
^W1REP("H","HZH","US",-1)
D TRH^W4HZHC
^W1REP("H","HZH","US",0)
D HZM^W4HZHC
^W1REP("H","HZH","US",1)
D TRH^W4HZHC
^W1REP("H","HZH","US",2)
D HZM^W4HZHC
^W1REP("H","HZH1")
migelyn zepnfd g"ec
^W1REP("H","HZH1",0,"AZOR")
xef`;4
^W1REP("H","HZH1",0,"AZOR","FILE")
^|$$^W3MAIN|TMPAZ
^W1REP("H","HZH1",0,"AZOR","OUT")
AZOR1
^W1REP("H","HZH1",0,"AZOR","SET")
0
^W1REP("H","HZH1",0,"AZOR1")
xef` xe`z;12H
^W1REP("H","HZH1",0,"AZOR1","SET")
0
^W1REP("H","HZH1",0,"AZOR1","SH")
1
^W1REP("H","HZH1",0,"HB")
zipeayg;8
^W1REP("H","HZH1",0,"HZM")
dpnfd;7
^W1REP("H","HZH1",0,"HZM","SET")
0
^W1REP("H","HZH1",0,"HZM","SH")
1
^W1REP("H","HZH1",0,"HZMLAK")
dzknq`;10
^W1REP("H","HZH1",0,"HZMLAK","SET")
0
^W1REP("H","HZH1",0,"HZMLAK","SH")
1
^W1REP("H","HZH1",0,"HZMMKR")
xewn zpnfd 'qn;9
^W1REP("H","HZH1",0,"HZMMKR","SET")
0
^W1REP("H","HZH1",0,"HZMMKR","SH")
1
^W1REP("H","HZH1",0,"IR")
xir;12H
^W1REP("H","HZH1",0,"IR","FILE")
^|$$^%W1UCI(JB)|P1IR
^W1REP("H","HZH1",0,"IR","SET")
0
^W1REP("H","HZH1",0,"IR","SH")
1
^W1REP("H","HZH1",0,"LKH")
gewl 'qn;10
^W1REP("H","HZH1",0,"LKH","FILE")
^LKH
^W1REP("H","HZH1",0,"LKH","OUT")
LKH1
^W1REP("H","HZH1",0,"LKH1")
gewl my;20H
^W1REP("H","HZH1",0,"MKBL")
lawn 'qn;8
^W1REP("H","HZH1",0,"MKBL","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","HZH1",0,"MKBL","M2")
S MKBL1=$$^W4NAME(MKBL)
^W1REP("H","HZH1",0,"MKBL","OUT")
MKBL1
^W1REP("H","HZH1",0,"MKBL","SET")
0
^W1REP("H","HZH1",0,"MKBL1")
lawnd my;12H
^W1REP("H","HZH1",0,"MKBL1","SET")
0
^W1REP("H","HZH1",0,"MKBL1","SH")
1
^W1REP("H","HZH1",0,"MKR")
xewn;2
^W1REP("H","HZH1",0,"MKR","FILE")
^|$$^%W1UCI(JB)|W3MKR
^W1REP("H","HZH1",0,"MKR","OUT")
MKR1
^W1REP("H","HZH1",0,"MKR","SET")
0
^W1REP("H","HZH1",0,"MKR1")
xewn xe`z;10H
^W1REP("H","HZH1",0,"MKR1","SET")
0
^W1REP("H","HZH1",0,"MKR1","SH")
1
^W1REP("H","HZH1",0,"NAME")
gewl my;12H
^W1REP("H","HZH1",0,"NAME","SET")
0
^W1REP("H","HZH1",0,"NAME","SH")
1
^W1REP("H","HZH1",0,"NCAB")
zipeayg;6
^W1REP("H","HZH1",0,"NCAB","SH")
0
^W1REP("H","HZH1",0,"NMB")
gewl xtqn;12
^W1REP("H","HZH1",0,"NMB","FILE")
^|$$^%W1UCI(JB)|LKH
^W1REP("H","HZH1",0,"NMB","OUT")
NAME
^W1REP("H","HZH1",0,"NMB","SET")
0
^W1REP("H","HZH1",0,"PSL")
gily cew;4
^W1REP("H","HZH1",0,"PSL","FILE")
^|$$^%W1UCI(JB)|P1SL
^W1REP("H","HZH1",0,"PSL","OUT")
PSL1
^W1REP("H","HZH1",0,"PSL","SET")
0
^W1REP("H","HZH1",0,"PSL1")
gily my;10H
^W1REP("H","HZH1",0,"PSL1","SET")
0
^W1REP("H","HZH1",0,"PSL1","SH")
1
^W1REP("H","HZH1",0,"SHAA")
dryl;5
^W1REP("H","HZH1",0,"SHAA","SET")
0
^W1REP("H","HZH1",0,"SHAA","SH")
1
^W1REP("H","HZH1",0,"SL")
gily cew;5
^W1REP("H","HZH1",0,"SL","FILE")
^P1SL
^W1REP("H","HZH1",0,"SL","OUT")
SL1
^W1REP("H","HZH1",0,"SL1")
gily my;12H
^W1REP("H","HZH1",0,"SUGH")
dpnfd beq;1
^W1REP("H","HZH1",0,"SUGH","FILE")
^|$$^%W1UCI(JB)|W4SUGHZM
^W1REP("H","HZH1",0,"SUGH","OUT")
SUGH1
^W1REP("H","HZH1",0,"SUGH","SET")
0
^W1REP("H","HZH1",0,"SUGH1")
beq xe`z;10H
^W1REP("H","HZH1",0,"SUGH1","SET")
0
^W1REP("H","HZH1",0,"SUGH1","SH")
1
^W1REP("H","HZH1",0,"SUGT")
melyz cew;4
^W1REP("H","HZH1",0,"SUGT","FILE")
^|$$^%W1UCI(JB)|W3SUGTS
^W1REP("H","HZH1",0,"SUGT","M2")
S SUGT1=$$SUGT1^W4HZHC(SUGT)
^W1REP("H","HZH1",0,"SUGT","OUT")
SUGT1
^W1REP("H","HZH1",0,"SUGT","SET")
0
^W1REP("H","HZH1",0,"SUGT1")
melyz beq;8H
^W1REP("H","HZH1",0,"SUGT1","SET")
0
^W1REP("H","HZH1",0,"SUGT1","SH")
1
^W1REP("H","HZH1",0,"TRH")
jix`z;8D
^W1REP("H","HZH1",0,"TRH","SET")
0
^W1REP("H","HZH1",0,"TRH","SH")
1
^W1REP("H","HZH1",0,"TS")
melyzl;8
^W1REP("H","HZH1",0,"TSHL")
melyzl;8
^W1REP("H","HZH1",0,"TSHL","OUT")
TSHL
^W1REP("H","HZH1",0,"x1")
zexy inc;7,2
^W1REP("H","HZH1",0,"x2")
melyzl;8,2
^W1REP("H","HZH1",0,"x3")
zenk;5,0
^W1REP("H","HZH1",0,"x4")
tih;6,2
^W1REP("H","HZH1",0,"x5")
zaezk;14,0
^W1REP("H","HZH1",0,"x6")
dxrd;14,0
^W1REP("H","HZH1",0,"x7")
;,
^W1REP("H","HZH1","BASE","CT")

^W1REP("H","HZH1","BASE","FLD0")

^W1REP("H","HZH1","BASE","MIUN")

^W1REP("H","HZH1","BASE","SIK0")

^W1REP("H","HZH1","COD")
SUGH*SUGH1*PSL*PSL1*MKBL*MKBL1*MKR*MKR1*NMB*NAME*IR*AZOR*AZOR1*TRH*SHAA*HZM*HZMLAK*HZMMKR*SUGT*SUGT1*x1*x2*x3*x4*x5*x6
^W1REP("H","HZH1","FLD")
SUGH*PSL*MKBL*MKR*NMB*IR*AZOR*TRH*SHAA*HZM*HZMLAK*HZMMKR*SUGT*x1*x2*x3*x4*x5*x6
^W1REP("H","HZH1","GLOB1")
^W4LINKD
^W1REP("H","HZH1","GLOB2")
^W4LINKD(DATH,HZM)
^W1REP("H","HZH1","LPT")
B
^W1REP("H","HZH1","MAM")
1*1**1***
^W1REP("H","HZH1","QUERY","dpnfd ilawn itl oein","CT")
**2**0*0*0*0*0*0*0*0*0*0*****
^W1REP("H","HZH1","QUERY","dpnfd ilawn itl oein","FLD0")
-*-**-***************
^W1REP("H","HZH1","QUERY","dpnfd ilawn itl oein","MIUN")
**1**7*6*5*2*4*3*8*9*10******
^W1REP("H","HZH1","QUERY","dpnfd ilawn itl oein","SIK0")
**1**0*0*0*1*0*0*0*0*0*0*****
^W1REP("H","HZH1","QUERY","migily itl oein","CT")
*2***0*0*0*0*0*0*0*0*0*0*****
^W1REP("H","HZH1","QUERY","migily itl oein","FLD0")
-**-*-***************
^W1REP("H","HZH1","QUERY","migily itl oein","MIUN")
*1***7*6*5*2*3*4*8*9*10******
^W1REP("H","HZH1","QUERY","migily itl oein","SIK0")
*1***0*0*0*1*0*0*0*0*0*0*****
^W1REP("H","HZH1","QUERY","mixef`e mixr mikix`z itl oein","CT")
****0*0*0*2*0*0*0*0*0*0*****
^W1REP("H","HZH1","QUERY","mixef`e mixr mikix`z itl oein","FLD0")
-*-*-*-***************
^W1REP("H","HZH1","QUERY","mixef`e mixr mikix`z itl oein","MIUN")
****4*2*3*1*5*6*7*8*9******
^W1REP("H","HZH1","QUERY","mixef`e mixr mikix`z itl oein","SIK0")
****0*1*1*1*0*0*0*0*0*0*0****
^W1REP("H","HZH1","QUERY","mixr itl oein","CT")
****0*2*0*0*0*0*0*0*0*0*****
^W1REP("H","HZH1","QUERY","mixr itl oein","FLD0")
-*-*-*-***************
^W1REP("H","HZH1","QUERY","mixr itl oein","MIUN")
****4*1*2*3*5*6*7*8*9******
^W1REP("H","HZH1","QUERY","mixr itl oein","SIK0")
****0*1*1*1*0*0*0*0*0*0*0****
^W1REP("H","HZH1","QUERY","mixre migily itl oein","CT")
*2***0*0*0*0*0*0*0*0*0*0*****
^W1REP("H","HZH1","QUERY","mixre migily itl oein","FLD0")
-**-*-***************
^W1REP("H","HZH1","QUERY","mixre migily itl oein","MIUN")
*1***7*2*3*4*5*6*8*9*10******
^W1REP("H","HZH1","QUERY","mixre migily itl oein","SIK0")
*1***0*1*1*1*0*0*0*0*0*0*****
^W1REP("H","HZH1","QUERY","xewn itl oein","CT")
***2*0*0*0*0*0*0*0*0*0*0*****
^W1REP("H","HZH1","QUERY","xewn itl oein","FLD0")
-*-*-****************
^W1REP("H","HZH1","QUERY","xewn itl oein","MIUN")
***1*5*7*6*2*3*4*8*9*10******
^W1REP("H","HZH1","QUERY","xewn itl oein","SIK0")
***1*0*0*0*1*0*0*0*0*0*0*****
^W1REP("H","HZH1","QUERY","zegewl itl oein","CT")
****2*0*0*0*0*0*0*0*0*0*****
^W1REP("H","HZH1","QUERY","zegewl itl oein","FLD0")
-*-*-*-***************
^W1REP("H","HZH1","QUERY","zegewl itl oein","MIUN")
****1*4*3*2*5*6*7*8*9******
^W1REP("H","HZH1","QUERY","zegewl itl oein","SIK0")
****1*0*0*1*0*0*0*0*0*0*0****
^W1REP("H","HZH1","QUERY","zepnfde mikix`z itl oein","CT")
****0*0*0*2*0*0*0*0*0*0*****
^W1REP("H","HZH1","QUERY","zepnfde mikix`z itl oein","FLD0")
-*-*-*-***************
^W1REP("H","HZH1","QUERY","zepnfde mikix`z itl oein","MIUN")
****4*5*6*1*3*2*7*8*9******
^W1REP("H","HZH1","QUERY","zepnfde mikix`z itl oein","SIK0")
****0*0*0*1*0*0*0*0*0*0*0****
^W1REP("H","HZH1","QUERY","zerye mikix`z itl oein","CT")
****0*0*0*0*0*0*0*0*0*0*****
^W1REP("H","HZH1","QUERY","zerye mikix`z itl oein","FLD0")
-*-*-*-***************
^W1REP("H","HZH1","QUERY","zerye mikix`z itl oein","MIUN")
****6*5*4*1*2*3*7*8*9******
^W1REP("H","HZH1","QUERY","zerye mikix`z itl oein","SIK0")
****0*0*0*1*1*0*0*0*0*0*0****
^W1REP("H","HZH1","SIK")
1*1*1*1***
^W1REP("H","HZH1","US",-1)
D TRH^W4HZHC
^W1REP("H","HZH1","US",0)
D HZM^P1HZHC
^W1REP("H","HZH1","US",1)
I DATH<METRH!(DATH>ADTRH) S OK=0
^W1REP("H","HZH1","US",2)
D HZM^W4HZHC
^W1REP("H","HZHL")
zepnfd itl dtwd zegewl g"ec
^W1REP("H","HZHL",0,"ASM")
`zknq`;8
^W1REP("H","HZHL",0,"ASM","SET")
0
^W1REP("H","HZHL",0,"ASM","SH")
1
^W1REP("H","HZHL",0,"HB")
dtwd oeayg;8N
^W1REP("H","HZHL",0,"HB","SET")
1
^W1REP("H","HZHL",0,"HB","SH")
1
^W1REP("H","HZHL",0,"HZM")
dpnfd;7
^W1REP("H","HZHL",0,"HZM","SET")
0
^W1REP("H","HZHL",0,"HZM","SH")
1
^W1REP("H","HZHL",0,"LKH")
gewl 'qn;11
^W1REP("H","HZHL",0,"LKH","FILE")
^|$$^%W1UCI(JB)|LKH
^W1REP("H","HZHL",0,"LKH","OUT")
LKH1
^W1REP("H","HZHL",0,"LKH","SET")
0
^W1REP("H","HZHL",0,"LKH1")
gewl my;12
^W1REP("H","HZHL",0,"LKH1","SET")
0
^W1REP("H","HZHL",0,"LKH1","SH")
1
^W1REP("H","HZHL",0,"LKHR")
iy`x gewl;10
^W1REP("H","HZHL",0,"LKHR","FILE")
^|$$^%W1UCI(JB)|LKH
^W1REP("H","HZHL",0,"LKHR","OUT")
LKHR1
^W1REP("H","HZHL",0,"LKHR","SET")
0
^W1REP("H","HZHL",0,"LKHR1")
gewl my;12H
^W1REP("H","HZHL",0,"LKHR1","SET")
0
^W1REP("H","HZHL",0,"LKHR1","SH")
1
^W1REP("H","HZHL",0,"SUGL")
zegewl zveaw;8
^W1REP("H","HZHL",0,"SUGL","FILE")
^|$$^%W1UCI(JB)|SUGL
^W1REP("H","HZHL",0,"SUGL","OUT")
SUGL1
^W1REP("H","HZHL",0,"SUGL","SET")
0
^W1REP("H","HZHL",0,"SUGL1")
dveaw xe`z;12H
^W1REP("H","HZHL",0,"SUGL1","SET")
0
^W1REP("H","HZHL",0,"SUGL1","SH")
1
^W1REP("H","HZHL",0,"SUGORD")
dpnfd beq;1
^W1REP("H","HZHL",0,"SUGORD","FILE")
^|$$^%W1UCI(JB)|W4SUGORD
^W1REP("H","HZHL",0,"SUGORD","OUT")
SUGORD1
^W1REP("H","HZHL",0,"SUGORD","SET")
0
^W1REP("H","HZHL",0,"SUGORD1")
beq xe`z;8
^W1REP("H","HZHL",0,"SUGORD1","SET")
0
^W1REP("H","HZHL",0,"SUGORD1","SH")
1
^W1REP("H","HZHL",0,"TRH")
jix`z;8D
^W1REP("H","HZHL",0,"TRH","SET")
0
^W1REP("H","HZHL",0,"TRH","SH")
1
^W1REP("H","HZHL",0,"x1")
ehexa;8,2
^W1REP("H","HZHL",0,"x2")
dgpd;7,2
^W1REP("H","HZHL",0,"x3")
gelyn inc;8,2
^W1REP("H","HZHL",0,"x4")
melyzl;8,2
^W1REP("H","HZHL",0,"x5")
;,
^W1REP("H","HZHL","COD")
SUGORD*SUGORD1*SUGL*SUGL1*LKHR*LKHR1*LKH*LKH1*TRH*HZM*HB*ASM*x1*x2*x3*x4
^W1REP("H","HZHL","CT")
0***2*0*0*0*0****
^W1REP("H","HZHL","FLD")
SUGORD*SUGL*LKHR*LKH*TRH*HZM*HB*ASM*x1*x2*x3*x4
^W1REP("H","HZHL","FLD0")
*-*-*********
^W1REP("H","HZHL","GLOB1")
^|$$^%W1UCI(JB)|VRM(PRTN)
^W1REP("H","HZHL","GLOB2")
^|$$^%W1UCI(JB)|VRM(PRTN,NHB)
^W1REP("H","HZHL","LPT")
B
^W1REP("H","HZHL","MAM")
***
^W1REP("H","HZHL","MIUN")
3***1*2*4*5*6****
^W1REP("H","HZHL","MIUN","PROG")
TRH^W4HZHL
^W1REP("H","HZHL","QUERY","1 mikix`ze zegewl dpnfd beq itl","CT")
2***2*0*0*0*0****
^W1REP("H","HZHL","QUERY","1 mikix`ze zegewl dpnfd beq itl","FLD0")
*-*-*********
^W1REP("H","HZHL","QUERY","1 mikix`ze zegewl dpnfd beq itl","MIUN")
1***2*3*4*5*6****
^W1REP("H","HZHL","QUERY","1 mikix`ze zegewl dpnfd beq itl","SIK0")
1***1*1*0*0*0****
^W1REP("H","HZHL","QUERY","2 mikix`ze zegewl itl","CT")
0***2*0*0*0*0****
^W1REP("H","HZHL","QUERY","2 mikix`ze zegewl itl","FLD0")
*-*-*********
^W1REP("H","HZHL","QUERY","2 mikix`ze zegewl itl","MIUN")
3***1*2*4*5*6****
^W1REP("H","HZHL","QUERY","2 mikix`ze zegewl itl","SIK0")
1***1*1*0*0*0****
^W1REP("H","HZHL","QUERY","3 zegewle mikix`z itl","CT")
0***0*2*0*0*0****
^W1REP("H","HZHL","QUERY","3 zegewle mikix`z itl","FLD0")
*-*-*********
^W1REP("H","HZHL","QUERY","3 zegewle mikix`z itl","MIUN")
3***2*1*4*5*6****
^W1REP("H","HZHL","QUERY","3 zegewle mikix`z itl","SIK0")
1***1*1*0*0*0****
^W1REP("H","HZHL","QUERY","4 miiy`x zegewle zeveaw itl","CT")
1*1*2*2*0*0*0*0*
^W1REP("H","HZHL","QUERY","4 miiy`x zegewle zeveaw itl","FLD0")
********
^W1REP("H","HZHL","QUERY","4 miiy`x zegewle zeveaw itl","MIUN")
1*2*3*4*5*6*7*8*
^W1REP("H","HZHL","QUERY","4 miiy`x zegewle zeveaw itl","SIK0")
1*1*1*1*0*0*0*0*
^W1REP("H","HZHL","SIK")
1*1*1*1*
^W1REP("H","HZHL","SIK0")
1***1*1*0*0*0****
^W1REP("H","HZHL","US",2)
D NHB^W4HZHL
^W1REP("H","HZHL2")
zipeayg odl wted `ly dtwd zepnfd g"ec
^W1REP("H","HZHL2",0,"HB")
dtwd oeayg;8
^W1REP("H","HZHL2",0,"HB","SET")
1
^W1REP("H","HZHL2",0,"HB","SH")
1
^W1REP("H","HZHL2",0,"HZM")
dpnfd;7
^W1REP("H","HZHL2",0,"HZM","SET")
0
^W1REP("H","HZHL2",0,"HZM","SH")
1
^W1REP("H","HZHL2",0,"LKH")
gewl 'qn;11
^W1REP("H","HZHL2",0,"LKH","FILE")
^|$$^%W1UCI(JB)|LKH
^W1REP("H","HZHL2",0,"LKH","OUT")
LKH1
^W1REP("H","HZHL2",0,"LKH","SET")
0
^W1REP("H","HZHL2",0,"LKH1")
gewl my;12
^W1REP("H","HZHL2",0,"LKH1","SET")
0
^W1REP("H","HZHL2",0,"LKH1","SH")
1
^W1REP("H","HZHL2",0,"LKHR")
iy`x gewl;10
^W1REP("H","HZHL2",0,"LKHR","FILE")
^|$$^%W1UCI(JB)|LKH
^W1REP("H","HZHL2",0,"LKHR","OUT")
LKHR1
^W1REP("H","HZHL2",0,"LKHR","SET")
0
^W1REP("H","HZHL2",0,"LKHR1")
iy`x gewl my;12H
^W1REP("H","HZHL2",0,"LKHR1","SET")
0
^W1REP("H","HZHL2",0,"LKHR1","SH")
1
^W1REP("H","HZHL2",0,"SUGL")
zegewl zveaw;8
^W1REP("H","HZHL2",0,"SUGL","FILE")
^|$$^%W1UCI(JB)|SUGL
^W1REP("H","HZHL2",0,"SUGL","OUT")
SUGL1
^W1REP("H","HZHL2",0,"SUGL","SET")
0
^W1REP("H","HZHL2",0,"SUGL1")
dveaw xe`z;12H
^W1REP("H","HZHL2",0,"SUGL1","SET")
0
^W1REP("H","HZHL2",0,"SUGL1","SH")
1
^W1REP("H","HZHL2",0,"TRH")
jix`z;8D
^W1REP("H","HZHL2",0,"TRH","SET")
0
^W1REP("H","HZHL2",0,"TRH","SH")
1
^W1REP("H","HZHL2",0,"x1")
dgpd iptl;8,2
^W1REP("H","HZHL2",0,"x2")
dgpd;7,2
^W1REP("H","HZHL2",0,"x3")
dgpd ixg`;8,2
^W1REP("H","HZHL2",0,"x4")
;,
^W1REP("H","HZHL2","COD")
SUGL*SUGL1*LKHR*LKHR1*LKH*LKH1*TRH*HZM*HB*x1*x2*x3
^W1REP("H","HZHL2","CT")
0*2*0*0*0****
^W1REP("H","HZHL2","FLD")
SUGL*LKHR*LKH*TRH*HZM*HB*x1*x2*x3
^W1REP("H","HZHL2","FLD0")
********
^W1REP("H","HZHL2","GLOB1")
^|$$^%W1UCI(JB)|P1HL2
^W1REP("H","HZHL2","GLOB2")
^|$$^%W1UCI(JB)|P1HL2(LKH,HZM)
^W1REP("H","HZHL2","LPT")
B
^W1REP("H","HZHL2","MIUN")
1*2*3*4*5****
^W1REP("H","HZHL2","QUERY","zepnfde zegewl itl","CT")
0*2*0*0*0****
^W1REP("H","HZHL2","QUERY","zepnfde zegewl itl","FLD0")
********
^W1REP("H","HZHL2","QUERY","zepnfde zegewl itl","MIUN")
1*2*3*4*5****
^W1REP("H","HZHL2","QUERY","zepnfde zegewl itl","SIK0")
1*1*0*0*0****
^W1REP("H","HZHL2","SIK")
1*1*1*
^W1REP("H","HZHL2","SIK0")
1*1*0*0*0****
^W1REP("H","HZHL2","US",0)
D HB^W4HZHL
^W1REP("H","HZHL2","US",2)
D HZM^W4HZHL2
^W1REP("H","HZHM")
dcrqnl zepnfd g"ec
^W1REP("H","HZHM",0,"HB")
zipeayg;8
^W1REP("H","HZHM",0,"HZM")
dpnfd;7
^W1REP("H","HZHM",0,"HZM","SET")
0
^W1REP("H","HZHM",0,"HZM","SH")
1
^W1REP("H","HZHM",0,"LKH")
gewl 'qn;10
^W1REP("H","HZHM",0,"LKH","FILE")
^LKH
^W1REP("H","HZHM",0,"LKH","OUT")
LKH1
^W1REP("H","HZHM",0,"LKH1")
gewl my;20H
^W1REP("H","HZHM",0,"MKBL")
xvln;5
^W1REP("H","HZHM",0,"MKBL","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","HZHM",0,"MKBL","M2")
S MKBL1=$$^W4NAME(MKBL)
^W1REP("H","HZHM",0,"MKBL","OUT")
MKBL1
^W1REP("H","HZHM",0,"MKBL","SET")
0
^W1REP("H","HZHM",0,"MKBL1")
xvln my;12H
^W1REP("H","HZHM",0,"MKBL1","SET")
0
^W1REP("H","HZHM",0,"MKBL1","SH")
0
^W1REP("H","HZHM",0,"NAME")
gewl my;12H
^W1REP("H","HZHM",0,"NAME","SH")
1
^W1REP("H","HZHM",0,"NCAB")
zipeayg;6
^W1REP("H","HZHM",0,"NCAB","SH")
0
^W1REP("H","HZHM",0,"NMB")
ogley;5
^W1REP("H","HZHM",0,"NMB","SET")
0
^W1REP("H","HZHM",0,"NMB","SH")
1
^W1REP("H","HZHM",0,"SHAA")
dry;5
^W1REP("H","HZHM",0,"SHAA","SET")
0
^W1REP("H","HZHM",0,"SHAA","SH")
1
^W1REP("H","HZHM",0,"SHAASG")
dxibq zry;8
^W1REP("H","HZHM",0,"SHAASG","SET")
0
^W1REP("H","HZHM",0,"SHAASG","SH")
1
^W1REP("H","HZHM",0,"SOAD")
micreq;6
^W1REP("H","HZHM",0,"SOAD","SH")
1
^W1REP("H","HZHM",0,"SUGS")
ogley beq;8
^W1REP("H","HZHM",0,"SUGS","FILE")
^|$$^%W1UCI(JB)|SUGS
^W1REP("H","HZHM",0,"SUGS","OUT")
SUGS1
^W1REP("H","HZHM",0,"SUGS","SET")
0
^W1REP("H","HZHM",0,"SUGS1")
xe`z;12H
^W1REP("H","HZHM",0,"SUGS1","SET")
0
^W1REP("H","HZHM",0,"SUGS1","SH")
1
^W1REP("H","HZHM",0,"SUGT")
melyz cew;4
^W1REP("H","HZHM",0,"SUGT","FILE")
^|$$^%W1UCI(JB)|W3SUGTS
^W1REP("H","HZHM",0,"SUGT","OUT")
SUGT1
^W1REP("H","HZHM",0,"SUGT","SET")
0
^W1REP("H","HZHM",0,"SUGT1")
melyz beq;12H
^W1REP("H","HZHM",0,"SUGT1","SET")
0
^W1REP("H","HZHM",0,"SUGT1","SH")
1
^W1REP("H","HZHM",0,"TRH")
jix`z;8D
^W1REP("H","HZHM",0,"TRH","SET")
0
^W1REP("H","HZHM",0,"TRH","SH")
1
^W1REP("H","HZHM",0,"TRLK")
gewl xe`z;10H
^W1REP("H","HZHM",0,"TRLK","SET")
0
^W1REP("H","HZHM",0,"TRLK","SH")
1
^W1REP("H","HZHM",0,"TS")
melyzl;8
^W1REP("H","HZHM",0,"TSHL")
melyzl;8
^W1REP("H","HZHM",0,"TSHL","OUT")
TSHL
^W1REP("H","HZHM",0,"x1")
milehia;8,2
^W1REP("H","HZHM",0,"x2")
mihixtl zegpd;8,2
^W1REP("H","HZHM",0,"x3")
zexg` zegpd;8,2
^W1REP("H","HZHM",0,"x4")
zexiy;6,2
^W1REP("H","HZHM",0,"x5")
melyzl;8,2
^W1REP("H","HZHM",0,"x6")
llek dgpd%;6,2
^W1REP("H","HZHM",0,"x7")
micreq;6,0
^W1REP("H","HZHM",0,"x8")
;,
^W1REP("H","HZHM","COD")
MKBL*MKBL1*SUGS*SUGS1*NMB*TRH*SHAA*SHAASG*HZM*TRLK*SUGT*SUGT1*x1*x2*x3*x4*x5*x6*x7
^W1REP("H","HZHM","CT")
1**0*2*0*0*0*0********
^W1REP("H","HZHM","FLD")
MKBL*SUGS*NMB*TRH*SHAA*SHAASG*HZM*TRLK*SUGT*x1*x2*x3*x4*x5*x6*x7
^W1REP("H","HZHM","FLD0")
*-*******-*******
^W1REP("H","HZHM","GLOB1")
^|$$^%W1UCI(JB)|P1H
^W1REP("H","HZHM","GLOB2")
^|$$^%W1UCI(JB)|P1H(DATH,HZM)
^W1REP("H","HZHM","LPT")
B
^W1REP("H","HZHM","MAM")
1*1*1*1*1***
^W1REP("H","HZHM","MIUN")
1**3*2*5*6*4*7********
^W1REP("H","HZHM","QUERY","dpnfd 'qn itl","CT")
0**0*2*0*0*0*0********
^W1REP("H","HZHM","QUERY","dpnfd 'qn itl","FLD0")
*-*******-****-***
^W1REP("H","HZHM","QUERY","dpnfd 'qn itl","MIUN")
3**4*1*6*7*2*5********
^W1REP("H","HZHM","QUERY","dpnfd 'qn itl","SIK0")
0**0*1*0*0*0*0********
^W1REP("H","HZHM","QUERY","fkexn ogley beq itl","CT")
2*2*0*0*0*0*0
^W1REP("H","HZHM","QUERY","fkexn ogley beq itl","FLD0")
-**-**-*-*-*****
^W1REP("H","HZHM","QUERY","fkexn ogley beq itl","MIUN")
3*1*3*2*4*5*6
^W1REP("H","HZHM","QUERY","fkexn ogley beq itl","SIK0")
0*1*1*0*0*0*0
^W1REP("H","HZHM","QUERY","hxetn ogley beq itl","CT")
*1*0*2*0*0*0*0********
^W1REP("H","HZHM","QUERY","hxetn ogley beq itl","FLD0")
-********-****-***
^W1REP("H","HZHM","QUERY","hxetn ogley beq itl","MIUN")
*1*3*2*4*5*6*7********
^W1REP("H","HZHM","QUERY","hxetn ogley beq itl","SIK0")
*1*1*1*0*0*0*0********
^W1REP("H","HZHM","QUERY","xvln 'qn itl","CT")
1**0*2*0*0*0*0********
^W1REP("H","HZHM","QUERY","xvln 'qn itl","FLD0")
*-*******-*******
^W1REP("H","HZHM","QUERY","xvln 'qn itl","MIUN")
1**3*2*5*6*4*7********
^W1REP("H","HZHM","QUERY","xvln 'qn itl","SIK0")
1**0*1*0*0*0*0********
^W1REP("H","HZHM","SHP","KOD")
P1HZH
^W1REP("H","HZHM","SIK")
1*1*1*1*1**1*
^W1REP("H","HZHM","SIK0")
1**0*1*0*0*0*0********
^W1REP("H","HZHM","SIX")
I $G(SUM(K,2))+$G(SUM(K,3))+$G(SUM(K,5)) S SUM(K,6)=$J($G(SUM(K,2))+$G(SUM(K,3))/($G(SUM(K,5))+$G(SUM(K,2))+$G(SUM(K,3)))*100,2,2)
^W1REP("H","HZHM","US",1)
D TRH^W4HZHC
^W1REP("H","HZHM","US",2)
D HZM^W4HZHC
^W1REP("H","HZHMM")
migelyn zepnfd g"ec
^W1REP("H","HZHMM",0,"AZOR")
xef`;4
^W1REP("H","HZHMM",0,"AZOR","FILE")
^|$$^W3MAIN|TMPAZ
^W1REP("H","HZHMM",0,"AZOR","OUT")
AZOR1
^W1REP("H","HZHMM",0,"AZOR","SET")
0
^W1REP("H","HZHMM",0,"AZOR1")
xef` xe`z;12H
^W1REP("H","HZHMM",0,"AZOR1","SET")
0
^W1REP("H","HZHMM",0,"AZOR1","SH")
1
^W1REP("H","HZHMM",0,"HB")
zipeayg;8
^W1REP("H","HZHMM",0,"HZM")
dpnfd;10
^W1REP("H","HZHMM",0,"HZM","SET")
1
^W1REP("H","HZHMM",0,"HZM","SH")
1
^W1REP("H","HZHMM",0,"HZMLAK")
dzknq`;8
^W1REP("H","HZHMM",0,"HZMLAK","SET")
0
^W1REP("H","HZHMM",0,"HZMLAK","SH")
1
^W1REP("H","HZHMM",0,"IR")
xir;12H
^W1REP("H","HZHMM",0,"IR","FILE")
^|$$^%W1UCI(JB)|P1IR
^W1REP("H","HZHMM",0,"IR","SET")
0
^W1REP("H","HZHMM",0,"IR","SH")
1
^W1REP("H","HZHMM",0,"LKH")
gewl 'qn;10
^W1REP("H","HZHMM",0,"LKH","FILE")
^LKH
^W1REP("H","HZHMM",0,"LKH","OUT")
LKH1
^W1REP("H","HZHMM",0,"LKH1")
gewl my;20H
^W1REP("H","HZHMM",0,"MKBL")
lawn 'qn;8
^W1REP("H","HZHMM",0,"MKBL","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","HZHMM",0,"MKBL","M2")
S MKBL1=$$^W4NAME(MKBL)
^W1REP("H","HZHMM",0,"MKBL","OUT")
MKBL1
^W1REP("H","HZHMM",0,"MKBL","SET")
0
^W1REP("H","HZHMM",0,"MKBL1")
lawnd my;12H
^W1REP("H","HZHMM",0,"MKBL1","SET")
0
^W1REP("H","HZHMM",0,"MKBL1","SH")
1
^W1REP("H","HZHMM",0,"MKR")
xewn;2
^W1REP("H","HZHMM",0,"MKR","FILE")
^|$$^%W1UCI(JB)|W3MKR
^W1REP("H","HZHMM",0,"MKR","OUT")
MKR1
^W1REP("H","HZHMM",0,"MKR","SET")
0
^W1REP("H","HZHMM",0,"MKR1")
xewn xe`z;10H
^W1REP("H","HZHMM",0,"MKR1","SET")
0
^W1REP("H","HZHMM",0,"MKR1","SH")
1
^W1REP("H","HZHMM",0,"MSDHZ")
sipq;6
^W1REP("H","HZHMM",0,"MSDHZ","FILE")
^|$$^W3MAIN|W3MSD
^W1REP("H","HZHMM",0,"MSDHZ","OUT")
MSDHZ1
^W1REP("H","HZHMM",0,"MSDHZ","SET")
0
^W1REP("H","HZHMM",0,"MSDHZ1")
sipq my;14H
^W1REP("H","HZHMM",0,"MSDHZ1","SET")
0
^W1REP("H","HZHMM",0,"MSDHZ1","SH")
1
^W1REP("H","HZHMM",0,"NAME")
gewl my;12H
^W1REP("H","HZHMM",0,"NAME","SET")
0
^W1REP("H","HZHMM",0,"NAME","SH")
1
^W1REP("H","HZHMM",0,"NCAB")
zipeayg;6
^W1REP("H","HZHMM",0,"NCAB","SH")
0
^W1REP("H","HZHMM",0,"NMB")
gewl xtqn;12
^W1REP("H","HZHMM",0,"NMB","FILE")
^|$$^%W1UCI(JB)|LKH
^W1REP("H","HZHMM",0,"NMB","OUT")
NAME
^W1REP("H","HZHMM",0,"NMB","SET")
0
^W1REP("H","HZHMM",0,"PSL")
gily cew;3
^W1REP("H","HZHMM",0,"PSL","FILE")
^|$$^%W1UCI(JB)|P1SL
^W1REP("H","HZHMM",0,"PSL","OUT")
PSL1
^W1REP("H","HZHMM",0,"PSL","SET")
0
^W1REP("H","HZHMM",0,"PSL1")
gily my;10H
^W1REP("H","HZHMM",0,"PSL1","SET")
0
^W1REP("H","HZHMM",0,"PSL1","SH")
1
^W1REP("H","HZHMM",0,"SHAA")
dryl;5
^W1REP("H","HZHMM",0,"SHAA","SET")
0
^W1REP("H","HZHMM",0,"SHAA","SH")
1
^W1REP("H","HZHMM",0,"SL")
gily cew;5
^W1REP("H","HZHMM",0,"SL","FILE")
^P1SL
^W1REP("H","HZHMM",0,"SL","OUT")
SL1
^W1REP("H","HZHMM",0,"SL1")
gily my;12H
^W1REP("H","HZHMM",0,"SUGT")
melyz cew;4
^W1REP("H","HZHMM",0,"SUGT","FILE")
^|$$^%W1UCI(JB)|W3SUGTS
^W1REP("H","HZHMM",0,"SUGT","M2")
S SUGT1=$$SUGT1^W4HZMMCC(SUGT)
^W1REP("H","HZHMM",0,"SUGT","OUT")
SUGT1
^W1REP("H","HZHMM",0,"SUGT","SET")
0
^W1REP("H","HZHMM",0,"SUGT1")
melyz beq;8H
^W1REP("H","HZHMM",0,"SUGT1","SET")
0
^W1REP("H","HZHMM",0,"SUGT1","SH")
1
^W1REP("H","HZHMM",0,"TRH")
jix`z;8D
^W1REP("H","HZHMM",0,"TRH","SET")
0
^W1REP("H","HZHMM",0,"TRH","SH")
1
^W1REP("H","HZHMM",0,"TS")
melyzl;8
^W1REP("H","HZHMM",0,"TSHL")
melyzl;8
^W1REP("H","HZHMM",0,"TSHL","OUT")
TSHL
^W1REP("H","HZHMM",0,"x1")
gelyn inc;7,2
^W1REP("H","HZHMM",0,"x2")
melyzl;8,2
^W1REP("H","HZHMM",0,"x3")
zenk;5,0
^W1REP("H","HZHMM",0,"x4")
;,
^W1REP("H","HZHMM","COD")
MKBL*MKBL1*TRH*MSDHZ*MSDHZ1*SHAA*HZM*x1*x2*x3
^W1REP("H","HZHMM","CT")
0*0*0*0*0****
^W1REP("H","HZHMM","FLD")
MKBL*TRH*MSDHZ*SHAA*HZM*x1*x2*x3
^W1REP("H","HZHMM","FLD0")
********
^W1REP("H","HZHMM","GLOB1")
^|$$^W3MAIN|W3LINKD
^W1REP("H","HZHMM","GLOB2")
^|$$^W3MAIN|W3LINKD(DATH,HZM)
^W1REP("H","HZHMM","LPT")
B
^W1REP("H","HZHMM","MAM")
1*1**
^W1REP("H","HZHMM","MIUN")
1*2*3*4*5****
^W1REP("H","HZHMM","QUERY","dpnfd ilawn itl oein","CT")
0*0*0*0*0****
^W1REP("H","HZHMM","QUERY","dpnfd ilawn itl oein","FLD0")
********
^W1REP("H","HZHMM","QUERY","dpnfd ilawn itl oein","MIUN")
1*2*3*4*5****
^W1REP("H","HZHMM","QUERY","dpnfd ilawn itl oein","SIK0")
1*1*0*0*0****
^W1REP("H","HZHMM","QUERY","zepnfde mikix`z itl oein","CT")
0*0*0*0*0****
^W1REP("H","HZHMM","QUERY","zepnfde mikix`z itl oein","FLD0")
********
^W1REP("H","HZHMM","QUERY","zepnfde mikix`z itl oein","MIUN")
3*1*2*4*5****
^W1REP("H","HZHMM","QUERY","zepnfde mikix`z itl oein","SIK0")
1*1*1*0*0****
^W1REP("H","HZHMM","SIK")
1*1*1*
^W1REP("H","HZHMM","SIK0")
1*1*0*0*0****
^W1REP("H","HZHMM","US",1)
D TRH^W4HZMMCC
^W1REP("H","HZHMM","US",2)
D HZM^W4HZMMCC
^W1REP("H","HZHQ")
izenk migily itl g"ec
^W1REP("H","HZHQ",0,"ADR")
zaezk;16H
^W1REP("H","HZHQ",0,"ADR","SET")
0
^W1REP("H","HZHQ",0,"ADR","SH")
0
^W1REP("H","HZHQ",0,"HB")
zipeayg;8
^W1REP("H","HZHQ",0,"HZM")
dpnfd;7
^W1REP("H","HZHQ",0,"HZM","SET")
0
^W1REP("H","HZHQ",0,"HZM","SH")
1
^W1REP("H","HZHQ",0,"HZMLAK")
dzknq`;8
^W1REP("H","HZHQ",0,"HZMLAK","SET")
0
^W1REP("H","HZHQ",0,"HZMLAK","SH")
1
^W1REP("H","HZHQ",0,"IR")
xir;12H
^W1REP("H","HZHQ",0,"IR","FILE")
^|$$^%W1UCI(JB)|P1IR
^W1REP("H","HZHQ",0,"IR","SET")
0
^W1REP("H","HZHQ",0,"IR","SH")
1
^W1REP("H","HZHQ",0,"KTV")
zaezk;14H
^W1REP("H","HZHQ",0,"KTV","SET")
0
^W1REP("H","HZHQ",0,"KTV","SH")
0
^W1REP("H","HZHQ",0,"LKH")
gewl 'qn;10
^W1REP("H","HZHQ",0,"LKH","FILE")
^LKH
^W1REP("H","HZHQ",0,"LKH","OUT")
LKH1
^W1REP("H","HZHQ",0,"LKH1")
gewl my;20H
^W1REP("H","HZHQ",0,"MKBL")
lawn 'qn;8
^W1REP("H","HZHQ",0,"MKBL","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","HZHQ",0,"MKBL","M2")
S MKBL1=$$^W4NAME(MKBL)
^W1REP("H","HZHQ",0,"MKBL","OUT")
MKBL1
^W1REP("H","HZHQ",0,"MKBL","SET")
0
^W1REP("H","HZHQ",0,"MKBL1")
lawnd my;12H
^W1REP("H","HZHQ",0,"MKBL1","SET")
0
^W1REP("H","HZHQ",0,"MKBL1","SH")
1
^W1REP("H","HZHQ",0,"NAME")
gewl my;12H
^W1REP("H","HZHQ",0,"NAME","SET")
0
^W1REP("H","HZHQ",0,"NAME","SH")
1
^W1REP("H","HZHQ",0,"NCAB")
zipeayg;6
^W1REP("H","HZHQ",0,"NCAB","SH")
0
^W1REP("H","HZHQ",0,"NMB")
gewl xtqn;10
^W1REP("H","HZHQ",0,"NMB","FILE")
^|$$^%W1UCI(JB)|LKH
^W1REP("H","HZHQ",0,"NMB","OUT")
NAME
^W1REP("H","HZHQ",0,"NMB","SET")
0
^W1REP("H","HZHQ",0,"PSL")
gily cew;3
^W1REP("H","HZHQ",0,"PSL","FILE")
^|$$^%W1UCI(JB)|P1SL
^W1REP("H","HZHQ",0,"PSL","OUT")
PSL1
^W1REP("H","HZHQ",0,"PSL","SET")
0
^W1REP("H","HZHQ",0,"PSL1")
gily my;10H
^W1REP("H","HZHQ",0,"PSL1","SET")
0
^W1REP("H","HZHQ",0,"PSL1","SH")
1
^W1REP("H","HZHQ",0,"SHAA")
dryl;5
^W1REP("H","HZHQ",0,"SHAA","SET")
0
^W1REP("H","HZHQ",0,"SHAA","SH")
1
^W1REP("H","HZHQ",0,"SL")
gily cew;5
^W1REP("H","HZHQ",0,"SL","FILE")
^P1SL
^W1REP("H","HZHQ",0,"SL","OUT")
SL1
^W1REP("H","HZHQ",0,"SL1")
gily my;12H
^W1REP("H","HZHQ",0,"SUGT")
melyz beq;8
^W1REP("H","HZHQ",0,"SUGT","SET")
0
^W1REP("H","HZHQ",0,"SUGT","SH")
1
^W1REP("H","HZHQ",0,"SUGT1")
melyz beq;8
^W1REP("H","HZHQ",0,"SUGT1","SET")
0
^W1REP("H","HZHQ",0,"SUGT1","SH")
1
^W1REP("H","HZHQ",0,"TRH")
jix`z;8D
^W1REP("H","HZHQ",0,"TRH","SET")
0
^W1REP("H","HZHQ",0,"TRH","SH")
1
^W1REP("H","HZHQ",0,"TS")
melyzl;8
^W1REP("H","HZHQ",0,"TSHL")
melyzl;8
^W1REP("H","HZHQ",0,"TSHL","OUT")
TSHL
^W1REP("H","HZHQ",0,"x1")
zepnfd xtqn;7,0
^W1REP("H","HZHQ",0,"x2")
;,
^W1REP("H","HZHQ",0,"x3")
zenk;5,0
^W1REP("H","HZHQ",0,"x4")
;,
^W1REP("H","HZHQ","COD")
PSL*PSL1*MKBL*MKBL1*NMB*NAME*ADR*IR*TRH*SHAA*HZM*x1
^W1REP("H","HZHQ","CT")
2**0*0*0*0*0*0*
^W1REP("H","HZHQ","FLD")
PSL*MKBL*NMB*ADR*IR*TRH*SHAA*HZM*x1
^W1REP("H","HZHQ","FLD0")
*-*******
^W1REP("H","HZHQ","GLOB1")
^|$$^%W1UCI(JB)|W4LINKD
^W1REP("H","HZHQ","GLOB2")
^|$$^%W1UCI(JB)|W4LINKD(DATH,HZM)
^W1REP("H","HZHQ","LPT")
B
^W1REP("H","HZHQ","MIUN")
1**5*6*4*2*3*7*
^W1REP("H","HZHQ","QUERY","dpnfd onfe migily itl oein","CT")
2**0*0*0*0*0*0*
^W1REP("H","HZHQ","QUERY","dpnfd onfe migily itl oein","FLD0")
*-*******
^W1REP("H","HZHQ","QUERY","dpnfd onfe migily itl oein","MIUN")
1**5*6*4*2*3*7*
^W1REP("H","HZHQ","QUERY","dpnfd onfe migily itl oein","SIK0")
1**0*0*0*0*0*0*
^W1REP("H","HZHQ","QUERY","zegewle migily itl oein","CT")
2**0*0*0*0*0*0*
^W1REP("H","HZHQ","QUERY","zegewle migily itl oein","FLD0")
*-*******
^W1REP("H","HZHQ","QUERY","zegewle migily itl oein","MIUN")
1**4*5*3*2*6*7*
^W1REP("H","HZHQ","QUERY","zegewle migily itl oein","SIK0")
1**0*0*0*0*0*0*
^W1REP("H","HZHQ","SIK")
1**1*
^W1REP("H","HZHQ","SIK0")
1**0*0*0*0*0*0*
^W1REP("H","HZHQ","US",-1)
D TRH^W4HZHC
^W1REP("H","HZHQ","US",0)
D HZM^P1HZHC
^W1REP("H","HZHQ","US",1)
D TRH^W4HZHC
^W1REP("H","HZHQ","US",2)
D HZM^W4HZHC
^W1REP("H","HZHQ1")
izenk migily itl g"ec
^W1REP("H","HZHQ1",0,"ADR")
zaezk;16H
^W1REP("H","HZHQ1",0,"ADR","SET")
0
^W1REP("H","HZHQ1",0,"ADR","SH")
1
^W1REP("H","HZHQ1",0,"HB")
zipeayg;8
^W1REP("H","HZHQ1",0,"HZM")
dpnfd;7
^W1REP("H","HZHQ1",0,"HZM","SET")
0
^W1REP("H","HZHQ1",0,"HZM","SH")
1
^W1REP("H","HZHQ1",0,"HZMLAK")
dzknq`;8
^W1REP("H","HZHQ1",0,"HZMLAK","SET")
0
^W1REP("H","HZHQ1",0,"HZMLAK","SH")
1
^W1REP("H","HZHQ1",0,"IR")
xir;12H
^W1REP("H","HZHQ1",0,"IR","FILE")
^|$$^%W1UCI(JB)|P1IR
^W1REP("H","HZHQ1",0,"IR","SET")
0
^W1REP("H","HZHQ1",0,"IR","SH")
1
^W1REP("H","HZHQ1",0,"KTV")
zaezk;14H
^W1REP("H","HZHQ1",0,"KTV","SET")
0
^W1REP("H","HZHQ1",0,"KTV","SH")
0
^W1REP("H","HZHQ1",0,"MKBL")
lawn 'qn;8
^W1REP("H","HZHQ1",0,"MKBL","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","HZHQ1",0,"MKBL","M2")
S MKBL1=$$^W4NAME(MKBL)
^W1REP("H","HZHQ1",0,"MKBL","OUT")
MKBL1
^W1REP("H","HZHQ1",0,"MKBL","SET")
0
^W1REP("H","HZHQ1",0,"MKBL1")
lawnd my;12H
^W1REP("H","HZHQ1",0,"MKBL1","SET")
0
^W1REP("H","HZHQ1",0,"MKBL1","SH")
1
^W1REP("H","HZHQ1",0,"NCAB")
zipeayg;6
^W1REP("H","HZHQ1",0,"NCAB","SH")
0
^W1REP("H","HZHQ1",0,"PSL")
gily cew;3
^W1REP("H","HZHQ1",0,"PSL","FILE")
^|$$^%W1UCI(JB)|P1SL
^W1REP("H","HZHQ1",0,"PSL","OUT")
PSL1
^W1REP("H","HZHQ1",0,"PSL","SET")
0
^W1REP("H","HZHQ1",0,"PSL1")
gily my;10H
^W1REP("H","HZHQ1",0,"PSL1","SET")
0
^W1REP("H","HZHQ1",0,"PSL1","SH")
1
^W1REP("H","HZHQ1",0,"SHAA")
dryl;5
^W1REP("H","HZHQ1",0,"SHAA","SET")
0
^W1REP("H","HZHQ1",0,"SHAA","SH")
1
^W1REP("H","HZHQ1",0,"SL")
gily cew;5
^W1REP("H","HZHQ1",0,"SL","FILE")
^P1SL
^W1REP("H","HZHQ1",0,"SL","OUT")
SL1
^W1REP("H","HZHQ1",0,"SL1")
gily my;12H
^W1REP("H","HZHQ1",0,"SUGT")
melyz beq;8
^W1REP("H","HZHQ1",0,"SUGT","SET")
0
^W1REP("H","HZHQ1",0,"SUGT","SH")
1
^W1REP("H","HZHQ1",0,"SUGT1")
melyz beq;8
^W1REP("H","HZHQ1",0,"SUGT1","SET")
0
^W1REP("H","HZHQ1",0,"SUGT1","SH")
1
^W1REP("H","HZHQ1",0,"TRH")
jix`z;8D
^W1REP("H","HZHQ1",0,"TRH","SET")
0
^W1REP("H","HZHQ1",0,"TRH","SH")
1
^W1REP("H","HZHQ1",0,"TS")
melyzl;8
^W1REP("H","HZHQ1",0,"TSHL")
melyzl;8
^W1REP("H","HZHQ1",0,"TSHL","OUT")
TSHL
^W1REP("H","HZHQ1",0,"x1")
zepnfd xtqn;7,0
^W1REP("H","HZHQ1",0,"x2")
;,
^W1REP("H","HZHQ1",0,"x3")
zenk;5,0
^W1REP("H","HZHQ1",0,"x4")
;,
^W1REP("H","HZHQ1","COD")
PSL*PSL1*ADR*IR*TRH*SHAA*HZM*x1
^W1REP("H","HZHQ1","CT")
2*0*0*0*0**
^W1REP("H","HZHQ1","FLD")
PSL*ADR*IR*TRH*SHAA*HZM*x1
^W1REP("H","HZHQ1","FLD0")
******
^W1REP("H","HZHQ1","GLOB1")
^|$$^%W1UCI(JB)|W4LINKD
^W1REP("H","HZHQ1","GLOB2")
^|$$^%W1UCI(JB)|W4LINKD(DATH,HZM)
^W1REP("H","HZHQ1","LPT")
B
^W1REP("H","HZHQ1","MIUN")
1*2*3*4*5**
^W1REP("H","HZHQ1","SIK")
1**1*
^W1REP("H","HZHQ1","SIK0")
1*0*0*0*0**
^W1REP("H","HZHQ1","US",1)
D TRH^W4HZHC1
^W1REP("H","HZHQ1","US",2)
D HZM^W4HZHC1
^W1REP("H","HZHQ2")
dxv zqtcnl migily itl g"ec
^W1REP("H","HZHQ2",0,"ADR")
zaezk;16H
^W1REP("H","HZHQ2",0,"ADR","SET")
0
^W1REP("H","HZHQ2",0,"ADR","SH")
0
^W1REP("H","HZHQ2",0,"HB")
zipeayg;8
^W1REP("H","HZHQ2",0,"HZM")
dpnfd;7
^W1REP("H","HZHQ2",0,"HZM","SET")
0
^W1REP("H","HZHQ2",0,"HZM","SH")
1
^W1REP("H","HZHQ2",0,"HZMLAK")
dzknq`;8
^W1REP("H","HZHQ2",0,"HZMLAK","SET")
0
^W1REP("H","HZHQ2",0,"HZMLAK","SH")
1
^W1REP("H","HZHQ2",0,"IR")
xir;12H
^W1REP("H","HZHQ2",0,"IR","FILE")
^|$$^%W1UCI(JB)|P1IR
^W1REP("H","HZHQ2",0,"IR","SET")
0
^W1REP("H","HZHQ2",0,"IR","SH")
1
^W1REP("H","HZHQ2",0,"KTV")
zaezk;14H
^W1REP("H","HZHQ2",0,"KTV","SET")
0
^W1REP("H","HZHQ2",0,"KTV","SH")
0
^W1REP("H","HZHQ2",0,"LKH")
gewl 'qn;10
^W1REP("H","HZHQ2",0,"LKH","FILE")
^LKH
^W1REP("H","HZHQ2",0,"LKH","OUT")
LKH1
^W1REP("H","HZHQ2",0,"LKH1")
gewl my;20H
^W1REP("H","HZHQ2",0,"MKBL")
lawn 'qn;8
^W1REP("H","HZHQ2",0,"MKBL","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","HZHQ2",0,"MKBL","M2")
S MKBL1=$$^W4NAME(MKBL)
^W1REP("H","HZHQ2",0,"MKBL","OUT")
MKBL1
^W1REP("H","HZHQ2",0,"MKBL","SET")
0
^W1REP("H","HZHQ2",0,"MKBL1")
lawnd my;12H
^W1REP("H","HZHQ2",0,"MKBL1","SET")
0
^W1REP("H","HZHQ2",0,"MKBL1","SH")
1
^W1REP("H","HZHQ2",0,"NAME")
gewl my;12H
^W1REP("H","HZHQ2",0,"NAME","SET")
0
^W1REP("H","HZHQ2",0,"NAME","SH")
1
^W1REP("H","HZHQ2",0,"NCAB")
zipeayg;6
^W1REP("H","HZHQ2",0,"NCAB","SH")
0
^W1REP("H","HZHQ2",0,"NMB")
gewl xtqn;10
^W1REP("H","HZHQ2",0,"NMB","FILE")
^|$$^%W1UCI(JB)|LKH
^W1REP("H","HZHQ2",0,"NMB","OUT")
NAME
^W1REP("H","HZHQ2",0,"NMB","SET")
0
^W1REP("H","HZHQ2",0,"PSL")
gily cew;3
^W1REP("H","HZHQ2",0,"PSL","FILE")
^|$$^%W1UCI(JB)|P1SL
^W1REP("H","HZHQ2",0,"PSL","OUT")
PSL1
^W1REP("H","HZHQ2",0,"PSL","SET")
0
^W1REP("H","HZHQ2",0,"PSL1")
gily my;10H
^W1REP("H","HZHQ2",0,"PSL1","SET")
0
^W1REP("H","HZHQ2",0,"PSL1","SH")
1
^W1REP("H","HZHQ2",0,"SHAA")
dryl;5
^W1REP("H","HZHQ2",0,"SHAA","SET")
0
^W1REP("H","HZHQ2",0,"SHAA","SH")
1
^W1REP("H","HZHQ2",0,"SL")
gily cew;5
^W1REP("H","HZHQ2",0,"SL","FILE")
^P1SL
^W1REP("H","HZHQ2",0,"SL","OUT")
SL1
^W1REP("H","HZHQ2",0,"SL1")
gily my;12H
^W1REP("H","HZHQ2",0,"SUGT")
melyz beq;8
^W1REP("H","HZHQ2",0,"SUGT","SET")
0
^W1REP("H","HZHQ2",0,"SUGT","SH")
1
^W1REP("H","HZHQ2",0,"SUGT1")
melyz beq;8
^W1REP("H","HZHQ2",0,"SUGT1","SET")
0
^W1REP("H","HZHQ2",0,"SUGT1","SH")
1
^W1REP("H","HZHQ2",0,"TRH")
jix`z;8D
^W1REP("H","HZHQ2",0,"TRH","SET")
0
^W1REP("H","HZHQ2",0,"TRH","SH")
1
^W1REP("H","HZHQ2",0,"TS")
melyzl;8
^W1REP("H","HZHQ2",0,"TSHL")
melyzl;8
^W1REP("H","HZHQ2",0,"TSHL","OUT")
TSHL
^W1REP("H","HZHQ2",0,"x1")
zenk;3,0
^W1REP("H","HZHQ2",0,"x2")
mekq;7,2
^W1REP("H","HZHQ2",0,"x3")
mley;7,2
^W1REP("H","HZHQ2",0,"x4")
dxzi;7,2
^W1REP("H","HZHQ2",0,"x5")
;,
^W1REP("H","HZHQ2","COD")
TRH*PSL*PSL1*SHAA*HZM*x1*x2*x3*x4
^W1REP("H","HZHQ2","CT")
2**0*0*0*0*0*0*0
^W1REP("H","HZHQ2","FLD")
TRH*PSL*SHAA*HZM*x1*x2*x3*x4
^W1REP("H","HZHQ2","FLD0")
*-*******
^W1REP("H","HZHQ2","GLOB1")
^|$$^%W1UCI(JB)|W4LINKD
^W1REP("H","HZHQ2","GLOB2")
^|$$^%W1UCI(JB)|W4LINKD(DATH,HZM)
^W1REP("H","HZHQ2","LPT")
B
^W1REP("H","HZHQ2","MIUN")
1**4*5*3*2*6*7*8
^W1REP("H","HZHQ2","QUERY","migily itl oein","CT")
2**0*0*0*0*0*0*0
^W1REP("H","HZHQ2","QUERY","migily itl oein","FLD0")
*-*******
^W1REP("H","HZHQ2","QUERY","migily itl oein","MIUN")
1**4*5*3*2*6*7*8
^W1REP("H","HZHQ2","QUERY","migily itl oein","SIK0")
1**0*0*0*0*0*0*0
^W1REP("H","HZHQ2","SIK")
1*1*1*1*
^W1REP("H","HZHQ2","SIK0")
1**0*0*0*0*0*0*0
^W1REP("H","HZHQ2","US",-1)
D TRH^W4HZHC
^W1REP("H","HZHQ2","US",0)
D HZM^P1HZHC
^W1REP("H","HZHQ2","US",1)
D TRH^W4HZHC2 
^W1REP("H","HZHQ2","US",2)
D HZM^W4HZHC2
^W1REP("H","HZMKR")
xewn itl migelyn zepnfd g"ec
^W1REP("H","HZMKR",0,"HB")
zipeayg;8
^W1REP("H","HZMKR",0,"HZM")
dpnfd;7
^W1REP("H","HZMKR",0,"HZM","SET")
0
^W1REP("H","HZMKR",0,"HZM","SH")
1
^W1REP("H","HZMKR",0,"HZMLAK")
dzknq`;8
^W1REP("H","HZMKR",0,"HZMLAK","SET")
0
^W1REP("H","HZMKR",0,"HZMLAK","SH")
1
^W1REP("H","HZMKR",0,"IR")
xir;12H
^W1REP("H","HZMKR",0,"IR","FILE")
^|$$^%W1UCI(JB)|P1IR
^W1REP("H","HZMKR",0,"IR","SET")
0
^W1REP("H","HZMKR",0,"IR","SH")
1
^W1REP("H","HZMKR",0,"LKH")
gewl 'qn;10
^W1REP("H","HZMKR",0,"LKH","FILE")
^LKH
^W1REP("H","HZMKR",0,"LKH","OUT")
LKH1
^W1REP("H","HZMKR",0,"LKH1")
gewl my;20H
^W1REP("H","HZMKR",0,"MKBL")
lawn 'qn;8
^W1REP("H","HZMKR",0,"MKBL","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","HZMKR",0,"MKBL","M2")
S MKBL1=$$^W4NAME(MKBL)
^W1REP("H","HZMKR",0,"MKBL","OUT")
MKBL1
^W1REP("H","HZMKR",0,"MKBL","SET")
0
^W1REP("H","HZMKR",0,"MKBL1")
lawnd my;12H
^W1REP("H","HZMKR",0,"MKBL1","SET")
0
^W1REP("H","HZMKR",0,"MKBL1","SH")
1
^W1REP("H","HZMKR",0,"MKR")
xewn;2
^W1REP("H","HZMKR",0,"MKR","FILE")
^|$$^%W1UCI(JB)|W3MKR
^W1REP("H","HZMKR",0,"MKR","OUT")
MKR1
^W1REP("H","HZMKR",0,"MKR","SET")
0
^W1REP("H","HZMKR",0,"MKR1")
xewn xe`z;12H
^W1REP("H","HZMKR",0,"MKR1","SET")
0
^W1REP("H","HZMKR",0,"MKR1","SH")
1
^W1REP("H","HZMKR",0,"NAME")
gewl my;12H
^W1REP("H","HZMKR",0,"NAME","SET")
0
^W1REP("H","HZMKR",0,"NAME","SH")
1
^W1REP("H","HZMKR",0,"NCAB")
zipeayg;6
^W1REP("H","HZMKR",0,"NCAB","SH")
0
^W1REP("H","HZMKR",0,"NMB")
gewl xtqn;10
^W1REP("H","HZMKR",0,"NMB","FILE")
^|$$^%W1UCI(JB)|LKH
^W1REP("H","HZMKR",0,"NMB","OUT")
NAME
^W1REP("H","HZMKR",0,"NMB","SET")
0
^W1REP("H","HZMKR",0,"PSL")
gily cew;3
^W1REP("H","HZMKR",0,"PSL","FILE")
^|$$^%W1UCI(JB)|P1SL
^W1REP("H","HZMKR",0,"PSL","OUT")
PSL1
^W1REP("H","HZMKR",0,"PSL","SET")
0
^W1REP("H","HZMKR",0,"PSL1")
gily my;10H
^W1REP("H","HZMKR",0,"PSL1","SET")
0
^W1REP("H","HZMKR",0,"PSL1","SH")
1
^W1REP("H","HZMKR",0,"SHAA")
dryl;5
^W1REP("H","HZMKR",0,"SHAA","SET")
0
^W1REP("H","HZMKR",0,"SHAA","SH")
1
^W1REP("H","HZMKR",0,"SL")
gily cew;5
^W1REP("H","HZMKR",0,"SL","FILE")
^P1SL
^W1REP("H","HZMKR",0,"SL","OUT")
SL1
^W1REP("H","HZMKR",0,"SL1")
gily my;12H
^W1REP("H","HZMKR",0,"SUGT")
melyz beq;8
^W1REP("H","HZMKR",0,"SUGT","SET")
0
^W1REP("H","HZMKR",0,"SUGT","SH")
1
^W1REP("H","HZMKR",0,"SUGT1")
melyz beq;8
^W1REP("H","HZMKR",0,"SUGT1","SET")
0
^W1REP("H","HZMKR",0,"SUGT1","SH")
1
^W1REP("H","HZMKR",0,"TRH")
jix`z;8D
^W1REP("H","HZMKR",0,"TRH","SET")
0
^W1REP("H","HZMKR",0,"TRH","SH")
1
^W1REP("H","HZMKR",0,"TS")
melyzl;8
^W1REP("H","HZMKR",0,"TSHL")
melyzl;8
^W1REP("H","HZMKR",0,"TSHL","OUT")
TSHL
^W1REP("H","HZMKR",0,"x1")
zexy inc;7,2
^W1REP("H","HZMKR",0,"x2")
melyzl;8,2
^W1REP("H","HZMKR",0,"x3")
zenk;5,0
^W1REP("H","HZMKR",0,"x4")
;,
^W1REP("H","HZMKR","COD")
MKR*MKR1*PSL*PSL1*NMB*NAME*HZMLAK*IR*TRH*SHAA*HZM*SUGT1*x1*x2*x3
^W1REP("H","HZMKR","CT")
**0*0*0*2*0*0*0
^W1REP("H","HZMKR","FLD")
MKR*PSL*NMB*HZMLAK*IR*TRH*SHAA*HZM*SUGT1*x1*x2*x3
^W1REP("H","HZMKR","FLD0")
***********
^W1REP("H","HZMKR","GLOB1")
^|$$^%W1UCI(JB)|W4LINKD
^W1REP("H","HZMKR","GLOB2")
^|$$^%W1UCI(JB)|W4LINKD(DATH,HZM)
^W1REP("H","HZMKR","LPT")
B
^W1REP("H","HZMKR","MIUN")
**3*4*2*1*5*6*7
^W1REP("H","HZMKR","QUERY","xewn itl migelyn g""ec","CT")
0*0*0*0*0*2*0*0*0***
^W1REP("H","HZMKR","QUERY","xewn itl migelyn g""ec","FLD0")
***********
^W1REP("H","HZMKR","QUERY","xewn itl migelyn g""ec","MIUN")
**3*4*2*1*5*6*7***
^W1REP("H","HZMKR","QUERY","xewn itl migelyn g""ec","SIK0")
0*0*0*0*0*1*0*0*0***
^W1REP("H","HZMKR","SIK")
1*1*1*
^W1REP("H","HZMKR","SIK0")
**0*0*0*1*0*0*0
^W1REP("H","HZMKR","US",-1)
D TRH^W4HZHC
^W1REP("H","HZMKR","US",0)
D HZM^P1HZHC
^W1REP("H","HZMKR","US",1)
D TRH^W4HZHC
^W1REP("H","HZMKR","US",2)
D HZM^W4HZHC
^W1REP("H","HZMM")
zecrqn itl itqk migelyn g"ec
^W1REP("H","HZMM",0,"HZM")
xtqn;7
^W1REP("H","HZMM",0,"HZM","SH")
0
^W1REP("H","HZMM",0,"MSD")
dcrqn;5
^W1REP("H","HZMM",0,"MSD","FILE")
^P1MSD
^W1REP("H","HZMM",0,"MSD","OUT")
MSD1
^W1REP("H","HZMM",0,"MSD1")
dcrqn my;12H
^W1REP("H","HZMM",0,"MSD1","SH")
1
^W1REP("H","HZMM",0,"TD")
dcerz;7
^W1REP("H","HZMM",0,"TD","SH")
1
^W1REP("H","HZMM",0,"TD1")
dcerz;7
^W1REP("H","HZMM",0,"TD1","SH")
0
^W1REP("H","HZMM",0,"TRH")
jix`z;8D
^W1REP("H","HZMM",0,"TRH","SH")
0
^W1REP("H","HZMM",0,"VT")
melyz beq;2
^W1REP("H","HZMM",0,"VT","SH")
1
^W1REP("H","HZMM",0,"VT1")
melyz beq;8
^W1REP("H","HZMM",0,"VT1","SH")
0
^W1REP("H","HZMM",0,"x1")
mley;8,2
^W1REP("H","HZMM",0,"x2")
zexy inc;8,2
^W1REP("H","HZMM",0,"x3")
dxzi;8,2
^W1REP("H","HZMM",0,"x4")
;0,0
^W1REP("H","HZMM",0,"x5")
;,
^W1REP("H","HZMM","COD")
MSD*MSD1*VT1*TRH*TD1*HZM*x1*x2*x3*x4
^W1REP("H","HZMM","CT")
1*2*0*0*0*
^W1REP("H","HZMM","FLD")
MSD*VT1*TRH*TD1*HZM*x1*x2*x3*x4
^W1REP("H","HZMM","GLOB1")
^VRM($J)
^W1REP("H","HZMM","GLOB2")
^VRM($J,MSD,DD,TD,HZM,VT)
^W1REP("H","HZMM","LPT")
B
^W1REP("H","HZMM","MIUN")
1*2*3*4*5*6
^W1REP("H","HZMM","SIK")
1*1*1**
^W1REP("H","HZMM","SIK0")
1*1*0*0*0*
^W1REP("H","HZMM","US",3)
D DD^P1SUMM
^W1REP("H","HZMM","US",4)
D TD^P1SUMM
^W1REP("H","HZMM","US",6)
D VT^P1SUMM
^W1REP("H","ITREP")
izyx mihixt zxikn g"ec
^W1REP("H","ITREP",0,"MSD")
sipq;6
^W1REP("H","ITREP",0,"MSD","FILE")
^|$$^%W1UCI(JB)|TMPMSD
^W1REP("H","ITREP",0,"MSD","M2")
S MSD1=$$MSD^W3R(MSD)
^W1REP("H","ITREP",0,"MSD","OUT")
MSD1
^W1REP("H","ITREP",0,"MSD","SET")
1
^W1REP("H","ITREP",0,"MSD1")
sipq my;15H
^W1REP("H","ITREP",0,"MSD1","SET")
0
^W1REP("H","ITREP",0,"MSD1","SH")
0
^W1REP("H","ITREP",0,"PAR")
hixt cew;8
^W1REP("H","ITREP",0,"PAR","FILE")
^|$$^%W1UCI(JB)|PAR
^W1REP("H","ITREP",0,"PAR","OUT")
PAR1
^W1REP("H","ITREP",0,"PAR","SET")
0
^W1REP("H","ITREP",0,"PAR1")
hixt my;20H
^W1REP("H","ITREP",0,"PAR1","SET")
0
^W1REP("H","ITREP",0,"PAR1","SH")
0
^W1REP("H","ITREP",0,"PRT")
hixt cew;8
^W1REP("H","ITREP",0,"PRT","FILE")
^|$$^%W1UCI(JB)|PAR
^W1REP("H","ITREP",0,"PRT","OUT")
PRT1
^W1REP("H","ITREP",0,"PRT","SET")
0
^W1REP("H","ITREP",0,"PRT1")
hixt my;20H
^W1REP("H","ITREP",0,"PRT1","SET")
0
^W1REP("H","ITREP",0,"PRT1","SH")
0
^W1REP("H","ITREP",0,"SUG")
dveaw 'qn;7
^W1REP("H","ITREP",0,"SUG","FILE")
^|$$^%W1UCI(JB)|PARSUG
^W1REP("H","ITREP",0,"SUG","OUT")
SUG1
^W1REP("H","ITREP",0,"SUG","SET")
0
^W1REP("H","ITREP",0,"SUG1")
dveaw my;12H
^W1REP("H","ITREP",0,"SUG1","SET")
0
^W1REP("H","ITREP",0,"SUG1","SH")
0
^W1REP("H","ITREP",0,"TRH")
jix`z;8D
^W1REP("H","ITREP",0,"TRH","SET")
0
^W1REP("H","ITREP",0,"TRH","SH")
1
^W1REP("H","ITREP",0,"YYMM")
ycege dpy;4
^W1REP("H","ITREP",0,"YYMM","SET")
0
^W1REP("H","ITREP",0,"YYMM","SH")
1
^W1REP("H","ITREP",0,"x1")
zenk;6,0
^W1REP("H","ITREP",0,"x2")
mekq;7,2
^W1REP("H","ITREP",0,"x3")
;,
^W1REP("H","ITREP","COD")
YYMM*TRH*MSD*MSD1*SUG*SUG1*PRT*PRT1*x1*x2
^W1REP("H","ITREP","CT")
0**0*0*0**
^W1REP("H","ITREP","FLD")
YYMM*TRH*MSD*SUG*PRT*x1*x2
^W1REP("H","ITREP","FLD0")
*-*****
^W1REP("H","ITREP","GLOB1")
^|$$^W3MAIN|W4ITREP(MSDR)
^W1REP("H","ITREP","GLOB2")
^|$$^W3MAIN|W4ITREP(MSDR,DT,MSD,PAR)
^W1REP("H","ITREP","LPT")
B
^W1REP("H","ITREP","MAM")
0*1*
^W1REP("H","ITREP","MIUN")
1**2*3*4**
^W1REP("H","ITREP","QUERY",". iztewz mitipqe mihixt itl","CT")
0*2*0*0***
^W1REP("H","ITREP","QUERY",". iztewz mitipqe mihixt itl","FLD0")
*M*P****
^W1REP("H","ITREP","QUERY",". iztewz mitipqe mihixt itl","MIUN")
3*1*2****
^W1REP("H","ITREP","QUERY",". iztewz mitipqe mihixt itl","SIK0")
0*1*1*0***
^W1REP("H","ITREP","QUERY","iztewz mihixte mitipq itl","CT")
**1*0*0*0*
^W1REP("H","ITREP","QUERY","iztewz mihixte mitipq itl","FLD0")
-*-*P****
^W1REP("H","ITREP","QUERY","iztewz mihixte mitipq itl","MIUN")
**1*2*3**
^W1REP("H","ITREP","QUERY","iztewz mihixte mitipq itl","SIK0")
**1*1*0*0*
^W1REP("H","ITREP","QUERY","iztewz zeveaw itl","CT")
**0*0**0*
^W1REP("H","ITREP","QUERY","iztewz zeveaw itl","FLD0")
-*-*P**-**
^W1REP("H","ITREP","QUERY","iztewz zeveaw itl","MIUN")
**2*1***
^W1REP("H","ITREP","QUERY","iztewz zeveaw itl","SIK0")
**0*1**0*0
^W1REP("H","ITREP","QUERY","mihixte mikix`z mitipq itl","CT")
0*0*0**0**
^W1REP("H","ITREP","QUERY","mihixte mikix`z mitipq itl","FLD0")
T*M**-***
^W1REP("H","ITREP","QUERY","mihixte mikix`z mitipq itl","MIUN")
2*1*3****
^W1REP("H","ITREP","QUERY","mihixte mikix`z mitipq itl","SIK0")
1*1*0**0**
^W1REP("H","ITREP","QUERY","mihixte miyceg mitipq itl","CT")
0**0**0*0*
^W1REP("H","ITREP","QUERY","mihixte miyceg mitipq itl","FLD0")
T*-**-***
^W1REP("H","ITREP","QUERY","mihixte miyceg mitipq itl","MIUN")
2**1**3**
^W1REP("H","ITREP","QUERY","mihixte miyceg mitipq itl","SIK0")
1**1**0*0*
^W1REP("H","ITREP","QUERY","mihixte zeveaw mitipq miyceg itl","CT")
0**0*0*0**
^W1REP("H","ITREP","QUERY","mihixte zeveaw mitipq miyceg itl","FLD0")
*-*****
^W1REP("H","ITREP","QUERY","mihixte zeveaw mitipq miyceg itl","MIUN")
1**2*3*4**
^W1REP("H","ITREP","QUERY","mihixte zeveaw mitipq miyceg itl","SIK0")
1**0*1*0**
^W1REP("H","ITREP","QUERY","mitipqe mihixt mikix`z itl","CT")
0*0*0**0**
^W1REP("H","ITREP","QUERY","mitipqe mihixt mikix`z itl","FLD0")
***-***
^W1REP("H","ITREP","QUERY","mitipqe mihixt mikix`z itl","MIUN")
1*3*2****
^W1REP("H","ITREP","QUERY","mitipqe mihixt mikix`z itl","SIK0")
1*0*1**0**
^W1REP("H","ITREP","QUERY","mitipqe mihixt miyceg itl","CT")
0**0**0*0*
^W1REP("H","ITREP","QUERY","mitipqe mihixt miyceg itl","FLD0")
*-**-***
^W1REP("H","ITREP","QUERY","mitipqe mihixt miyceg itl","MIUN")
1**3**2**
^W1REP("H","ITREP","QUERY","mitipqe mihixt miyceg itl","SIK0")
1**0**1*0*
^W1REP("H","ITREP","QUERY","mitipqe mihixt zeveaw miyceg itl","CT")
0**0*0***
^W1REP("H","ITREP","QUERY","mitipqe mihixt zeveaw miyceg itl","FLD0")
*-*****
^W1REP("H","ITREP","QUERY","mitipqe mihixt zeveaw miyceg itl","MIUN")
1**3*2***
^W1REP("H","ITREP","QUERY","mitipqe mihixt zeveaw miyceg itl","SIK0")
1**0*1***
^W1REP("H","ITREP","QUERY","mitipqe mikix`z mihixt itl","CT")
0*0*2**0**
^W1REP("H","ITREP","QUERY","mitipqe mikix`z mihixt itl","FLD0")
T*M**-***
^W1REP("H","ITREP","QUERY","mitipqe mikix`z mihixt itl","MIUN")
2*3*1****
^W1REP("H","ITREP","QUERY","mitipqe mikix`z mihixt itl","SIK0")
1*0*1**0**
^W1REP("H","ITREP","QUERY","mitipqe miyceg mihixt itl","CT")
0**0**2*0*
^W1REP("H","ITREP","QUERY","mitipqe miyceg mihixt itl","FLD0")
T*-**-***
^W1REP("H","ITREP","QUERY","mitipqe miyceg mihixt itl","MIUN")
2**3**1**
^W1REP("H","ITREP","QUERY","mitipqe miyceg mihixt itl","SIK0")
1**0**1*0*
^W1REP("H","ITREP","QUERY","zeveawe mikix`z itl","CT")
0*0*0*0***
^W1REP("H","ITREP","QUERY","zeveawe mikix`z itl","FLD0")
**P**-**
^W1REP("H","ITREP","QUERY","zeveawe mikix`z itl","MIUN")
1*3*2****
^W1REP("H","ITREP","QUERY","zeveawe mikix`z itl","SIK0")
1*0*1*0***
^W1REP("H","ITREP","QUERY","zeveawe miyceg itl","CT")
0**0*0**0*
^W1REP("H","ITREP","QUERY","zeveawe miyceg itl","FLD0")
*-*P**-**
^W1REP("H","ITREP","QUERY","zeveawe miyceg itl","MIUN")
1**3*2***
^W1REP("H","ITREP","QUERY","zeveawe miyceg itl","SIK0")
1**0*1**0*
^W1REP("H","ITREP","SIK")
1*1*
^W1REP("H","ITREP","SIK0")
1**0*1*0**
^W1REP("H","ITREP","US",2)
D DAT^W4ITREP
^W1REP("H","ITREP","US",3)
D MSD^W4ITREP
^W1REP("H","ITREP","US",4)
D PAR^W4ITREP
^W1REP("H","LEVD")
xvewn illk micaer g"ec
^W1REP("H","LEVD",0,"KV")
micaer zveaw;12
^W1REP("H","LEVD",0,"KV","FILE")
^|$$^%W1UCI(JB)|LEVSUG
^W1REP("H","LEVD",0,"KV","OUT")
KV1
^W1REP("H","LEVD",0,"KV","SET")
0
^W1REP("H","LEVD",0,"KV1")
dveaw my;12H
^W1REP("H","LEVD",0,"KV1","SET")
0
^W1REP("H","LEVD",0,"KV1","SH")
1
^W1REP("H","LEVD",0,"NOM")
dxey;5
^W1REP("H","LEVD",0,"NOM","SET")
0
^W1REP("H","LEVD",0,"NOM","SH")
1
^W1REP("H","LEVD",0,"STRING")
caer 'qn;8
^W1REP("H","LEVD",0,"STRING","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","LEVD",0,"STRING","M2")
S STRING1=$$^P1NAME(STRING)
^W1REP("H","LEVD",0,"STRING","OUT")
STRING1
^W1REP("H","LEVD",0,"STRING","SET")
0
^W1REP("H","LEVD",0,"STRING1")
caer my;16H
^W1REP("H","LEVD",0,"STRING1","SET")
0
^W1REP("H","LEVD",0,"STRING1","SH")
1
^W1REP("H","LEVD",0,"x1")
dqipk jix`z;11,0
^W1REP("H","LEVD",0,"x2")
mei;3,0
^W1REP("H","LEVD",0,"x3")
dry;5,0
^W1REP("H","LEVD",0,"x4")
d`ivi jix`z;11,0
^W1REP("H","LEVD",0,"x5")
mei;3,0
^W1REP("H","LEVD",0,"x6")
dry;5,0
^W1REP("H","LEVD",0,"x7")
zery k"dq;9,2
^W1REP("H","LEVD","COD")
KV*KV1*STRING*STRING1*NOM*x1*x2*x3*x4*x5*x6*x7
^W1REP("H","LEVD","CT")
2*0
^W1REP("H","LEVD","FLD")
KV*STRING*NOM*x1*x2*x3*x4*x5*x6*x7
^W1REP("H","LEVD","FLD0")
*****-*-**
^W1REP("H","LEVD","GLOB1")
^|$$^%W1UCI(JB)|TEMP($P)
^W1REP("H","LEVD","GLOB2")
^|$$^%W1UCI(JB)|TEMP($P,KV,STRING,NOM)
^W1REP("H","LEVD","LPT")
B
^W1REP("H","LEVD","MIUN")
1*2
^W1REP("H","LEVD","QUERY","inei micaer g""ec","CT")
2*0
^W1REP("H","LEVD","QUERY","inei micaer g""ec","FLD0")
*****-*-**
^W1REP("H","LEVD","QUERY","inei micaer g""ec","MIUN")
1*2
^W1REP("H","LEVD","QUERY","inei micaer g""ec","SIK0")
1*0
^W1REP("H","LEVD","QUERY","iztewz micaer g""ec","CT")
2*0
^W1REP("H","LEVD","QUERY","iztewz micaer g""ec","FLD0")
********
^W1REP("H","LEVD","QUERY","iztewz micaer g""ec","MIUN")
1*2
^W1REP("H","LEVD","QUERY","iztewz micaer g""ec","SIK0")
1*0
^W1REP("H","LEVD","SIK")
******1*
^W1REP("H","LEVD","SIK0")
1*0
^W1REP("H","LEVD","US",3)
S STRING1=$$^W4NAME(STRING)
^W1REP("H","LEVD","US",4)
D TM^W4LEVD
^W1REP("H","MBPR")
zepnfd ilawn itl mihixt g"ec
^W1REP("H","MBPR",0,"MLZR")
xvln;9
^W1REP("H","MBPR",0,"MLZR","M2")
S MLZR1=$$^P1NAME(MLZR)
^W1REP("H","MBPR",0,"MLZR","OUT")
MLZR1
^W1REP("H","MBPR",0,"MLZR1")
xvln my;12H
^W1REP("H","MBPR",0,"MLZR1","SH")
0
^W1REP("H","MBPR",0,"PAR")
hixt;8
^W1REP("H","MBPR",0,"PAR","FILE")
^PAR
^W1REP("H","MBPR",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("H","MBPR",0,"PAR","OUT")
PAR1
^W1REP("H","MBPR",0,"PAR1")
hixt xe`z;20H
^W1REP("H","MBPR",0,"PAR1","SH")
1
^W1REP("H","MBPR",0,"SUGP")
hixt beq;3
^W1REP("H","MBPR",0,"SUGP","FILE")
^PARSUG
^W1REP("H","MBPR",0,"SUGP","OUT")
SUGP1
^W1REP("H","MBPR",0,"SUGP1")
beq xe`z;10H
^W1REP("H","MBPR",0,"SUGP1","SH")
0
^W1REP("H","MBPR",0,"SUGS")
lawn;5.
^W1REP("H","MBPR",0,"SUGS","FILE")
^NAME
^W1REP("H","MBPR",0,"SUGS","M2")
S SUGS1=$G(^NAME(SUGS,1))
^W1REP("H","MBPR",0,"SUGS","OUT")
SUGS1
^W1REP("H","MBPR",0,"SUGS1")
lawnd my;12H
^W1REP("H","MBPR",0,"SUGS1","SH")
1
^W1REP("H","MBPR",0,"x1")
zenk;5,0
^W1REP("H","MBPR",0,"x2")
dgpd iptl;10,2
^W1REP("H","MBPR",0,"x3")
hixtl dgpd;10,2
^W1REP("H","MBPR",0,"x4")
k"dq;8,2
^W1REP("H","MBPR",0,"x5")
;,
^W1REP("H","MBPR",0,"x6")
;,
^W1REP("H","MBPR","COD")
SUGS*SUGS1*SUGP*SUGP1*PAR*PAR1*x1*x2*x3*x4
^W1REP("H","MBPR","CT")
1*2*0*0*0*0*0
^W1REP("H","MBPR","FLD")
SUGS*SUGP*PAR*x1*x2*x3*x4
^W1REP("H","MBPR","FLD0")
*******
^W1REP("H","MBPR","GLOB1")
^VRM(PRTN)
^W1REP("H","MBPR","GLOB2")
^VRM(PRTN,SUGS,SUGP,PAR)
^W1REP("H","MBPR","LPT")
S
^W1REP("H","MBPR","MIUN")
1*2*3*4*2*0*0
^W1REP("H","MBPR","QUERY","mihixt itl milawn","CT")
1*2*0*0*0*0*0
^W1REP("H","MBPR","QUERY","mihixt itl milawn","FLD0")
*******
^W1REP("H","MBPR","QUERY","mihixt itl milawn","MIUN")
1*2*3*4*2*0*0
^W1REP("H","MBPR","QUERY","mihixt itl milawn","SIK0")
1*0*0*0*0*0*0
^W1REP("H","MBPR","QUERY","milawn itl mihixt","CT")
0*1*2*0*0*0*0
^W1REP("H","MBPR","QUERY","milawn itl mihixt","FLD0")
*******
^W1REP("H","MBPR","QUERY","milawn itl mihixt","MIUN")
3*1*2*4*2*0*0
^W1REP("H","MBPR","QUERY","milawn itl mihixt","SIK0")
0*0*0*0*0*0*0
^W1REP("H","MBPR","SHP","KOD")
P1DPMKB
^W1REP("H","MBPR","SHP","PROG")
S MAS(5)=MEDAT,MAS(10)=ADDAT
^W1REP("H","MBPR","SIK")
1*1*1*1**
^W1REP("H","MBPR","SIK0")
1*0*0*0*0*0*0
^W1REP("H","MBPR","US",4)
D PAR^P1DPMKB
^W1REP("H","MDBL")
zeveaw itl zegewl zbvd
^W1REP("H","MDBL",0,"EMAIL")
E-MAIL;30
^W1REP("H","MDBL",0,"EMAIL","SET")
0
^W1REP("H","MDBL",0,"EMAIL","SH")
0
^W1REP("H","MDBL",0,"IR")
xir;12H
^W1REP("H","MDBL",0,"IR","SH")
0
^W1REP("H","MDBL",0,"KTV")
zaezk;20H
^W1REP("H","MDBL",0,"KTV","SH")
0
^W1REP("H","MDBL",0,"LKH")
gewl 'qn;10
^W1REP("H","MDBL",0,"LKH","FILE")
^LKH
^W1REP("H","MDBL",0,"LKH","OUT")
LKH1
^W1REP("H","MDBL",0,"LKH","SET")
1
^W1REP("H","MDBL",0,"LKH1")
gewl xe`z;32H
^W1REP("H","MDBL",0,"LKH1","SET")
0
^W1REP("H","MDBL",0,"LKH1","SH")
1
^W1REP("H","MDBL",0,"MANUJ")
dcil jix`z;8D
^W1REP("H","MDBL",0,"MANUJ","SH")
1
^W1REP("H","MDBL",0,"MIKUD")
cewin;5
^W1REP("H","MDBL",0,"MIKUD","SH")
1
^W1REP("H","MDBL",0,"SUGL")
gewl beq;8
^W1REP("H","MDBL",0,"SUGL","FILE")
^SUGL
^W1REP("H","MDBL",0,"SUGL","OUT")
SUGL1
^W1REP("H","MDBL",0,"SUGL","SET")
0
^W1REP("H","MDBL",0,"SUGL1")
xe`z;12H
^W1REP("H","MDBL",0,"SUGL1","SET")
0
^W1REP("H","MDBL",0,"SUGL1","SH")
1
^W1REP("H","MDBL",0,"TEL")
oetlh;10
^W1REP("H","MDBL",0,"TEL","SH")
0
^W1REP("H","MDBL",0,"x1")
oetlh;10,0
^W1REP("H","MDBL",0,"x2")
zaezk;22,0
^W1REP("H","MDBL",0,"x3")
xir;12,0
^W1REP("H","MDBL",0,"x4")
cewin;5,0
^W1REP("H","MDBL",0,"x5")
;,
^W1REP("H","MDBL",0,"x6")
cewin;5,0
^W1REP("H","MDBL",0,"x7")
;,
^W1REP("H","MDBL","COD")
SUGL*SUGL1*LKH*LKH1*x1*x2*x3*x4
^W1REP("H","MDBL","CT")
1*0*0*0*0*0
^W1REP("H","MDBL","FLD")
SUGL*LKH*x1*x2*x3*x4
^W1REP("H","MDBL","FLD0")
****
^W1REP("H","MDBL","GLOB1")
^LKH
^W1REP("H","MDBL","GLOB2")
^LKH(LKH)
^W1REP("H","MDBL","LPT")
B
^W1REP("H","MDBL","MIUN")
1*2*3*4*4*5
^W1REP("H","MDBL","QUERY","cewin itl ","CT")
1*0*0*0*0*0
^W1REP("H","MDBL","QUERY","cewin itl ","FLD0")
*****
^W1REP("H","MDBL","QUERY","cewin itl ","MIUN")
1*2*3*4*4*5
^W1REP("H","MDBL","QUERY","cewin itl ","SIK0")
0*0*0*0*0*0
^W1REP("H","MDBL","SIK")
****
^W1REP("H","MDBL","SIK0")
0*0*0*0*0*0
^W1REP("H","MDBL","US",-1)
D LKH^KLMADB
^W1REP("H","MDBL","US",1)
D LKH^KLMADB
^W1REP("H","MDBL0")
zeveaw itl zegewl zbvd
^W1REP("H","MDBL0",0,"IR")
xir;12H
^W1REP("H","MDBL0",0,"IR","SH")
0
^W1REP("H","MDBL0",0,"KTV")
zaezk;20H
^W1REP("H","MDBL0",0,"KTV","SH")
0
^W1REP("H","MDBL0",0,"LKH")
gewl 'qn;10
^W1REP("H","MDBL0",0,"LKH","FILE")
^LKH
^W1REP("H","MDBL0",0,"LKH","OUT")
LKH1
^W1REP("H","MDBL0",0,"LKH1")
gewl xe`z;32H
^W1REP("H","MDBL0",0,"LKH1","SH")
1
^W1REP("H","MDBL0",0,"MANUJ")
dcil jix`z;8D
^W1REP("H","MDBL0",0,"MANUJ","SH")
1
^W1REP("H","MDBL0",0,"MIKUD")
cewin;5
^W1REP("H","MDBL0",0,"MIKUD","SH")
1
^W1REP("H","MDBL0",0,"SUGL")
gewl beq;8
^W1REP("H","MDBL0",0,"SUGL","FILE")
^SUGL
^W1REP("H","MDBL0",0,"SUGL","OUT")
SUGL1
^W1REP("H","MDBL0",0,"SUGL1")
xe`z;12H
^W1REP("H","MDBL0",0,"SUGL1","SH")
1
^W1REP("H","MDBL0",0,"TEL")
oetlh;10
^W1REP("H","MDBL0",0,"TEL","SH")
0
^W1REP("H","MDBL0",0,"x1")
oetlh;10,0
^W1REP("H","MDBL0",0,"x2")
zaezk;22,0
^W1REP("H","MDBL0",0,"x3")
xir;12,0
^W1REP("H","MDBL0",0,"x4")
cewin;5,0
^W1REP("H","MDBL0",0,"x5")
;,
^W1REP("H","MDBL0","COD")
SUGL*SUGL1*LKH*LKH1*x1*x2*x3*x4
^W1REP("H","MDBL0","CT")
1*0*0*0*0*0
^W1REP("H","MDBL0","FLD")
SUGL*LKH*x1*x2*x3*x4
^W1REP("H","MDBL0","FLD0")
*****
^W1REP("H","MDBL0","GLOB1")
^LKH
^W1REP("H","MDBL0","GLOB2")
^LKH(LKH)
^W1REP("H","MDBL0","LPT")
B
^W1REP("H","MDBL0","MIUN")
1*2*3*4*4*5
^W1REP("H","MDBL0","QUERY","cewin itl ","CT")
1*0*0*0*0*0
^W1REP("H","MDBL0","QUERY","cewin itl ","FLD0")
*****
^W1REP("H","MDBL0","QUERY","cewin itl ","MIUN")
1*2*3*4*4*5
^W1REP("H","MDBL0","QUERY","cewin itl ","SIK0")
0*0*0*0*0*0
^W1REP("H","MDBL0","SIK")
****
^W1REP("H","MDBL0","SIK0")
0*0*0*0*0*0
^W1REP("H","MDBL0","US",-1)
D LKH^KLMADB
^W1REP("H","MDBL0","US",1)
D LKH^KLMADB
^W1REP("H","MHAL")
zelr xign mr zewlgn itl zexikn
^W1REP("H","MHAL",0,"DAT")
jix`z;8D
^W1REP("H","MHAL",0,"DAT","SH")
1
^W1REP("H","MHAL",0,"DATT")
jix`z;8D
^W1REP("H","MHAL",0,"DATT","SET")
0
^W1REP("H","MHAL",0,"DATT","SH")
1
^W1REP("H","MHAL",0,"MHL")
dwlgn;5
^W1REP("H","MHAL",0,"MHL","FILE")
^DEP
^W1REP("H","MHAL",0,"MHL","OUT")
MHL1
^W1REP("H","MHAL",0,"MHL","SET")
0
^W1REP("H","MHAL",0,"MHL1")
xe`z;12H
^W1REP("H","MHAL",0,"MHL1","SET")
0
^W1REP("H","MHAL",0,"MHL1","SH")
0
^W1REP("H","MHAL",0,"PAR")
hixt;8
^W1REP("H","MHAL",0,"PAR","FILE")
^PAR
^W1REP("H","MHAL",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("H","MHAL",0,"PAR","OUT")
PAR1
^W1REP("H","MHAL",0,"PAR","SET")
0
^W1REP("H","MHAL",0,"PAR1")
hixt my;12H
^W1REP("H","MHAL",0,"PAR1","SET")
0
^W1REP("H","MHAL",0,"PAR1","SH")
1
^W1REP("H","MHAL",0,"PARIT")
hixt cew;8.
^W1REP("H","MHAL",0,"PARIT","FILE")
^PAR
^W1REP("H","MHAL",0,"PARIT","M2")
D PAR1^L2MHIRA
^W1REP("H","MHAL",0,"PARIT","OUT")
PARIT1
^W1REP("H","MHAL",0,"PARIT1")
hixt xe`z;18H
^W1REP("H","MHAL",0,"PARIT1","SH")
0
^W1REP("H","MHAL",0,"SUGP")
dveaw;5
^W1REP("H","MHAL",0,"SUGP","FILE")
^PARSUG
^W1REP("H","MHAL",0,"SUGP","OUT")
SUGP1
^W1REP("H","MHAL",0,"SUGP","SET")
0
^W1REP("H","MHAL",0,"SUGP1")
dveaw xe`z;12H
^W1REP("H","MHAL",0,"SUGP1","SET")
0
^W1REP("H","MHAL",0,"SUGP1","SH")
0
^W1REP("H","MHAL",0,"x1")
zenk;7,1
^W1REP("H","MHAL",0,"x2")
dxikn xign;7,2
^W1REP("H","MHAL",0,"x3")
zelr xign;7,2
^W1REP("H","MHAL",0,"x4")
n"rn iptl;9,1
^W1REP("H","MHAL",0,"x5")
zelr;9,1
^W1REP("H","MHAL",0,"x6")
geex;8,1
^W1REP("H","MHAL",0,"x7")
;,
^W1REP("H","MHAL","COD")
MHL*MHL1*SUGP*SUGP1*PAR*PAR1*DATT*x1*x2*x3*x4*x5*x6
^W1REP("H","MHAL","CT")
1*2*0*2*2*0*0
^W1REP("H","MHAL","FLD")
MHL*SUGP*PAR*DATT*x1*x2*x3*x4*x5*x6
^W1REP("H","MHAL","FLD0")
*******
^W1REP("H","MHAL","GLOB1")
^PLUTOT
^W1REP("H","MHAL","GLOB2")
^PLUTOT(DAT,MRK,PARIT)
^W1REP("H","MHAL","LPT")
B
^W1REP("H","MHAL","MIUN")
1*3*4*2*3*4**0
^W1REP("H","MHAL","QUERY","mini itl fkexn","CT")
1*2*0*0*2*0*0
^W1REP("H","MHAL","QUERY","mini itl fkexn","FLD0")
-*-*-***-*-***
^W1REP("H","MHAL","QUERY","mini itl fkexn","MIUN")
1*3*4*1*3*4**0
^W1REP("H","MHAL","QUERY","mini itl fkexn","SIK0")
1*1*0*0*1*0*0
^W1REP("H","MHAL","QUERY","mini itl hxetn","CT")
1*2*0*2*2*0*0
^W1REP("H","MHAL","QUERY","mini itl hxetn","FLD0")
*******
^W1REP("H","MHAL","QUERY","mini itl hxetn","MIUN")
1*3*4*2*3*4**0
^W1REP("H","MHAL","QUERY","mini itl hxetn","SIK0")
1*1*0*1*1*0*0
^W1REP("H","MHAL","QUERY","zeveaw ila hxetn","CT")
1*2*0*0*2*0*0
^W1REP("H","MHAL","QUERY","zeveaw ila hxetn","FLD0")
*-**-****
^W1REP("H","MHAL","QUERY","zeveaw ila hxetn","MIUN")
1*2*3*4*3*4**0
^W1REP("H","MHAL","QUERY","zeveaw ila hxetn","SIK0")
1*1*0*0*1*0*0
^W1REP("H","MHAL","QUERY","zeveawe zewlgn itl fkexn","CT")
2*0*0*0*2*0*0
^W1REP("H","MHAL","QUERY","zeveawe zewlgn itl fkexn","FLD0")
**-*-****
^W1REP("H","MHAL","QUERY","zeveawe zewlgn itl fkexn","MIUN")
1*2*3*4*3*4**0
^W1REP("H","MHAL","QUERY","zeveawe zewlgn itl fkexn","SIK0")
1*0*0*0*1*0*0
^W1REP("H","MHAL","QUERY","zeveawe zewlgn itl hxetn","CT")
1*2*0*0*2*0*0
^W1REP("H","MHAL","QUERY","zeveawe zewlgn itl hxetn","FLD0")
***-****
^W1REP("H","MHAL","QUERY","zeveawe zewlgn itl hxetn","MIUN")
1*2*3*4*3*4**0
^W1REP("H","MHAL","QUERY","zeveawe zewlgn itl hxetn","SIK0")
1*1*0*0*1*0*0
^W1REP("H","MHAL","SIK")
1***1*1*1**
^W1REP("H","MHAL","SIK0")
1*1*0*1*1*0*0
^W1REP("H","MHAL","US",-1)
D DAT^L2MHIRA
^W1REP("H","MHAL","US",1)
D DAT^L2MHIRA
^W1REP("H","MHAL","US",3)
D PAR^L2MHIRA
^W1REP("H","MHMK")
mifkxn itl zexikn
^W1REP("H","MHMK",0,"DAT")
jix`z;8D
^W1REP("H","MHMK",0,"DAT","SH")
1
^W1REP("H","MHMK",0,"DATT")
jix`z;8D
^W1REP("H","MHMK",0,"DATT","SH")
1
^W1REP("H","MHMK",0,"MHL")
dwlgn;5
^W1REP("H","MHMK",0,"MHL","FILE")
^DEP
^W1REP("H","MHMK",0,"MHL","OUT")
MHL1
^W1REP("H","MHMK",0,"MHL1")
xe`z;12H
^W1REP("H","MHMK",0,"MHL1","SH")
0
^W1REP("H","MHMK",0,"MRKZ")
fkxn;4
^W1REP("H","MHMK",0,"MRKZ","FILE")
^MRKZ
^W1REP("H","MHMK",0,"MRKZ","OUT")
MRKZ1
^W1REP("H","MHMK",0,"MRKZ1")
fkxn my;12H
^W1REP("H","MHMK",0,"MRKZ1","SH")
1
^W1REP("H","MHMK",0,"PARIT")
hixt cew;8.
^W1REP("H","MHMK",0,"PARIT","FILE")
^PAR
^W1REP("H","MHMK",0,"PARIT","M2")
D PAR1^L2MHIRA
^W1REP("H","MHMK",0,"PARIT","OUT")
PARIT1
^W1REP("H","MHMK",0,"PARIT1")
hixt xe`z;18H
^W1REP("H","MHMK",0,"PARIT1","SH")
0
^W1REP("H","MHMK",0,"SUGP")
dveaw;5
^W1REP("H","MHMK",0,"SUGP","FILE")
^PARSUG
^W1REP("H","MHMK",0,"SUGP","OUT")
SUGP1
^W1REP("H","MHMK",0,"SUGP1")
dveaw xe`z;12H
^W1REP("H","MHMK",0,"SUGP1","SH")
0
^W1REP("H","MHMK",0,"x1")
zenk;7,2
^W1REP("H","MHMK",0,"x2")
mekq;10,2
^W1REP("H","MHMK",0,"x3")
dxikn xign;10,2
^W1REP("H","MHMK",0,"x4")
n"rn iptl;10,2
^W1REP("H","MHMK",0,"x5")
;,
^W1REP("H","MHMK","COD")
MRKZ*MRKZ1*MHL*MHL1*SUGP*SUGP1*PARIT*PARIT1*DATT*x1*x2*x3*x4
^W1REP("H","MHMK","CT")
0*2*2*2*2*0*0
^W1REP("H","MHMK","FLD")
MRKZ*MHL*SUGP*PARIT*DATT*x1*x2*x3*x4
^W1REP("H","MHMK","FLD0")
*-*-**-****
^W1REP("H","MHMK","GLOB1")
^PLUMRK
^W1REP("H","MHMK","GLOB2")
^PLUMRK(DAT,MRKZ,PARIT)
^W1REP("H","MHMK","LPT")
S
^W1REP("H","MHMK","MIUN")
2*1*2*1*3*4**0
^W1REP("H","MHMK","MIUN","PROG")
CP^L2MHIRA
^W1REP("H","MHMK","QUERY","fkexn mifkxn itl mihixt g""ec","CT")
0*2*2*0*2*0*0
^W1REP("H","MHMK","QUERY","fkexn mifkxn itl mihixt g""ec","FLD0")
-*-*-**-****
^W1REP("H","MHMK","QUERY","fkexn mifkxn itl mihixt g""ec","MIUN")
2*1*2*1*3*4**0
^W1REP("H","MHMK","QUERY","fkexn mifkxn itl mihixt g""ec","SIK0")
0*1*1*0*1*0*0
^W1REP("H","MHMK","QUERY","hxetn mifkxn itl mihixt g""ec","CT")
0*2*2*2*2*0*0
^W1REP("H","MHMK","QUERY","hxetn mifkxn itl mihixt g""ec","FLD0")
*-*-**-****
^W1REP("H","MHMK","QUERY","hxetn mifkxn itl mihixt g""ec","MIUN")
2*1*2*1*3*4**0
^W1REP("H","MHMK","QUERY","hxetn mifkxn itl mihixt g""ec","SIK0")
0*1*1*1*1*0*0
^W1REP("H","MHMK","QUERY","mihixte zeveaw ,zewlgn itl g""ec","CT")
1*2*2*0*2*0*0
^W1REP("H","MHMK","QUERY","mihixte zeveaw ,zewlgn itl g""ec","FLD0")
****-****
^W1REP("H","MHMK","QUERY","mihixte zeveaw ,zewlgn itl g""ec","MIUN")
1*2*3*4*3*4**0
^W1REP("H","MHMK","QUERY","mihixte zeveaw ,zewlgn itl g""ec","SIK0")
1*1*1*0*1*0*0
^W1REP("H","MHMK","QUERY","mini itl g""ec","CT")
1*2*0*0*2*0*0
^W1REP("H","MHMK","QUERY","mini itl g""ec","FLD0")
**-******
^W1REP("H","MHMK","QUERY","mini itl g""ec","MIUN")
1*3*3*4*2*4**0
^W1REP("H","MHMK","QUERY","mini itl g""ec","SIK0")
1*1*0*0*1*0*0
^W1REP("H","MHMK","QUERY","zeveawe zewlgn itl fkexn g""ec","CT")
1*2*0*0*2*0*0
^W1REP("H","MHMK","QUERY","zeveawe zewlgn itl fkexn g""ec","FLD0")
***-*-****
^W1REP("H","MHMK","QUERY","zeveawe zewlgn itl fkexn g""ec","MIUN")
1*2*3*4*3*4**0
^W1REP("H","MHMK","QUERY","zeveawe zewlgn itl fkexn g""ec","SIK0")
1*0*0*0*1*0*0
^W1REP("H","MHMK","QUERY","zewlgn `ll mini itl g""ec","CT")
1*2*0*0*2*0*0
^W1REP("H","MHMK","QUERY","zewlgn `ll mini itl g""ec","FLD0")
*-*-******
^W1REP("H","MHMK","QUERY","zewlgn `ll mini itl g""ec","MIUN")
1*3*3*3*2*4**0
^W1REP("H","MHMK","QUERY","zewlgn `ll mini itl g""ec","SIK0")
1*1*0*0*1*0*0
^W1REP("H","MHMK","QUERY","zewlgne mifkxn itl fkexn g""ec","CT")
2*0*0*0*2*0*0
^W1REP("H","MHMK","QUERY","zewlgne mifkxn itl fkexn g""ec","FLD0")
**-*-*-****
^W1REP("H","MHMK","QUERY","zewlgne mifkxn itl fkexn g""ec","MIUN")
1*2*3*4*3*4**0
^W1REP("H","MHMK","QUERY","zewlgne mifkxn itl fkexn g""ec","SIK0")
1*0*0*0*1*0*0
^W1REP("H","MHMK","SIK")
1*1*0*1**1*0*
^W1REP("H","MHMK","SIK0")
0*1*1*1*1*0*0
^W1REP("H","MHMK","US",1)
D DAT^L2MHIRA
^W1REP("H","MHMK","US",3)
D PAR^L2MHIRA
^W1REP("H","MLTNIN")
i`ln zeqpkd g"ec
^W1REP("H","MLTNIN",0,"DAT")
jix`z;8D
^W1REP("H","MLTNIN",0,"DAT","SET")
0
^W1REP("H","MLTNIN",0,"DAT","SH")
1
^W1REP("H","MLTNIN",0,"DEP")
dwlgn;5
^W1REP("H","MLTNIN",0,"DEP","FILE")
^|$$^%W1UCI(JB)|MLDEP
^W1REP("H","MLTNIN",0,"DEP","OUT")
DEP1
^W1REP("H","MLTNIN",0,"DEP","SET")
0
^W1REP("H","MLTNIN",0,"DEP1")
dwlgn my;12H
^W1REP("H","MLTNIN",0,"DEP1","SET")
0
^W1REP("H","MLTNIN",0,"DEP1","SH")
1
^W1REP("H","MLTNIN",0,"EM1")
dcin 'gi;5
^W1REP("H","MLTNIN",0,"EM1","SET")
0
^W1REP("H","MLTNIN",0,"EM1","SH")
1
^W1REP("H","MLTNIN",0,"KVZ")
dveaw;5
^W1REP("H","MLTNIN",0,"KVZ","FILE")
^|$$^%W1UCI(JB)|MLSUGP
^W1REP("H","MLTNIN",0,"KVZ","OUT")
KVZ1
^W1REP("H","MLTNIN",0,"KVZ","SET")
0
^W1REP("H","MLTNIN",0,"KVZ1")
dveaw my;16H
^W1REP("H","MLTNIN",0,"KVZ1","SET")
0
^W1REP("H","MLTNIN",0,"KVZ1","SH")
1
^W1REP("H","MLTNIN",0,"PRT")
hixt cew;8
^W1REP("H","MLTNIN",0,"PRT","FILE")
^|$$^%W1UCI(JB)|MLPAR
^W1REP("H","MLTNIN",0,"PRT","OUT")
PRT1
^W1REP("H","MLTNIN",0,"PRT","SET")
0
^W1REP("H","MLTNIN",0,"PRT1")
hixt my;18H
^W1REP("H","MLTNIN",0,"PRT1","SET")
0
^W1REP("H","MLTNIN",0,"PRT1","SH")
1
^W1REP("H","MLTNIN",0,"SP")
wtq;5
^W1REP("H","MLTNIN",0,"SP","FILE")
^|$$^%W1UCI(JB)|W4SPK
^W1REP("H","MLTNIN",0,"SP","OUT")
SP1
^W1REP("H","MLTNIN",0,"SP","SET")
0
^W1REP("H","MLTNIN",0,"SP1")
wtq my;12H
^W1REP("H","MLTNIN",0,"SP1","SET")
0
^W1REP("H","MLTNIN",0,"SP1","SH")
1
^W1REP("H","MLTNIN",0,"TRH")
jix`z;8D
^W1REP("H","MLTNIN",0,"TRH","SET")
0
^W1REP("H","MLTNIN",0,"TRH","SH")
1
^W1REP("H","MLTNIN",0,"x1")
dcin 'gi;12,0
^W1REP("H","MLTNIN",0,"x2")
zenk;7,2
^W1REP("H","MLTNIN",0,"x3")
mekq;7,2
^W1REP("H","MLTNIN",0,"x4")
xfgd;7,2
^W1REP("H","MLTNIN",0,"x5")
xfgd mekq;7,2
^W1REP("H","MLTNIN",0,"x6")
ehp zenk;7,2
^W1REP("H","MLTNIN",0,"x7")
ehp mekq;7,2
^W1REP("H","MLTNIN",0,"x8")
;,
^W1REP("H","MLTNIN","COD")
SP*SP1*DEP*DEP1*KVZ*KVZ1*DAT*PRT*PRT1*x1*x2*x3*x4*x5*x6*x7
^W1REP("H","MLTNIN","CT")
****0*******
^W1REP("H","MLTNIN","FLD")
SP*DEP*KVZ*DAT*PRT*x1*x2*x3*x4*x5*x6*x7
^W1REP("H","MLTNIN","FLD0")
-*-*-*-*P*******
^W1REP("H","MLTNIN","GLOB1")
^|$$^%W1UCI(JB)|VRM(PRTN)
^W1REP("H","MLTNIN","GLOB2")
^|$$^%W1UCI(JB)|VRM(PRTN,SP,DT,PRT)
^W1REP("H","MLTNIN","LPT")
B
^W1REP("H","MLTNIN","MIUN")
****1*******
^W1REP("H","MLTNIN","MIUN","PROG")
GET^W4MLTNIN
^W1REP("H","MLTNIN","QUERY","1 - mihixt itl i`ln zeqpkd g""ec","CT")
****0*******
^W1REP("H","MLTNIN","QUERY","1 - mihixt itl i`ln zeqpkd g""ec","FLD0")
-*-*-*-*P*******
^W1REP("H","MLTNIN","QUERY","1 - mihixt itl i`ln zeqpkd g""ec","MIUN")
****1*******
^W1REP("H","MLTNIN","QUERY","1 - mihixt itl i`ln zeqpkd g""ec","SIK0")
****0*1*1*0****
^W1REP("H","MLTNIN","QUERY","2 - mihixte mikix`z itl i`ln zeqpkd g""ec","CT")
***2*0*******
^W1REP("H","MLTNIN","QUERY","2 - mihixte mikix`z itl i`ln zeqpkd g""ec","FLD0")
-*-*-*D*P*******
^W1REP("H","MLTNIN","QUERY","2 - mihixte mikix`z itl i`ln zeqpkd g""ec","MIUN")
***1*2*******
^W1REP("H","MLTNIN","QUERY","2 - mihixte mikix`z itl i`ln zeqpkd g""ec","SIK0")
***1*0*1*0*****
^W1REP("H","MLTNIN","QUERY","3 - miwtq itl i`ln zeqpkd g""ec","CT")
2****0*******
^W1REP("H","MLTNIN","QUERY","3 - miwtq itl i`ln zeqpkd g""ec","FLD0")
*-*-*-*P*******
^W1REP("H","MLTNIN","QUERY","3 - miwtq itl i`ln zeqpkd g""ec","MIUN")
1***********
^W1REP("H","MLTNIN","QUERY","3 - miwtq itl i`ln zeqpkd g""ec","SIK0")
1****0*1*0*****
^W1REP("H","MLTNIN","QUERY","4 - mikix`ze miwtq itl i`ln zeqpkd g""ec","CT")
2***0*0*******
^W1REP("H","MLTNIN","QUERY","4 - mikix`ze miwtq itl i`ln zeqpkd g""ec","FLD0")
*-*-*D*P*******
^W1REP("H","MLTNIN","QUERY","4 - mikix`ze miwtq itl i`ln zeqpkd g""ec","MIUN")
1***2*3*******
^W1REP("H","MLTNIN","QUERY","4 - mikix`ze miwtq itl i`ln zeqpkd g""ec","SIK0")
1***1*0*0******
^W1REP("H","MLTNIN","QUERY","5 - zeveawe zewlgn , miwtq itl i`ln zeqpkd g""ec","CT")
1*2*2**0*******
^W1REP("H","MLTNIN","QUERY","5 - zeveawe zewlgn , miwtq itl i`ln zeqpkd g""ec","FLD0")
S*D*K*-*P*******
^W1REP("H","MLTNIN","QUERY","5 - zeveawe zewlgn , miwtq itl i`ln zeqpkd g""ec","MIUN")
1*2*3**4*******
^W1REP("H","MLTNIN","QUERY","5 - zeveawe zewlgn , miwtq itl i`ln zeqpkd g""ec","SIK0")
1*1*1**0*******
^W1REP("H","MLTNIN","QUERY","6 - mikix`ze zeveaw, zewlgn, miwtq itl i`ln zeqpkd g""ec","CT")
1*2*2*0*0
^W1REP("H","MLTNIN","QUERY","6 - mikix`ze zeveaw, zewlgn, miwtq itl i`ln zeqpkd g""ec","FLD0")
SP*DEP*KVZ*DAT*PRT
^W1REP("H","MLTNIN","QUERY","6 - mikix`ze zeveaw, zewlgn, miwtq itl i`ln zeqpkd g""ec","MIUN")
1*2*3*4*5
^W1REP("H","MLTNIN","QUERY","6 - mikix`ze zeveaw, zewlgn, miwtq itl i`ln zeqpkd g""ec","SIK0")
1*1*1*1*0
^W1REP("H","MLTNIN","QUERY","7 - zeveawe zewlgn itl i`ln zeqpkd g""ec","CT")
*1*2*0*0*******
^W1REP("H","MLTNIN","QUERY","7 - zeveawe zewlgn itl i`ln zeqpkd g""ec","FLD0")
-***D*P*******
^W1REP("H","MLTNIN","QUERY","7 - zeveawe zewlgn itl i`ln zeqpkd g""ec","MIUN")
*1*2*3*4*******
^W1REP("H","MLTNIN","QUERY","7 - zeveawe zewlgn itl i`ln zeqpkd g""ec","SIK0")
*1*1*1*0*0******
^W1REP("H","MLTNIN","QUERY","8 - mikix`ze zeveaw, zewlgn itl i`ln zeqpkd g""ec","CT")
*1*2*0*0*******
^W1REP("H","MLTNIN","QUERY","8 - mikix`ze zeveaw, zewlgn itl i`ln zeqpkd g""ec","FLD0")
-***D*P*******
^W1REP("H","MLTNIN","QUERY","8 - mikix`ze zeveaw, zewlgn itl i`ln zeqpkd g""ec","MIUN")
*1*2*3*4*******
^W1REP("H","MLTNIN","QUERY","8 - mikix`ze zeveaw, zewlgn itl i`ln zeqpkd g""ec","SIK0")
*1*1*1*0*0******
^W1REP("H","MLTNIN","SIK")
*1*1*1*1*1*1*
^W1REP("H","MLTNIN","SIK0")
****0*1*1*0****
^W1REP("H","MLTNIN","US",2)
D SP^W4MLTNIN
^W1REP("H","MLTNIN","US",3)
D DT^W4MLTNIN
^W1REP("H","MLTNIN","US",4)
D PRT^W4MLTNIN
^W1REP("H","MLZT")
melyz ibeq itl g"ec
^W1REP("H","MLZT",0,"EMDA")
dcnr;4
^W1REP("H","MLZT",0,"EMDA","SET")
0
^W1REP("H","MLZT",0,"EMDA","SH")
1
^W1REP("H","MLZT",0,"HZM")
dpnfd;8
^W1REP("H","MLZT",0,"HZM","SET")
1
^W1REP("H","MLZT",0,"HZM","SH")
1
^W1REP("H","MLZT",0,"MLZ")
xvln 'qn;5
^W1REP("H","MLZT",0,"MLZ","FILE")
^NAME
^W1REP("H","MLZT",0,"MLZ","M2")
S MLZ1=$$^W4NAME(MLZ)
^W1REP("H","MLZT",0,"MLZ","OUT")
MLZ1
^W1REP("H","MLZT",0,"MLZ","SET")
0
^W1REP("H","MLZT",0,"MLZ1")
xvln my;12H
^W1REP("H","MLZT",0,"MLZ1","SET")
0
^W1REP("H","MLZT",0,"MLZ1","SH")
1
^W1REP("H","MLZT",0,"NMB")
ogley;8
^W1REP("H","MLZT",0,"NMB","SET")
0
^W1REP("H","MLZT",0,"NMB","SH")
1
^W1REP("H","MLZT",0,"PART")
dcnr;4
^W1REP("H","MLZT",0,"PART","FILE")
^PLUK
^W1REP("H","MLZT",0,"PART","SH")
1
^W1REP("H","MLZT",0,"SHAA")
dry;5
^W1REP("H","MLZT",0,"SHAA","SET")
0
^W1REP("H","MLZT",0,"SHAA","SH")
1
^W1REP("H","MLZT",0,"SHULH")
ogley;5
^W1REP("H","MLZT",0,"SHULH","SH")
1
^W1REP("H","MLZT",0,"SUGS")
ogley beq;5
^W1REP("H","MLZT",0,"SUGS","FILE")
^SUGS
^W1REP("H","MLZT",0,"SUGS","OUT")
SUGS1
^W1REP("H","MLZT",0,"SUGS","SET")
0
^W1REP("H","MLZT",0,"SUGS1")
beq xe`z;6H
^W1REP("H","MLZT",0,"SUGS1","SET")
0
^W1REP("H","MLZT",0,"SUGS1","SH")
1
^W1REP("H","MLZT",0,"TRH")
jix`z;8D
^W1REP("H","MLZT",0,"TRH","SH")
1
^W1REP("H","MLZT",0,"TRHT")
jix`z;8D
^W1REP("H","MLZT",0,"TRHT","SET")
0
^W1REP("H","MLZT",0,"TRHT","SH")
1
^W1REP("H","MLZT",0,"x1")
melyzl;8,2
^W1REP("H","MLZT",0,"x2")
onefn;8,2
^W1REP("H","MLZT",0,"x3")
wiy;8,2
^W1REP("H","MLZT",0,"x4")
`"k;8,2
^W1REP("H","MLZT",0,"x5")
dtwd;8,2
^W1REP("H","MLZT",0,"x6")
dpzn 'lz;8,2
^W1REP("H","MLZT",0,"x7")
tih;7,2
^W1REP("H","MLZT",0,"x8")
;,
^W1REP("H","MLZT","COD")
MLZ*MLZ1*SUGS*SUGS1*EMDA*NMB*SHAA*TRHT*HZM*x1*x2*x3*x4*x5*x6*x7
^W1REP("H","MLZT","CT")
1*2*0*0*0*2*0
^W1REP("H","MLZT","FLD")
MLZ*SUGS*EMDA*NMB*SHAA*TRHT*HZM*x1*x2*x3*x4*x5*x6*x7
^W1REP("H","MLZT","FLD0")
*-*-*-*-*********
^W1REP("H","MLZT","GLOB1")
^P1H
^W1REP("H","MLZT","GLOB2")
^P1H(DATH,HZM)
^W1REP("H","MLZT","LPT")
B
^W1REP("H","MLZT","MIUN")
1*2*3*4*2*2*3
^W1REP("H","MLZT","QUERY","1.                fkexn mixvln itl","CT")
2*2*0*0*2*0*0
^W1REP("H","MLZT","QUERY","1.                fkexn mixvln itl","FLD0")
*-*-*-*-**-*******
^W1REP("H","MLZT","QUERY","1.                fkexn mixvln itl","MIUN")
1*2*3*4*1*2*3
^W1REP("H","MLZT","QUERY","1.                fkexn mixvln itl","SIK0")
1*0*0*0*1*0*0
^W1REP("H","MLZT","QUERY","2.                hxetn mixvln itl","CT")
1*2*0*0*0*2*0
^W1REP("H","MLZT","QUERY","2.                hxetn mixvln itl","FLD0")
*-*-*-*-*********
^W1REP("H","MLZT","QUERY","2.                hxetn mixvln itl","MIUN")
1*2*3*4*2*2*3
^W1REP("H","MLZT","QUERY","2.                hxetn mixvln itl","SIK0")
1*0*0*0*0*1*0
^W1REP("H","MLZT","QUERY","3. fkexn zepgleye zepgley ibeq itl","CT")
1*1*0*2*2*0*0
^W1REP("H","MLZT","QUERY","3. fkexn zepgleye zepgley ibeq itl","FLD0")
-**-**-**-*******
^W1REP("H","MLZT","QUERY","3. fkexn zepgleye zepgley ibeq itl","MIUN")
1*1*3*2*1*3*3
^W1REP("H","MLZT","QUERY","3. fkexn zepgleye zepgley ibeq itl","SIK0")
1*1*0*1*1*0*0
^W1REP("H","MLZT","QUERY","4. hxetn zepgleye zepgley ibeq itl","CT")
1*1*2*0*0*2*0
^W1REP("H","MLZT","QUERY","4. hxetn zepgleye zepgley ibeq itl","FLD0")
-**-*-*-*********
^W1REP("H","MLZT","QUERY","4. hxetn zepgleye zepgley ibeq itl","MIUN")
1*1*2*4*4*2*3
^W1REP("H","MLZT","QUERY","4. hxetn zepgleye zepgley ibeq itl","SIK0")
1*1*1*0*0*1*0
^W1REP("H","MLZT","QUERY","5.        fkexn zecnre mikix`z itl","CT")
1*2*2*0*0*0*0
^W1REP("H","MLZT","QUERY","5.        fkexn zecnre mikix`z itl","FLD0")
-*-**-*-**-*******
^W1REP("H","MLZT","QUERY","5.        fkexn zecnre mikix`z itl","MIUN")
1*2*1*4*3*2*3
^W1REP("H","MLZT","QUERY","5.        fkexn zecnre mikix`z itl","SIK0")
1*0*1*0*0*0*0
^W1REP("H","MLZT","QUERY","6.        hxetn zecnre mikix`z itl","CT")
1*2*1*0*0*2*0
^W1REP("H","MLZT","QUERY","6.        hxetn zecnre mikix`z itl","FLD0")
-*-**-*-*********
^W1REP("H","MLZT","QUERY","6.        hxetn zecnre mikix`z itl","MIUN")
1*2*1*4*3*2*3
^W1REP("H","MLZT","QUERY","6.        hxetn zecnre mikix`z itl","SIK0")
1*0*1*0*0*1*0
^W1REP("H","MLZT","QUERY","7.               fkexn mikix`z itl","CT")
1*2*0*0*0*0*0
^W1REP("H","MLZT","QUERY","7.               fkexn mikix`z itl","FLD0")
-*-*-*-*-**-*******
^W1REP("H","MLZT","QUERY","7.               fkexn mikix`z itl","MIUN")
1*2*3*4*3*1*2
^W1REP("H","MLZT","QUERY","7.               fkexn mikix`z itl","SIK0")
1*0*0*0*0*0*0
^W1REP("H","MLZT","QUERY","8.               hxetn mikix`z itl","CT")
1*2*0*0*0*2*0
^W1REP("H","MLZT","QUERY","8.               hxetn mikix`z itl","FLD0")
-*-*-*-*-*********
^W1REP("H","MLZT","QUERY","8.               hxetn mikix`z itl","MIUN")
1*2*3*4*3*1*2
^W1REP("H","MLZT","QUERY","8.               hxetn mikix`z itl","SIK0")
1*0*0*0*0*1*0
^W1REP("H","MLZT","SIK")
1*1*1*1*1*1*1*
^W1REP("H","MLZT","SIK0")
1*0*0*0*0*1*0
^W1REP("H","MLZT","US",-1)
D DATH^P1MLZT
^W1REP("H","MLZT","US",1)
D DATH^P1MLZT
^W1REP("H","MLZT","US",2)
D HZM^P1MLZT
^W1REP("H","MMPR")
zecrqn itl mihixt g"ec
^W1REP("H","MMPR",0,"DAT1")
jix`z;8D
^W1REP("H","MMPR",0,"DAT1","SH")
1
^W1REP("H","MMPR",0,"HZM")
dpnfd;9
^W1REP("H","MMPR",0,"HZM","SH")
1
^W1REP("H","MMPR",0,"MLZR")
xvln;9
^W1REP("H","MMPR",0,"MLZR","M2")
S MLZR1=$$^P1NAME(MLZR)
^W1REP("H","MMPR",0,"MLZR","OUT")
MLZR1
^W1REP("H","MMPR",0,"MLZR1")
xvln my;12H
^W1REP("H","MMPR",0,"MLZR1","SH")
0
^W1REP("H","MMPR",0,"MSD")
dcrqn;5
^W1REP("H","MMPR",0,"MSD","FILE")
^P1MSD
^W1REP("H","MMPR",0,"MSD","OUT")
MSD1
^W1REP("H","MMPR",0,"MSD1")
dcrqn my;12
^W1REP("H","MMPR",0,"MSD1","SH")
1
^W1REP("H","MMPR",0,"PAR")
hixt;8
^W1REP("H","MMPR",0,"PAR","FILE")
^PAR
^W1REP("H","MMPR",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("H","MMPR",0,"PAR","OUT")
PAR1
^W1REP("H","MMPR",0,"PAR1")
hixt xe`z;20H
^W1REP("H","MMPR",0,"PAR1","SH")
1
^W1REP("H","MMPR",0,"SUGP")
mihixt zveaw;9
^W1REP("H","MMPR",0,"SUGP","FILE")
^PARSUG
^W1REP("H","MMPR",0,"SUGP","OUT")
SUGP1
^W1REP("H","MMPR",0,"SUGP1")
dveaw xe`z;12H
^W1REP("H","MMPR",0,"SUGP1","SH")
0
^W1REP("H","MMPR",0,"x1")
zenk;5,0
^W1REP("H","MMPR",0,"x2")
hixtl dgpd;10,2
^W1REP("H","MMPR",0,"x3")
ehp mekq;10,2
^W1REP("H","MMPR",0,"x4")
;,
^W1REP("H","MMPR","COD")
MSD*MSD1*DAT1*HZM*PAR*PAR1*x1*x2*x3
^W1REP("H","MMPR","CT")
0*0*0*0*0*0*0
^W1REP("H","MMPR","FLD")
MSD*DAT1*HZM*PAR*x1*x2*x3
^W1REP("H","MMPR","FLD0")
***-*-***
^W1REP("H","MMPR","GLOB1")
^VRM(PRTN)
^W1REP("H","MMPR","GLOB2")
^VRM(PRTN,MSD,HZM,PAR)
^W1REP("H","MMPR","LPT")
S
^W1REP("H","MMPR","MIUN")
1*2*3*4*2*0*0
^W1REP("H","MMPR","QUERY","zecrqn itl fekix","CT")
0*0*0*0*0*0*0
^W1REP("H","MMPR","QUERY","zecrqn itl fekix","FLD0")
*-*-*-*-***
^W1REP("H","MMPR","QUERY","zecrqn itl fekix","MIUN")
1*2*3*4*2*0*0
^W1REP("H","MMPR","QUERY","zecrqn itl fekix","SIK0")
0*0*0*0*0*0*0
^W1REP("H","MMPR","QUERY","zecrqn itl mihixt zxikn","CT")
2*0*0*0*0*0*0
^W1REP("H","MMPR","QUERY","zecrqn itl mihixt zxikn","FLD0")
*-*-***-*
^W1REP("H","MMPR","QUERY","zecrqn itl mihixt zxikn","MIUN")
1*2*3*2*2*0*0
^W1REP("H","MMPR","QUERY","zecrqn itl mihixt zxikn","SIK0")
1*1*0*0*0*0*0
^W1REP("H","MMPR","QUERY","zepnfd itl g""ec","CT")
0*0*0*0*0*0*0
^W1REP("H","MMPR","QUERY","zepnfd itl g""ec","FLD0")
***-*-***
^W1REP("H","MMPR","QUERY","zepnfd itl g""ec","MIUN")
1*2*3*4*2*0*0
^W1REP("H","MMPR","QUERY","zepnfd itl g""ec","SIK0")
0*1*0*0*0*0*0
^W1REP("H","MMPR","SHP","KOD")
P1DMZPR
^W1REP("H","MMPR","SHP","PROG")
S MAS(5)=MEDAT,MAS(10)=ADDAT
^W1REP("H","MMPR","SIK")
1*1*1*
^W1REP("H","MMPR","SIK0")
0*1*0*0*0*0*0
^W1REP("H","MMPR","US",3)
D DAT^P1DMM
^W1REP("H","MMPR","US",4)
D PAR^P1DMM
^W1REP("H","MSHT")
melyz ibeq itl migily g"ec
^W1REP("H","MSHT",0,"HZM")
dpnfd;7
^W1REP("H","MSHT",0,"HZM","SH")
1
^W1REP("H","MSHT",0,"MLZ")
xvln 'qn;5
^W1REP("H","MSHT",0,"MLZ","FILE")
^NAME
^W1REP("H","MSHT",0,"MLZ","M2")
S MLZ1=$$^P1NAME(MLZ)
^W1REP("H","MSHT",0,"MLZ","OUT")
MLZ1
^W1REP("H","MSHT",0,"MLZ1")
xvln my;12H
^W1REP("H","MSHT",0,"MLZ1","SH")
1
^W1REP("H","MSHT",0,"PSL")
gily 'qn;5
^W1REP("H","MSHT",0,"PSL","FILE")
^P1SL
^W1REP("H","MSHT",0,"PSL","OUT")
PSL1
^W1REP("H","MSHT",0,"PSL1")
gily my;12H
^W1REP("H","MSHT",0,"PSL1","SH")
1
^W1REP("H","MSHT",0,"TRH")
jix`z;8D
^W1REP("H","MSHT",0,"TRH","SH")
1
^W1REP("H","MSHT",0,"x1")
melyzl;8,2
^W1REP("H","MSHT",0,"x2")
onefn;8,2
^W1REP("H","MSHT",0,"x3")
wiy;8,2
^W1REP("H","MSHT",0,"x4")
`"k;8,2
^W1REP("H","MSHT",0,"x5")
dtwd;8,2
^W1REP("H","MSHT",0,"x6")
yelz;8,2
^W1REP("H","MSHT",0,"x7")
tih;7,2
^W1REP("H","MSHT",0,"x8")
;,
^W1REP("H","MSHT","COD")
PSL*PSL1*TRH*HZM*x1*x2*x3*x4*x5*x6
^W1REP("H","MSHT","CT")
0*2*0
^W1REP("H","MSHT","FLD")
PSL*TRH*HZM*x1*x2*x3*x4*x5*x6
^W1REP("H","MSHT","FLD0")
**-******
^W1REP("H","MSHT","GLOB1")
^P1H
^W1REP("H","MSHT","GLOB2")
^P1H(DATH,HZM)
^W1REP("H","MSHT","LPT")
B
^W1REP("H","MSHT","MIUN")
2*1*3
^W1REP("H","MSHT","QUERY","fkexn","CT")
0*2*0
^W1REP("H","MSHT","QUERY","fkexn","FLD0")
**-******
^W1REP("H","MSHT","QUERY","fkexn","MIUN")
2*1*3
^W1REP("H","MSHT","QUERY","fkexn","SIK0")
0*1*0
^W1REP("H","MSHT","QUERY","hxetn","CT")
1*0*0
^W1REP("H","MSHT","QUERY","hxetn","FLD0")

^W1REP("H","MSHT","QUERY","hxetn","MIUN")
1*2*3
^W1REP("H","MSHT","QUERY","hxetn","SIK0")
1*0*0
^W1REP("H","MSHT","SIK")
1*1*1*1*1*1*1*
^W1REP("H","MSHT","SIK0")
0*1*0
^W1REP("H","MSHT","US",-1)
D DATH^P1MSHT
^W1REP("H","MSHT","US",1)
D DATH^P1MSHT
^W1REP("H","MSHT","US",2)
D HZM^P1MSHT
^W1REP("H","MZP")
mihixt itl mixvln g"ec
^W1REP("H","MZP",0,"DAT")
jix`z;8D
^W1REP("H","MZP",0,"DAT","SH")
1
^W1REP("H","MZP",0,"HZM")
dpnfd;7
^W1REP("H","MZP",0,"HZM","SH")
1
^W1REP("H","MZP",0,"MLZ")
xvln 'qn;8
^W1REP("H","MZP",0,"MLZ","FILE")
^NAME
^W1REP("H","MZP",0,"MLZ","M2")
S MLZ1=$$^P1NAME(MLZ)
^W1REP("H","MZP",0,"MLZ","OUT")
MLZ1
^W1REP("H","MZP",0,"MLZ1")
xvln my;16H
^W1REP("H","MZP",0,"MLZ1","SH")
1
^W1REP("H","MZP",0,"PAR")
hixt 'qn;8
^W1REP("H","MZP",0,"PAR","FILE")
^PAR
^W1REP("H","MZP",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("H","MZP",0,"PAR","OUT")
PAR1
^W1REP("H","MZP",0,"PAR1")
hixt xe`z;20H
^W1REP("H","MZP",0,"PAR1","SH")
1
^W1REP("H","MZP",0,"x1")
zenk;5,0
^W1REP("H","MZP",0,"x2")
mekq;8,2
^W1REP("H","MZP",0,"x3")
dgpd;7,2
^W1REP("H","MZP",0,"x4")
k"dq;8,2
^W1REP("H","MZP",0,"x5")
;,
^W1REP("H","MZP","COD")
MLZ*MLZ1*DAT*HZM*PAR*PAR1*x1*x2*x3*x4
^W1REP("H","MZP","CT")
1*2*0*0
^W1REP("H","MZP","FLD")
MLZ*DAT*HZM*PAR*x1*x2*x3*x4
^W1REP("H","MZP","FLD0")
**-*****
^W1REP("H","MZP","GLOB1")
^P1MLZ
^W1REP("H","MZP","GLOB2")
^P1MLZ(HZM,MLZ,PAR)
^W1REP("H","MZP","LPT")
B
^W1REP("H","MZP","MIUN")
1*2*3*3
^W1REP("H","MZP","QUERY","hxetn","CT")
1*2*0*0
^W1REP("H","MZP","QUERY","hxetn","FLD0")

^W1REP("H","MZP","QUERY","hxetn","MIUN")
1*2*3*4
^W1REP("H","MZP","QUERY","hxetn","SIK0")
1*0*1*0
^W1REP("H","MZP","QUERY","mihixt itl fkexn","CT")
1*2*0*0
^W1REP("H","MZP","QUERY","mihixt itl fkexn","FLD0")
**-*****
^W1REP("H","MZP","QUERY","mihixt itl fkexn","MIUN")
1*2*3*3
^W1REP("H","MZP","QUERY","mihixt itl fkexn","SIK0")
1*0*1*0
^W1REP("H","MZP","SIK")
1*1*1*1*
^W1REP("H","MZP","SIK0")
1*0*1*0
^W1REP("H","MZP","US",-1)
D DAT^P1MZP
^W1REP("H","MZP","US",1)
D DAT^P1MZP
^W1REP("H","MZP","US",3)
D PAR^P1MZP
^W1REP("H","MZPR")
mixvln itl mihixt g"ec
^W1REP("H","MZPR",0,"MLZR")
xvln;5.
^W1REP("H","MZPR",0,"MLZR","FILE")
^NAME
^W1REP("H","MZPR",0,"MLZR","M2")
S MLZR1=$$^P1NAME(MLZR)
^W1REP("H","MZPR",0,"MLZR","OUT")
MLZR1
^W1REP("H","MZPR",0,"MLZR1")
xvln my;12H
^W1REP("H","MZPR",0,"MLZR1","SH")
1
^W1REP("H","MZPR",0,"PAR")
hixt;8
^W1REP("H","MZPR",0,"PAR","FILE")
^PAR
^W1REP("H","MZPR",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("H","MZPR",0,"PAR","OUT")
PAR1
^W1REP("H","MZPR",0,"PAR1")
hixt xe`z;20H
^W1REP("H","MZPR",0,"PAR1","SH")
0
^W1REP("H","MZPR",0,"SUGP")
hixt beq;3
^W1REP("H","MZPR",0,"SUGP","FILE")
^PARSUG
^W1REP("H","MZPR",0,"SUGP","OUT")
SUGP1
^W1REP("H","MZPR",0,"SUGP1")
beq xe`z;10H
^W1REP("H","MZPR",0,"SUGP1","SH")
1
^W1REP("H","MZPR",0,"x1")
zenk;5,0
^W1REP("H","MZPR",0,"x2")
hixtl dgpd;10,2
^W1REP("H","MZPR",0,"x3")
ehp mekq;10,2
^W1REP("H","MZPR",0,"x4")
;,
^W1REP("H","MZPR","COD")
MLZR*MLZR1*SUGP*SUGP1*PAR*PAR1*x1*x2*x3
^W1REP("H","MZPR","CT")
1*2*0*0*0*0*0
^W1REP("H","MZPR","FLD")
MLZR*SUGP*PAR*x1*x2*x3
^W1REP("H","MZPR","FLD0")
******
^W1REP("H","MZPR","GLOB1")
^VRM(PRTN)
^W1REP("H","MZPR","GLOB2")
^VRM(PRTN,MLZR,SUGP,PAR)
^W1REP("H","MZPR","LPT")
S
^W1REP("H","MZPR","MIUN")
1*2*3*4*2*0*0
^W1REP("H","MZPR","QUERY","mihixt itl mixvln","CT")
1*2*0*0*0*0*0
^W1REP("H","MZPR","QUERY","mihixt itl mixvln","FLD0")
******
^W1REP("H","MZPR","QUERY","mihixt itl mixvln","MIUN")
1*2*3*4*2*0*0
^W1REP("H","MZPR","QUERY","mihixt itl mixvln","SIK0")
1*0*0*0*0*0*0
^W1REP("H","MZPR","QUERY","mixvln itl mihixt","CT")
0*2*0*0*0*0*0
^W1REP("H","MZPR","QUERY","mixvln itl mihixt","FLD0")
*****
^W1REP("H","MZPR","QUERY","mixvln itl mihixt","MIUN")
3*1*2*4*2*0*0
^W1REP("H","MZPR","QUERY","mixvln itl mihixt","SIK0")
0*1*1*0*0*0*0
^W1REP("H","MZPR","SHP","KOD")
P1DMZPR
^W1REP("H","MZPR","SHP","PROG")
S MAS(5)=MEDAT,MAS(10)=ADDAT
^W1REP("H","MZPR","SIK")
1*1*1*
^W1REP("H","MZPR","SIK0")
1*0*0*0*0*0*0
^W1REP("H","MZPR","US",4)
D PAR^P1DMZPR
^W1REP("H","MZPS")
zerye mixvln itl mihixt g"ec
^W1REP("H","MZPS",0,"MLZR")
xvln;5.
^W1REP("H","MZPS",0,"MLZR","FILE")
^NAME
^W1REP("H","MZPS",0,"MLZR","M2")
S MLZR1=$$^P1NAME(MLZR)
^W1REP("H","MZPS",0,"MLZR","OUT")
MLZR1
^W1REP("H","MZPS",0,"MLZR1")
xvln my;12H
^W1REP("H","MZPS",0,"MLZR1","SH")
1
^W1REP("H","MZPS",0,"PAR")
hixt;8
^W1REP("H","MZPS",0,"PAR","FILE")
^PAR
^W1REP("H","MZPS",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("H","MZPS",0,"PAR","OUT")
PAR1
^W1REP("H","MZPS",0,"PAR1")
hixt xe`z;20H
^W1REP("H","MZPS",0,"PAR1","SH")
1
^W1REP("H","MZPS",0,"SHAA")
dry;5
^W1REP("H","MZPS",0,"SHAA","SH")
1
^W1REP("H","MZPS",0,"SHAA1")
dry;7
^W1REP("H","MZPS",0,"SHAA1","SH")
1
^W1REP("H","MZPS",0,"SUGP")
hixt beq;3
^W1REP("H","MZPS",0,"SUGP","FILE")
^PARSUG
^W1REP("H","MZPS",0,"SUGP","OUT")
SUGP1
^W1REP("H","MZPS",0,"SUGP1")
beq xe`z;10H
^W1REP("H","MZPS",0,"SUGP1","SH")
1
^W1REP("H","MZPS",0,"x1")
zenk;5,0
^W1REP("H","MZPS",0,"x2")
hixtl dgpd;10,2
^W1REP("H","MZPS",0,"x3")
ehp mekq;10,2
^W1REP("H","MZPS",0,"x4")
;,
^W1REP("H","MZPS","COD")
MLZR*MLZR1*SHAA1*SUGP*SUGP1*PAR*PAR1*x1*x2*x3
^W1REP("H","MZPS","CT")
1*2*0*0*0*0*0
^W1REP("H","MZPS","FLD")
MLZR*SHAA1*SUGP*PAR*x1*x2*x3
^W1REP("H","MZPS","FLD0")
*-*****
^W1REP("H","MZPS","GLOB1")
^VRM(PRTN)
^W1REP("H","MZPS","GLOB2")
^VRM(PRTN,MLZR,SHAA,SUGP,PAR)
^W1REP("H","MZPS","LPT")
S
^W1REP("H","MZPS","MIUN")
1*2*2*3*2*0*0
^W1REP("H","MZPS","SHP","KOD")
P1DMZPRS
^W1REP("H","MZPS","SHP","PROG")
S MAS(5)=MEDAT,MAS(10)=ADDAT,MAS(15)=MESHAA1,MAS(20)=ADSHAA1
^W1REP("H","MZPS","SIK")
1*1*1*
^W1REP("H","MZPS","SIK0")
1*1*0*0*0*0*0
^W1REP("H","MZPS","US",3)
D SHAA^P1DMZPRS
^W1REP("H","MZPS","US",5)
D PAR^P1DMZPRS
^W1REP("H","NEWCUS")
miycg zegewl g"ec
^W1REP("H","NEWCUS",0,"ASM")
l-a dzknq`;8
^W1REP("H","NEWCUS",0,"ASM","SET")
0
^W1REP("H","NEWCUS",0,"ASM","SH")
1
^W1REP("H","NEWCUS",0,"CARD")
qihxk 'qn;10
^W1REP("H","NEWCUS",0,"CARD","SET")
0
^W1REP("H","NEWCUS",0,"CARD","SH")
1
^W1REP("H","NEWCUS",0,"CLUB")
oecren 'qn;10
^W1REP("H","NEWCUS",0,"CLUB","FILE")
^|$$^%W1UCI(JB)|B1CLUB
^W1REP("H","NEWCUS",0,"CLUB","M2")
S CLUB1=$$CLUB1^WBREP(CLUB)
^W1REP("H","NEWCUS",0,"CLUB","OUT")
CLUB1
^W1REP("H","NEWCUS",0,"CLUB","SET")
1
^W1REP("H","NEWCUS",0,"CLUB1")
oecren my;12H
^W1REP("H","NEWCUS",0,"CLUB1","SET")
0
^W1REP("H","NEWCUS",0,"CLUB1","SH")
1
^W1REP("H","NEWCUS",0,"DAT")
;0
^W1REP("H","NEWCUS",0,"DAT","SET")
0
^W1REP("H","NEWCUS",0,"DAT","SH")
1
^W1REP("H","NEWCUS",0,"HB")
zipeayg;8
^W1REP("H","NEWCUS",0,"HZM")
dpnfd;8
^W1REP("H","NEWCUS",0,"HZM","SET")
1
^W1REP("H","NEWCUS",0,"HZM","SH")
1
^W1REP("H","NEWCUS",0,"LK")
gewl 'qn;10
^W1REP("H","NEWCUS",0,"LK","FILE")
^|$$^%W1UCI(JB)|LKH
^W1REP("H","NEWCUS",0,"LK","OUT")
LK1
^W1REP("H","NEWCUS",0,"LK","SET")
1
^W1REP("H","NEWCUS",0,"LK1")
gewl my;12H
^W1REP("H","NEWCUS",0,"LK1","SET")
0
^W1REP("H","NEWCUS",0,"LK1","SH")
1
^W1REP("H","NEWCUS",0,"LKH")
gewl 'qn;10
^W1REP("H","NEWCUS",0,"LKH","FILE")
^LKH
^W1REP("H","NEWCUS",0,"LKH","OUT")
LKH1
^W1REP("H","NEWCUS",0,"LKH1")
gewl my;20H
^W1REP("H","NEWCUS",0,"NAME")
gewl my;12H
^W1REP("H","NEWCUS",0,"NAME","SET")
0
^W1REP("H","NEWCUS",0,"NAME","SH")
1
^W1REP("H","NEWCUS",0,"NCAB")
zipeayg;6
^W1REP("H","NEWCUS",0,"NCAB","SH")
0
^W1REP("H","NEWCUS",0,"NMB")
gewl xtqn;10
^W1REP("H","NEWCUS",0,"NMB","FILE")
^LKH
^W1REP("H","NEWCUS",0,"NMB","OUT")
NAME
^W1REP("H","NEWCUS",0,"NP")
dxey;8
^W1REP("H","NEWCUS",0,"NP","SET")
1
^W1REP("H","NEWCUS",0,"NP","SH")
1
^W1REP("H","NEWCUS",0,"PAR")
hixt 'qn;8
^W1REP("H","NEWCUS",0,"PAR","FILE")
^PAR
^W1REP("H","NEWCUS",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("H","NEWCUS",0,"PAR","OUT")
PAR1
^W1REP("H","NEWCUS",0,"PAR1")
hixt xe`z;16H
^W1REP("H","NEWCUS",0,"PAR1","SH")
1
^W1REP("H","NEWCUS",0,"PSL")
gily cew;3
^W1REP("H","NEWCUS",0,"PSL","FILE")
^P1SL
^W1REP("H","NEWCUS",0,"PSL","OUT")
PSL1
^W1REP("H","NEWCUS",0,"PSL1")
gily my;10H
^W1REP("H","NEWCUS",0,"PSL1","SH")
1
^W1REP("H","NEWCUS",0,"SHAA")
dryl;5
^W1REP("H","NEWCUS",0,"SHAA","SH")
1
^W1REP("H","NEWCUS",0,"SL")
gily cew;5
^W1REP("H","NEWCUS",0,"SL","FILE")
^P1SL
^W1REP("H","NEWCUS",0,"SL","OUT")
SL1
^W1REP("H","NEWCUS",0,"SL1")
gily my;12H
^W1REP("H","NEWCUS",0,"SUGT")
melyz beq;5
^W1REP("H","NEWCUS",0,"SUGT","SH")
1
^W1REP("H","NEWCUS",0,"TRH")
jix`z;8D
^W1REP("H","NEWCUS",0,"TRH","M2")
S TRH=$$^%L1DC(DT,1)
^W1REP("H","NEWCUS",0,"TRH","SET")
0
^W1REP("H","NEWCUS",0,"TRH","SH")
1
^W1REP("H","NEWCUS",0,"TS")
melyzl;8
^W1REP("H","NEWCUS",0,"TSHL")
melyzl;8
^W1REP("H","NEWCUS",0,"TSHL","OUT")
TSHL
^W1REP("H","NEWCUS",0,"x1")
dpnfd;7,0
^W1REP("H","NEWCUS",0,"x2")
mekq;8,2
^W1REP("H","NEWCUS",0,"x3")
rexi` jix`z;8,0
^W1REP("H","NEWCUS",0,"x4")
dxrd;20,0
^W1REP("H","NEWCUS",0,"x5")
qehhq;10,0
^W1REP("H","NEWCUS",0,"x6")
xewn;9,0
^W1REP("H","NEWCUS",0,"x7")
beq;7,0
^W1REP("H","NEWCUS",0,"x8")
zepnfd 'qn;5,0
^W1REP("H","NEWCUS",0,"x9")
;,
^W1REP("H","NEWCUS","COD")
TRH*LK*LK1*x1*x2*x3*x4*x5*x6*x7*x8
^W1REP("H","NEWCUS","CT")
0*0*0***
^W1REP("H","NEWCUS","FLD")
TRH*LK*x1*x2*x3*x4*x5*x6*x7*x8
^W1REP("H","NEWCUS","FLD0")
*****
^W1REP("H","NEWCUS","GLOB1")
^|$$^%W1UCI(JB)|W4NEWCUS
^W1REP("H","NEWCUS","GLOB2")
^|$$^%W1UCI(JB)|W4NEWCUS(DT,LK)
^W1REP("H","NEWCUS","LPT")
B
^W1REP("H","NEWCUS","MIUN")
1*2*3***
^W1REP("H","NEWCUS","QUERY","zegewl itl mikix`z","CT")
0*0*0***
^W1REP("H","NEWCUS","QUERY","zegewl itl mikix`z","FLD0")
*****
^W1REP("H","NEWCUS","QUERY","zegewl itl mikix`z","MIUN")
1*2*3***
^W1REP("H","NEWCUS","QUERY","zegewl itl mikix`z","SIK0")
1*0*0***
^W1REP("H","NEWCUS","SHP","KOD")
P1HZH
^W1REP("H","NEWCUS","SIK")
0*1*0**0***1*
^W1REP("H","NEWCUS","SIK0")
1*0*0***
^W1REP("H","NEWCUS","US",1)
D DAT^W4NEWCUS
^W1REP("H","NEWCUS","US",2)
D LK^W4NEWCUS
^W1REP("H","NEWCUS","US",3)
S CLUB1=$$CLUB1^WBREP(CLUB)
^W1REP("H","NEWCUS","US",4)
D HZM^WBREP
^W1REP("H","NEWCUS","US",5)
D NP^WBREP
^W1REP("H","OTH")
OTH zepnfd g"ec
^W1REP("H","OTH",0,"HB")
zipeayg;8
^W1REP("H","OTH",0,"HZM")
dpnfd;5
^W1REP("H","OTH",0,"HZM","SH")
1
^W1REP("H","OTH",0,"LKH")
gewl 'qn;10
^W1REP("H","OTH",0,"LKH","FILE")
^LKH
^W1REP("H","OTH",0,"LKH","OUT")
LKH1
^W1REP("H","OTH",0,"LKH1")
gewl my;20H
^W1REP("H","OTH",0,"MKBL")
xvln 'qn;8
^W1REP("H","OTH",0,"MKBL","M2")
S MKBL1=$$^P1NAME(MKBL)
^W1REP("H","OTH",0,"MKBL","OUT")
MKBL1
^W1REP("H","OTH",0,"MKBL1")
xvln my;12H
^W1REP("H","OTH",0,"MKBL1","SH")
0
^W1REP("H","OTH",0,"MLZR")
xvln 'qn;5
^W1REP("H","OTH",0,"MLZR",2)
I MLZR S MLZR1=$G(^NAME(MLZR,1))
^W1REP("H","OTH",0,"MLZR","OUT")
MLZR1
^W1REP("H","OTH",0,"MLZR1")
xvln my;12H
^W1REP("H","OTH",0,"MLZR1","SH")
1
^W1REP("H","OTH",0,"NAME")
gewl my;12H
^W1REP("H","OTH",0,"NAME","SH")
1
^W1REP("H","OTH",0,"NCAB")
zipeayg;6
^W1REP("H","OTH",0,"NCAB","SH")
0
^W1REP("H","OTH",0,"NMB")
ogley;5
^W1REP("H","OTH",0,"NMB","SH")
1
^W1REP("H","OTH",0,"PSL")
gily cew;3
^W1REP("H","OTH",0,"PSL","FILE")
^P1SL
^W1REP("H","OTH",0,"PSL","OUT")
PSL1
^W1REP("H","OTH",0,"PSL1")
gily my;10H
^W1REP("H","OTH",0,"PSL1","SH")
1
^W1REP("H","OTH",0,"SHAA")
dry;5
^W1REP("H","OTH",0,"SHAA","SH")
1
^W1REP("H","OTH",0,"SL")
gily cew;5
^W1REP("H","OTH",0,"SL","FILE")
^P1SL
^W1REP("H","OTH",0,"SL","OUT")
SL1
^W1REP("H","OTH",0,"SL1")
gily my;12H
^W1REP("H","OTH",0,"SUGT")
melyz beq;9
^W1REP("H","OTH",0,"SUGT","SH")
1
^W1REP("H","OTH",0,"TRH")
jix`z;8D
^W1REP("H","OTH",0,"TRH","SH")
1
^W1REP("H","OTH",0,"TS")
melyzl;8
^W1REP("H","OTH",0,"TSHL")
melyzl;8
^W1REP("H","OTH",0,"TSHL","OUT")
TSHL
^W1REP("H","OTH",0,"x1")
dgpd iptl;9,2
^W1REP("H","OTH",0,"x2")
dgpd;9,2
^W1REP("H","OTH",0,"x3")
dgpd ixg`;9,2
^W1REP("H","OTH",0,"x4")
;,
^W1REP("H","OTH","COD")
NMB*MKBL*MKBL1*TRH*SHAA*HZM*x1*x2*x3
^W1REP("H","OTH","CT")
0*0*0*0*0*0*0
^W1REP("H","OTH","FLD")
NMB*MKBL*TRH*SHAA*HZM*x1*x2*x3
^W1REP("H","OTH","FLD0")
**-*-****
^W1REP("H","OTH","GLOB1")
^P1H
^W1REP("H","OTH","GLOB2")
^P1H(DATH,HZM)
^W1REP("H","OTH","LPT")
S
^W1REP("H","OTH","MIUN")
1*2*3*4*3*6*0
^W1REP("H","OTH","SIK")
1*1*1*
^W1REP("H","OTH","SIK0")
1*1*0*0*0*0*0
^W1REP("H","OTH","US",0)
D HZM^P1OTH
^W1REP("H","OTH","US",1)
D TRH^P1OTH
^W1REP("H","OTH","US",2)
D HZM^P1OTH
^W1REP("H","P1Z")
Z fekix
^W1REP("H","P1Z",0,"TRH")
jix`z;8D
^W1REP("H","P1Z",0,"TRH","SH")
0
^W1REP("H","P1Z",0,"x1")
onefn;8,2
^W1REP("H","P1Z",0,"x10")
dtwd;8,2
^W1REP("H","P1Z",0,"x11")
n"rn;8,2
^W1REP("H","P1Z",0,"x12")
;,
^W1REP("H","P1Z",0,"x2")
wiy;8,2
^W1REP("H","P1Z",0,"x3")
hxk`xyi;8,2
^W1REP("H","P1Z",0,"x4")
dfie;8,2
^W1REP("H","P1Z",0,"x5")
qxpiic;8,2
^W1REP("H","P1Z",0,"x6")
AM.EX.;8,2
^W1REP("H","P1Z",0,"x7")
`"k k"dq;8,2
^W1REP("H","P1Z",0,"x8")
tih;8,2
^W1REP("H","P1Z",0,"x9")
oeict k"dq;10,2
^W1REP("H","P1Z","COD")
TRH*x1*x2*x3*x4*x5*x6*x7*x8*x9*x10*x11
^W1REP("H","P1Z","CT")

^W1REP("H","P1Z","FLD")
TRH*x1*x2*x3*x4*x5*x6*x7*x8*x9*x10*x11
^W1REP("H","P1Z","FLD0")
*******-**-**-
^W1REP("H","P1Z","GLOB1")
^TEMP($P)
^W1REP("H","P1Z","GLOB2")
^TEMP($P,I)
^W1REP("H","P1Z","LPT")
B
^W1REP("H","P1Z","MIUN")
1
^W1REP("H","P1Z","SIK")
1*1*1*1*1*1*1*1*1*1*1*
^W1REP("H","P1Z","SIK0")

^W1REP("H","P1Z","US",2)
D Z^P1Z
^W1REP("H","PAR")
mihixt gec
^W1REP("H","PAR",0,"DAT")
jix`z;8D
^W1REP("H","PAR",0,"PAR")
hixt cew;4
^W1REP("H","PAR",0,"PAR",2)
S PAR1=$P($G(^PAR(PAR)),"**")
^W1REP("H","PAR",0,"PAR","OUT")
PAR1
^W1REP("H","PAR",0,"PAR1")
hixt xe`z;20H
^W1REP("H","PAR",0,"x1")
zenk;6,0
^W1REP("H","PAR",0,"x2")
mekq;8,2
^W1REP("H","PAR",0,"x3")
xign;7,2
^W1REP("H","PAR",0,"x4")
;,
^W1REP("H","PAR","COD")
DAT*PAR*PAR1*x1*x2*x3
^W1REP("H","PAR","CT")
0*0
^W1REP("H","PAR","FLD")
DAT*PAR*x1*x2*x3
^W1REP("H","PAR","GLOB1")
^PLUTOT
^W1REP("H","PAR","GLOB2")
^PLUTOT(DAT,MRK,PAR)
^W1REP("H","PAR","LPT")
B
^W1REP("H","PAR","MIUN")
2*1
^W1REP("H","PAR","SHP","KOD")
PAR
^W1REP("H","PAR","SIK")
1*1*0*
^W1REP("H","PAR","SIK0")
1*1
^W1REP("H","PAR","US",-1)
B  S x1=$P(@GLOB,"*"),x2=$P(@GLOB,"*",2),x3=$P(@GLOB,"*",3)
^W1REP("H","PAR","US",3)
D PAR^P1DP
^W1REP("H","PARK")
zeveaw itl mihixt zxikn gec
^W1REP("H","PARK",0,"PAR")
hixt;8
^W1REP("H","PARK",0,"PAR","FILE")
^PAR
^W1REP("H","PARK",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("H","PARK",0,"PAR","OUT")
PAR1
^W1REP("H","PARK",0,"PAR1")
hixt xe`z;20H
^W1REP("H","PARK",0,"PAR1","SH")
1
^W1REP("H","PARK",0,"SUGP")
dveaw;5
^W1REP("H","PARK",0,"SUGP","FILE")
^PARSUG
^W1REP("H","PARK",0,"SUGP","OUT")
SUGP1
^W1REP("H","PARK",0,"SUGP1")
dveaw xe`z;14H
^W1REP("H","PARK",0,"SUGP1","SH")
1
^W1REP("H","PARK",0,"TRH")
jix`z;8D
^W1REP("H","PARK",0,"TRH","SH")
1
^W1REP("H","PARK",0,"x1")
zenk;5,0
^W1REP("H","PARK",0,"x2")
oexg` xign;7,2
^W1REP("H","PARK",0,"x3")
mekq;8,2
^W1REP("H","PARK",0,"x4")
dgpd;7,2
^W1REP("H","PARK",0,"x5")
k"dq;9,2
^W1REP("H","PARK",0,"x6")
;,
^W1REP("H","PARK","COD")
SUGP*SUGP1*PAR*PAR1*TRH*x1*x2*x3*x4*x5
^W1REP("H","PARK","CT")
2*0
^W1REP("H","PARK","FLD")
SUGP*PAR*TRH*x1*x2*x3*x4*x5
^W1REP("H","PARK","FLD0")
**-*****
^W1REP("H","PARK","GLOB1")
^PLUTOT
^W1REP("H","PARK","GLOB2")
^PLUTOT(DAT,MRK,PAR)
^W1REP("H","PARK","LPT")
B
^W1REP("H","PARK","MIUN")
1*2
^W1REP("H","PARK","SIK")
1**1*1*1*
^W1REP("H","PARK","SIK0")
1*0
^W1REP("H","PARK","US",-1)
D DAT^P1DPARK
^W1REP("H","PARK","US",1)
D DAT^P1DPARK
^W1REP("H","PARK","US",3)
D PAR^P1DPARK
^W1REP("H","PARS")
zery itl mihixt g"ec
^W1REP("H","PARS",0,"DAT")
;0
^W1REP("H","PARS",0,"DAT","SH")
1
^W1REP("H","PARS",0,"DEP")
dwlgn;5
^W1REP("H","PARS",0,"DEP","FILE")
^|$$^%W1UCI(JB)|DEP
^W1REP("H","PARS",0,"DEP","OUT")
DEP1
^W1REP("H","PARS",0,"DEP","SET")
0
^W1REP("H","PARS",0,"DEP1")
dwlgn my;12H
^W1REP("H","PARS",0,"DEP1","SET")
0
^W1REP("H","PARS",0,"DEP1","SH")
1
^W1REP("H","PARS",0,"PAR")
hixt;8
^W1REP("H","PARS",0,"PAR","FILE")
^|$$^%W1UCI(JB)|PAR
^W1REP("H","PARS",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("H","PARS",0,"PAR","OUT")
PAR1
^W1REP("H","PARS",0,"PAR","SET")
1
^W1REP("H","PARS",0,"PAR1")
hixt xe`z;20H
^W1REP("H","PARS",0,"PAR1","SET")
0
^W1REP("H","PARS",0,"PAR1","SH")
0
^W1REP("H","PARS",0,"SHAA")
dry;5
^W1REP("H","PARS",0,"SHAA","SH")
1
^W1REP("H","PARS",0,"SHAA1")
dry;6
^W1REP("H","PARS",0,"SHAA1","SET")
0
^W1REP("H","PARS",0,"SHAA1","SH")
1
^W1REP("H","PARS",0,"SUGP")
dveaw;5
^W1REP("H","PARS",0,"SUGP","FILE")
^|$$^%W1UCI(JB)|PARSUG
^W1REP("H","PARS",0,"SUGP","OUT")
SUGP1
^W1REP("H","PARS",0,"SUGP","SET")
0
^W1REP("H","PARS",0,"SUGP1")
dveaw xe`z;11H
^W1REP("H","PARS",0,"SUGP1","SET")
0
^W1REP("H","PARS",0,"SUGP1","SH")
1
^W1REP("H","PARS",0,"TRH")
jix`z;8D
^W1REP("H","PARS",0,"TRH","SET")
0
^W1REP("H","PARS",0,"TRH","SH")
1
^W1REP("H","PARS",0,"x1")
zenk;6,0
^W1REP("H","PARS",0,"x2")
mekq;9,2
^W1REP("H","PARS",0,"x3")
dgpd;8,2
^W1REP("H","PARS",0,"x4")
k"dq;9,2
^W1REP("H","PARS",0,"x5")
;,
^W1REP("H","PARS","COD")
DEP*DEP1*SHAA1*TRH*SUGP*SUGP1*PAR*PAR1*x1*x2*x3*x4
^W1REP("H","PARS","CT")
2*2*2*2*0
^W1REP("H","PARS","FLD")
DEP*SHAA1*TRH*SUGP*PAR*x1*x2*x3*x4
^W1REP("H","PARS","FLD0")
**-******
^W1REP("H","PARS","GLOB1")
^|$$^%W1UCI(JB)|PLUTOT
^W1REP("H","PARS","GLOB2")
^|$$^%W1UCI(JB)|PLUTOT(DAT,MRK,PAR,SHAA)
^W1REP("H","PARS","LPT")
B
^W1REP("H","PARS","MIUN")
2*1*2*3*4
^W1REP("H","PARS","QUERY",".mihixte zery itl hxetn","CT")
2*2*2*2*0
^W1REP("H","PARS","QUERY",".mihixte zery itl hxetn","FLD0")
**-******
^W1REP("H","PARS","QUERY",".mihixte zery itl hxetn","MIUN")
2*1*2*3*4
^W1REP("H","PARS","QUERY",".mihixte zery itl hxetn","SIK0")
1*1*1*1*0
^W1REP("H","PARS","QUERY",".zerye mihixt itl hxetn","CT")
1*1*2*2*0
^W1REP("H","PARS","QUERY",".zerye mihixt itl hxetn","FLD0")
**-******
^W1REP("H","PARS","QUERY",".zerye mihixt itl hxetn","MIUN")
1*2*2*3*4
^W1REP("H","PARS","QUERY",".zerye mihixt itl hxetn","SIK0")
1*1*1*1*0
^W1REP("H","PARS","QUERY","fkexn","CT")
1*0*2*2*0
^W1REP("H","PARS","QUERY","fkexn","FLD0")
-**-*-*-*-***
^W1REP("H","PARS","QUERY","fkexn","MIUN")
1*1*1*2*3
^W1REP("H","PARS","QUERY","fkexn","SIK0")
1*0*1*1*0
^W1REP("H","PARS","QUERY","fkexn mihixt itl g""ec","CT")
1*0*2*2*0
^W1REP("H","PARS","QUERY","fkexn mihixt itl g""ec","FLD0")
*-*-******
^W1REP("H","PARS","QUERY","fkexn mihixt itl g""ec","MIUN")
1*2*1*2*3
^W1REP("H","PARS","QUERY","fkexn mihixt itl g""ec","SIK0")
1*0*1*1*0
^W1REP("H","PARS","QUERY","mikix`z itl hxetn","CT")
1*1*2*2*0
^W1REP("H","PARS","QUERY","mikix`z itl hxetn","FLD0")
*******
^W1REP("H","PARS","QUERY","mikix`z itl hxetn","MIUN")
1*2*3*4*5
^W1REP("H","PARS","QUERY","mikix`z itl hxetn","SIK0")
1*1*1*1*0
^W1REP("H","PARS","SHP","KOD")
PARS
^W1REP("H","PARS","SHP","PROG")
S MAS(5)=$$^%L1DC(METRH,1),MAS(10)=$$^%L1DC(ADTRH,1),MAS(15)=MESHAA1#24,MAS(20)=$S(ADSHAA1<40:ADSHAA1#24,1:ADSHAA1)
^W1REP("H","PARS","SIK")
1*1*1*1*
^W1REP("H","PARS","SIK0")
1*1*1*1*0
^W1REP("H","PARS","US",-1)
D DAT^P1DPARS
^W1REP("H","PARS","US",1)
D DAT^P1DPARS
^W1REP("H","PARS","US",3)
D PAR^P1DPARS
^W1REP("H","PARS","US",4)
D SHAA^P1DPARS
^W1REP("H","PRER")
mihixt jxr g"ec
^W1REP("H","PRER",0,"DEP")
dwlgn;5
^W1REP("H","PRER",0,"DEP","FILE")
^DEP
^W1REP("H","PRER",0,"DEP","OUT")
DEP1
^W1REP("H","PRER",0,"DEP","SET")
0
^W1REP("H","PRER",0,"DEP1")
dwlgn my;15H
^W1REP("H","PRER",0,"DEP1","SET")
0
^W1REP("H","PRER",0,"DEP1","SH")
1
^W1REP("H","PRER",0,"HB")
zipeayg;8
^W1REP("H","PRER",0,"HZM")
dpnfd;7
^W1REP("H","PRER",0,"HZM","SET")
1
^W1REP("H","PRER",0,"HZM","SH")
1
^W1REP("H","PRER",0,"LKH")
gewl 'qn;10
^W1REP("H","PRER",0,"LKH","FILE")
^LKH
^W1REP("H","PRER",0,"LKH","OUT")
LKH1
^W1REP("H","PRER",0,"LKH1")
gewl my;20H
^W1REP("H","PRER",0,"MRK")
sipq;4
^W1REP("H","PRER",0,"MRK","FILE")
^["MLY"]YZRN
^W1REP("H","PRER",0,"MRK","OUT")
MRK1
^W1REP("H","PRER",0,"MRK1")
sipq my;15H
^W1REP("H","PRER",0,"MRK1","SH")
1
^W1REP("H","PRER",0,"NAME")
gewl my;12H
^W1REP("H","PRER",0,"NAME","SH")
1
^W1REP("H","PRER",0,"NCAB")
zipeayg;6
^W1REP("H","PRER",0,"NCAB","SH")
0
^W1REP("H","PRER",0,"NMB")
gewl xtqn;10
^W1REP("H","PRER",0,"NMB","FILE")
^LKH
^W1REP("H","PRER",0,"NMB","OUT")
NAME
^W1REP("H","PRER",0,"PAR")
hixt 'qn;8
^W1REP("H","PRER",0,"PAR","FILE")
^PAR
^W1REP("H","PRER",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("H","PRER",0,"PAR","OUT")
PAR1
^W1REP("H","PRER",0,"PAR","SET")
1
^W1REP("H","PRER",0,"PAR1")
hixt xe`z;16H
^W1REP("H","PRER",0,"PAR1","SET")
0
^W1REP("H","PRER",0,"PAR1","SH")
1
^W1REP("H","PRER",0,"PSL")
gily cew;3
^W1REP("H","PRER",0,"PSL","FILE")
^P1SL
^W1REP("H","PRER",0,"PSL","OUT")
PSL1
^W1REP("H","PRER",0,"PSL1")
gily my;10H
^W1REP("H","PRER",0,"PSL1","SH")
1
^W1REP("H","PRER",0,"SHAA")
dryl;7
^W1REP("H","PRER",0,"SHAA","SH")
1
^W1REP("H","PRER",0,"SHL")
ogley;3
^W1REP("H","PRER",0,"SHL","SET")
1
^W1REP("H","PRER",0,"SHL","SH")
1
^W1REP("H","PRER",0,"SL")
gily cew;5
^W1REP("H","PRER",0,"SL","FILE")
^P1SL
^W1REP("H","PRER",0,"SL","OUT")
SL1
^W1REP("H","PRER",0,"SL1")
gily my;12H
^W1REP("H","PRER",0,"SUGL")
gewl beq;8
^W1REP("H","PRER",0,"SUGL","FILE")
^SUGL
^W1REP("H","PRER",0,"SUGL","OUT")
SUGL1
^W1REP("H","PRER",0,"SUGL1")
gewl beq xe`z;15H
^W1REP("H","PRER",0,"SUGL1","SH")
1
^W1REP("H","PRER",0,"SUGP")
mihixt zveaw;12
^W1REP("H","PRER",0,"SUGP","FILE")
^PARSUG
^W1REP("H","PRER",0,"SUGP","OUT")
SUGP1
^W1REP("H","PRER",0,"SUGP","SET")
0
^W1REP("H","PRER",0,"SUGP1")
mihixt zveaw my;15H
^W1REP("H","PRER",0,"SUGP1","SET")
0
^W1REP("H","PRER",0,"SUGP1","SH")
1
^W1REP("H","PRER",0,"SUGS")
ogley beq;5
^W1REP("H","PRER",0,"SUGS","FILE")
^SUGS
^W1REP("H","PRER",0,"SUGS","OUT")
SUGS1
^W1REP("H","PRER",0,"SUGS","SET")
0
^W1REP("H","PRER",0,"SUGS1")
'ley beq xe`z;12
^W1REP("H","PRER",0,"SUGS1","OUT")
1
^W1REP("H","PRER",0,"SUGS1","SET")
0
^W1REP("H","PRER",0,"SUGT")
melyz beq;5
^W1REP("H","PRER",0,"SUGT","SH")
1
^W1REP("H","PRER",0,"TRH")
jix`z;8D
^W1REP("H","PRER",0,"TRH","M2")
S TRH=$ZD(DT,3)
^W1REP("H","PRER",0,"TRH","SET")
0
^W1REP("H","PRER",0,"TRH","SH")
1
^W1REP("H","PRER",0,"TRH1")
YYYYMMDD;8
^W1REP("H","PRER",0,"TRH1","SH")
1
^W1REP("H","PRER",0,"TS")
melyzl;8
^W1REP("H","PRER",0,"TSHL")
melyzl;8
^W1REP("H","PRER",0,"TSHL","OUT")
TSHL
^W1REP("H","PRER",0,"x1")
zenk;4,0
^W1REP("H","PRER",0,"x2")
mekq;8,2
^W1REP("H","PRER",0,"x3")
`ln xign;8,2
^W1REP("H","PRER",0,"x4")
yxtd;8,2
^W1REP("H","PRER",0,"x5")
;,
^W1REP("H","PRER","COD")
TRH*SUGS*SUGS1*DEP*DEP1*SUGP*SUGP1*PAR*PAR1*HZM*x1*x2*x3*x4
^W1REP("H","PRER","CT")
1*1*1*2*0*0*1*2*0*0
^W1REP("H","PRER","FLD")
TRH*SUGS*DEP*SUGP*PAR*HZM*x1*x2*x3*x4
^W1REP("H","PRER","FLD0")
*******
^W1REP("H","PRER","GLOB1")
^VRM($J)
^W1REP("H","PRER","GLOB2")
^VRM($J,DT,HZM,PAR)
^W1REP("H","PRER","LPT")
B
^W1REP("H","PRER","MIUN")
1*2*3*4*5*6*3*4*8*5
^W1REP("H","PRER","MIUN","PROG")
TRH^P1PRER
^W1REP("H","PRER","QUERY","fkexn iztewz zewlgne ogley ibeq itl","CT")
0*1*1*2*0*0*1*2*0*0
^W1REP("H","PRER","QUERY","fkexn iztewz zewlgne ogley ibeq itl","FLD0")
*****-**
^W1REP("H","PRER","QUERY","fkexn iztewz zewlgne ogley ibeq itl","MIUN")
5*1*2*3*4*6*3*4*8*5
^W1REP("H","PRER","QUERY","fkexn iztewz zewlgne ogley ibeq itl","SIK0")
0*1*1*1*0*0*0*0*0*0
^W1REP("H","PRER","QUERY","fkexn mihixt zeveawe zewlgn itl","CT")
0*0*1*2*0*0*1*2*0*0
^W1REP("H","PRER","QUERY","fkexn mihixt zeveawe zewlgn itl","FLD0")
*-****-**
^W1REP("H","PRER","QUERY","fkexn mihixt zeveawe zewlgn itl","MIUN")
4*4*1*2*3*5*2*3*5*6
^W1REP("H","PRER","QUERY","fkexn mihixt zeveawe zewlgn itl","SIK0")
0*1*1*1*0*0*1*1*1*0
^W1REP("H","PRER","QUERY","fkexn zewlgne ogley ibeq , mikix`z itl","CT")
1*1*1*2*0*0*1*2*0*0
^W1REP("H","PRER","QUERY","fkexn zewlgne ogley ibeq , mikix`z itl","FLD0")
*****-**
^W1REP("H","PRER","QUERY","fkexn zewlgne ogley ibeq , mikix`z itl","MIUN")
1*2*3*4*5*6*3*4*8*5
^W1REP("H","PRER","QUERY","fkexn zewlgne ogley ibeq , mikix`z itl","SIK0")
1*1*1*1*0*0*0*0*0*0
^W1REP("H","PRER","QUERY","hxetn iztewz zewlgne ogley ibeq itl","CT")
0*1*1*2*0*0*1*2*0*0
^W1REP("H","PRER","QUERY","hxetn iztewz zewlgne ogley ibeq itl","FLD0")
*******
^W1REP("H","PRER","QUERY","hxetn iztewz zewlgne ogley ibeq itl","MIUN")
5*1*2*3*4*6*3*4*8*5
^W1REP("H","PRER","QUERY","hxetn iztewz zewlgne ogley ibeq itl","SIK0")
0*1*1*1*0*0*0*0*0*0
^W1REP("H","PRER","QUERY","hxetn mihixt zeveawe zewlgn itl","CT")
0*0*1*2*0*0*1*2*0*0
^W1REP("H","PRER","QUERY","hxetn mihixt zeveawe zewlgn itl","FLD0")
*-******
^W1REP("H","PRER","QUERY","hxetn mihixt zeveawe zewlgn itl","MIUN")
4*4*1*2*3*5*2*3*5*6
^W1REP("H","PRER","QUERY","hxetn mihixt zeveawe zewlgn itl","SIK0")
0*1*1*1*0*0*1*1*1*0
^W1REP("H","PRER","QUERY","hxetn zewlgne ogley ibeq , mikix`z itl","CT")
1*1*1*2*0*0*1*2*0*0
^W1REP("H","PRER","QUERY","hxetn zewlgne ogley ibeq , mikix`z itl","FLD0")
*******
^W1REP("H","PRER","QUERY","hxetn zewlgne ogley ibeq , mikix`z itl","MIUN")
1*2*3*4*5*6*3*4*8*5
^W1REP("H","PRER","QUERY","hxetn zewlgne ogley ibeq , mikix`z itl","SIK0")
1*1*1*1*0*0*0*0*0*0
^W1REP("H","PRER","SIK")
1*1**1*
^W1REP("H","PRER","SIK0")
1*1*1*1*0*0*0*0*0*0
^W1REP("H","PRER","US",2)
D DT^P1PRER
^W1REP("H","PRER","US",3)
D HZM1^P1PRER
^W1REP("H","PRER","US",4)
D PAR^P1PRER
^W1REP("H","PRER","US",5)
D PAR^P1PRBT
^W1REP("H","PRER","US",6)
D PAR^P1PRPP
^W1REP("H","PRHZ")
zepnfd itl mihixt zxikn g"ec 
^W1REP("H","PRHZ",0,"HB")
zipeayg;8
^W1REP("H","PRHZ",0,"HZM")
dpnfd;7
^W1REP("H","PRHZ",0,"HZM","SET")
1
^W1REP("H","PRHZ",0,"HZM","SH")
1
^W1REP("H","PRHZ",0,"LKH")
gewl 'qn;10
^W1REP("H","PRHZ",0,"LKH","FILE")
^LKH
^W1REP("H","PRHZ",0,"LKH","OUT")
LKH1
^W1REP("H","PRHZ",0,"LKH1")
gewl my;20H
^W1REP("H","PRHZ",0,"LKHN")
gewl 'qn;11
^W1REP("H","PRHZ",0,"LKHN","FILE")
^|$$^%W1UCI(JB)|LKH
^W1REP("H","PRHZ",0,"LKHN","OUT")
LKHN1
^W1REP("H","PRHZ",0,"LKHN","SET")
1
^W1REP("H","PRHZ",0,"LKHN1")
gewl my;14H
^W1REP("H","PRHZ",0,"LKHN1","SET")
0
^W1REP("H","PRHZ",0,"LKHN1","SH")
1
^W1REP("H","PRHZ",0,"NAME")
gewl my;12H
^W1REP("H","PRHZ",0,"NAME","SH")
1
^W1REP("H","PRHZ",0,"NCAB")
zipeayg;6
^W1REP("H","PRHZ",0,"NCAB","SH")
0
^W1REP("H","PRHZ",0,"NMB")
gewl xtqn;10
^W1REP("H","PRHZ",0,"NMB","FILE")
^LKH
^W1REP("H","PRHZ",0,"NMB","OUT")
NAME
^W1REP("H","PRHZ",0,"PAR")
hixt 'qn;8
^W1REP("H","PRHZ",0,"PAR","FILE")
^|$$^%W1UCI(JB)|PAR
^W1REP("H","PRHZ",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("H","PRHZ",0,"PAR","OUT")
PAR1
^W1REP("H","PRHZ",0,"PAR","SET")
1
^W1REP("H","PRHZ",0,"PAR1")
hixt xe`z;16H
^W1REP("H","PRHZ",0,"PAR1","SET")
0
^W1REP("H","PRHZ",0,"PAR1","SH")
1
^W1REP("H","PRHZ",0,"PSL")
gily cew;3
^W1REP("H","PRHZ",0,"PSL","FILE")
^P1SL
^W1REP("H","PRHZ",0,"PSL","OUT")
PSL1
^W1REP("H","PRHZ",0,"PSL1")
gily my;10H
^W1REP("H","PRHZ",0,"PSL1","SH")
1
^W1REP("H","PRHZ",0,"SHAA")
dryl;7
^W1REP("H","PRHZ",0,"SHAA","SET")
1
^W1REP("H","PRHZ",0,"SHAA","SH")
1
^W1REP("H","PRHZ",0,"SL")
gily cew;5
^W1REP("H","PRHZ",0,"SL","FILE")
^P1SL
^W1REP("H","PRHZ",0,"SL","OUT")
SL1
^W1REP("H","PRHZ",0,"SL1")
gily my;12H
^W1REP("H","PRHZ",0,"SUGL")
zegewl zveaw;8
^W1REP("H","PRHZ",0,"SUGL","FILE")
^|$$^%W1UCI(JB)|SUGL
^W1REP("H","PRHZ",0,"SUGL","OUT")
SUGL1
^W1REP("H","PRHZ",0,"SUGL","SET")
1
^W1REP("H","PRHZ",0,"SUGL1")
dveaw my;12H
^W1REP("H","PRHZ",0,"SUGL1","SET")
0
^W1REP("H","PRHZ",0,"SUGL1","SH")
1
^W1REP("H","PRHZ",0,"SUGT")
melyz beq;5
^W1REP("H","PRHZ",0,"SUGT","SH")
1
^W1REP("H","PRHZ",0,"TRH")
jix`z;8D
^W1REP("H","PRHZ",0,"TRH","M2")
S TRH=$ZD(DT,"DD.MM.YY")
^W1REP("H","PRHZ",0,"TRH","SET")
0
^W1REP("H","PRHZ",0,"TRH","SH")
1
^W1REP("H","PRHZ",0,"TS")
melyzl;8
^W1REP("H","PRHZ",0,"TSHL")
melyzl;8
^W1REP("H","PRHZ",0,"TSHL","OUT")
TSHL
^W1REP("H","PRHZ",0,"x1")
zenk;4,0
^W1REP("H","PRHZ",0,"x2")
mekq;8,2
^W1REP("H","PRHZ",0,"x3")
hixtl dgpd;8,2
^W1REP("H","PRHZ",0,"x4")
dgpd ixg`;8,2
^W1REP("H","PRHZ",0,"x5")
;,
^W1REP("H","PRHZ","COD")
TRH*SHAA*SUGL*SUGL1*LKHN*LKHN1*HZM*PAR*PAR1*x1*x2*x3*x4
^W1REP("H","PRHZ","CT")
0*0*0*0*0*2
^W1REP("H","PRHZ","FLD")
TRH*SHAA*SUGL*LKHN*HZM*PAR*x1*x2*x3*x4
^W1REP("H","PRHZ","FLD0")
**-*-******
^W1REP("H","PRHZ","GLOB1")
^|$$^%W1UCI(JB)|VRM($J)
^W1REP("H","PRHZ","GLOB2")
^|$$^%W1UCI(JB)|VRM($J,DT,SHAA,SUGL,LKHN,HZM,PAR)
^W1REP("H","PRHZ","LPT")
B
^W1REP("H","PRHZ","MAM")
*1*1*1*
^W1REP("H","PRHZ","MIUN")
3*4*3*1*2*1
^W1REP("H","PRHZ","MIUN","PROG")
TRH^P1PRHZ
^W1REP("H","PRHZ","QUERY","(mihixt itl oein) hxetn","CT")
0*0*0*0*2*0
^W1REP("H","PRHZ","QUERY","(mihixt itl oein) hxetn","FLD0")
**-*-****
^W1REP("H","PRHZ","QUERY","(mihixt itl oein) hxetn","MIUN")
3*4*3*2*1*2
^W1REP("H","PRHZ","QUERY","(mihixt itl oein) hxetn","SIK0")
0*0*0*0*1*0
^W1REP("H","PRHZ","QUERY","(mikix`z itl oein) hxetn","CT")
2*0*0*0*0*0
^W1REP("H","PRHZ","QUERY","(mikix`z itl oein) hxetn","FLD0")
*-*-*-******
^W1REP("H","PRHZ","QUERY","(mikix`z itl oein) hxetn","MIUN")
1*3*1*3*2*4
^W1REP("H","PRHZ","QUERY","(mikix`z itl oein) hxetn","SIK0")
1*0*0*0*0*0
^W1REP("H","PRHZ","QUERY","(zepnfd itl oein) hxetn","CT")
0*0*0*0*0*2
^W1REP("H","PRHZ","QUERY","(zepnfd itl oein) hxetn","FLD0")
**-*-******
^W1REP("H","PRHZ","QUERY","(zepnfd itl oein) hxetn","MIUN")
3*4*3*1*2*1
^W1REP("H","PRHZ","QUERY","(zepnfd itl oein) hxetn","SIK0")
0*0*0*1*0*1
^W1REP("H","PRHZ","SHP","KOD")
P1HZH
^W1REP("H","PRHZ","SHP","PROG")
S MAS(5)="zepnfd itl mihixt g""ec"
^W1REP("H","PRHZ","SIK")
1*1*1*1*
^W1REP("H","PRHZ","SIK0")
0*0*0*1*0*1
^W1REP("H","PRHZ","US",2)
S TRH=$ZD(DT,"DD.MM.YY")
^W1REP("H","PRHZ","US",7)
D PAR^P1PRHZ
^W1REP("H","PROT")
OTH ihixt zexikn g"ec
^W1REP("H","PROT",0,"HB")
zipeayg;8
^W1REP("H","PROT",0,"HZM")
dpnfd;7
^W1REP("H","PROT",0,"HZM","SH")
1
^W1REP("H","PROT",0,"LKH")
gewl 'qn;10
^W1REP("H","PROT",0,"LKH","FILE")
^LKH
^W1REP("H","PROT",0,"LKH","OUT")
LKH1
^W1REP("H","PROT",0,"LKH1")
gewl my;20H
^W1REP("H","PROT",0,"LKHN")
gewl 'qn;11
^W1REP("H","PROT",0,"LKHN","FILE")
^LKH
^W1REP("H","PROT",0,"LKHN","OUT")
LKHN1
^W1REP("H","PROT",0,"LKHN1")
gewl my;14H
^W1REP("H","PROT",0,"LKHN1","SH")
1
^W1REP("H","PROT",0,"NAME")
gewl my;12H
^W1REP("H","PROT",0,"NAME","SH")
1
^W1REP("H","PROT",0,"NCAB")
zipeayg;6
^W1REP("H","PROT",0,"NCAB","SH")
0
^W1REP("H","PROT",0,"NMB")
gewl xtqn;10
^W1REP("H","PROT",0,"NMB","FILE")
^LKH
^W1REP("H","PROT",0,"NMB","OUT")
NAME
^W1REP("H","PROT",0,"PAR")
hixt 'qn;8
^W1REP("H","PROT",0,"PAR","FILE")
^PAR
^W1REP("H","PROT",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("H","PROT",0,"PAR","OUT")
PAR1
^W1REP("H","PROT",0,"PAR1")
hixt xe`z;16H
^W1REP("H","PROT",0,"PAR1","SH")
1
^W1REP("H","PROT",0,"PSL")
gily cew;3
^W1REP("H","PROT",0,"PSL","FILE")
^P1SL
^W1REP("H","PROT",0,"PSL","OUT")
PSL1
^W1REP("H","PROT",0,"PSL1")
gily my;10H
^W1REP("H","PROT",0,"PSL1","SH")
1
^W1REP("H","PROT",0,"SHAA")
dryl;7
^W1REP("H","PROT",0,"SHAA","SH")
1
^W1REP("H","PROT",0,"SL")
gily cew;5
^W1REP("H","PROT",0,"SL","FILE")
^P1SL
^W1REP("H","PROT",0,"SL","OUT")
SL1
^W1REP("H","PROT",0,"SL1")
gily my;12H
^W1REP("H","PROT",0,"SUGL")
zegewl zveaw;8
^W1REP("H","PROT",0,"SUGL","FILE")
^SUGL
^W1REP("H","PROT",0,"SUGL","OUT")
SUGL1
^W1REP("H","PROT",0,"SUGL1")
dveaw my;12H
^W1REP("H","PROT",0,"SUGL1","SH")
1
^W1REP("H","PROT",0,"SUGT")
melyz beq;5
^W1REP("H","PROT",0,"SUGT","SH")
1
^W1REP("H","PROT",0,"TRH")
jix`z;8D
^W1REP("H","PROT",0,"TRH","M2")
S TRH=$ZD(DT,"DD.MM.YY")
^W1REP("H","PROT",0,"TRH","SH")
1
^W1REP("H","PROT",0,"TS")
melyzl;8
^W1REP("H","PROT",0,"TSHL")
melyzl;8
^W1REP("H","PROT",0,"TSHL","OUT")
TSHL
^W1REP("H","PROT",0,"x1")
zenk;4,0
^W1REP("H","PROT",0,"x2")
mekq;8,2
^W1REP("H","PROT",0,"x3")
`ln mekq;8,2
^W1REP("H","PROT",0,"x4")
;,
^W1REP("H","PROT","COD")
TRH*SHAA*SUGL*SUGL1*LKHN*LKHN1*HZM*PAR*PAR1*x1*x2*x3
^W1REP("H","PROT","CT")
0*0*0*0*2*0
^W1REP("H","PROT","FLD")
TRH*SHAA*SUGL*LKHN*HZM*PAR*x1*x2*x3
^W1REP("H","PROT","FLD0")
**-*-*****
^W1REP("H","PROT","GLOB1")
^VRM($J)
^W1REP("H","PROT","GLOB2")
^VRM($J,DT,SHAA,SUGL,LKHN,HZM,PAR)
^W1REP("H","PROT","LPT")
B
^W1REP("H","PROT","MIUN")
3*4*3*2*1*2
^W1REP("H","PROT","MIUN","PROG")
TRH^P1PRHZ
^W1REP("H","PROT","QUERY","(mihixt itl oein) hxetn","CT")
0*0*0*0*2*0
^W1REP("H","PROT","QUERY","(mihixt itl oein) hxetn","FLD0")
**-*-*****
^W1REP("H","PROT","QUERY","(mihixt itl oein) hxetn","MIUN")
3*4*3*2*1*2
^W1REP("H","PROT","QUERY","(mihixt itl oein) hxetn","SIK0")
0*0*0*0*1*0
^W1REP("H","PROT","QUERY","(mikix`z itl oein) hxetn","CT")
2*0*0*0*0*0
^W1REP("H","PROT","QUERY","(mikix`z itl oein) hxetn","FLD0")
*-*-*-*****
^W1REP("H","PROT","QUERY","(mikix`z itl oein) hxetn","MIUN")
1*3*1*3*2*3
^W1REP("H","PROT","QUERY","(mikix`z itl oein) hxetn","SIK0")
1*0*0*0*0*0
^W1REP("H","PROT","QUERY","(zegewl zveaw itl oein) hxetn","CT")
0*0*1*2*0*0
^W1REP("H","PROT","QUERY","(zegewl zveaw itl oein) hxetn","FLD0")
-*-***-****
^W1REP("H","PROT","QUERY","(zegewl zveaw itl oein) hxetn","MIUN")
2*5*1*2*4*3
^W1REP("H","PROT","QUERY","(zegewl zveaw itl oein) hxetn","SIK0")
1*0*1*0*0*0
^W1REP("H","PROT","QUERY","(zepnfd itl oein) hxetn","CT")
0*0*0*0*0*2
^W1REP("H","PROT","QUERY","(zepnfd itl oein) hxetn","FLD0")
**-*-*****
^W1REP("H","PROT","QUERY","(zepnfd itl oein) hxetn","MIUN")
3*4*3*1*2*1
^W1REP("H","PROT","QUERY","(zepnfd itl oein) hxetn","SIK0")
0*0*0*1*0*1
^W1REP("H","PROT","SHP","KOD")
P1HZH
^W1REP("H","PROT","SHP","PROG")
S MAS(5)=$S($D(PAROTH):"zepnfd itl OTH ihixt g""ec",1:"zepnfd mihixt g""ec")
^W1REP("H","PROT","SIK")
1*1*1*
^W1REP("H","PROT","SIK0")
0*0*0*0*1*0
^W1REP("H","PROT","US",2)
S TRH=$ZD(DT,"DD.MM.YY")
^W1REP("H","PROT","US",7)
D PAR^P1PRHZ
^W1REP("H","PRPP")
hxetn hixt zxikn g"ec
^W1REP("H","PRPP",0,"DEP")
dwlgn;5
^W1REP("H","PRPP",0,"DEP","FILE")
^DEP
^W1REP("H","PRPP",0,"DEP","OUT")
DEP1
^W1REP("H","PRPP",0,"DEP1")
dwlgn my;15H
^W1REP("H","PRPP",0,"DEP1","SH")
1
^W1REP("H","PRPP",0,"HB")
zipeayg;8
^W1REP("H","PRPP",0,"HZM")
dpnfd;7
^W1REP("H","PRPP",0,"HZM","SH")
1
^W1REP("H","PRPP",0,"LKH")
gewl 'qn;10
^W1REP("H","PRPP",0,"LKH","FILE")
^LKH
^W1REP("H","PRPP",0,"LKH","OUT")
LKH1
^W1REP("H","PRPP",0,"LKH1")
gewl my;20H
^W1REP("H","PRPP",0,"MRK")
sipq;4
^W1REP("H","PRPP",0,"MRK","FILE")
^[^UCI("MLG")]YZRN
^W1REP("H","PRPP",0,"MRK","OUT")
MRK1
^W1REP("H","PRPP",0,"MRK1")
sipq my;15H
^W1REP("H","PRPP",0,"MRK1","SH")
1
^W1REP("H","PRPP",0,"NAME")
gewl my;12H
^W1REP("H","PRPP",0,"NAME","SH")
1
^W1REP("H","PRPP",0,"NCAB")
zipeayg;6
^W1REP("H","PRPP",0,"NCAB","SH")
0
^W1REP("H","PRPP",0,"NMB")
gewl xtqn;10
^W1REP("H","PRPP",0,"NMB","FILE")
^LKH
^W1REP("H","PRPP",0,"NMB","OUT")
NAME
^W1REP("H","PRPP",0,"PAR")
hixt 'qn;8
^W1REP("H","PRPP",0,"PAR","FILE")
^PAR
^W1REP("H","PRPP",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("H","PRPP",0,"PAR","OUT")
PAR1
^W1REP("H","PRPP",0,"PAR1")
hixt xe`z;16H
^W1REP("H","PRPP",0,"PAR1","SH")
1
^W1REP("H","PRPP",0,"PSL")
gily cew;3
^W1REP("H","PRPP",0,"PSL","FILE")
^P1SL
^W1REP("H","PRPP",0,"PSL","OUT")
PSL1
^W1REP("H","PRPP",0,"PSL1")
gily my;10H
^W1REP("H","PRPP",0,"PSL1","SH")
1
^W1REP("H","PRPP",0,"SHAA")
dryl;7
^W1REP("H","PRPP",0,"SHAA","SH")
1
^W1REP("H","PRPP",0,"SL")
gily cew;5
^W1REP("H","PRPP",0,"SL","FILE")
^P1SL
^W1REP("H","PRPP",0,"SL","OUT")
SL1
^W1REP("H","PRPP",0,"SL1")
gily my;12H
^W1REP("H","PRPP",0,"SUGL")
gewl beq;8
^W1REP("H","PRPP",0,"SUGL","FILE")
^SUGL
^W1REP("H","PRPP",0,"SUGL","OUT")
SUGL1
^W1REP("H","PRPP",0,"SUGL1")
gewl beq xe`z;15H
^W1REP("H","PRPP",0,"SUGL1","SH")
1
^W1REP("H","PRPP",0,"SUGP")
mihixt zveaw;12
^W1REP("H","PRPP",0,"SUGP","FILE")
^PARSUG
^W1REP("H","PRPP",0,"SUGP","OUT")
SUGP1
^W1REP("H","PRPP",0,"SUGP1")
mihixt zveaw my;15H
^W1REP("H","PRPP",0,"SUGP1","SH")
1
^W1REP("H","PRPP",0,"SUGS")
ogley beq;5
^W1REP("H","PRPP",0,"SUGS","FILE")
^SUGS
^W1REP("H","PRPP",0,"SUGS","OUT")
SUGS1
^W1REP("H","PRPP",0,"SUGS1")
'ley beq xe`z;12
^W1REP("H","PRPP",0,"SUGS1","OUT")
1
^W1REP("H","PRPP",0,"SUGT")
melyz beq;5
^W1REP("H","PRPP",0,"SUGT","SH")
1
^W1REP("H","PRPP",0,"TRH")
jix`z;8D
^W1REP("H","PRPP",0,"TRH","M2")
S TRH=$ZD(DT,3)
^W1REP("H","PRPP",0,"TRH","SH")
1
^W1REP("H","PRPP",0,"TRH1")
YYYYMMDD;8
^W1REP("H","PRPP",0,"TRH1","SH")
1
^W1REP("H","PRPP",0,"TS")
melyzl;8
^W1REP("H","PRPP",0,"TSHL")
melyzl;8
^W1REP("H","PRPP",0,"TSHL","OUT")
TSHL
^W1REP("H","PRPP",0,"x1")
zenk;4,0
^W1REP("H","PRPP",0,"x2")
mekq;8,2
^W1REP("H","PRPP",0,"x3")
;,
^W1REP("H","PRPP","COD")
MRK*MRK1*TRH*TRH1*SHAA*SUGL*SUGL1*SUGS*SUGS1*DEP*DEP1*SUGP*SUGP1*PAR*PAR1*HZM*x1*x2
^W1REP("H","PRPP","CT")
0*0*0*0*0*1*1*2*0*0
^W1REP("H","PRPP","FLD")
MRK*TRH*TRH1*SHAA*SUGL*SUGS*DEP*SUGP*PAR*HZM*x1*x2
^W1REP("H","PRPP","FLD0")
*-****-******
^W1REP("H","PRPP","GLOB1")
^VRM($J)
^W1REP("H","PRPP","GLOB2")
^VRM($J,DT,SHAA,SUGL,HZM,PAR)
^W1REP("H","PRPP","LPT")
B
^W1REP("H","PRPP","MIUN")
1*4*6*7*2*1*3*4*8*5
^W1REP("H","PRPP","MIUN","PROG")
TRH^P1PRPP
^W1REP("H","PRPP","QUERY","zewlgne zegewl ibeq , mitipq itl","CT")
0*0*0*0*0*1*1*2*0*0
^W1REP("H","PRPP","QUERY","zewlgne zegewl ibeq , mitipq itl","FLD0")
*-****-******
^W1REP("H","PRPP","QUERY","zewlgne zegewl ibeq , mitipq itl","MIUN")
1*5*6*7*2*3*3*4*8*5
^W1REP("H","PRPP","QUERY","zewlgne zegewl ibeq , mitipq itl","SIK0")
0*0*0*0*0*0*0*0*0*0
^W1REP("H","PRPP","SHP","KOD")
P1HZH
^W1REP("H","PRPP","SIK")
1*1*
^W1REP("H","PRPP","SIK0")
0*1*0*0*0*1*0*0*0*0
^W1REP("H","PRPP","US",2)
D DT^P1PRPP
^W1REP("H","PRPP","US",5)
D HZM1^P1PRPP
^W1REP("H","PRPP","US",6)
D PAR^P1PRPP
^W1REP("H","PRTH")
iz`eeyd mihixt zxikn g"ec
^W1REP("H","PRTH",0,"DEP")
dwlgn;5
^W1REP("H","PRTH",0,"DEP","FILE")
^DEP
^W1REP("H","PRTH",0,"DEP","OUT")
DEP1
^W1REP("H","PRTH",0,"DEP","SET")
0
^W1REP("H","PRTH",0,"DEP1")
dwlgn my;12H
^W1REP("H","PRTH",0,"DEP1","SET")
0
^W1REP("H","PRTH",0,"DEP1","SH")
1
^W1REP("H","PRTH",0,"KVZ")
dveaw;5
^W1REP("H","PRTH",0,"KVZ","FILE")
^PARSUG
^W1REP("H","PRTH",0,"KVZ","OUT")
KVZ1
^W1REP("H","PRTH",0,"KVZ","SET")
1
^W1REP("H","PRTH",0,"KVZ1")
dveaw xe`z;12H
^W1REP("H","PRTH",0,"KVZ1","SET")
0
^W1REP("H","PRTH",0,"KVZ1","SH")
1
^W1REP("H","PRTH",0,"PRT")
hixt cew;8
^W1REP("H","PRTH",0,"PRT","FILE")
^PAR
^W1REP("H","PRTH",0,"PRT","M2")
S PRT1=$$SHEM^P1P(PRT)
^W1REP("H","PRTH",0,"PRT","OUT")
PRT1
^W1REP("H","PRTH",0,"PRT","SET")
1
^W1REP("H","PRTH",0,"PRT1")
hixt my;16H
^W1REP("H","PRTH",0,"PRT1","SET")
0
^W1REP("H","PRTH",0,"PRT1","SH")
1
^W1REP("H","PRTH",0,"x1")
1 zenk;6,0
^W1REP("H","PRTH",0,"x2")
2 zenk;6,0
^W1REP("H","PRTH",0,"x3")
zenka yxtd;10S,0
^W1REP("H","PRTH",0,"x4")
%-a yxtd;10S,2
^W1REP("H","PRTH",0,"x5")
1 mekq;9,2
^W1REP("H","PRTH",0,"x6")
2 mekq;9,2
^W1REP("H","PRTH",0,"x7")
mekqa yxtd;10S,2
^W1REP("H","PRTH",0,"x8")
%-a yxtd;8S,2
^W1REP("H","PRTH",0,"x9")
;,
^W1REP("H","PRTH","COD")
DEP*DEP1*KVZ*KVZ1*PRT*PRT1*x1*x2*x3*x4*x5*x6*x7*x8
^W1REP("H","PRTH","CT")
1*2*0
^W1REP("H","PRTH","FLD")
DEP*KVZ*PRT*x1*x2*x3*x4*x5*x6*x7*x8
^W1REP("H","PRTH","FLD0")
**********
^W1REP("H","PRTH","GLOB1")
^VRM($J)
^W1REP("H","PRTH","GLOB2")
^VRM($J,KVZ,PRT)
^W1REP("H","PRTH","LPT")
S
^W1REP("H","PRTH","MIUN")
1*2*3
^W1REP("H","PRTH","QUERY","fkexn","CT")
2*0*0
^W1REP("H","PRTH","QUERY","fkexn","FLD0")
**-********
^W1REP("H","PRTH","QUERY","fkexn","MIUN")
1*2*3
^W1REP("H","PRTH","QUERY","fkexn","SIK0")
1*0*0
^W1REP("H","PRTH","QUERY","hxetn","CT")
1*2*0
^W1REP("H","PRTH","QUERY","hxetn","FLD0")
**********
^W1REP("H","PRTH","QUERY","hxetn","MIUN")
1*2*3
^W1REP("H","PRTH","QUERY","hxetn","SIK0")
1*1*0
^W1REP("H","PRTH","SHP","KOD")
PRTH
^W1REP("H","PRTH","SHP","PROG")
S MAS(1)=YY1,MAS(2)=MM10,MAS(3)=MM11,MAS(5)=YY2,MAS(7)=MM20,MAS(8)=MM21
^W1REP("H","PRTH","SIK")
1*1*1*0*1*1*1**
^W1REP("H","PRTH","SIK0")
1*1*0
^W1REP("H","PRTH","SIX")
S SUM(K,4)="" S:SUM(K,1) SUM(K,4)=$J(SUM(K,3)/SUM(K,1)*100,2,2) S SUM(K,8)="" I SUM(K,5) S SUM(K,8)=$J(SUM(K,7)/SUM(K,5)*100,2,2)
^W1REP("H","PRTH","US",2)
D KVZ^P1DPSV
^W1REP("H","PRTH","US",3)
D PRT^P1DPSV
^W1REP("H","SHPM")
mixvlne 'gley itl mihixt g"ec
^W1REP("H","SHPM",0,"DEP")
dwlgn;5
^W1REP("H","SHPM",0,"DEP","FILE")
^DEP
^W1REP("H","SHPM",0,"DEP","OUT")
DEP1
^W1REP("H","SHPM",0,"DEP1")
xe`z;12H
^W1REP("H","SHPM",0,"DEP1","SH")
1
^W1REP("H","SHPM",0,"MLZ")
xvln 'qn;5.
^W1REP("H","SHPM",0,"MLZ","FILE")
^NAME
^W1REP("H","SHPM",0,"MLZ","M2")
S MLZ1=$$^P1NAME(MLZ)
^W1REP("H","SHPM",0,"MLZ","OUT")
MLZ1
^W1REP("H","SHPM",0,"MLZ1")
xvln my;12H
^W1REP("H","SHPM",0,"MLZ1","SH")
1
^W1REP("H","SHPM",0,"MLZR")
xvln;9
^W1REP("H","SHPM",0,"MLZR","M2")
S MLZR1=$$^P1NAME(MLZR)
^W1REP("H","SHPM",0,"MLZR","OUT")
MLZR1
^W1REP("H","SHPM",0,"MLZR1")
xvln my;12H
^W1REP("H","SHPM",0,"MLZR1","SH")
0
^W1REP("H","SHPM",0,"PAR")
hixt;8
^W1REP("H","SHPM",0,"PAR","FILE")
^PAR
^W1REP("H","SHPM",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("H","SHPM",0,"PAR","OUT")
PAR1
^W1REP("H","SHPM",0,"PAR1")
hixt xe`z;20H
^W1REP("H","SHPM",0,"PAR1","SH")
1
^W1REP("H","SHPM",0,"SHULH")
ogley;3
^W1REP("H","SHPM",0,"SHULH","SH")
1
^W1REP("H","SHPM",0,"SUGP")
hixt beq;3
^W1REP("H","SHPM",0,"SUGP","FILE")
^PARSUG
^W1REP("H","SHPM",0,"SUGP","OUT")
SUGP1
^W1REP("H","SHPM",0,"SUGP1")
beq xe`z;10H
^W1REP("H","SHPM",0,"SUGP1","SH")
0
^W1REP("H","SHPM",0,"SUGS")
ogley beq;8
^W1REP("H","SHPM",0,"SUGS","FILE")
^SUGS
^W1REP("H","SHPM",0,"SUGS","OUT")
SUGS1
^W1REP("H","SHPM",0,"SUGS1")
xe`z;12H
^W1REP("H","SHPM",0,"SUGS1","SH")
1
^W1REP("H","SHPM",0,"x1")
zenk;7,0
^W1REP("H","SHPM",0,"x2")
dgpd iptl;9,2
^W1REP("H","SHPM",0,"x3")
dgpd;8,2
^W1REP("H","SHPM",0,"x4")
dgpd ixg`;9,2
^W1REP("H","SHPM",0,"x5")
;,
^W1REP("H","SHPM",0,"x6")
;,
^W1REP("H","SHPM","COD")
SUGS*SUGS1*MLZ*MLZ1*SHULH*DEP*DEP1*SUGP*SUGP1*PAR*PAR1*x1*x2*x3*x4
^W1REP("H","SHPM","CT")
1*2*0*2*0*0*0
^W1REP("H","SHPM","FLD")
SUGS*MLZ*SHULH*DEP*SUGP*PAR*x1*x2*x3*x4
^W1REP("H","SHPM","FLD0")
**-*-*-******
^W1REP("H","SHPM","GLOB1")
^VRM(PRTN)
^W1REP("H","SHPM","GLOB2")
^VRM(PRTN,SUGS,MLZ,SHULH,DEP,SUGP,PAR)
^W1REP("H","SHPM","LPT")
S
^W1REP("H","SHPM","MIUN")
1*2*3*2*3*3*0
^W1REP("H","SHPM","SHP","KOD")
P1DPMS
^W1REP("H","SHPM","SHP","PROG")
S MAS(5)=MEDAT,MAS(10)=ADDAT
^W1REP("H","SHPM","SIK")
1*1*1*1**
^W1REP("H","SHPM","SIK0")
1*1*0*1*0*0*0
^W1REP("H","SHPM","US",7)
D PAR^P1DPSHLM
^W1REP("H","SHPR")
ogley beq itl mihixt g"ec
^W1REP("H","SHPR",0,"DEP")
dwlgn;5
^W1REP("H","SHPR",0,"DEP","FILE")
^DEP
^W1REP("H","SHPR",0,"DEP","OUT")
DEP1
^W1REP("H","SHPR",0,"DEP1")
xe`z;12H
^W1REP("H","SHPR",0,"DEP1","SH")
1
^W1REP("H","SHPR",0,"MLZR")
xvln;9
^W1REP("H","SHPR",0,"MLZR","M2")
S MLZR1=$$^P1NAME(MLZR)
^W1REP("H","SHPR",0,"MLZR","OUT")
MLZR1
^W1REP("H","SHPR",0,"MLZR1")
xvln my;12H
^W1REP("H","SHPR",0,"MLZR1","SH")
0
^W1REP("H","SHPR",0,"PAR")
hixt;8
^W1REP("H","SHPR",0,"PAR","FILE")
^PAR
^W1REP("H","SHPR",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("H","SHPR",0,"PAR","OUT")
PAR1
^W1REP("H","SHPR",0,"PAR1")
hixt xe`z;20H
^W1REP("H","SHPR",0,"PAR1","SH")
1
^W1REP("H","SHPR",0,"SHULH")
ogley;3
^W1REP("H","SHPR",0,"SHULH","SH")
1
^W1REP("H","SHPR",0,"SUGP")
hixt beq;3
^W1REP("H","SHPR",0,"SUGP","FILE")
^PARSUG
^W1REP("H","SHPR",0,"SUGP","OUT")
SUGP1
^W1REP("H","SHPR",0,"SUGP1")
beq xe`z;10H
^W1REP("H","SHPR",0,"SUGP1","SH")
0
^W1REP("H","SHPR",0,"SUGS")
ogley beq;8
^W1REP("H","SHPR",0,"SUGS","FILE")
^SUGS
^W1REP("H","SHPR",0,"SUGS","OUT")
SUGS1
^W1REP("H","SHPR",0,"SUGS1")
xe`z;12H
^W1REP("H","SHPR",0,"SUGS1","SH")
1
^W1REP("H","SHPR",0,"x1")
zenk;5,0
^W1REP("H","SHPR",0,"x2")
dgpd iptl;10,2
^W1REP("H","SHPR",0,"x3")
hixtl dgpd;10,2
^W1REP("H","SHPR",0,"x4")
OTH dgpd;8,2
^W1REP("H","SHPR",0,"x5")
zegpd ixg`;10,2
^W1REP("H","SHPR",0,"x6")
;,
^W1REP("H","SHPR","COD")
SUGS*SUGS1*SHULH*DEP*DEP1*SUGP*SUGP1*PAR*PAR1*x1*x2*x3*x4*x5
^W1REP("H","SHPR","CT")
1*2*2*2*0*0*0
^W1REP("H","SHPR","FLD")
SUGS*SHULH*DEP*SUGP*PAR*x1*x2*x3*x4*x5
^W1REP("H","SHPR","FLD0")
*-*-*******
^W1REP("H","SHPR","GLOB1")
^VRM(PRTN)
^W1REP("H","SHPR","GLOB2")
^VRM(PRTN,SUGS,SHULH,DEP,SUGP,PAR)
^W1REP("H","SHPR","LPT")
S
^W1REP("H","SHPR","MIUN")
1*2*2*2*3*0*0
^W1REP("H","SHPR","SHP","KOD")
P1DMZPR
^W1REP("H","SHPR","SHP","PROG")
S MAS(5)=MEDAT,MAS(10)=ADDAT
^W1REP("H","SHPR","SIK")
1*1*1*1*1*
^W1REP("H","SHPR","SIK0")
1*0*1*1*0*0*0
^W1REP("H","SHPR","US",6)
D PAR^P1DPSHL
^W1REP("H","SHVREP")
`"ay ixeciy zniyx
^W1REP("H","SHVREP","GLOB1")
^|$$^%W1UCI(JB)|TMP
^W1REP("H","SUGM")
zerahn ixry dixehqid
^W1REP("H","SUGM",0,"DAT1")
jix`z;8D
^W1REP("H","SUGM",0,"DAT1","SH")
1
^W1REP("H","SUGM",0,"SUGM")
rahn beq;8
^W1REP("H","SUGM",0,"SUGM","FILE")
^P1SUGM
^W1REP("H","SUGM",0,"SUGM","M2")
D SUGM^PLMATBS
^W1REP("H","SUGM",0,"SUGM","OUT")
SUGM1
^W1REP("H","SUGM",0,"SUGM1")
beq xe`z;8H
^W1REP("H","SUGM",0,"SUGM1","SH")
1
^W1REP("H","SUGM",0,"x1")
rahn xry;8,3
^W1REP("H","SUGM",0,"x2")
;,
^W1REP("H","SUGM","COD")
DAT1*SUGM*SUGM1*x1
^W1REP("H","SUGM","CT")
2*0
^W1REP("H","SUGM","FLD")
DAT1*SUGM*x1
^W1REP("H","SUGM","GLOB1")
^P1SUGM("H")
^W1REP("H","SUGM","GLOB2")
^P1SUGM("H",DT,SUGM)
^W1REP("H","SUGM","LPT")
B
^W1REP("H","SUGM","MIUN")
1*2
^W1REP("H","SUGM","SIK")
*
^W1REP("H","SUGM","SIK0")
0*0
^W1REP("H","SUGM","US",2)
S DAT1=$$^%L1DC(DT,1)
^W1REP("H","SUGM","US",3)
D SUGM^PLMATBS
^W1REP("H","SUGP")
zeveaw itl mihixt zniyx
^W1REP("H","SUGP",0,"PAR")
hixt 'qn;8
^W1REP("H","SUGP",0,"PAR","FILE")
^PAR
^W1REP("H","SUGP",0,"PAR","M2")
D PAR1^P1DSUGP
^W1REP("H","SUGP",0,"PAR","OUT")
PAR1
^W1REP("H","SUGP",0,"PAR1")
hixt xe`z;24H
^W1REP("H","SUGP",0,"PAR1","SH")
0
^W1REP("H","SUGP",0,"SUGP")
dveaw;5
^W1REP("H","SUGP",0,"SUGP","FILE")
^PARSUG
^W1REP("H","SUGP",0,"SUGP","OUT")
SUGP1
^W1REP("H","SUGP",0,"SUGP1")
dveaw xe`z;18H
^W1REP("H","SUGP",0,"SUGP1","SH")
0
^W1REP("H","SUGP",0,"x1")
dxikn xign;10,2
^W1REP("H","SUGP",0,"x2")
;,
^W1REP("H","SUGP","COD")
SUGP*SUGP1*PAR*PAR1*x1
^W1REP("H","SUGP","CT")
2*0*
^W1REP("H","SUGP","FLD")
SUGP*PAR*x1
^W1REP("H","SUGP","FLD0")
***
^W1REP("H","SUGP","GLOB1")
^PAR
^W1REP("H","SUGP","GLOB2")
^PAR(PAR)
^W1REP("H","SUGP","LPT")
B
^W1REP("H","SUGP","MIUN")
1*2*3
^W1REP("H","SUGP","SIK")
*
^W1REP("H","SUGP","SIK0")
0*0*
^W1REP("H","SUGP","US",-1)
S x1=$$MH^P1P(PAR)
^W1REP("H","SUGP","US",1)
D PAR^P1DSUGP
^W1REP("H","TIMDLV")
migelyn zwtqd onf ly g"ec
^W1REP("H","TIMDLV",0,"DAT")
jix`z;8D
^W1REP("H","TIMDLV",0,"DAT","SET")
0
^W1REP("H","TIMDLV",0,"DAT","SH")
1
^W1REP("H","TIMDLV",0,"HZ")
dpnfd;7
^W1REP("H","TIMDLV",0,"HZ","SET")
1
^W1REP("H","TIMDLV",0,"HZ","SH")
1
^W1REP("H","TIMDLV",0,"IR")
xir;10H
^W1REP("H","TIMDLV",0,"IR","FILE")
^|$$^%W1UCI(JB)|P1IR
^W1REP("H","TIMDLV",0,"IR","SET")
0
^W1REP("H","TIMDLV",0,"IR","SH")
1
^W1REP("H","TIMDLV",0,"KTV")
zaezk;18H
^W1REP("H","TIMDLV",0,"KTV","SET")
0
^W1REP("H","TIMDLV",0,"KTV","SH")
1
^W1REP("H","TIMDLV",0,"MSL")
gily 'qn;5
^W1REP("H","TIMDLV",0,"MSL","FILE")
^|$$^%W1UCI(JB)|P1SL
^W1REP("H","TIMDLV",0,"MSL","OUT")
MSL1
^W1REP("H","TIMDLV",0,"MSL","SET")
0
^W1REP("H","TIMDLV",0,"MSL1")
gily my;12H
^W1REP("H","TIMDLV",0,"MSL1","SET")
0
^W1REP("H","TIMDLV",0,"MSL1","SH")
0
^W1REP("H","TIMDLV",0,"x1")
zepnfd 'qn;4,0
^W1REP("H","TIMDLV",0,"x2")
dpkd onf;5,0
^W1REP("H","TIMDLV",0,"x3")
gilyl dpznd onf;5,0
^W1REP("H","TIMDLV",0,"x4")
dwtqd onf;5,0
^W1REP("H","TIMDLV",0,"x5")
llek gilyl dpznd onf;5,0
^W1REP("H","TIMDLV",0,"x6")
llek dwtq` onf;5,0
^W1REP("H","TIMDLV",0,"x7")
;,
^W1REP("H","TIMDLV","COD")
DAT*MSL*MSL1*IR*HZ*KTV*x1*x2*x3*x4*x5*x6
^W1REP("H","TIMDLV","CT")
0*0*0*0*0
^W1REP("H","TIMDLV","FLD")
DAT*MSL*IR*HZ*KTV*x1*x2*x3*x4*x5*x6
^W1REP("H","TIMDLV","FLD0")
DAT*MSL*IR*HZ*KTV
^W1REP("H","TIMDLV","GLOB1")
^|$$^W3MAIN|TMP(PRTN)
^W1REP("H","TIMDLV","GLOB2")
^|$$^W3MAIN|TMP(PRTN,DT,HZ)
^W1REP("H","TIMDLV","LPT")
B
^W1REP("H","TIMDLV","MAM")
******
^W1REP("H","TIMDLV","MIUN")
1*2*3*4*5
^W1REP("H","TIMDLV","MIUN","PROG")
PREP^W4TIMDLV
^W1REP("H","TIMDLV","QUERY","mixre migily mikix`z itl","CT")
0*0*0*0*0
^W1REP("H","TIMDLV","QUERY","mixre migily mikix`z itl","FLD0")
DAT*MSL*IR*HZ*KTV
^W1REP("H","TIMDLV","QUERY","mixre migily mikix`z itl","MIUN")
1*2*3*4*5
^W1REP("H","TIMDLV","QUERY","mixre migily mikix`z itl","SIK0")
1*1*1*0*0
^W1REP("H","TIMDLV","QUERY","mixre mikix`z migily itl","CT")
0*0*0*0*0
^W1REP("H","TIMDLV","QUERY","mixre mikix`z migily itl","FLD0")
DAT*MSL*IR*HZ*KTV
^W1REP("H","TIMDLV","QUERY","mixre mikix`z migily itl","MIUN")
2*1*3*4*5
^W1REP("H","TIMDLV","QUERY","mixre mikix`z migily itl","SIK0")
1*1*1*0*0
^W1REP("H","TIMDLV","SIK")
1*1*1*1*1*1*
^W1REP("H","TIMDLV","SIK0")
1*1*1*0*0
^W1REP("H","TIMDLV","SIX")
D SUM^W4TIMDLV
^W1REP("H","TIMDLV","US",0)
S DAT=$ZD(DT,"DD.MM.YY")
^W1REP("H","TIMDLV","US",2)
S DAT=$ZD(DT,"DD.MM.YY")
^W1REP("H","TIMDLV","US",3)
D HZ^W4TIMDLV
^W1REP("H","TIPM")
mixvlnl mitih g"ec
^W1REP("H","TIPM",0,"MLZ")
xvln;5.
^W1REP("H","TIPM",0,"MLZ","FILE")
^NAME
^W1REP("H","TIPM",0,"MLZ","M2")
S MLZ1=$$^P1NAME(MLZ)
^W1REP("H","TIPM",0,"MLZ","OUT")
MLZ1
^W1REP("H","TIPM",0,"MLZ1")
xvln my;20H
^W1REP("H","TIPM",0,"MLZ1","SH")
1
^W1REP("H","TIPM",0,"TRH")
jix`z;8D
^W1REP("H","TIPM",0,"TRH","SH")
1
^W1REP("H","TIPM",0,"x1")
xky;8,2
^W1REP("H","TIPM",0,"x2")
i`xy`a tih;9,2
^W1REP("H","TIPM",0,"x3")
k"dq;8,2
^W1REP("H","TIPM",0,"x4")
;,
^W1REP("H","TIPM","COD")
MLZ*MLZ1*TRH*x1*x2*x3
^W1REP("H","TIPM","CT")
0*0
^W1REP("H","TIPM","FLD")
MLZ*TRH*x1*x2*x3
^W1REP("H","TIPM","GLOB1")
^|$$^%W1UCI(JB)|P1TIPM
^W1REP("H","TIPM","GLOB2")
^|$$^%W1UCI(JB)|P1TIPM(DT,MLZ)
^W1REP("H","TIPM","LPT")
B
^W1REP("H","TIPM","MIUN")
1*2
^W1REP("H","TIPM","SIK")
1*1*1*
^W1REP("H","TIPM","SIK0")
1*0
^W1REP("H","TIPM","US",-1)
S TRH=$$^%L1DC(TIP,1)
^W1REP("H","TIPM","US",1)
D REPTRH^P1TIPM
^W1REP("H","TIPM","US",2)
D REPMLZ^P1TIPM
^W1REP("H","TMSH")
zery itl migelyn gec
^W1REP("H","TMSH",0,"SHAA")
dry;8
^W1REP("H","TMSH",0,"SHAA","SH")
1
^W1REP("H","TMSH",0,"TRH")
jix`z;8D
^W1REP("H","TMSH",0,"TRH","SH")
1
^W1REP("H","TMSH",0,"x1")
zepnfd zenk;12,0
^W1REP("H","TMSH",0,"x2")
melyzl k"dq;12,2
^W1REP("H","TMSH",0,"x3")
;,
^W1REP("H","TMSH",0,"x4")
;,
^W1REP("H","TMSH","COD")
TRH*SHAA*x1*x2
^W1REP("H","TMSH","CT")
0*0
^W1REP("H","TMSH","FLD")
TRH*SHAA*x1*x2
^W1REP("H","TMSH","FLD0")

^W1REP("H","TMSH","GLOB1")
^P1TMI
^W1REP("H","TMSH","GLOB2")
^P1TMI(DT,TM)
^W1REP("H","TMSH","LPT")
B
^W1REP("H","TMSH","MIUN")
1*2
^W1REP("H","TMSH","QUERY","zery itl fkexn migelyn g""ec","CT")
0*0
^W1REP("H","TMSH","QUERY","zery itl fkexn migelyn g""ec","FLD0")
-***
^W1REP("H","TMSH","QUERY","zery itl fkexn migelyn g""ec","MIUN")
1*1
^W1REP("H","TMSH","QUERY","zery itl fkexn migelyn g""ec","SIK0")
1*0
^W1REP("H","TMSH","QUERY","zerye migix`z itl fkexn migelyn g""ec","CT")
0*0
^W1REP("H","TMSH","QUERY","zerye migix`z itl fkexn migelyn g""ec","FLD0")

^W1REP("H","TMSH","QUERY","zerye migix`z itl fkexn migelyn g""ec","MIUN")
1*2
^W1REP("H","TMSH","QUERY","zerye migix`z itl fkexn migelyn g""ec","SIK0")
1*0
^W1REP("H","TMSH","SIK")
1*1**
^W1REP("H","TMSH","SIK0")
1*0
^W1REP("H","TMSH","US",-1)
D DT^P1DTMSH
^W1REP("H","TMSH","US",1)
D DT^P1DTMSH
^W1REP("H","TMSH","US",2)
D SHAA^P1DTMSH
^W1REP("H","TPDH")
mitih aeyig g"ec
^W1REP("H","TPDH",0,"MISHM")
zxnyn;5
^W1REP("H","TPDH",0,"MISHM","SH")
1
^W1REP("H","TPDH",0,"OV")
xtqn;5.
^W1REP("H","TPDH",0,"OV","FILE")
^NAME
^W1REP("H","TPDH",0,"OV","M2")
S OV1=$$^P1NAME(OV)
^W1REP("H","TPDH",0,"OV","OUT")
OV1
^W1REP("H","TPDH",0,"OV1")
caer my;12H
^W1REP("H","TPDH",0,"OV1","SH")
1
^W1REP("H","TPDH",0,"TRH")
jix`z;8D
^W1REP("H","TPDH",0,"TRH","SH")
1
^W1REP("H","TPDH",0,"x1")
tih;8,2
^W1REP("H","TPDH",0,"x2")
zexy inc;8,2
^W1REP("H","TPDH",0,"x3")
zery;8,2
^W1REP("H","TPDH",0,"x4")
ehp;8,2
^W1REP("H","TPDH",0,"x5")
zxekyn;8,2
^W1REP("H","TPDH",0,"x6")
dnlyd;8,2
^W1REP("H","TPDH",0,"x7")
dtewa cwted;8,2
^W1REP("H","TPDH",0,"x8")
;,
^W1REP("H","TPDH","COD")
OV*OV1*TRH*MISHM*x1*x2*x3*x4*x5*x6*x7
^W1REP("H","TPDH","CT")
1*2*0
^W1REP("H","TPDH","FLD")
OV*TRH*MISHM*x1*x2*x3*x4*x5*x6*x7
^W1REP("H","TPDH","FLD0")

^W1REP("H","TPDH","GLOB1")
^TEMP($P)
^W1REP("H","TPDH","GLOB2")
^TEMP($P,I)
^W1REP("H","TPDH","LPT")
B
^W1REP("H","TPDH","MIUN")
1*2*3
^W1REP("H","TPDH","MIUN","PROG")
PREP^P1TIPDOH
^W1REP("H","TPDH","QUERY","fkexn g""ec","CT")
2*2*0
^W1REP("H","TPDH","QUERY","fkexn g""ec","FLD0")
*-*-*******
^W1REP("H","TPDH","QUERY","fkexn g""ec","MIUN")
1*2*3
^W1REP("H","TPDH","QUERY","fkexn g""ec","SIK0")
1*0*0
^W1REP("H","TPDH","QUERY","micaer itl mikix`z g""ec","CT")
2*1*0
^W1REP("H","TPDH","QUERY","micaer itl mikix`z g""ec","FLD0")

^W1REP("H","TPDH","QUERY","micaer itl mikix`z g""ec","MIUN")
2*1*3
^W1REP("H","TPDH","QUERY","micaer itl mikix`z g""ec","SIK0")
0*0*0
^W1REP("H","TPDH","QUERY","mikix`z itl micaer g""ec","CT")
1*2*0
^W1REP("H","TPDH","QUERY","mikix`z itl micaer g""ec","FLD0")

^W1REP("H","TPDH","QUERY","mikix`z itl micaer g""ec","MIUN")
1*2*3
^W1REP("H","TPDH","QUERY","mikix`z itl micaer g""ec","SIK0")
1*0*0
^W1REP("H","TPDH","SIK")
1*1*1*1*1*1*1*
^W1REP("H","TPDH","SIK0")
1*0*0
^W1REP("H","TPDH","US",2)
D FRM^P1TIPDOH
^W1REP("H","TRRD")
excey `l oiicry  mihixt zniyx
^W1REP("H","TRRD",0,"MRK")
fkxn 'qn;4
^W1REP("H","TRRD",0,"MRK","FILE")
^PARSEND
^W1REP("H","TRRD",0,"MRK","M2")
D MRK^P1TR
^W1REP("H","TRRD",0,"MRK","OUT")
MRK1
^W1REP("H","TRRD",0,"MRK1")
fkxn my;16H
^W1REP("H","TRRD",0,"MRK1","SH")
1
^W1REP("H","TRRD",0,"PAR")
hixt 'qn;8
^W1REP("H","TRRD",0,"PAR","FILE")
^PAR
^W1REP("H","TRRD",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("H","TRRD",0,"PAR","OUT")
PAR1
^W1REP("H","TRRD",0,"PAR1")
hixt xe`z;20H
^W1REP("H","TRRD",0,"PAR1","SH")
1
^W1REP("H","TRRD",0,"ZMAN")
dpkd onf;14
^W1REP("H","TRRD",0,"ZMAN","SH")
1
^W1REP("H","TRRD",0,"x1")
xign;8,2
^W1REP("H","TRRD",0,"x2")
;,
^W1REP("H","TRRD","COD")
MRK*MRK1*PAR*PAR1*x1
^W1REP("H","TRRD","CT")
2*0*0
^W1REP("H","TRRD","FLD")
MRK*PAR*x1
^W1REP("H","TRRD","GLOB1")
^PARSEND
^W1REP("H","TRRD","GLOB2")
^PARSEND(MRK,PAR)
^W1REP("H","TRRD","LPT")
B
^W1REP("H","TRRD","MIUN")
1*2*3
^W1REP("H","TRRD","SHP","KOD")
TRRD
^W1REP("H","TRRD","SHP","PROG")
N A S A=$G(^PARSEND) I A S MAS(5)=$$^%L1DC(A,1)_" "_$$T^%L1TIME($P(A,",",2))
^W1REP("H","TRRD","SIK")
*
^W1REP("H","TRRD","SIK0")
0*0*0
^W1REP("H","TRRD","US",1)
D ZMAN^P1TR
^W1REP("H","TRRD","US",2)
D PAR^P1TR
^W1REP("H","TRRL")
excey `l oiicry  zegewl zniyx
^W1REP("H","TRRL",0,"LKH")
gewl 'qn;10
^W1REP("H","TRRL",0,"LKH","FILE")
^LKH
^W1REP("H","TRRL",0,"LKH","OUT")
LKH1
^W1REP("H","TRRL",0,"LKH1")
gewl my;30H
^W1REP("H","TRRL",0,"LKH1","SH")
1
^W1REP("H","TRRL",0,"MRK")
fkxn 'qn;4
^W1REP("H","TRRL",0,"MRK","FILE")
^LKHSEND
^W1REP("H","TRRL",0,"MRK","M2")
D MRK^P1TR
^W1REP("H","TRRL",0,"MRK","OUT")
MRK1
^W1REP("H","TRRL",0,"MRK1")
fkxn my;16H
^W1REP("H","TRRL",0,"MRK1","SH")
1
^W1REP("H","TRRL",0,"PAR")
hixt 'qn;8
^W1REP("H","TRRL",0,"PAR","FILE")
^PAR
^W1REP("H","TRRL",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("H","TRRL",0,"PAR","OUT")
PAR1
^W1REP("H","TRRL",0,"PAR1")
hixt xe`z;20H
^W1REP("H","TRRL",0,"PAR1","SH")
1
^W1REP("H","TRRL",0,"ZMAN")
dpkd onf;14
^W1REP("H","TRRL",0,"ZMAN","SH")
1
^W1REP("H","TRRL",0,"x1")
xign;8,2
^W1REP("H","TRRL",0,"x2")
;,
^W1REP("H","TRRL","COD")
MRK*MRK1*LKH*LKH1
^W1REP("H","TRRL","CT")
2*0*0
^W1REP("H","TRRL","FLD")
MRK*LKH
^W1REP("H","TRRL","GLOB1")
^LKHSEND
^W1REP("H","TRRL","GLOB2")
^LKHSEND(MRK,LKH)
^W1REP("H","TRRL","LPT")
B
^W1REP("H","TRRL","MIUN")
1*2*3
^W1REP("H","TRRL","SHP","KOD")
TRRL
^W1REP("H","TRRL","SHP","PROG")
N A S A=$G(^LKHSEND) I A S MAS(5)=$$^%L1DC(A,1)_" "_$$T^%L1TIME($P(A,",",2))
^W1REP("H","TRRL","SIK")
*
^W1REP("H","TRRL","SIK0")
0*0*0
^W1REP("H","TRRL","US",-1)
D ZMAN^P1TR
^W1REP("H","TRRL","US",1)
D ZMAN^P1TR
^W1REP("H","TRRM")
excey `l oiicry zerced zniyx
^W1REP("H","TRRM",0,"DAT")
oekcr jix`z;11D
^W1REP("H","TRRM",0,"DAT","SH")
0
^W1REP("H","TRRM",0,"MRK")
fkxn 'qn;4
^W1REP("H","TRRM",0,"MRK","FILE")
^PARSEND
^W1REP("H","TRRM",0,"MRK","M2")
D MRK^P1TR
^W1REP("H","TRRM",0,"MRK","OUT")
MRK1
^W1REP("H","TRRM",0,"MRK1")
fkxn my;16H
^W1REP("H","TRRM",0,"MRK1","SH")
1
^W1REP("H","TRRM",0,"MSG")
drced cew;9
^W1REP("H","TRRM",0,"MSG","FILE")
^SC
^W1REP("H","TRRM",0,"MSG","M2")
D MSG^P1TR
^W1REP("H","TRRM",0,"MSG","OUT")
MSG1
^W1REP("H","TRRM",0,"MSG1")
drced xe`z;22H
^W1REP("H","TRRM",0,"MSG1","SH")
1
^W1REP("H","TRRM",0,"PAR")
hixt 'qn;8
^W1REP("H","TRRM",0,"PAR","FILE")
^PAR
^W1REP("H","TRRM",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("H","TRRM",0,"PAR","OUT")
PAR1
^W1REP("H","TRRM",0,"PAR1")
hixt xe`z;20H
^W1REP("H","TRRM",0,"PAR1","SH")
1
^W1REP("H","TRRM",0,"ZMAN")
dpkd onf;14
^W1REP("H","TRRM",0,"ZMAN","SH")
1
^W1REP("H","TRRM",0,"x1")
xign;8,2
^W1REP("H","TRRM",0,"x2")
;,
^W1REP("H","TRRM","COD")
MRK*MRK1*MSG*MSG1*DAT
^W1REP("H","TRRM","CT")
2*0*0
^W1REP("H","TRRM","FLD")
MRK*MSG*DAT
^W1REP("H","TRRM","GLOB1")
^MSGSEND
^W1REP("H","TRRM","GLOB2")
^MSGSEND(MRK,MSG)
^W1REP("H","TRRM","LPT")
B
^W1REP("H","TRRM","MIUN")
1*2*3
^W1REP("H","TRRM","SHP","KOD")
TRRD
^W1REP("H","TRRM","SHP","PROG")
N A S A=$G(^PARSEND) I A S MAS(5)=$$^%L1DC(A,1)_" "_$$T^%L1TIME($P(A,",",2))
^W1REP("H","TRRM","SIK")
*
^W1REP("H","TRRM","SIK0")
0*0*0
^W1REP("H","TRRM","US",1)
S MRK1=$G(^MRKZ(MRK))
^W1REP("H","TRRM","US",2)
D MSG^P1TR
^W1REP("H","W3DPAR")
mihixt zxikn g"ec
^W1REP("H","W3DPAR",0,"IR")
xir;12H
^W1REP("H","W3DPAR",0,"IR","FILE")
^|$$^W3MAIN|VRMIR(JB)
^W1REP("H","W3DPAR",0,"IR","SET")
1
^W1REP("H","W3DPAR",0,"IR","SH")
1
^W1REP("H","W3DPAR",0,"IR1")
;0
^W1REP("H","W3DPAR",0,"IR1","SET")
0
^W1REP("H","W3DPAR",0,"IR1","SH")
1
^W1REP("H","W3DPAR",0,"LKH")
gewl 'qn;10
^W1REP("H","W3DPAR",0,"LKH","FILE")
^|$$^W3MAIN|VRMLKH(JB)
^W1REP("H","W3DPAR",0,"LKH","M2")
D LKH1^W3DPAR
^W1REP("H","W3DPAR",0,"LKH","OUT")
LKH1
^W1REP("H","W3DPAR",0,"LKH","SET")
1
^W1REP("H","W3DPAR",0,"LKH1")
gewl my;20H
^W1REP("H","W3DPAR",0,"LKH1","SET")
0
^W1REP("H","W3DPAR",0,"LKH1","SH")
1
^W1REP("H","W3DPAR",0,"ORD")
dpnfd 'qn;9
^W1REP("H","W3DPAR",0,"ORD","SET")
1
^W1REP("H","W3DPAR",0,"ORD","SH")
1
^W1REP("H","W3DPAR",0,"PAR")
hixt 'qn;8
^W1REP("H","W3DPAR",0,"PAR","FILE")
^|$$^W3MAIN|VRMPAR(JB)
^W1REP("H","W3DPAR",0,"PAR","M2")
S PAR1=$G(^|$$^W3MAIN|VRMPAR(JB,PAR))
^W1REP("H","W3DPAR",0,"PAR","OUT")
PAR1
^W1REP("H","W3DPAR",0,"PAR","SET")
1
^W1REP("H","W3DPAR",0,"PAR1")
hixt my;20H
^W1REP("H","W3DPAR",0,"PAR1","SET")
0
^W1REP("H","W3DPAR",0,"PAR1","SH")
1
^W1REP("H","W3DPAR",0,"REST")
dcrqn 'qn;6
^W1REP("H","W3DPAR",0,"REST","M2")
S REST1=$$MSD^W3R(REST)
^W1REP("H","W3DPAR",0,"REST","OUT")
REST1
^W1REP("H","W3DPAR",0,"REST","SET")
1
^W1REP("H","W3DPAR",0,"REST1")
dcrqn my;20H
^W1REP("H","W3DPAR",0,"REST1","SET")
0
^W1REP("H","W3DPAR",0,"REST1","SH")
1
^W1REP("H","W3DPAR",0,"TRH")
jix`z;8D
^W1REP("H","W3DPAR",0,"TRH","SET")
0
^W1REP("H","W3DPAR",0,"TRH","SH")
1
^W1REP("H","W3DPAR",0,"x1")
zenk;7,0
^W1REP("H","W3DPAR",0,"x2")
mekq;8,2
^W1REP("H","W3DPAR",0,"x3")
oexg` xign;6,2
^W1REP("H","W3DPAR",0,"x4")
;,
^W1REP("H","W3DPAR","COD")
TRH*REST*REST1*IR*LKH*LKH1*ORD*PAR*PAR1*x1*x2*x3
^W1REP("H","W3DPAR","CT")
*0****0***
^W1REP("H","W3DPAR","FLD")
TRH*REST*IR*LKH*ORD*PAR*x1*x2*x3
^W1REP("H","W3DPAR","FLD0")
-**-*-*-****
^W1REP("H","W3DPAR","GLOB1")
^|$$^W3MAIN|VRM(PRTN)
^W1REP("H","W3DPAR","GLOB2")
^|$$^W3MAIN|VRM(PRTN,DT,REST,IR,LKH,ORD,PAR)
^W1REP("H","W3DPAR","LPT")
B
^W1REP("H","W3DPAR","MAM")
*1**
^W1REP("H","W3DPAR","MIUN")
*1****2***
^W1REP("H","W3DPAR","QUERY","fkexn iztewz g""ec","CT")
*****0*0**
^W1REP("H","W3DPAR","QUERY","fkexn iztewz g""ec","FLD0")
-*-*-*-*-****
^W1REP("H","W3DPAR","QUERY","fkexn iztewz g""ec","MIUN")
********
^W1REP("H","W3DPAR","QUERY","fkexn iztewz g""ec","SIK0")
*****0*0**
^W1REP("H","W3DPAR","QUERY","fkexn mikix`z itl g""ec","CT")
0*****0*0**
^W1REP("H","W3DPAR","QUERY","fkexn mikix`z itl g""ec","FLD0")
*-*-*-*-****
^W1REP("H","W3DPAR","QUERY","fkexn mikix`z itl g""ec","MIUN")
1*****2***
^W1REP("H","W3DPAR","QUERY","fkexn mikix`z itl g""ec","SIK0")
1*****0*0**
^W1REP("H","W3DPAR","QUERY","iztewz zecrqn itl g""ec","CT")
*0****0***
^W1REP("H","W3DPAR","QUERY","iztewz zecrqn itl g""ec","FLD0")
-**-*-*-****
^W1REP("H","W3DPAR","QUERY","iztewz zecrqn itl g""ec","MIUN")
*1****2***
^W1REP("H","W3DPAR","QUERY","iztewz zecrqn itl g""ec","SIK0")
*1****0*0**
^W1REP("H","W3DPAR","QUERY","mikix`ze zecrqn itl g""ec","CT")
0*0****0*0**
^W1REP("H","W3DPAR","QUERY","mikix`ze zecrqn itl g""ec","FLD0")
**-*-*-****
^W1REP("H","W3DPAR","QUERY","mikix`ze zecrqn itl g""ec","MIUN")
2*1****3***
^W1REP("H","W3DPAR","QUERY","mikix`ze zecrqn itl g""ec","SIK0")
1*1****0*0**
^W1REP("H","W3DPAR","QUERY","zecrqne mikix`z itl g""ec","CT")
0*0****0*0**
^W1REP("H","W3DPAR","QUERY","zecrqne mikix`z itl g""ec","FLD0")
**-*-*-****
^W1REP("H","W3DPAR","QUERY","zecrqne mikix`z itl g""ec","MIUN")
1*2****3***
^W1REP("H","W3DPAR","QUERY","zecrqne mikix`z itl g""ec","SIK0")
1*1****0*0**
^W1REP("H","W3DPAR","QUERY","zegewle mixr zecrqn mikix`z itl hxetn g""ec","CT")
0*0*0*0*0
^W1REP("H","W3DPAR","QUERY","zegewle mixr zecrqn mikix`z itl hxetn g""ec","FLD0")
TRH*REST*IR*LKH*PAR
^W1REP("H","W3DPAR","QUERY","zegewle mixr zecrqn mikix`z itl hxetn g""ec","MIUN")
1*2*3*4*5
^W1REP("H","W3DPAR","QUERY","zegewle mixr zecrqn mikix`z itl hxetn g""ec","SIK0")
1*1*1*1*0
^W1REP("H","W3DPAR","QUERY","zepnfde mikix`z zecrqn itl g""ec","CT")
0*0***0****
^W1REP("H","W3DPAR","QUERY","zepnfde mikix`z zecrqn itl g""ec","FLD0")
**-*-*****
^W1REP("H","W3DPAR","QUERY","zepnfde mikix`z zecrqn itl g""ec","MIUN")
2*1***3****
^W1REP("H","W3DPAR","QUERY","zepnfde mikix`z zecrqn itl g""ec","SIK0")
1*1***0*0***
^W1REP("H","W3DPAR","SIK")
1*1**
^W1REP("H","W3DPAR","SIK0")
*1****0*0**
^W1REP("H","W3DPAR","US",2)
D DAT^W3DPAR
^W1REP("H","W3DPAR","US",3)
D REST^W3DPAR
^W1REP("H","W3DPAR","US",4)
D IR^W3DPAR
^W1REP("H","W3DPAR","US",5)
D LKH^W3DPAR
^W1REP("H","W3DPAR","US",7)
D PAR^W3DPAR
^W1REP("H","W4BIT")
mihixt milehia g"ec
^W1REP("H","W4BIT",0,"HB")
zipeayg;8
^W1REP("H","W4BIT",0,"HZM")
dpnfd;7
^W1REP("H","W4BIT",0,"HZM","SET")
1
^W1REP("H","W4BIT",0,"HZM","SH")
1
^W1REP("H","W4BIT",0,"LKH")
gewl 'qn;10
^W1REP("H","W4BIT",0,"LKH","FILE")
^LKH
^W1REP("H","W4BIT",0,"LKH","OUT")
LKH1
^W1REP("H","W4BIT",0,"LKH1")
gewl my;20H
^W1REP("H","W4BIT",0,"LKHN")
gewl 'qn;11
^W1REP("H","W4BIT",0,"LKHN","FILE")
^LKH
^W1REP("H","W4BIT",0,"LKHN","OUT")
LKHN1
^W1REP("H","W4BIT",0,"LKHN","SET")
1
^W1REP("H","W4BIT",0,"LKHN1")
gewl my;14H
^W1REP("H","W4BIT",0,"LKHN1","SET")
0
^W1REP("H","W4BIT",0,"LKHN1","SH")
1
^W1REP("H","W4BIT",0,"NAME")
gewl my;12H
^W1REP("H","W4BIT",0,"NAME","SH")
1
^W1REP("H","W4BIT",0,"NCAB")
zipeayg;6
^W1REP("H","W4BIT",0,"NCAB","SH")
0
^W1REP("H","W4BIT",0,"NMB")
gewl xtqn;10
^W1REP("H","W4BIT",0,"NMB","FILE")
^LKH
^W1REP("H","W4BIT",0,"NMB","OUT")
NAME
^W1REP("H","W4BIT",0,"PAR")
hixt 'qn;8
^W1REP("H","W4BIT",0,"PAR","FILE")
^|$$^%W1UCI(JB)|PAR
^W1REP("H","W4BIT",0,"PAR","M2")
S PAR1=$$SHEM^W4P(PAR)
^W1REP("H","W4BIT",0,"PAR","OUT")
PAR1
^W1REP("H","W4BIT",0,"PAR","SET")
1
^W1REP("H","W4BIT",0,"PAR1")
hixt xe`z;16H
^W1REP("H","W4BIT",0,"PAR1","SET")
0
^W1REP("H","W4BIT",0,"PAR1","SH")
1
^W1REP("H","W4BIT",0,"PSL")
gily cew;3
^W1REP("H","W4BIT",0,"PSL","FILE")
^P1SL
^W1REP("H","W4BIT",0,"PSL","OUT")
PSL1
^W1REP("H","W4BIT",0,"PSL1")
gily my;10H
^W1REP("H","W4BIT",0,"PSL1","SH")
1
^W1REP("H","W4BIT",0,"SHAA")
dryl;5
^W1REP("H","W4BIT",0,"SHAA","SET")
1
^W1REP("H","W4BIT",0,"SHAA","SH")
1
^W1REP("H","W4BIT",0,"SL")
gily cew;5
^W1REP("H","W4BIT",0,"SL","FILE")
^P1SL
^W1REP("H","W4BIT",0,"SL","OUT")
SL1
^W1REP("H","W4BIT",0,"SL1")
gily my;12H
^W1REP("H","W4BIT",0,"SUGL")
zegewl zveaw;8
^W1REP("H","W4BIT",0,"SUGL","FILE")
^SUGL
^W1REP("H","W4BIT",0,"SUGL","OUT")
SUGL1
^W1REP("H","W4BIT",0,"SUGL","SET")
1
^W1REP("H","W4BIT",0,"SUGL1")
dveaw my;12H
^W1REP("H","W4BIT",0,"SUGL1","SET")
0
^W1REP("H","W4BIT",0,"SUGL1","SH")
1
^W1REP("H","W4BIT",0,"SUGT")
melyz beq;5
^W1REP("H","W4BIT",0,"SUGT","SH")
1
^W1REP("H","W4BIT",0,"TRH")
jix`z;8D
^W1REP("H","W4BIT",0,"TRH","M2")
S TRH=$$^%L1DC(DT,1)
^W1REP("H","W4BIT",0,"TRH","SET")
0
^W1REP("H","W4BIT",0,"TRH","SH")
1
^W1REP("H","W4BIT",0,"TS")
melyzl;8
^W1REP("H","W4BIT",0,"TSHL")
melyzl;8
^W1REP("H","W4BIT",0,"TSHL","OUT")
TSHL
^W1REP("H","W4BIT",0,"x1")
lhea;4,0
^W1REP("H","W4BIT",0,"x2")
mekqa;8,2
^W1REP("H","W4BIT",0,"x3")
;,
^W1REP("H","W4BIT",0,"x4")
dgpd ixg`;8,2
^W1REP("H","W4BIT",0,"x5")
;,
^W1REP("H","W4BIT","COD")
TRH*SHAA*HZM*PAR*PAR1*x1*x2
^W1REP("H","W4BIT","CT")
0*0*0*0*0*0
^W1REP("H","W4BIT","FLD")
TRH*SHAA*HZM*PAR*x1*x2
^W1REP("H","W4BIT","FLD0")
*****
^W1REP("H","W4BIT","GLOB1")
^|$$^%W1UCI(JB)|VRM(PRTN)
^W1REP("H","W4BIT","GLOB2")
^|$$^%W1UCI(JB)|VRM(PRTN,DT,SHAA,HZM,PAR)
^W1REP("H","W4BIT","LPT")
B
^W1REP("H","W4BIT","MIUN")
2*4*3*1*0*0
^W1REP("H","W4BIT","MIUN","PROG")
TRH^W4DPBIT
^W1REP("H","W4BIT","QUERY","gahndn e`vi `ly mihixt itl fkexn","CT")
0*0*0*0*0*0
^W1REP("H","W4BIT","QUERY","gahndn e`vi `ly mihixt itl fkexn","FLD0")
*-*-***
^W1REP("H","W4BIT","QUERY","gahndn e`vi `ly mihixt itl fkexn","MIUN")
1*3*1*2*0*0
^W1REP("H","W4BIT","QUERY","gahndn e`vi `ly mihixt itl fkexn","SIK0")
1*0*0*0*0*0
^W1REP("H","W4BIT","QUERY","gahndn e`vi `ly mihixt itl hxetn","CT")
0*0*0*0*0*0
^W1REP("H","W4BIT","QUERY","gahndn e`vi `ly mihixt itl hxetn","FLD0")
*****
^W1REP("H","W4BIT","QUERY","gahndn e`vi `ly mihixt itl hxetn","MIUN")
2*4*3*1*0*0
^W1REP("H","W4BIT","QUERY","gahndn e`vi `ly mihixt itl hxetn","SIK0")
0*0*0*1*0*0
^W1REP("H","W4BIT","QUERY","gahndn e`viy mihixt itl fkexn","CT")
0*0*0*0*0*0
^W1REP("H","W4BIT","QUERY","gahndn e`viy mihixt itl fkexn","FLD0")
*-*-***
^W1REP("H","W4BIT","QUERY","gahndn e`viy mihixt itl fkexn","MIUN")
1*3*1*2*0*0
^W1REP("H","W4BIT","QUERY","gahndn e`viy mihixt itl fkexn","SIK0")
1*0*0*0*0*0
^W1REP("H","W4BIT","QUERY","gahndn e`viy mihixt itl hxetn","CT")
0*0*0*0*0*0
^W1REP("H","W4BIT","QUERY","gahndn e`viy mihixt itl hxetn","FLD0")
*****
^W1REP("H","W4BIT","QUERY","gahndn e`viy mihixt itl hxetn","MIUN")
2*4*3*1*0*0
^W1REP("H","W4BIT","QUERY","gahndn e`viy mihixt itl hxetn","SIK0")
0*0*0*1*0*0
^W1REP("H","W4BIT","QUERY","milehiad lk itl fkexn","CT")
0*0*0*0*0*0
^W1REP("H","W4BIT","QUERY","milehiad lk itl fkexn","FLD0")
*-*-***
^W1REP("H","W4BIT","QUERY","milehiad lk itl fkexn","MIUN")
1*3*1*2*0*0
^W1REP("H","W4BIT","QUERY","milehiad lk itl fkexn","SIK0")
1*0*0*0*0*0
^W1REP("H","W4BIT","QUERY","milehiad lk itl hxetn","CT")
0*0*0*0*0*0
^W1REP("H","W4BIT","QUERY","milehiad lk itl hxetn","FLD0")
*-*-***
^W1REP("H","W4BIT","QUERY","milehiad lk itl hxetn","MIUN")
2*4*3*1*0*0
^W1REP("H","W4BIT","QUERY","milehiad lk itl hxetn","SIK0")
0*0*0*1*0*0
^W1REP("H","W4BIT","SHP","KOD")
P1HZH
^W1REP("H","W4BIT","SHP","PROG")
S MAS(5)="zepnfd itl mihixt g""ec"
^W1REP("H","W4BIT","SIK")
1*1*
^W1REP("H","W4BIT","SIK0")
0*0*0*1*0*0
^W1REP("H","W4BIT","US",2)
S TRH=$$^%L1DC(DT,1)
^W1REP("H","W4BIT","US",5)
D PAR^W4DPBIT
^W1REP("H","W4BIT","US",7)
D PAR^W4PRHZ
^W1REP("H","W4BITS")
zeaiq itl mihixt milehia g"ec
^W1REP("H","W4BITS",0,"EXIT")
d`ivi cew ;8
^W1REP("H","W4BITS",0,"EXIT","FILE")
^|$$^%W1UCI(JB)|W4EX2K
^W1REP("H","W4BITS",0,"EXIT","OUT")
EXIT1
^W1REP("H","W4BITS",0,"EXIT","SET")
0
^W1REP("H","W4BITS",0,"EXIT1")
gahnn d`ivi;8H
^W1REP("H","W4BITS",0,"EXIT1","SET")
0
^W1REP("H","W4BITS",0,"EXIT1","SH")
1
^W1REP("H","W4BITS",0,"HZM")
dpnfd;7
^W1REP("H","W4BITS",0,"HZM","SET")
0
^W1REP("H","W4BITS",0,"HZM","SH")
1
^W1REP("H","W4BITS",0,"MLZR")
xvln;5
^W1REP("H","W4BITS",0,"MLZR","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","W4BITS",0,"MLZR","M2")
S MLZR1=$$^W4NAME(MLZR)
^W1REP("H","W4BITS",0,"MLZR","OUT")
MLZR1
^W1REP("H","W4BITS",0,"MLZR","SET")
0
^W1REP("H","W4BITS",0,"MLZR1")
xvln my;10H
^W1REP("H","W4BITS",0,"MLZR1","SET")
0
^W1REP("H","W4BITS",0,"MLZR1","SH")
1
^W1REP("H","W4BITS",0,"PAR")
hixt 'qn;8
^W1REP("H","W4BITS",0,"PAR","FILE")
^|$$^%W1UCI(JB)|PAR
^W1REP("H","W4BITS",0,"PAR","M2")
I $G(PAR) S PAR1=$$SHEM^W4P(PAR)
^W1REP("H","W4BITS",0,"PAR","OUT")
PAR1
^W1REP("H","W4BITS",0,"PAR","SET")
0
^W1REP("H","W4BITS",0,"PAR1")
hixt xe`z;16H
^W1REP("H","W4BITS",0,"PAR1","SET")
0
^W1REP("H","W4BITS",0,"PAR1","SH")
1
^W1REP("H","W4BITS",0,"SHAA")
dryl;5
^W1REP("H","W4BITS",0,"SHAA","SET")
0
^W1REP("H","W4BITS",0,"SHAA","SH")
1
^W1REP("H","W4BITS",0,"SIBA")
daiq cew;4
^W1REP("H","W4BITS",0,"SIBA","FILE")
^|$$^%W1UCI(JB)|P1SBIT
^W1REP("H","W4BITS",0,"SIBA","SET")
0
^W1REP("H","W4BITS",0,"SIBA","SH")
1
^W1REP("H","W4BITS",0,"SIBA1")
daiq xe`z;24H
^W1REP("H","W4BITS",0,"SIBA1","SET")
0
^W1REP("H","W4BITS",0,"SIBA1","SH")
0
^W1REP("H","W4BITS",0,"TRH")
jix`z;8D
^W1REP("H","W4BITS",0,"TRH","SET")
0
^W1REP("H","W4BITS",0,"TRH","SH")
1
^W1REP("H","W4BITS",0,"WHODEL")
lhia in;7
^W1REP("H","W4BITS",0,"WHODEL","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","W4BITS",0,"WHODEL","M2")
S WHODEL1=$$^W4NAME(WHODEL)
^W1REP("H","W4BITS",0,"WHODEL","OUT")
WHODEL1
^W1REP("H","W4BITS",0,"WHODEL","SET")
0
^W1REP("H","W4BITS",0,"WHODEL1")
my;12H
^W1REP("H","W4BITS",0,"WHODEL1","SET")
0
^W1REP("H","W4BITS",0,"WHODEL1","SH")
1
^W1REP("H","W4BITS",0,"x1")
lhea;4,0
^W1REP("H","W4BITS",0,"x2")
mekqa;8,2
^W1REP("H","W4BITS",0,"x3")
;,
^W1REP("H","W4BITS","COD")
SIBA*SIBA1*EXIT*EXIT1*WHODEL*WHODEL1*TRH*SHAA*HZM*PAR*PAR1*x1*x2
^W1REP("H","W4BITS","CT")
2*2*0*1****0**
^W1REP("H","W4BITS","FLD")
SIBA*SIBA1*EXIT*WHODEL*TRH*SHAA*HZM*PAR*x1*x2
^W1REP("H","W4BITS","FLD0")
****-*-*-***
^W1REP("H","W4BITS","GLOB1")
^|$$^%W1UCI(JB)|VRM(PRTN)
^W1REP("H","W4BITS","GLOB2")
^|$$^%W1UCI(JB)|VRM(PRTN,SIBA,SIBA1,EXIT,WHODEL,DT,SHAA,HZM,PAR)
^W1REP("H","W4BITS","LPT")
B
^W1REP("H","W4BITS","MIUN")
2*3*4*1****5**
^W1REP("H","W4BITS","MIUN","PROG")
TRH^W4DPBITS
^W1REP("H","W4BITS","QUERY","fkexn mihixt itl zeaiq","CT")
2*2*0*****0**
^W1REP("H","W4BITS","QUERY","fkexn mihixt itl zeaiq","FLD0")
***-*-*-*-***
^W1REP("H","W4BITS","QUERY","fkexn mihixt itl zeaiq","MIUN")
1*2*3*****4**
^W1REP("H","W4BITS","QUERY","fkexn mihixt itl zeaiq","SIK0")
1*1*0*****0**
^W1REP("H","W4BITS","QUERY","fkexn zeaiq itl mixvln","CT")
2*2*0*1****0**
^W1REP("H","W4BITS","QUERY","fkexn zeaiq itl mixvln","FLD0")
****-*-*-***
^W1REP("H","W4BITS","QUERY","fkexn zeaiq itl mixvln","MIUN")
2*3*4*1****5**
^W1REP("H","W4BITS","QUERY","fkexn zeaiq itl mixvln","SIK0")
1*1*0*1****0**
^W1REP("H","W4BITS","QUERY","hxetn mihixt itl zeaiq","CT")
2*2*0*0*0*0*0*0**
^W1REP("H","W4BITS","QUERY","hxetn mihixt itl zeaiq","FLD0")
*********
^W1REP("H","W4BITS","QUERY","hxetn mihixt itl zeaiq","MIUN")
1*2*7*5*3*6*4*8**
^W1REP("H","W4BITS","QUERY","hxetn mihixt itl zeaiq","SIK0")
1*0*0*0*1*0*0*0**
^W1REP("H","W4BITS","QUERY","hxetn zeaiq itl mixvln","CT")
2*2*0*1*0*0*0*0**
^W1REP("H","W4BITS","QUERY","hxetn zeaiq itl mixvln","FLD0")
*********
^W1REP("H","W4BITS","QUERY","hxetn zeaiq itl mixvln","MIUN")
2*3*8*1*4*6*5*7**
^W1REP("H","W4BITS","QUERY","hxetn zeaiq itl mixvln","SIK0")
1*1*0*1*1*0*0*0**
^W1REP("H","W4BITS","QUERY","mikix`z itl zeaiq","CT")
2*2**0*0***0**
^W1REP("H","W4BITS","QUERY","mikix`z itl zeaiq","FLD0")
**-***-*-***
^W1REP("H","W4BITS","QUERY","mikix`z itl zeaiq","MIUN")
1*2**4*3***5**
^W1REP("H","W4BITS","QUERY","mikix`z itl zeaiq","SIK0")
1*1**0*1***0**
^W1REP("H","W4BITS","QUERY","mixvln itl zeaiq","CT")
2*2**0****0**
^W1REP("H","W4BITS","QUERY","mixvln itl zeaiq","FLD0")
**-**-*-*-***
^W1REP("H","W4BITS","QUERY","mixvln itl zeaiq","MIUN")
1*2**3****4**
^W1REP("H","W4BITS","QUERY","mixvln itl zeaiq","SIK0")
1*1**1****0*0*
^W1REP("H","W4BITS","QUERY","zeaiq itl mikix`z","CT")
0*0**0*2***0**
^W1REP("H","W4BITS","QUERY","zeaiq itl mikix`z","FLD0")
**-***-*-***
^W1REP("H","W4BITS","QUERY","zeaiq itl mikix`z","MIUN")
2*3**4*1***5**
^W1REP("H","W4BITS","QUERY","zeaiq itl mikix`z","SIK0")
1*0**0*1***0**
^W1REP("H","W4BITS","SIK")
1*1*
^W1REP("H","W4BITS","SIK0")
1*1*0*1****0**
^W1REP("H","W4BITS","US",4)
D EX^W4DPBITS
^W1REP("H","W4BITS","US",6)
S TRH=$$^%L1DC(DT,1)
^W1REP("H","W4BITS","US",9)
D PAR^W4DPBITS
^W1REP("H","W4CLKNET")
micaer zery ly izyx g"ec
^W1REP("H","W4CLKNET",0,"DAT")
jix`z;8D
^W1REP("H","W4CLKNET",0,"DAT","SET")
0
^W1REP("H","W4CLKNET",0,"DAT","SH")
1
^W1REP("H","W4CLKNET",0,"MSDR")
;0
^W1REP("H","W4CLKNET",0,"MSDR","SET")
1
^W1REP("H","W4CLKNET",0,"MSDR","SH")
1
^W1REP("H","W4CLKNET",0,"MSDR1")
;0
^W1REP("H","W4CLKNET",0,"MSDR1","SET")
0
^W1REP("H","W4CLKNET",0,"MSDR1","SH")
1
^W1REP("H","W4CLKNET",0,"NP")
ixeciq 'qn;5
^W1REP("H","W4CLKNET",0,"NP","SET")
1
^W1REP("H","W4CLKNET",0,"NP","SH")
1
^W1REP("H","W4CLKNET",0,"NP1")
ixeciq 'qn;4
^W1REP("H","W4CLKNET",0,"NP1","SET")
0
^W1REP("H","W4CLKNET",0,"NP1","SH")
1
^W1REP("H","W4CLKNET",0,"OV")
caer 'qn;5
^W1REP("H","W4CLKNET",0,"OV","OUT")
OV1
^W1REP("H","W4CLKNET",0,"OV","SET")
0
^W1REP("H","W4CLKNET",0,"OV1")
caer my;16H
^W1REP("H","W4CLKNET",0,"OV1","SET")
0
^W1REP("H","W4CLKNET",0,"OV1","SH")
1
^W1REP("H","W4CLKNET",0,"SNIF")
sipq;5
^W1REP("H","W4CLKNET",0,"SNIF","M2")
S SNIF1=$$MSD^W3R(SNIF)
^W1REP("H","W4CLKNET",0,"SNIF","OUT")
SNIF1
^W1REP("H","W4CLKNET",0,"SNIF","SET")
1
^W1REP("H","W4CLKNET",0,"SNIF1")
sipq xe`z;14H
^W1REP("H","W4CLKNET",0,"SNIF1","SET")
0
^W1REP("H","W4CLKNET",0,"SNIF1","SH")
1
^W1REP("H","W4CLKNET",0,"TEL")
oetlh;10
^W1REP("H","W4CLKNET",0,"TEL","SET")
0
^W1REP("H","W4CLKNET",0,"TEL","SH")
1
^W1REP("H","W4CLKNET",0,"Y")
jix`z;8D
^W1REP("H","W4CLKNET",0,"Y","SET")
0
^W1REP("H","W4CLKNET",0,"Y","SH")
1
^W1REP("H","W4CLKNET",0,"x1")
caer 'qn;5,0
^W1REP("H","W4CLKNET",0,"x2")
caer my;14,0
^W1REP("H","W4CLKNET",0,"x3")
oetlh;10,0
^W1REP("H","W4CLKNET",0,"x4")
dqipk jix`z;8,0
^W1REP("H","W4CLKNET",0,"x5")
dqipk onf;5,0
^W1REP("H","W4CLKNET",0,"x6")
d`ivi jix`z;8,0
^W1REP("H","W4CLKNET",0,"x7")
d`ivi onf;5,0
^W1REP("H","W4CLKNET",0,"x8")
;,
^W1REP("H","W4CLKNET","COD")
DAT*SNIF*SNIF1*NP1*x1*x2*x3*x4*x5*x6*x7
^W1REP("H","W4CLKNET","CT")
0*0*0
^W1REP("H","W4CLKNET","FLD")
DAT*SNIF*NP1*x1*x2*x3*x4*x5*x6*x7
^W1REP("H","W4CLKNET","FLD0")
DAT*SNIF*NP
^W1REP("H","W4CLKNET","GLOB1")
^|$$^W3MAIN|W4CLKNET(MSDR)
^W1REP("H","W4CLKNET","GLOB2")
^|$$^W3MAIN|W4CLKNET(MSDR,DT,SNIF,OV,NP)
^W1REP("H","W4CLKNET","LPT")
B
^W1REP("H","W4CLKNET","MAM")
*******
^W1REP("H","W4CLKNET","MIUN")
1*2*3
^W1REP("H","W4CLKNET","QUERY","mikix`ze mitipq itl","CT")
0*0*0
^W1REP("H","W4CLKNET","QUERY","mikix`ze mitipq itl","FLD0")
DAT*SNIF*NP
^W1REP("H","W4CLKNET","QUERY","mikix`ze mitipq itl","MIUN")
2*1*3
^W1REP("H","W4CLKNET","QUERY","mikix`ze mitipq itl","SIK0")
0*0*0
^W1REP("H","W4CLKNET","QUERY","mitipqe mikix`z itl","CT")
0*0*0
^W1REP("H","W4CLKNET","QUERY","mitipqe mikix`z itl","FLD0")
DAT*SNIF*NP
^W1REP("H","W4CLKNET","QUERY","mitipqe mikix`z itl","MIUN")
1*2*3
^W1REP("H","W4CLKNET","QUERY","mitipqe mikix`z itl","SIK0")
0*0*0
^W1REP("H","W4CLKNET","SIK")
*******
^W1REP("H","W4CLKNET","SIK0")
0*0*0
^W1REP("H","W4CLKNET","US",-1)
S SNIF1=$$MSD^W3R(SNIF)
^W1REP("H","W4CLKNET","US",0)
D NP^W4CLKNET
^W1REP("H","W4CLKNET","US",2)
D DT^W4CLKNET
^W1REP("H","W4CLKNET","US",5)
D NP^W4CLKNET
^W1REP("H","W4CLKS")
micaer zery mekiq g"ec
^W1REP("H","W4CLKS",0,"DAT")
jix`z;8D
^W1REP("H","W4CLKS",0,"DAT","SET")
0
^W1REP("H","W4CLKS",0,"DAT","SH")
1
^W1REP("H","W4CLKS",0,"STRING")
caer 'qn;5
^W1REP("H","W4CLKS",0,"STRING","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","W4CLKS",0,"STRING","M2")
S STRING1=$$^W4NAME(STRING)
^W1REP("H","W4CLKS",0,"STRING","OUT")
STRING1
^W1REP("H","W4CLKS",0,"STRING","SET")
0
^W1REP("H","W4CLKS",0,"STRING1")
caer my;14H
^W1REP("H","W4CLKS",0,"STRING1","SET")
0
^W1REP("H","W4CLKS",0,"STRING1","SH")
1
^W1REP("H","W4CLKS",0,"SUG")
micaer zveaw;5
^W1REP("H","W4CLKS",0,"SUG","FILE")
^|$$^%W1UCI(JB)|LEVKVZ
^W1REP("H","W4CLKS",0,"SUG","OUT")
SUG1
^W1REP("H","W4CLKS",0,"SUG","SET")
0
^W1REP("H","W4CLKS",0,"SUG1")
dveaw my;12H
^W1REP("H","W4CLKS",0,"SUG1","SET")
0
^W1REP("H","W4CLKS",0,"SUG1","SH")
1
^W1REP("H","W4CLKS",0,"x1")
dcear zery;8,2
^W1REP("H","W4CLKS",0,"x10")
qepea;8,2
^W1REP("H","W4CLKS",0,"x11")
[-] dncwn;8,2
^W1REP("H","W4CLKS",0,"x12")
zxekyn;9,2
^W1REP("H","W4CLKS",0,"x13")
;,
^W1REP("H","W4CLKS",0,"x14")
;,
^W1REP("H","W4CLKS",0,"x2")
dcear ini;7,0
^W1REP("H","W4CLKS",0,"x3")
dlgn;5,0
^W1REP("H","W4CLKS",0,"x4")
micli zlgn;5,0
^W1REP("H","W4CLKS",0,"x5")
mielin;5,0
^W1REP("H","W4CLKS",0,"x6")
yteg;5,0
^W1REP("H","W4CLKS",0,"x7")
qepea;8,2
^W1REP("H","W4CLKS",0,"x8")
[-] dncwn;8,2
^W1REP("H","W4CLKS",0,"x9")
zxekyn;9,2
^W1REP("H","W4CLKS","COD")
SUG*SUG1*STRING*STRING1*x1*x2*x3*x4*x5*x6*x7*x8*x9
^W1REP("H","W4CLKS","CT")
2*0
^W1REP("H","W4CLKS","FLD")
SUG*STRING*x1*x2*x3*x4*x5*x6*x7*x8*x9
^W1REP("H","W4CLKS","FLD0")
SUG*STRING
^W1REP("H","W4CLKS","GLOB1")
^|$$^%W1UCI(JB)|TEMP(PRTN)
^W1REP("H","W4CLKS","GLOB2")
^|$$^%W1UCI(JB)|TEMP(PRTN,SH)
^W1REP("H","W4CLKS","LPT")
B
^W1REP("H","W4CLKS","MIUN")
1*2
^W1REP("H","W4CLKS","QUERY","micaer zery mekiq","CT")
2*0
^W1REP("H","W4CLKS","QUERY","micaer zery mekiq","FLD0")
SUG*STRING
^W1REP("H","W4CLKS","QUERY","micaer zery mekiq","MIUN")
1*2
^W1REP("H","W4CLKS","QUERY","micaer zery mekiq","SIK0")
1*0
^W1REP("H","W4CLKS","SIK")
1*1*1*1*1*1*1*1*1*1*1*1**
^W1REP("H","W4CLKS","SIK0")
1*0
^W1REP("H","W4CLKS","US",2)
D SH^W4CLKS
^W1REP("H","W4CLKT")
micaer zery mekiq g"ec
^W1REP("H","W4CLKT",0,"DAT")
jix`z;8D
^W1REP("H","W4CLKT",0,"DAT","SET")
0
^W1REP("H","W4CLKT",0,"DAT","SH")
1
^W1REP("H","W4CLKT",0,"STRING")
caer 'qn;5
^W1REP("H","W4CLKT",0,"STRING","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","W4CLKT",0,"STRING","M2")
S STRING1=$$^W4NAME(STRING)
^W1REP("H","W4CLKT",0,"STRING","OUT")
STRING1
^W1REP("H","W4CLKT",0,"STRING","SET")
0
^W1REP("H","W4CLKT",0,"STRING1")
caer my;14H
^W1REP("H","W4CLKT",0,"STRING1","SET")
0
^W1REP("H","W4CLKT",0,"STRING1","SH")
1
^W1REP("H","W4CLKT",0,"SUG")
micaer zveaw;5
^W1REP("H","W4CLKT",0,"SUG","FILE")
^|$$^%W1UCI(JB)|LEVKVZ
^W1REP("H","W4CLKT",0,"SUG","OUT")
SUG1
^W1REP("H","W4CLKT",0,"SUG","SET")
0
^W1REP("H","W4CLKT",0,"SUG1")
dveaw my;12H
^W1REP("H","W4CLKT",0,"SUG1","SET")
0
^W1REP("H","W4CLKT",0,"SUG1","SH")
1
^W1REP("H","W4CLKT",0,"x1")
qiqa zery;8,2
^W1REP("H","W4CLKT",0,"x10")
micli zlgn;5,0
^W1REP("H","W4CLKT",0,"x11")
mi`elin;5,0
^W1REP("H","W4CLKT",0,"x12")
yteg;5,0
^W1REP("H","W4CLKT",0,"x13")
qepea;8,2
^W1REP("H","W4CLKT",0,"x14")
[-] dncwn;8,2
^W1REP("H","W4CLKT",0,"x15")
zxekyn;8,2
^W1REP("H","W4CLKT",0,"x2")
125% zetqep zery;7,2
^W1REP("H","W4CLKT",0,"x3")
150% zetqep zery;7,2
^W1REP("H","W4CLKT",0,"x4")
150% zay zery;7,2
^W1REP("H","W4CLKT",0,"x5")
175% zay zery;7,2
^W1REP("H","W4CLKT",0,"x6")
200% zay zery;7,2
^W1REP("H","W4CLKT",0,"x7")
zery k"dq;8,2
^W1REP("H","W4CLKT",0,"x8")
dcear ini;5,0
^W1REP("H","W4CLKT",0,"x9")
dlgn;5,0
^W1REP("H","W4CLKT","COD")
SUG*SUG1*STRING*STRING1*x1*x2*x3*x4*x5*x6*x7*x8*x9*x10*x11*x12*x13*x14*x15
^W1REP("H","W4CLKT","CT")
2*0
^W1REP("H","W4CLKT","FLD")
SUG*STRING*x1*x2*x3*x4*x5*x6*x7*x8*x9*x10*x11*x12*x13*x14*x15
^W1REP("H","W4CLKT","FLD0")
SUG*STRING
^W1REP("H","W4CLKT","GLOB1")
^TEMP(PRTN)
^W1REP("H","W4CLKT","GLOB2")
^TEMP(PRTN,SH)
^W1REP("H","W4CLKT","LPT")
B
^W1REP("H","W4CLKT","MAM")
0*0*0*0*0*0*0*0*0*0*0*0*0*0*0
^W1REP("H","W4CLKT","MIUN")
1*2
^W1REP("H","W4CLKT","MIUN","PROG")

^W1REP("H","W4CLKT","QUERY","micaer zery mekiq","CT")
2*0
^W1REP("H","W4CLKT","QUERY","micaer zery mekiq","FLD0")
SUG*STRING
^W1REP("H","W4CLKT","QUERY","micaer zery mekiq","MIUN")
1*2
^W1REP("H","W4CLKT","QUERY","micaer zery mekiq","SIK0")
1*0
^W1REP("H","W4CLKT","SIK")
1*1*1*1*1*1*1*1*1*1*1*1*1*1*1
^W1REP("H","W4CLKT","SIK0")
1*0
^W1REP("H","W4CLKT","US",2)
D SH^W4CLKT
^W1REP("H","W4CLKT1")
micaer zery mekiq g"ec
^W1REP("H","W4CLKT1",0,"DAT")
jix`z;8D
^W1REP("H","W4CLKT1",0,"DAT","SET")
0
^W1REP("H","W4CLKT1",0,"DAT","SH")
1
^W1REP("H","W4CLKT1",0,"STRING")
caer 'qn;5
^W1REP("H","W4CLKT1",0,"STRING","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","W4CLKT1",0,"STRING","M2")
S STRING1=$$^W4NAME(STRING)
^W1REP("H","W4CLKT1",0,"STRING","OUT")
STRING1
^W1REP("H","W4CLKT1",0,"STRING","SET")
0
^W1REP("H","W4CLKT1",0,"STRING1")
caer my;14H
^W1REP("H","W4CLKT1",0,"STRING1","SET")
0
^W1REP("H","W4CLKT1",0,"STRING1","SH")
1
^W1REP("H","W4CLKT1",0,"SUG")
micaer zveaw;5
^W1REP("H","W4CLKT1",0,"SUG","FILE")
^|$$^%W1UCI(JB)|LEVKVZ
^W1REP("H","W4CLKT1",0,"SUG","OUT")
SUG1
^W1REP("H","W4CLKT1",0,"SUG","SET")
0
^W1REP("H","W4CLKT1",0,"SUG1")
dveaw my;12H
^W1REP("H","W4CLKT1",0,"SUG1","SET")
0
^W1REP("H","W4CLKT1",0,"SUG1","SH")
1
^W1REP("H","W4CLKT1",0,"x1")
qiqa zery;8,2
^W1REP("H","W4CLKT1",0,"x10")
[-] dncwn;7,2
^W1REP("H","W4CLKT1",0,"x11")
zeriqp;7,2
^W1REP("H","W4CLKT1",0,"x12")
dcnzd;7,2
^W1REP("H","W4CLKT1",0,"x13")
akx;7,2
^W1REP("H","W4CLKT1",0,"x14")
d`xad;7,2
^W1REP("H","W4CLKT1",0,"x15")
cebia;7,2
^W1REP("H","W4CLKT1",0,"x16")
;,
^W1REP("H","W4CLKT1",0,"x2")
125% zery;7,2
^W1REP("H","W4CLKT1",0,"x3")
150% zery;7,2
^W1REP("H","W4CLKT1",0,"x4")
zay zery;7,2
^W1REP("H","W4CLKT1",0,"x5")
zery k"dq;8,2
^W1REP("H","W4CLKT1",0,"x6")
dcear ini;5,0
^W1REP("H","W4CLKT1",0,"x7")
dlgn;5,0
^W1REP("H","W4CLKT1",0,"x8")
yteg;5,0
^W1REP("H","W4CLKT1",0,"x9")
qepea;7,2
^W1REP("H","W4CLKT1","COD")
SUG*SUG1*STRING*STRING1*x1*x2*x3*x4*x5*x6*x7*x8*x9*x10*x11*x12*x13*x14*x15
^W1REP("H","W4CLKT1","CT")
2*0
^W1REP("H","W4CLKT1","FLD")
SUG*STRING*x1*x2*x3*x4*x5*x6*x7*x8*x9*x10*x11*x12*x13*x14*x15
^W1REP("H","W4CLKT1","FLD0")
SUG*STRING
^W1REP("H","W4CLKT1","GLOB1")
^|$$^%W1UCI(JB)|TEMP(PRTN)
^W1REP("H","W4CLKT1","GLOB2")
^|$$^%W1UCI(JB)|TEMP(PRTN,SH)
^W1REP("H","W4CLKT1","LPT")
B
^W1REP("H","W4CLKT1","MAM")
***************
^W1REP("H","W4CLKT1","MIUN")
1*2
^W1REP("H","W4CLKT1","QUERY","micaer zery mekiq","CT")
2*0
^W1REP("H","W4CLKT1","QUERY","micaer zery mekiq","FLD0")
SUG*STRING
^W1REP("H","W4CLKT1","QUERY","micaer zery mekiq","MIUN")
1*2
^W1REP("H","W4CLKT1","QUERY","micaer zery mekiq","SIK0")
1*0
^W1REP("H","W4CLKT1","SIK")
1*1*1*1*1*1*1*1*1*1*1*1*1*1*1*
^W1REP("H","W4CLKT1","SIK0")
1*0
^W1REP("H","W4CLKT1","US",2)
D SH^W4CLKT
^W1REP("H","W4CSPR")
(ze)mi`tew itl mihixt g"ec
^W1REP("H","W4CSPR",0,"MLZR")
(z)i`tew;5.
^W1REP("H","W4CSPR",0,"MLZR","FILE")
^NAME
^W1REP("H","W4CSPR",0,"MLZR","M2")
S MLZR1=$$^P1NAME(MLZR)
^W1REP("H","W4CSPR",0,"MLZR","OUT")
MLZR1
^W1REP("H","W4CSPR",0,"MLZR","SET")
1
^W1REP("H","W4CSPR",0,"MLZR1")
(z)i`tew my;12H
^W1REP("H","W4CSPR",0,"MLZR1","SET")
0
^W1REP("H","W4CSPR",0,"MLZR1","SH")
1
^W1REP("H","W4CSPR",0,"PAR")
hixt;8
^W1REP("H","W4CSPR",0,"PAR","FILE")
^PAR
^W1REP("H","W4CSPR",0,"PAR","M2")
S PAR1=$$SHEM^W4P(PAR)
^W1REP("H","W4CSPR",0,"PAR","OUT")
PAR1
^W1REP("H","W4CSPR",0,"PAR","SET")
1
^W1REP("H","W4CSPR",0,"PAR1")
hixt xe`z;20H
^W1REP("H","W4CSPR",0,"PAR1","SET")
0
^W1REP("H","W4CSPR",0,"PAR1","SH")
0
^W1REP("H","W4CSPR",0,"SUGP")
hixt beq;3
^W1REP("H","W4CSPR",0,"SUGP","FILE")
^PARSUG
^W1REP("H","W4CSPR",0,"SUGP","OUT")
SUGP1
^W1REP("H","W4CSPR",0,"SUGP","SET")
1
^W1REP("H","W4CSPR",0,"SUGP1")
beq xe`z;10H
^W1REP("H","W4CSPR",0,"SUGP1","SET")
0
^W1REP("H","W4CSPR",0,"SUGP1","SH")
1
^W1REP("H","W4CSPR",0,"x1")
zenk;5,0
^W1REP("H","W4CSPR",0,"x2")
hixtl dgpd;10,2
^W1REP("H","W4CSPR",0,"x3")
ehp mekq;10,2
^W1REP("H","W4CSPR",0,"x4")
;,
^W1REP("H","W4CSPR","COD")
MLZR*MLZR1*SUGP*SUGP1*PAR*PAR1*x1*x2*x3
^W1REP("H","W4CSPR","CT")
1*2*0*0*0*0*0
^W1REP("H","W4CSPR","FLD")
MLZR*SUGP*PAR*x1*x2*x3
^W1REP("H","W4CSPR","FLD0")
******
^W1REP("H","W4CSPR","GLOB1")
^VRM(PRTN)
^W1REP("H","W4CSPR","GLOB2")
^VRM(PRTN,MLZR,SUGP,PAR)
^W1REP("H","W4CSPR","LPT")
S
^W1REP("H","W4CSPR","MIUN")
1*2*3*4*2*0*0
^W1REP("H","W4CSPR","QUERY","mihixt itl ze|mi`tew","CT")
1*2*0*0*0*0*0
^W1REP("H","W4CSPR","QUERY","mihixt itl ze|mi`tew","FLD0")
******
^W1REP("H","W4CSPR","QUERY","mihixt itl ze|mi`tew","MIUN")
1*2*3*4*2*0*0
^W1REP("H","W4CSPR","QUERY","mihixt itl ze|mi`tew","SIK0")
1*0*0*0*0*0*0
^W1REP("H","W4CSPR","QUERY","ze|mi`tew itl mihixt","CT")
0*2*0*0*0*0*0
^W1REP("H","W4CSPR","QUERY","ze|mi`tew itl mihixt","FLD0")
*****
^W1REP("H","W4CSPR","QUERY","ze|mi`tew itl mihixt","MIUN")
3*1*2*4*2*0*0
^W1REP("H","W4CSPR","QUERY","ze|mi`tew itl mihixt","SIK0")
0*1*1*0*0*0*0
^W1REP("H","W4CSPR","SHP","KOD")
P1DMZPR
^W1REP("H","W4CSPR","SHP","PROG")
S MAS(5)=MEDAT,MAS(10)=ADDAT
^W1REP("H","W4CSPR","SIK")
1*1*1*
^W1REP("H","W4CSPR","SIK0")
1*0*0*0*0*0*0
^W1REP("H","W4CSPR","US",4)
D PAR^W4DMZPR
^W1REP("H","W4DCB")
zelaw g"ec
^W1REP("H","W4DCB",0,"CB")
dlaw 'qn;7
^W1REP("H","W4DCB",0,"CB","SET")
1
^W1REP("H","W4DCB",0,"CB","SH")
1
^W1REP("H","W4DCB",0,"DAT")
jix`z;8D
^W1REP("H","W4DCB",0,"DAT","SET")
0
^W1REP("H","W4DCB",0,"DAT","SH")
1
^W1REP("H","W4DCB",0,"LK")
gewl 'qn;11
^W1REP("H","W4DCB",0,"LK","FILE")
^|$$^%W1UCI(JB)|LKH
^W1REP("H","W4DCB",0,"LK","M2")
S LK1=$$LK1^W4DCB(LK)
^W1REP("H","W4DCB",0,"LK","OUT")
LK1
^W1REP("H","W4DCB",0,"LK","SET")
0
^W1REP("H","W4DCB",0,"LK1")
gewl my;18H
^W1REP("H","W4DCB",0,"LK1","SET")
0
^W1REP("H","W4DCB",0,"LK1","SH")
1
^W1REP("H","W4DCB",0,"NOM")
dlaw 'qn;7
^W1REP("H","W4DCB",0,"NOM","SET")
0
^W1REP("H","W4DCB",0,"NOM","SH")
1
^W1REP("H","W4DCB",0,"SUGL")
gewl beq;5
^W1REP("H","W4DCB",0,"SUGL","FILE")
^|$$^%W1UCI(JB)|SUGL
^W1REP("H","W4DCB",0,"SUGL","M2")
S SUGL=$$SUGL^W4DCB(LK),SUGL1=$$SUGL1^W4DCB(LK)
^W1REP("H","W4DCB",0,"SUGL","OUT")
SUGL1
^W1REP("H","W4DCB",0,"SUGL","SET")
0
^W1REP("H","W4DCB",0,"SUGL1")
beq xe`z;12H
^W1REP("H","W4DCB",0,"SUGL1","SET")
0
^W1REP("H","W4DCB",0,"SUGL1","SH")
1
^W1REP("H","W4DCB",0,"x1")
k"dq;7,2
^W1REP("H","W4DCB",0,"x2")
onefn;7,2
^W1REP("H","W4DCB",0,"x3")
wiy;7,2
^W1REP("H","W4DCB",0,"x4")
zi`wpa dxard;7,2
^W1REP("H","W4DCB",0,"x5")
`"k;7,2
^W1REP("H","W4DCB",0,"x6")
qn iekip;7,2
^W1REP("H","W4DCB",0,"x7")
melyz xzi;7,2
^W1REP("H","W4DCB",0,"x8")
;,
^W1REP("H","W4DCB","COD")
DAT*CB*SUGL*SUGL1*LK*LK1*x1*x2*x3*x4*x5*x6*x7
^W1REP("H","W4DCB","FLD")
DAT*CB*SUGL*LK*x1*x2*x3*x4*x5*x6*x7
^W1REP("H","W4DCB","GLOB1")
^|$$^%W1UCI(JB)|KLIN("CB")
^W1REP("H","W4DCB","GLOB2")
^|$$^%W1UCI(JB)|KLIN("CB",CB)
^W1REP("H","W4DCB","LPT")
B
^W1REP("H","W4DCB","MAM")
*******
^W1REP("H","W4DCB","SIK")
1*1*1*1*1*1*1*
^W1REP("H","W4DCB","US",2)
D CB^W4DCB
^W1REP("H","W4DCB","US",3)
D CB^W4DCB
^W1REP("H","W4DCIB")
qeaiq zegewl ly minelyz g"ec 
^W1REP("H","W4DCIB",0,"CARD")
'qn;0
^W1REP("H","W4DCIB",0,"CARD","SET")
1
^W1REP("H","W4DCIB",0,"CARD","SH")
1
^W1REP("H","W4DCIB",0,"CMP")
dxag 'qn;8
^W1REP("H","W4DCIB",0,"CMP","SET")
1
^W1REP("H","W4DCIB",0,"CMP","SH")
1
^W1REP("H","W4DCIB",0,"HZ")
dpnfd 'qn;9
^W1REP("H","W4DCIB",0,"HZ","SET")
1
^W1REP("H","W4DCIB",0,"HZ","SH")
1
^W1REP("H","W4DCIB",0,"HZLK")
gewl zpnfd;10
^W1REP("H","W4DCIB",0,"HZLK","SET")
1
^W1REP("H","W4DCIB",0,"HZLK","SH")
1
^W1REP("H","W4DCIB",0,"TRH")
melyz jix`z;8D
^W1REP("H","W4DCIB",0,"TRH","SET")
0
^W1REP("H","W4DCIB",0,"TRH","SH")
1
^W1REP("H","W4DCIB",0,"x1")
qihxk 'qn;22,0
^W1REP("H","W4DCIB",0,"x2")
melyz mekq;10,2
^W1REP("H","W4DCIB",0,"x3")
qeaiq zlnr;8,2
^W1REP("H","W4DCIB",0,"x4")
ehp;8,2
^W1REP("H","W4DCIB",0,"x5")
;,
^W1REP("H","W4DCIB","COD")
TRH*HZ*CMP*HZLK*x1*x2*x3*x4
^W1REP("H","W4DCIB","CT")
0*0*0*0
^W1REP("H","W4DCIB","FLD")
TRH*HZ*CMP*HZLK*x1*x2*x3*x4
^W1REP("H","W4DCIB","FLD0")

^W1REP("H","W4DCIB","GLOB1")
^|$$^%W1UCI(JB)|VRM(PRTN)
^W1REP("H","W4DCIB","GLOB2")
^|$$^%W1UCI(JB)|VRM(PRTN,DT,HZ,CMP,HZLK)
^W1REP("H","W4DCIB","LPT")
B
^W1REP("H","W4DCIB","MIUN")
1*2*3*4
^W1REP("H","W4DCIB","QUERY","fkexn mikix`z itl","CT")
0*0*0*0
^W1REP("H","W4DCIB","QUERY","fkexn mikix`z itl","FLD0")
*-*-*-*-*
^W1REP("H","W4DCIB","QUERY","fkexn mikix`z itl","MIUN")
1*2*3*4
^W1REP("H","W4DCIB","QUERY","fkexn mikix`z itl","SIK0")
0*0*0*0
^W1REP("H","W4DCIB","QUERY","fkexn zexag itl","CT")
0*0*0*0
^W1REP("H","W4DCIB","QUERY","fkexn zexag itl","FLD0")
*-**-*-*
^W1REP("H","W4DCIB","QUERY","fkexn zexag itl","MIUN")
2*3*1*4
^W1REP("H","W4DCIB","QUERY","fkexn zexag itl","SIK0")
0*0*1*0
^W1REP("H","W4DCIB","QUERY","hxetn mikix`z itl","CT")
0*0*0*0
^W1REP("H","W4DCIB","QUERY","hxetn mikix`z itl","FLD0")

^W1REP("H","W4DCIB","QUERY","hxetn mikix`z itl","MIUN")
1*2*3*4
^W1REP("H","W4DCIB","QUERY","hxetn mikix`z itl","SIK0")
1*0*0*0
^W1REP("H","W4DCIB","QUERY","hxetn zexag itl","CT")
0*0*0*0
^W1REP("H","W4DCIB","QUERY","hxetn zexag itl","FLD0")

^W1REP("H","W4DCIB","QUERY","hxetn zexag itl","MIUN")
2*3*1*4
^W1REP("H","W4DCIB","QUERY","hxetn zexag itl","SIK0")
1*0*1*0
^W1REP("H","W4DCIB","SIK")
0*1*1*1*
^W1REP("H","W4DCIB","SIK0")
1*0*0*0
^W1REP("H","W4DCIB","US",2)
S TRH=$$^%L1DC(DT,1)
^W1REP("H","W4DCIB","US",5)
D HZLK^W4DCIB
^W1REP("H","W4DCIBER")
qeaiq ze`iby g"ec 
^W1REP("H","W4DCIBER",0,"CARD")
'qn;0
^W1REP("H","W4DCIBER",0,"CARD","SET")
1
^W1REP("H","W4DCIBER",0,"CARD","SH")
1
^W1REP("H","W4DCIBER",0,"CMP")
dxag 'qn;8
^W1REP("H","W4DCIBER",0,"CMP","SET")
1
^W1REP("H","W4DCIBER",0,"CMP","SH")
1
^W1REP("H","W4DCIBER",0,"HZ")
dpnfd 'qn;9
^W1REP("H","W4DCIBER",0,"HZ","SET")
1
^W1REP("H","W4DCIBER",0,"HZ","SH")
1
^W1REP("H","W4DCIBER",0,"HZLK")
gewl zpnfd;10
^W1REP("H","W4DCIBER",0,"HZLK","SET")
1
^W1REP("H","W4DCIBER",0,"HZLK","SH")
1
^W1REP("H","W4DCIBER",0,"TRH")
jix`z;8D
^W1REP("H","W4DCIBER",0,"TRH","SET")
0
^W1REP("H","W4DCIBER",0,"TRH","SH")
1
^W1REP("H","W4DCIBER",0,"x1")
qihxk 'qn;22,0
^W1REP("H","W4DCIBER",0,"x2")
dxag cew;8,0
^W1REP("H","W4DCIBER",0,"x3")
mekq;8,2
^W1REP("H","W4DCIBER",0,"x4")
d`iby cew;7,0
^W1REP("H","W4DCIBER",0,"x5")
;,
^W1REP("H","W4DCIBER","COD")
TRH*x1*x2*x3*x4
^W1REP("H","W4DCIBER","CT")
0*0*0*0
^W1REP("H","W4DCIBER","FLD")
TRH*x1*x2*x3*x4
^W1REP("H","W4DCIBER","FLD0")

^W1REP("H","W4DCIBER","GLOB1")
^|$$^%W1UCI(JB)|W4CIBER
^W1REP("H","W4DCIBER","GLOB2")
^|$$^%W1UCI(JB)|W4CIBER(DT,NP)
^W1REP("H","W4DCIBER","LPT")
B
^W1REP("H","W4DCIBER","MAM")
****
^W1REP("H","W4DCIBER","MIUN")
1*2*3*4
^W1REP("H","W4DCIBER","QUERY","hxetn mikix`z itl","CT")
0*0*0*0
^W1REP("H","W4DCIBER","QUERY","hxetn mikix`z itl","FLD0")

^W1REP("H","W4DCIBER","QUERY","hxetn mikix`z itl","MIUN")
1*2*3*4
^W1REP("H","W4DCIBER","QUERY","hxetn mikix`z itl","SIK0")
1*0*0*0
^W1REP("H","W4DCIBER","SIK")
0**1**
^W1REP("H","W4DCIBER","SIK0")
1*0*0*0
^W1REP("H","W4DCIBER","US",1)
S TRH=$ZD(DT,"DD.MM.YY")
^W1REP("H","W4DCIBER","US",2)
D NP^W4DCIBER
^W1REP("H","W4DCIBER","US",5)
D HZLK^W4DCIB
^W1REP("H","W4DHNA")
illk zeaiq itl zegpd g"ec
^W1REP("H","W4DHNA",0,"HZM")
dpnfd;7
^W1REP("H","W4DHNA",0,"HZM","SET")
0
^W1REP("H","W4DHNA",0,"HZM","SH")
1
^W1REP("H","W4DHNA",0,"NST")
dxey;4
^W1REP("H","W4DHNA",0,"NST","SET")
0
^W1REP("H","W4DHNA",0,"NST","SH")
1
^W1REP("H","W4DHNA",0,"SIBA")
daiq cew;8
^W1REP("H","W4DHNA",0,"SIBA","FILE")
^|$$^%W1UCI(JB)|P1SHNH
^W1REP("H","W4DHNA",0,"SIBA","SET")
0
^W1REP("H","W4DHNA",0,"SIBA","SH")
1
^W1REP("H","W4DHNA",0,"SIBA1")
xe`z;16H
^W1REP("H","W4DHNA",0,"SIBA1","SET")
0
^W1REP("H","W4DHNA",0,"SIBA1","SH")
1
^W1REP("H","W4DHNA",0,"SUGH")
dgpd beq;6
^W1REP("H","W4DHNA",0,"SUGH","FILE")
^|$$^%W1UCI(JB)|W4SUGH
^W1REP("H","W4DHNA",0,"SUGH","OUT")
SUGH1
^W1REP("H","W4DHNA",0,"SUGH","SET")
0
^W1REP("H","W4DHNA",0,"SUGH1")
dgpd xe`z;12H
^W1REP("H","W4DHNA",0,"SUGH1","SET")
0
^W1REP("H","W4DHNA",0,"SUGH1","SH")
1
^W1REP("H","W4DHNA",0,"SUGS")
dgpd beq;6
^W1REP("H","W4DHNA",0,"SUGS","OUT")
SUGS1
^W1REP("H","W4DHNA",0,"SUGS","SET")
0
^W1REP("H","W4DHNA",0,"SUGS1")
xe`z;10H
^W1REP("H","W4DHNA",0,"SUGS1","SET")
0
^W1REP("H","W4DHNA",0,"SUGS1","SH")
1
^W1REP("H","W4DHNA",0,"TRH")
jix`z;8D
^W1REP("H","W4DHNA",0,"TRH","SET")
0
^W1REP("H","W4DHNA",0,"TRH","SH")
1
^W1REP("H","W4DHNA",0,"WHO")
wiprn;7
^W1REP("H","W4DHNA",0,"WHO","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","W4DHNA",0,"WHO","M2")
S WHO1=$$NAME^W4DPHNH(WHO)
^W1REP("H","W4DHNA",0,"WHO","OUT")
WHO1
^W1REP("H","W4DHNA",0,"WHO","SET")
0
^W1REP("H","W4DHNA",0,"WHO1")
my;12H
^W1REP("H","W4DHNA",0,"WHO1","SET")
0
^W1REP("H","W4DHNA",0,"WHO1","SH")
1
^W1REP("H","W4DHNA",0,"x1")
mihixt lr dgpd;10,2
^W1REP("H","W4DHNA",0,"x2")
dpnfd lr dgpd;10,2
^W1REP("H","W4DHNA",0,"x3")
zegpd k"dq;10,2
^W1REP("H","W4DHNA",0,"x4")
;,
^W1REP("H","W4DHNA","COD")
TRH*HZM*SIBA*SIBA1*x1*x2*x3
^W1REP("H","W4DHNA","CT")
0*0*0*0***
^W1REP("H","W4DHNA","FLD")
TRH*HZM*SIBA*SIBA1*x1*x2*x3
^W1REP("H","W4DHNA","FLD0")
TRH*WHO*HZM*SUGH1*NST*SIBA*SIBA1
^W1REP("H","W4DHNA","GLOB1")
^|$$^%W1UCI(JB)|VRM1(PRTN)
^W1REP("H","W4DHNA","GLOB2")
^|$$^%W1UCI(JB)|VRM1(PRTN,DT,SIBA,SIBA1,HZM)
^W1REP("H","W4DHNA","LPT")
B
^W1REP("H","W4DHNA","MIUN")
1*2*3*4***
^W1REP("H","W4DHNA","MIUN","PROG")
TRH^W4DHNHA
^W1REP("H","W4DHNA","QUERY","fkexn mikix`ze zeaiq itl","CT")
0**0*0***
^W1REP("H","W4DHNA","QUERY","fkexn mikix`ze zeaiq itl","FLD0")
*-*****
^W1REP("H","W4DHNA","QUERY","fkexn mikix`ze zeaiq itl","MIUN")
3**1*2***
^W1REP("H","W4DHNA","QUERY","fkexn mikix`ze zeaiq itl","SIK0")
0**1*1***
^W1REP("H","W4DHNA","QUERY","fkexn zeaiqe mikix`z itl","CT")
0**0*0***
^W1REP("H","W4DHNA","QUERY","fkexn zeaiqe mikix`z itl","FLD0")
*-*****
^W1REP("H","W4DHNA","QUERY","fkexn zeaiqe mikix`z itl","MIUN")
1**2*3***
^W1REP("H","W4DHNA","QUERY","fkexn zeaiqe mikix`z itl","SIK0")
1**1*0***
^W1REP("H","W4DHNA","QUERY","mikix`ze zeaiq itl","CT")
0*0*0*0***
^W1REP("H","W4DHNA","QUERY","mikix`ze zeaiq itl","FLD0")
******
^W1REP("H","W4DHNA","QUERY","mikix`ze zeaiq itl","MIUN")
3*4*1*2***
^W1REP("H","W4DHNA","QUERY","mikix`ze zeaiq itl","SIK0")
0*0*1*1***
^W1REP("H","W4DHNA","QUERY","zeaiqe mikix`z itl","CT")
0*0*0*0***
^W1REP("H","W4DHNA","QUERY","zeaiqe mikix`z itl","FLD0")
******
^W1REP("H","W4DHNA","QUERY","zeaiqe mikix`z itl","MIUN")
1*4*2*3***
^W1REP("H","W4DHNA","QUERY","zeaiqe mikix`z itl","SIK0")
1*0*1*1***
^W1REP("H","W4DHNA","QUERY","zepnfde mikix`z itl","CT")
0*0*0*0***
^W1REP("H","W4DHNA","QUERY","zepnfde mikix`z itl","FLD0")
TRH*WHO*HZM*SUGH1*NST*SIBA*SIBA1
^W1REP("H","W4DHNA","QUERY","zepnfde mikix`z itl","MIUN")
1*2*3*4***
^W1REP("H","W4DHNA","QUERY","zepnfde mikix`z itl","SIK0")
1*0*0*0***
^W1REP("H","W4DHNA","SIK")
1*1*1*
^W1REP("H","W4DHNA","SIK0")
1*0*0*0***
^W1REP("H","W4DHNA","US",2)
S TRH=$ZD(DT,"DD.MM.YY")
^W1REP("H","W4DHNA","US",5)
D HZM^W4DHNHA
^W1REP("H","W4DHNA","US",8)
D ST^W4DHNHA
^W1REP("H","W4DHNH")
zegpd g"ec
^W1REP("H","W4DHNH",0,"HZM")
dpnfd;7
^W1REP("H","W4DHNH",0,"HZM","SET")
0
^W1REP("H","W4DHNH",0,"HZM","SH")
1
^W1REP("H","W4DHNH",0,"NST")
dxey;4
^W1REP("H","W4DHNH",0,"NST","SET")
0
^W1REP("H","W4DHNH",0,"NST","SH")
1
^W1REP("H","W4DHNH",0,"SIBA")
daiq cew;8
^W1REP("H","W4DHNH",0,"SIBA","FILE")
^|$$^%W1UCI(JB)|P1SHNH
^W1REP("H","W4DHNH",0,"SIBA","SET")
0
^W1REP("H","W4DHNH",0,"SIBA","SH")
1
^W1REP("H","W4DHNH",0,"SIBA1")
xe`z;16H
^W1REP("H","W4DHNH",0,"SIBA1","SET")
0
^W1REP("H","W4DHNH",0,"SIBA1","SH")
0
^W1REP("H","W4DHNH",0,"SUGH")
dgpd beq;6
^W1REP("H","W4DHNH",0,"SUGH","FILE")
^|$$^%W1UCI(JB)|W4SUGH
^W1REP("H","W4DHNH",0,"SUGH","OUT")
SUGH1
^W1REP("H","W4DHNH",0,"SUGH","SET")
0
^W1REP("H","W4DHNH",0,"SUGH1")
dgpd xe`z;12H
^W1REP("H","W4DHNH",0,"SUGH1","SET")
0
^W1REP("H","W4DHNH",0,"SUGH1","SH")
1
^W1REP("H","W4DHNH",0,"SUGS")
dgpd beq;6
^W1REP("H","W4DHNH",0,"SUGS","OUT")
SUGS1
^W1REP("H","W4DHNH",0,"SUGS","SET")
0
^W1REP("H","W4DHNH",0,"SUGS1")
xe`z;10H
^W1REP("H","W4DHNH",0,"SUGS1","SET")
0
^W1REP("H","W4DHNH",0,"SUGS1","SH")
1
^W1REP("H","W4DHNH",0,"TRH")
jix`z;8D
^W1REP("H","W4DHNH",0,"TRH","SET")
0
^W1REP("H","W4DHNH",0,"TRH","SH")
1
^W1REP("H","W4DHNH",0,"WHO")
wiprn;7
^W1REP("H","W4DHNH",0,"WHO","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","W4DHNH",0,"WHO","M2")
S WHO1=$$NAME^W4DPHNH(WHO)
^W1REP("H","W4DHNH",0,"WHO","OUT")
WHO1
^W1REP("H","W4DHNH",0,"WHO","SET")
0
^W1REP("H","W4DHNH",0,"WHO1")
my;12H
^W1REP("H","W4DHNH",0,"WHO1","SET")
0
^W1REP("H","W4DHNH",0,"WHO1","SH")
1
^W1REP("H","W4DHNH",0,"x1")
dgpd iptl;7,2
^W1REP("H","W4DHNH",0,"x2")
dgpd %;6,2
^W1REP("H","W4DHNH",0,"x3")
dgpd;7,2
^W1REP("H","W4DHNH",0,"x4")
mihixt zegpd k"dq;7,2
^W1REP("H","W4DHNH",0,"x5")
oeaygl zegpd k"dq;7,2
^W1REP("H","W4DHNH",0,"x6")
;,
^W1REP("H","W4DHNH","COD")
TRH*WHO*WHO1*HZM*SUGH*SUGH1*NST*SIBA*SIBA1*x1*x2*x3*x4*x5
^W1REP("H","W4DHNH","CT")
1*0*0*0*0*2*2
^W1REP("H","W4DHNH","FLD")
TRH*WHO*HZM*SUGH*NST*SIBA*SIBA1*x1*x2*x3*x4*x5
^W1REP("H","W4DHNH","FLD0")
TRH*WHO*HZM*SUGH1*NST*SIBA*SIBA1
^W1REP("H","W4DHNH","GLOB1")
^|$$^%W1UCI(JB)|VRM(PRTN)
^W1REP("H","W4DHNH","GLOB2")
^|$$^%W1UCI(JB)|VRM(PRTN,DT,WHO,HZM,SUGH,NST,SIBA,SIBA1)
^W1REP("H","W4DHNH","LPT")
B
^W1REP("H","W4DHNH","MAM")
*****
^W1REP("H","W4DHNH","MIUN")
1*4*5*6*7*2*3
^W1REP("H","W4DHNH","MIUN","PROG")
TRH^W4DPHNH
^W1REP("H","W4DHNH","QUERY","miwiprne zeaiq ,mikix`z itl","CT")
1*0*0*0*0*2*2
^W1REP("H","W4DHNH","QUERY","miwiprne zeaiq ,mikix`z itl","FLD0")
TRH*WHO*HZM*SUGH1*NST*SIBA*SIBA1
^W1REP("H","W4DHNH","QUERY","miwiprne zeaiq ,mikix`z itl","MIUN")
1*4*5*6*7*2*3
^W1REP("H","W4DHNH","QUERY","miwiprne zeaiq ,mikix`z itl","SIK0")
1*1*0*0*0*1*0
^W1REP("H","W4DHNH","QUERY","miwiprne zeaiq itl","CT")
0*0*0*0*0*2*2
^W1REP("H","W4DHNH","QUERY","miwiprne zeaiq itl","FLD0")
TRH*WHO*HZM*SUGH1*NST*SIBA*SIBA1
^W1REP("H","W4DHNH","QUERY","miwiprne zeaiq itl","MIUN")
4*3*5*6*7*1*2
^W1REP("H","W4DHNH","QUERY","miwiprne zeaiq itl","SIK0")
0*1*0*0*0*1*0
^W1REP("H","W4DHNH","QUERY","zeaiqe miwiprn ,mikix`z itl","CT")
1*2*0*0*0*0*0
^W1REP("H","W4DHNH","QUERY","zeaiqe miwiprn ,mikix`z itl","FLD0")
TRH*WHO*HZM*SUGH1*NST*SIBA*SIBA1
^W1REP("H","W4DHNH","QUERY","zeaiqe miwiprn ,mikix`z itl","MIUN")
1*2*5*6*7*3*4
^W1REP("H","W4DHNH","QUERY","zeaiqe miwiprn ,mikix`z itl","SIK0")
1*1*0*0*0*1*0
^W1REP("H","W4DHNH","QUERY","zeaiqe miwiprn itl","CT")
0*1*0*0*0*2*2
^W1REP("H","W4DHNH","QUERY","zeaiqe miwiprn itl","FLD0")
TRH*WHO*HZM*SUGH1*NST*SIBA*SIBA1
^W1REP("H","W4DHNH","QUERY","zeaiqe miwiprn itl","MIUN")
4*1*5*6*7*2*3
^W1REP("H","W4DHNH","QUERY","zeaiqe miwiprn itl","SIK0")
0*1*0*0*0*1*0
^W1REP("H","W4DHNH","QUERY","zepnfde mikix`z itl","CT")
2*0*0*0*0*0*0
^W1REP("H","W4DHNH","QUERY","zepnfde mikix`z itl","FLD0")
TRH*WHO*HZM*SUGH1*NST*SIBA*SIBA1
^W1REP("H","W4DHNH","QUERY","zepnfde mikix`z itl","MIUN")
1*3*2*4*5*6*7
^W1REP("H","W4DHNH","QUERY","zepnfde mikix`z itl","SIK0")
1*0*0*0*0*0*0
^W1REP("H","W4DHNH","QUERY","zepnfde mikix`z itl xvewn","CT")
0**0*******
^W1REP("H","W4DHNH","QUERY","zepnfde mikix`z itl xvewn","FLD0")
T*-*H*-*-*-*-***
^W1REP("H","W4DHNH","QUERY","zepnfde mikix`z itl xvewn","MIUN")
1**2*******
^W1REP("H","W4DHNH","QUERY","zepnfde mikix`z itl xvewn","SIK0")
1**0*******
^W1REP("H","W4DHNH","QUERY","zepnfde miwiprn itl","CT")
2*1*0*0*0*0*0
^W1REP("H","W4DHNH","QUERY","zepnfde miwiprn itl","FLD0")
TRH*WHO*HZM*SUGH1*NST*SIBA*SIBA1
^W1REP("H","W4DHNH","QUERY","zepnfde miwiprn itl","MIUN")
2*1*3*4*5*6*7
^W1REP("H","W4DHNH","QUERY","zepnfde miwiprn itl","SIK0")
1*1*0*0*0*0*0
^W1REP("H","W4DHNH","SIK")
1**1*1*1*
^W1REP("H","W4DHNH","SIK0")
1*1*0*0*0*1*0
^W1REP("H","W4DHNH","US",1)
4
^W1REP("H","W4DHNH","US",2)
S TRH=$ZD(DT,"DD.MM.YY")
^W1REP("H","W4DHNH","US",3)
S WHO1=$$NAME^W4DPHNH(WHO)
^W1REP("H","W4DHNH","US",5)
D SUGH^W4DPHNH
^W1REP("H","W4DHNH","US",8)
D ST^W4DPHNH
^W1REP("H","W4DHZ")
hxetn migelyn zepnfd g"ec
^W1REP("H","W4DHZMSL")
POWERLINK - l migelyn zepnfd g"ec
^W1REP("H","W4DHZMSL",0,"AZOR")
xef`;4
^W1REP("H","W4DHZMSL",0,"AZOR","FILE")
^|$$^W3MAIN|TMPAZ
^W1REP("H","W4DHZMSL",0,"AZOR","OUT")
AZOR1
^W1REP("H","W4DHZMSL",0,"AZOR","SET")
0
^W1REP("H","W4DHZMSL",0,"AZOR1")
xef` xe`z;12H
^W1REP("H","W4DHZMSL",0,"AZOR1","SET")
0
^W1REP("H","W4DHZMSL",0,"AZOR1","SH")
1
^W1REP("H","W4DHZMSL",0,"BAIT")
zia;5
^W1REP("H","W4DHZMSL",0,"BAIT","SET")
0
^W1REP("H","W4DHZMSL",0,"BAIT","SH")
1
^W1REP("H","W4DHZMSL",0,"DATCB")
lawzd;8D
^W1REP("H","W4DHZMSL",0,"DATCB","SET")
0
^W1REP("H","W4DHZMSL",0,"DATCB","SH")
1
^W1REP("H","W4DHZMSL",0,"EMAIL")
l"`ec;30
^W1REP("H","W4DHZMSL",0,"EMAIL","SET")
0
^W1REP("H","W4DHZMSL",0,"EMAIL","SH")
1
^W1REP("H","W4DHZMSL",0,"HB")
zipeayg;8
^W1REP("H","W4DHZMSL",0,"HZM")
dpnfd;7
^W1REP("H","W4DHZMSL",0,"HZM","SET")
0
^W1REP("H","W4DHZMSL",0,"HZM","SH")
1
^W1REP("H","W4DHZMSL",0,"HZMLAK")
dzknq`;8
^W1REP("H","W4DHZMSL",0,"HZMLAK","SET")
0
^W1REP("H","W4DHZMSL",0,"HZMLAK","SH")
1
^W1REP("H","W4DHZMSL",0,"IR")
xir;12H
^W1REP("H","W4DHZMSL",0,"IR","FILE")
^|$$^%W1UCI(JB)|P1IR
^W1REP("H","W4DHZMSL",0,"IR","SET")
0
^W1REP("H","W4DHZMSL",0,"IR","SH")
1
^W1REP("H","W4DHZMSL",0,"KTV")
zaezk;20H
^W1REP("H","W4DHZMSL",0,"KTV","SET")
0
^W1REP("H","W4DHZMSL",0,"KTV","SH")
1
^W1REP("H","W4DHZMSL",0,"LKH")
gewl 'qn;10
^W1REP("H","W4DHZMSL",0,"LKH","FILE")
^LKH
^W1REP("H","W4DHZMSL",0,"LKH","OUT")
LKH1
^W1REP("H","W4DHZMSL",0,"LKH1")
gewl my;20H
^W1REP("H","W4DHZMSL",0,"MKBL")
lawn 'qn;8
^W1REP("H","W4DHZMSL",0,"MKBL","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","W4DHZMSL",0,"MKBL","M2")
S MKBL1=$$^W4NAME(MKBL)
^W1REP("H","W4DHZMSL",0,"MKBL","OUT")
MKBL1
^W1REP("H","W4DHZMSL",0,"MKBL","SET")
0
^W1REP("H","W4DHZMSL",0,"MKBL1")
lawnd my;12H
^W1REP("H","W4DHZMSL",0,"MKBL1","SET")
0
^W1REP("H","W4DHZMSL",0,"MKBL1","SH")
1
^W1REP("H","W4DHZMSL",0,"MKR")
xewn;2
^W1REP("H","W4DHZMSL",0,"MKR","FILE")
^|$$^%W1UCI(JB)|W3MKR
^W1REP("H","W4DHZMSL",0,"MKR","OUT")
MKR1
^W1REP("H","W4DHZMSL",0,"MKR","SET")
0
^W1REP("H","W4DHZMSL",0,"MKR1")
xewn xe`z;10H
^W1REP("H","W4DHZMSL",0,"MKR1","SET")
0
^W1REP("H","W4DHZMSL",0,"MKR1","SH")
1
^W1REP("H","W4DHZMSL",0,"NAME")
gewl my;12H
^W1REP("H","W4DHZMSL",0,"NAME","SET")
0
^W1REP("H","W4DHZMSL",0,"NAME","SH")
1
^W1REP("H","W4DHZMSL",0,"NCAB")
zipeayg;6
^W1REP("H","W4DHZMSL",0,"NCAB","SH")
0
^W1REP("H","W4DHZMSL",0,"NMB")
gewl xtqn;12
^W1REP("H","W4DHZMSL",0,"NMB","FILE")
^|$$^%W1UCI(JB)|LKH
^W1REP("H","W4DHZMSL",0,"NMB","OUT")
NAME
^W1REP("H","W4DHZMSL",0,"NMB","SET")
0
^W1REP("H","W4DHZMSL",0,"PSL")
gily cew;3
^W1REP("H","W4DHZMSL",0,"PSL","FILE")
^|$$^%W1UCI(JB)|P1SL
^W1REP("H","W4DHZMSL",0,"PSL","OUT")
PSL1
^W1REP("H","W4DHZMSL",0,"PSL","SET")
0
^W1REP("H","W4DHZMSL",0,"PSL1")
gily my;10H
^W1REP("H","W4DHZMSL",0,"PSL1","SET")
0
^W1REP("H","W4DHZMSL",0,"PSL1","SH")
1
^W1REP("H","W4DHZMSL",0,"SHAA")
rex` zry;5
^W1REP("H","W4DHZMSL",0,"SHAA","SET")
0
^W1REP("H","W4DHZMSL",0,"SHAA","SH")
1
^W1REP("H","W4DHZMSL",0,"SHAASHM")
xign zrvd zry;10
^W1REP("H","W4DHZMSL",0,"SHAASHM","SET")
0
^W1REP("H","W4DHZMSL",0,"SHAASHM","SH")
1
^W1REP("H","W4DHZMSL",0,"SL")
gily cew;5
^W1REP("H","W4DHZMSL",0,"SL","FILE")
^P1SL
^W1REP("H","W4DHZMSL",0,"SL","OUT")
SL1
^W1REP("H","W4DHZMSL",0,"SL1")
gily my;12H
^W1REP("H","W4DHZMSL",0,"STAT")
qehhq;5
^W1REP("H","W4DHZMSL",0,"STAT","FILE")
^|$$^%W1UCI(JB)|W4PWRSTA
^W1REP("H","W4DHZMSL",0,"STAT","M2")
S STAT1=$G(@$$^W4GL("W4PWRSTA")@(STAT))
^W1REP("H","W4DHZMSL",0,"STAT","OUT")
STAT1
^W1REP("H","W4DHZMSL",0,"STAT","SET")
0
^W1REP("H","W4DHZMSL",0,"STAT1")
qehhq xe`z;10H
^W1REP("H","W4DHZMSL",0,"STAT1","SET")
0
^W1REP("H","W4DHZMSL",0,"STAT1","SH")
1
^W1REP("H","W4DHZMSL",0,"SUGT")
melyz cew;4
^W1REP("H","W4DHZMSL",0,"SUGT","FILE")
^|$$^%W1UCI(JB)|W3SUGTS
^W1REP("H","W4DHZMSL",0,"SUGT","M2")
S SUGT1=$$SUGT1^W4HZHC(SUGT)
^W1REP("H","W4DHZMSL",0,"SUGT","OUT")
SUGT1
^W1REP("H","W4DHZMSL",0,"SUGT","SET")
0
^W1REP("H","W4DHZMSL",0,"SUGT1")
melyz beq;8H
^W1REP("H","W4DHZMSL",0,"SUGT1","SET")
0
^W1REP("H","W4DHZMSL",0,"SUGT1","SH")
1
^W1REP("H","W4DHZMSL",0,"TIMHM")
xign zrvd xeciy;8D
^W1REP("H","W4DHZMSL",0,"TIMHM","SET")
0
^W1REP("H","W4DHZMSL",0,"TIMHM","SH")
1
^W1REP("H","W4DHZMSL",0,"TRH")
rex` jix`z ;8D
^W1REP("H","W4DHZMSL",0,"TRH","SET")
0
^W1REP("H","W4DHZMSL",0,"TRH","SH")
1
^W1REP("H","W4DHZMSL",0,"TRHIS")
xeyi` jix`z;8D
^W1REP("H","W4DHZMSL",0,"TRHIS","SET")
0
^W1REP("H","W4DHZMSL",0,"TRHIS","SH")
1
^W1REP("H","W4DHZMSL",0,"TRHSHM")
xign zrvd jix`z;8D
^W1REP("H","W4DHZMSL",0,"TRHSHM","SET")
0
^W1REP("H","W4DHZMSL",0,"TRHSHM","SH")
1
^W1REP("H","W4DHZMSL",0,"TS")
melyzl;8
^W1REP("H","W4DHZMSL",0,"TSHL")
melyzl;8
^W1REP("H","W4DHZMSL",0,"TSHL","OUT")
TSHL
^W1REP("H","W4DHZMSL",0,"x1")
aegx;14,
^W1REP("H","W4DHZMSL",0,"x2")
zia;4,
^W1REP("H","W4DHZMSL",0,"x3")
l`ec;30,
^W1REP("H","W4DHZMSL",0,"x4")
mekq;8,2
^W1REP("H","W4DHZMSL",0,"x5")
;,
^W1REP("H","W4DHZMSL","COD")
DATCB*TRH*STAT*STAT1*MKBL*MKBL1*NMB*NAME*HZM*SHAA*TRHIS*TRHSHM*SHAASHM*IR*x1*x2*x3*x4
^W1REP("H","W4DHZMSL","CT")
0*0*0*0*0*0*0*0*0*0*0*****
^W1REP("H","W4DHZMSL","FLD")
DATCB*TRH*STAT*MKBL*NMB*HZM*SHAA*TRHIS*TRHSHM*SHAASHM*IR*x1*x2*x3*x4
^W1REP("H","W4DHZMSL","FLD0")
***************
^W1REP("H","W4DHZMSL","GLOB1")
^|$$^%W1UCI(JB)|W4LINKD
^W1REP("H","W4DHZMSL","GLOB2")
^|$$^%W1UCI(JB)|W4LINKD(DATH,HZM)
^W1REP("H","W4DHZMSL","LPT")
B
^W1REP("H","W4DHZMSL","MAM")
***1*
^W1REP("H","W4DHZMSL","MIUN")
1*2*3*4*5*6*7*8*9*10*11*****
^W1REP("H","W4DHZMSL","QUERY","dpnfd ilawn itl oein","CT")
0*0*0*0*0*0*0*0*0*0*0*****
^W1REP("H","W4DHZMSL","QUERY","dpnfd ilawn itl oein","FLD0")
***************
^W1REP("H","W4DHZMSL","QUERY","dpnfd ilawn itl oein","MIUN")
2*3*4*1*5*6*7*8*9*10*11*****
^W1REP("H","W4DHZMSL","QUERY","dpnfd ilawn itl oein","SIK0")
0*0*0*0*0*0*0*0*0*0*0*****
^W1REP("H","W4DHZMSL","QUERY","zepnfde mikix`z itl oein","CT")
0*0*0*0*0*0*0*0*0*0*0*****
^W1REP("H","W4DHZMSL","QUERY","zepnfde mikix`z itl oein","FLD0")
***************
^W1REP("H","W4DHZMSL","QUERY","zepnfde mikix`z itl oein","MIUN")
1*2*3*4*5*6*7*8*9*10*11*****
^W1REP("H","W4DHZMSL","QUERY","zepnfde mikix`z itl oein","SIK0")
0*0*0*0*0*0*0*0*0*0*0*****
^W1REP("H","W4DHZMSL","SIK")
***1*
^W1REP("H","W4DHZMSL","SIK0")
0*0*0*0*0*0*0*0*0*0*0*****
^W1REP("H","W4DHZMSL","US",-1)
D TRH^W4HZHC
^W1REP("H","W4DHZMSL","US",0)
D HZM^P1HZHC
^W1REP("H","W4DHZMSL","US",1)
D TRH^W4DHZMSL
^W1REP("H","W4DHZMSL","US",2)
D HZM^W4DHZMSL
^W1REP("H","W4DKC")
"y`w yw" -a minelyz g"ec
^W1REP("H","W4DKC",0,"CARD")
'qn;0
^W1REP("H","W4DKC",0,"CARD","SET")
1
^W1REP("H","W4DKC",0,"CARD","SH")
1
^W1REP("H","W4DKC",0,"CMP")
dxag 'qn;8
^W1REP("H","W4DKC",0,"CMP","SET")
1
^W1REP("H","W4DKC",0,"CMP","SH")
1
^W1REP("H","W4DKC",0,"HZ")
dpnfd 'qn;9
^W1REP("H","W4DKC",0,"HZ","SET")
1
^W1REP("H","W4DKC",0,"HZ","SH")
1
^W1REP("H","W4DKC",0,"HZLK")
gewl zpnfd;10
^W1REP("H","W4DKC",0,"HZLK","SET")
1
^W1REP("H","W4DKC",0,"HZLK","SH")
1
^W1REP("H","W4DKC",0,"SH")
melyz 'qn;2
^W1REP("H","W4DKC",0,"SH","SET")
0
^W1REP("H","W4DKC",0,"SH","SH")
1
^W1REP("H","W4DKC",0,"TRH")
melyz jix`z;8D
^W1REP("H","W4DKC",0,"TRH","SET")
0
^W1REP("H","W4DKC",0,"TRH","SH")
1
^W1REP("H","W4DKC",0,"x1")
melyz onf;14,0
^W1REP("H","W4DKC",0,"x2")
melyz mekq;10,2
^W1REP("H","W4DKC",0,"x3")
;,
^W1REP("H","W4DKC",0,"x4")
ehp;8,2
^W1REP("H","W4DKC",0,"x5")
;,
^W1REP("H","W4DKC","COD")
TRH*HZ*SH*x1*x2
^W1REP("H","W4DKC","CT")
0***0*
^W1REP("H","W4DKC","FLD")
TRH*HZ*SH*x1*x2
^W1REP("H","W4DKC","FLD0")
*-*-**
^W1REP("H","W4DKC","GLOB1")
^|$$^%W1UCI(JB)|VRM(PRTN)
^W1REP("H","W4DKC","GLOB2")
^|$$^%W1UCI(JB)|VRM(PRTN,DT,HZ,SH)
^W1REP("H","W4DKC","LPT")
B
^W1REP("H","W4DKC","MAM")
*1*
^W1REP("H","W4DKC","MIUN")
1***2*
^W1REP("H","W4DKC","QUERY","fkexn mikix`z itl","CT")
0***0*
^W1REP("H","W4DKC","QUERY","fkexn mikix`z itl","FLD0")
*-*-**
^W1REP("H","W4DKC","QUERY","fkexn mikix`z itl","MIUN")
1***2*
^W1REP("H","W4DKC","QUERY","fkexn mikix`z itl","SIK0")
1***0*
^W1REP("H","W4DKC","QUERY","hxetn mikix`z itl","CT")
0*0
^W1REP("H","W4DKC","QUERY","hxetn mikix`z itl","FLD0")
TRH*HZ
^W1REP("H","W4DKC","QUERY","hxetn mikix`z itl","MIUN")
1*2
^W1REP("H","W4DKC","QUERY","hxetn mikix`z itl","SIK0")
1*0
^W1REP("H","W4DKC","SIK")
0*1**1*
^W1REP("H","W4DKC","SIK0")
1***0*
^W1REP("H","W4DKC","US",2)
S TRH=$$^%L1DC(DT,1)
^W1REP("H","W4DKC","US",4)
D HZ^W4DKC
^W1REP("H","W4DKC","US",5)
D HZLK^W4DCIB
^W1REP("H","W4DLVP")
migelyn zepnfd itl mihixt g"ec
^W1REP("H","W4DLVP",0,"MKBL")
lawn;5.
^W1REP("H","W4DLVP",0,"MKBL","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","W4DLVP",0,"MKBL","M2")
S MKBL1=$$^W4NAME(MKBL)
^W1REP("H","W4DLVP",0,"MKBL","OUT")
MKBL1
^W1REP("H","W4DLVP",0,"MKBL","SET")
1
^W1REP("H","W4DLVP",0,"MKBL1")
lawnd my;12H
^W1REP("H","W4DLVP",0,"MKBL1","SET")
0
^W1REP("H","W4DLVP",0,"MKBL1","SH")
1
^W1REP("H","W4DLVP",0,"MKR")
xewn;5
^W1REP("H","W4DLVP",0,"MKR","FILE")
^|$$^%W1UCI(JB)|W3MKR
^W1REP("H","W4DLVP",0,"MKR","OUT")
MKR1
^W1REP("H","W4DLVP",0,"MKR","SET")
0
^W1REP("H","W4DLVP",0,"MKR1")
xewn xe`z;12H
^W1REP("H","W4DLVP",0,"MKR1","SET")
0
^W1REP("H","W4DLVP",0,"MKR1","SH")
1
^W1REP("H","W4DLVP",0,"MLZR")
xvln;5.
^W1REP("H","W4DLVP",0,"MLZR","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","W4DLVP",0,"MLZR","M2")
S MLZR1=$$^W4NAME(MLZR)
^W1REP("H","W4DLVP",0,"MLZR","OUT")
MLZR1
^W1REP("H","W4DLVP",0,"MLZR","SET")
1
^W1REP("H","W4DLVP",0,"MLZR1")
xvln my;12H
^W1REP("H","W4DLVP",0,"MLZR1","SET")
0
^W1REP("H","W4DLVP",0,"MLZR1","SH")
1
^W1REP("H","W4DLVP",0,"PAR")
hixt;8
^W1REP("H","W4DLVP",0,"PAR","FILE")
^|$$^%W1UCI(JB)|PAR
^W1REP("H","W4DLVP",0,"PAR","M2")
S PAR1=$$SHEM^W4P(PAR)
^W1REP("H","W4DLVP",0,"PAR","OUT")
PAR1
^W1REP("H","W4DLVP",0,"PAR","SET")
1
^W1REP("H","W4DLVP",0,"PAR1")
hixt xe`z;20H
^W1REP("H","W4DLVP",0,"PAR1","SET")
0
^W1REP("H","W4DLVP",0,"PAR1","SH")
0
^W1REP("H","W4DLVP",0,"SUGP")
hixt beq;3
^W1REP("H","W4DLVP",0,"SUGP","FILE")
^|$$^%W1UCI(JB)|PARSUG
^W1REP("H","W4DLVP",0,"SUGP","OUT")
SUGP1
^W1REP("H","W4DLVP",0,"SUGP","SET")
1
^W1REP("H","W4DLVP",0,"SUGP1")
beq xe`z;10H
^W1REP("H","W4DLVP",0,"SUGP1","SET")
0
^W1REP("H","W4DLVP",0,"SUGP1","SH")
1
^W1REP("H","W4DLVP",0,"x1")
zenk;5,0
^W1REP("H","W4DLVP",0,"x2")
hixtl dgpd;10,2
^W1REP("H","W4DLVP",0,"x3")
ehp mekq;10,2
^W1REP("H","W4DLVP",0,"x4")
;,
^W1REP("H","W4DLVP","COD")
MKBL*MKBL1*SUGP*SUGP1*MKR*MKR1*PAR*PAR1*x1*x2*x3
^W1REP("H","W4DLVP","CT")
*2*2*0***
^W1REP("H","W4DLVP","FLD")
MKBL*SUGP*MKR*PAR*x1*x2*x3
^W1REP("H","W4DLVP","FLD0")
-******
^W1REP("H","W4DLVP","GLOB1")
^|$$^%W1UCI(JB)|VRM(PRTN)
^W1REP("H","W4DLVP","GLOB2")
^|$$^%W1UCI(JB)|VRM(PRTN,MKR,MKBL,SUGP,PAR)
^W1REP("H","W4DLVP","LPT")
B
^W1REP("H","W4DLVP","MIUN")
*2*1*3***
^W1REP("H","W4DLVP","QUERY","( mihixt ibeq itl dwelg `ll ) miptlh itl mihixt","CT")
1***0*0**
^W1REP("H","W4DLVP","QUERY","( mihixt ibeq itl dwelg `ll ) miptlh itl mihixt","FLD0")
*-*-****
^W1REP("H","W4DLVP","QUERY","( mihixt ibeq itl dwelg `ll ) miptlh itl mihixt","MIUN")
1***2***
^W1REP("H","W4DLVP","QUERY","( mihixt ibeq itl dwelg `ll ) miptlh itl mihixt","SIK0")
1***0*0**
^W1REP("H","W4DLVP","QUERY","( mihixt ibeq itl dwelg mr ) illk","CT")
*2**0*0**
^W1REP("H","W4DLVP","QUERY","( mihixt ibeq itl dwelg mr ) illk","FLD0")
-**-****
^W1REP("H","W4DLVP","QUERY","( mihixt ibeq itl dwelg mr ) illk","MIUN")
*1**2***
^W1REP("H","W4DLVP","QUERY","( mihixt ibeq itl dwelg mr ) illk","SIK0")
*1**0*0**
^W1REP("H","W4DLVP","QUERY","( mihixt ibeq itl dwelg mr) miptlh itl mihixt","CT")
1*2**0*0**
^W1REP("H","W4DLVP","QUERY","( mihixt ibeq itl dwelg mr) miptlh itl mihixt","FLD0")
**-****
^W1REP("H","W4DLVP","QUERY","( mihixt ibeq itl dwelg mr) miptlh itl mihixt","MIUN")
1*2**3***
^W1REP("H","W4DLVP","QUERY","( mihixt ibeq itl dwelg mr) miptlh itl mihixt","SIK0")
1*1**0*0**
^W1REP("H","W4DLVP","QUERY","(dpnfd xewne mihixt ibeq itl dwelg `ll ) illk","CT")
***0***
^W1REP("H","W4DLVP","QUERY","(dpnfd xewne mihixt ibeq itl dwelg `ll ) illk","FLD0")
-*-*-****
^W1REP("H","W4DLVP","QUERY","(dpnfd xewne mihixt ibeq itl dwelg `ll ) illk","MIUN")
******
^W1REP("H","W4DLVP","QUERY","(dpnfd xewne mihixt ibeq itl dwelg `ll ) illk","SIK0")
***0***
^W1REP("H","W4DLVP","QUERY","(hixt beqe dpnfd xewn itl dwelg mr ) illk","CT")
*2*1*0***
^W1REP("H","W4DLVP","QUERY","(hixt beqe dpnfd xewn itl dwelg mr ) illk","FLD0")
-******
^W1REP("H","W4DLVP","QUERY","(hixt beqe dpnfd xewn itl dwelg mr ) illk","MIUN")
*2*1*3***
^W1REP("H","W4DLVP","QUERY","(hixt beqe dpnfd xewn itl dwelg mr ) illk","SIK0")
*1*1*0***
^W1REP("H","W4DLVP","SHP","KOD")
P1DMZPR
^W1REP("H","W4DLVP","SHP","PROG")
S MAS(5)=MEDAT,MAS(10)=ADDAT
^W1REP("H","W4DLVP","SIK")
1*1*1*
^W1REP("H","W4DLVP","SIK0")
*1*1*0***
^W1REP("H","W4DLVP","US",5)
D PAR^W4DLVP
^W1REP("H","W4DMC")
w'v iin zegewl ly minelyz g"ec 
^W1REP("H","W4DMC",0,"CARD")
'qn;0
^W1REP("H","W4DMC",0,"CARD","SET")
1
^W1REP("H","W4DMC",0,"CARD","SH")
1
^W1REP("H","W4DMC",0,"CARDTYP1")
beq xe`z;10H
^W1REP("H","W4DMC",0,"CARDTYP1","SET")
0
^W1REP("H","W4DMC",0,"CARDTYP1","SH")
1
^W1REP("H","W4DMC",0,"CARDTYPE")
qihxk beq;9
^W1REP("H","W4DMC",0,"CARDTYPE","SET")
0
^W1REP("H","W4DMC",0,"CARDTYPE","SH")
1
^W1REP("H","W4DMC",0,"CLN")
gewl cew;8
^W1REP("H","W4DMC",0,"CLN","SET")
0
^W1REP("H","W4DMC",0,"CLN","SH")
1
^W1REP("H","W4DMC",0,"CMP")
dxag 'qn;8
^W1REP("H","W4DMC",0,"CMP","SET")
1
^W1REP("H","W4DMC",0,"CMP","SH")
1
^W1REP("H","W4DMC",0,"HZ")
dpnfd 'qn;9
^W1REP("H","W4DMC",0,"HZ","SET")
1
^W1REP("H","W4DMC",0,"HZ","SH")
1
^W1REP("H","W4DMC",0,"HZLK")
gewl zpnfd;10
^W1REP("H","W4DMC",0,"HZLK","SET")
1
^W1REP("H","W4DMC",0,"HZLK","SH")
1
^W1REP("H","W4DMC",0,"TRH")
jix`z;8D
^W1REP("H","W4DMC",0,"TRH","SET")
0
^W1REP("H","W4DMC",0,"TRH","SH")
1
^W1REP("H","W4DMC",0,"x1")
gewl my;12,0
^W1REP("H","W4DMC",0,"x2")
`zknq`;7,0
^W1REP("H","W4DMC",0,"x3")
dgpd beq;8,0
^W1REP("H","W4DMC",0,"x4")
dgpd mekq;8,2
^W1REP("H","W4DMC",0,"x5")
melyz mekq;8,2
^W1REP("H","W4DMC",0,"x6")
tih ekeza;8,2
^W1REP("H","W4DMC",0,"x7")
;,
^W1REP("H","W4DMC","COD")
TRH*HZ*CARDTYPE*CARDTYP1*CLN*x1*x2*x3*x4*x5*x6
^W1REP("H","W4DMC","CT")
0*0*0*0*0
^W1REP("H","W4DMC","FLD")
TRH*HZ*CARDTYPE*CARDTYP1*CLN*x1*x2*x3*x4*x5*x6
^W1REP("H","W4DMC","FLD0")
TRH*HZ*CARDTYPE*CARDTYP1*CLN
^W1REP("H","W4DMC","GLOB1")
^|$$^%W1UCI(JB)|VRM(PRTN)
^W1REP("H","W4DMC","GLOB2")
^|$$^%W1UCI(JB)|VRM(PRTN,DT,HZ,NOM)
^W1REP("H","W4DMC","LPT")
B
^W1REP("H","W4DMC","MIUN")
1*2*3*4*5
^W1REP("H","W4DMC","QUERY","fkexn mikix`z itl","CT")
0**********
^W1REP("H","W4DMC","QUERY","fkexn mikix`z itl","FLD0")
*-*-*-*-*-*-****
^W1REP("H","W4DMC","QUERY","fkexn mikix`z itl","MIUN")
1**********
^W1REP("H","W4DMC","QUERY","fkexn mikix`z itl","SIK0")
0**********
^W1REP("H","W4DMC","QUERY","hxetn mikix`z itl","CT")
0*0*0*0*0
^W1REP("H","W4DMC","QUERY","hxetn mikix`z itl","FLD0")
TRH*HZ*CARDTYPE*CARDTYP1*CLN
^W1REP("H","W4DMC","QUERY","hxetn mikix`z itl","MIUN")
1*2*3*4*5
^W1REP("H","W4DMC","QUERY","hxetn mikix`z itl","SIK0")
1*0*0*0*0
^W1REP("H","W4DMC","SIK")
0*0*0*1*1*1*
^W1REP("H","W4DMC","SIK0")
1*0*0*0*0
^W1REP("H","W4DMC","US",2)
S TRH=$$^%L1DC(DT,1)
^W1REP("H","W4DMC","US",4)
D ST^WMCREP
^W1REP("H","W4DMC","US",5)
D HZLK^W4DCIB
^W1REP("H","W4DMSD")
melyz ibeq itl zecrqn g"ec
^W1REP("H","W4DMSD",0,"ATAR")
xz` 'qn;2
^W1REP("H","W4DMSD",0,"ATAR","FILE")
^|$$^%W1UCI(JB)|W4ATAR
^W1REP("H","W4DMSD",0,"ATAR","OUT")
ATAR1
^W1REP("H","W4DMSD",0,"ATAR","SET")
0
^W1REP("H","W4DMSD",0,"ATAR1")
xz` my;12H
^W1REP("H","W4DMSD",0,"ATAR1","SET")
0
^W1REP("H","W4DMSD",0,"ATAR1","SH")
1
^W1REP("H","W4DMSD",0,"EMDA")
dcnr;4
^W1REP("H","W4DMSD",0,"EMDA","SET")
0
^W1REP("H","W4DMSD",0,"EMDA","SH")
1
^W1REP("H","W4DMSD",0,"HZM")
dpnfd;8
^W1REP("H","W4DMSD",0,"HZM","SET")
1
^W1REP("H","W4DMSD",0,"HZM","SH")
1
^W1REP("H","W4DMSD",0,"MLZ")
lawn 'qn;5
^W1REP("H","W4DMSD",0,"MLZ","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","W4DMSD",0,"MLZ","M2")
S MLZ1=$$^W4NAME(MLZ)
^W1REP("H","W4DMSD",0,"MLZ","OUT")
MLZ1
^W1REP("H","W4DMSD",0,"MLZ","SET")
0
^W1REP("H","W4DMSD",0,"MLZ1")
lawn my;12H
^W1REP("H","W4DMSD",0,"MLZ1","SET")
0
^W1REP("H","W4DMSD",0,"MLZ1","SH")
1
^W1REP("H","W4DMSD",0,"MSD")
dcrqn cew;7
^W1REP("H","W4DMSD",0,"MSD","FILE")
^|$$^%W1UCI(JB)|W3MSD
^W1REP("H","W4DMSD",0,"MSD","OUT")
MSD1
^W1REP("H","W4DMSD",0,"MSD","SET")
0
^W1REP("H","W4DMSD",0,"MSD1")
dcrqn my;12H
^W1REP("H","W4DMSD",0,"MSD1","SET")
0
^W1REP("H","W4DMSD",0,"MSD1","SH")
0
^W1REP("H","W4DMSD",0,"NMB")
ogley;8
^W1REP("H","W4DMSD",0,"NMB","SET")
0
^W1REP("H","W4DMSD",0,"NMB","SH")
1
^W1REP("H","W4DMSD",0,"PART")
dcnr;4
^W1REP("H","W4DMSD",0,"PART","FILE")
^PLUK
^W1REP("H","W4DMSD",0,"PART","SH")
1
^W1REP("H","W4DMSD",0,"SHAA")
dry;5
^W1REP("H","W4DMSD",0,"SHAA","SET")
0
^W1REP("H","W4DMSD",0,"SHAA","SH")
1
^W1REP("H","W4DMSD",0,"SHULH")
ogley;5
^W1REP("H","W4DMSD",0,"SHULH","SH")
1
^W1REP("H","W4DMSD",0,"SUGS")
ogley beq;5
^W1REP("H","W4DMSD",0,"SUGS","FILE")
^|$$^%W1UCI(JB)|SUGS
^W1REP("H","W4DMSD",0,"SUGS","OUT")
SUGS1
^W1REP("H","W4DMSD",0,"SUGS","SET")
0
^W1REP("H","W4DMSD",0,"SUGS1")
beq xe`z;6H
^W1REP("H","W4DMSD",0,"SUGS1","SET")
0
^W1REP("H","W4DMSD",0,"SUGS1","SH")
1
^W1REP("H","W4DMSD",0,"TRH")
jix`z;8D
^W1REP("H","W4DMSD",0,"TRH","SH")
1
^W1REP("H","W4DMSD",0,"TRHT")
jix`z;8D
^W1REP("H","W4DMSD",0,"TRHT","SET")
0
^W1REP("H","W4DMSD",0,"TRHT","SH")
1
^W1REP("H","W4DMSD",0,"x1")
i`xy`;8,2
^W1REP("H","W4DMSD",0,"x10")
liaen zgpd;7,2
^W1REP("H","W4DMSD",0,"x11")
dcrqnl ehp;8,2
^W1REP("H","W4DMSD",0,"x12")
;,
^W1REP("H","W4DMSD",0,"x2")
onefn;8,2
^W1REP("H","W4DMSD",0,"x3")
dtwd;8,2
^W1REP("H","W4DMSD",0,"x4")
melyzl;8,2
^W1REP("H","W4DMSD",0,"x5")
dlnr;7,2
^W1REP("H","W4DMSD",0,"x6")
i`xy` zlnr;7,2
^W1REP("H","W4DMSD",0,"x7")
ehp i`xy`;8,2
^W1REP("H","W4DMSD",0,"x8")
ehp onefn;8,2
^W1REP("H","W4DMSD",0,"x9")
ehp dtwd;8,2
^W1REP("H","W4DMSD","COD")
MSD*MSD1*TRHT*HZM*SHAA*x1*x2*x3*x4*x5*x6*x7*x8*x9*x10*x11
^W1REP("H","W4DMSD","CT")
2*0********
^W1REP("H","W4DMSD","FLD")
MSD*TRHT*HZM*SHAA*x1*x2*x3*x4*x5*x6*x7*x8*x9*x10*x11
^W1REP("H","W4DMSD","FLD0")
**-*-******
^W1REP("H","W4DMSD","GLOB1")
^|$$^%W1UCI(JB)|P1H
^W1REP("H","W4DMSD","GLOB2")
^|$$^%W1UCI(JB)|P1H(DATH,HZM)
^W1REP("H","W4DMSD","LPT")
B
^W1REP("H","W4DMSD","MIUN")
1*2********
^W1REP("H","W4DMSD","QUERY","mikix`z itl g""ec","CT")
2*0********
^W1REP("H","W4DMSD","QUERY","mikix`z itl g""ec","FLD0")
**-*-******
^W1REP("H","W4DMSD","QUERY","mikix`z itl g""ec","MIUN")
1*2********
^W1REP("H","W4DMSD","QUERY","mikix`z itl g""ec","SIK0")
1*0********
^W1REP("H","W4DMSD","QUERY","zepnfd itl g""ec","CT")
2*0*0******
^W1REP("H","W4DMSD","QUERY","zepnfd itl g""ec","FLD0")
********
^W1REP("H","W4DMSD","QUERY","zepnfd itl g""ec","MIUN")
1*2*3******
^W1REP("H","W4DMSD","QUERY","zepnfd itl g""ec","SIK0")
1*0*0******
^W1REP("H","W4DMSD","SIK")
1*1*1*1*1*1*1*1*1*1*1*
^W1REP("H","W4DMSD","SIK0")
1*0********
^W1REP("H","W4DMSD","US",-1)
D DATH^W4DPAYM
^W1REP("H","W4DMSD","US",1)
D DATH^W4DMSD
^W1REP("H","W4DMSD","US",2)
D HZM^W4DMSD
^W1REP("H","W4DMSDL")
zegewl itl zecrqn g"ec
^W1REP("H","W4DMSDL",0,"ATAR")
xz` 'qn;2
^W1REP("H","W4DMSDL",0,"ATAR","FILE")
^|$$^%W1UCI(JB)|W4ATAR
^W1REP("H","W4DMSDL",0,"ATAR","OUT")
ATAR1
^W1REP("H","W4DMSDL",0,"ATAR","SET")
0
^W1REP("H","W4DMSDL",0,"ATAR1")
xz` my;12H
^W1REP("H","W4DMSDL",0,"ATAR1","SET")
0
^W1REP("H","W4DMSDL",0,"ATAR1","SH")
1
^W1REP("H","W4DMSDL",0,"EMDA")
dcnr;4
^W1REP("H","W4DMSDL",0,"EMDA","SET")
0
^W1REP("H","W4DMSDL",0,"EMDA","SH")
1
^W1REP("H","W4DMSDL",0,"HZM")
dpnfd;8
^W1REP("H","W4DMSDL",0,"HZM","SET")
1
^W1REP("H","W4DMSDL",0,"HZM","SH")
1
^W1REP("H","W4DMSDL",0,"LKH")
gewl 'qn;10
^W1REP("H","W4DMSDL",0,"LKH","FILE")
^|$$^%W1UCI(JB)|LKH
^W1REP("H","W4DMSDL",0,"LKH","OUT")
LKH1
^W1REP("H","W4DMSDL",0,"LKH","SET")
0
^W1REP("H","W4DMSDL",0,"LKH1")
gewl my;20
^W1REP("H","W4DMSDL",0,"LKH1","SET")
0
^W1REP("H","W4DMSDL",0,"LKH1","SH")
1
^W1REP("H","W4DMSDL",0,"MLZ")
lawn 'qn;5
^W1REP("H","W4DMSDL",0,"MLZ","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","W4DMSDL",0,"MLZ","M2")
S MLZ1=$$^W4NAME(MLZ)
^W1REP("H","W4DMSDL",0,"MLZ","OUT")
MLZ1
^W1REP("H","W4DMSDL",0,"MLZ","SET")
0
^W1REP("H","W4DMSDL",0,"MLZ1")
lawn my;12H
^W1REP("H","W4DMSDL",0,"MLZ1","SET")
0
^W1REP("H","W4DMSDL",0,"MLZ1","SH")
1
^W1REP("H","W4DMSDL",0,"MSD")
dcrqn cew;7
^W1REP("H","W4DMSDL",0,"MSD","FILE")
^|$$^%W1UCI(JB)|W3MSD
^W1REP("H","W4DMSDL",0,"MSD","OUT")
MSD1
^W1REP("H","W4DMSDL",0,"MSD","SET")
0
^W1REP("H","W4DMSDL",0,"MSD1")
dcrqn my;12H
^W1REP("H","W4DMSDL",0,"MSD1","SET")
0
^W1REP("H","W4DMSDL",0,"MSD1","SH")
0
^W1REP("H","W4DMSDL",0,"NMB")
ogley;8
^W1REP("H","W4DMSDL",0,"NMB","SET")
0
^W1REP("H","W4DMSDL",0,"NMB","SH")
1
^W1REP("H","W4DMSDL",0,"PART")
dcnr;4
^W1REP("H","W4DMSDL",0,"PART","FILE")
^PLUK
^W1REP("H","W4DMSDL",0,"PART","SH")
1
^W1REP("H","W4DMSDL",0,"SHAA")
dry;5
^W1REP("H","W4DMSDL",0,"SHAA","SET")
0
^W1REP("H","W4DMSDL",0,"SHAA","SH")
1
^W1REP("H","W4DMSDL",0,"SHULH")
ogley;5
^W1REP("H","W4DMSDL",0,"SHULH","SH")
1
^W1REP("H","W4DMSDL",0,"SUGS")
ogley beq;5
^W1REP("H","W4DMSDL",0,"SUGS","FILE")
^|$$^%W1UCI(JB)|SUGS
^W1REP("H","W4DMSDL",0,"SUGS","OUT")
SUGS1
^W1REP("H","W4DMSDL",0,"SUGS","SET")
0
^W1REP("H","W4DMSDL",0,"SUGS1")
beq xe`z;6H
^W1REP("H","W4DMSDL",0,"SUGS1","SET")
0
^W1REP("H","W4DMSDL",0,"SUGS1","SH")
1
^W1REP("H","W4DMSDL",0,"TRH")
jix`z;8D
^W1REP("H","W4DMSDL",0,"TRH","SH")
1
^W1REP("H","W4DMSDL",0,"TRHT")
jix`z;8D
^W1REP("H","W4DMSDL",0,"TRHT","SET")
0
^W1REP("H","W4DMSDL",0,"TRHT","SH")
1
^W1REP("H","W4DMSDL",0,"x1")
melyzl;8,2
^W1REP("H","W4DMSDL",0,"x10")
liaen zgpd;7,2
^W1REP("H","W4DMSDL",0,"x11")
dcrqnl ehp;8,2
^W1REP("H","W4DMSDL",0,"x12")
;,
^W1REP("H","W4DMSDL",0,"x2")
dlnr;7,2
^W1REP("H","W4DMSDL",0,"x3")
i`xy` zlnr;7,2
^W1REP("H","W4DMSDL",0,"x4")
liaen zgpd;7,2
^W1REP("H","W4DMSDL",0,"x5")
dcrqnl ehp;8,2
^W1REP("H","W4DMSDL",0,"x6")
i`xy` zlnr;7,2
^W1REP("H","W4DMSDL",0,"x7")
ehp i`xy`;8,2
^W1REP("H","W4DMSDL",0,"x8")
ehp onefn;8,2
^W1REP("H","W4DMSDL",0,"x9")
ehp dtwd;8,2
^W1REP("H","W4DMSDL","COD")
MSD*MSD1*TRHT*LKH*LKH1*HZM*x1*x2*x3*x4*x5
^W1REP("H","W4DMSDL","CT")
2*0*0******
^W1REP("H","W4DMSDL","FLD")
MSD*TRHT*LKH*HZM*x1*x2*x3*x4*x5
^W1REP("H","W4DMSDL","FLD0")
********
^W1REP("H","W4DMSDL","GLOB1")
^|$$^%W1UCI(JB)|P1H
^W1REP("H","W4DMSDL","GLOB2")
^|$$^%W1UCI(JB)|P1H(DATH,HZM)
^W1REP("H","W4DMSDL","LPT")
B
^W1REP("H","W4DMSDL","MIUN")
1*2*3******
^W1REP("H","W4DMSDL","QUERY","mikix`z itl g""ec","CT")
2*0*0******
^W1REP("H","W4DMSDL","QUERY","mikix`z itl g""ec","FLD0")
***-*****
^W1REP("H","W4DMSDL","QUERY","mikix`z itl g""ec","MIUN")
1*2*3******
^W1REP("H","W4DMSDL","QUERY","mikix`z itl g""ec","SIK0")
1*1*0******
^W1REP("H","W4DMSDL","QUERY","zepnfd itl g""ec","CT")
2*0*0*0*****
^W1REP("H","W4DMSDL","QUERY","zepnfd itl g""ec","FLD0")
********
^W1REP("H","W4DMSDL","QUERY","zepnfd itl g""ec","MIUN")
1*2*3*4*****
^W1REP("H","W4DMSDL","QUERY","zepnfd itl g""ec","SIK0")
1*1*0*0*****
^W1REP("H","W4DMSDL","SIK")
1*1*1*1*1*1*1*1*1*1*1*
^W1REP("H","W4DMSDL","SIK0")
1*0*0******
^W1REP("H","W4DMSDL","US",-1)
D DATH^W4DMSDL
^W1REP("H","W4DMSDL","US",0)
D HZM^W4DMSDL
^W1REP("H","W4DMSDL","US",1)
D DATH^W4DMSDL
^W1REP("H","W4DMSDL","US",2)
D HZM^W4DMSDL
^W1REP("H","W4DMZM")
onefn g"ec
^W1REP("H","W4DMZM",0,"ATAR")
xz` 'qn;2
^W1REP("H","W4DMZM",0,"ATAR","FILE")
^|$$^%W1UCI(JB)|W4ATAR
^W1REP("H","W4DMZM",0,"ATAR","OUT")
ATAR1
^W1REP("H","W4DMZM",0,"ATAR","SET")
0
^W1REP("H","W4DMZM",0,"ATAR1")
xz` my;12H
^W1REP("H","W4DMZM",0,"ATAR1","SET")
0
^W1REP("H","W4DMZM",0,"ATAR1","SH")
1
^W1REP("H","W4DMZM",0,"EMDA")
dcnr;4
^W1REP("H","W4DMZM",0,"EMDA","SET")
0
^W1REP("H","W4DMZM",0,"EMDA","SH")
1
^W1REP("H","W4DMZM",0,"HZM")
dpnfd;8
^W1REP("H","W4DMZM",0,"HZM","SET")
1
^W1REP("H","W4DMZM",0,"HZM","SH")
1
^W1REP("H","W4DMZM",0,"MKR")
dpnfd xewn;2
^W1REP("H","W4DMZM",0,"MKR","FILE")
^|$$^%W1UCI(JB)|W3MKR
^W1REP("H","W4DMZM",0,"MKR","OUT")
MKR1
^W1REP("H","W4DMZM",0,"MKR","SET")
0
^W1REP("H","W4DMZM",0,"MKR1")
xewn xe`z;10H
^W1REP("H","W4DMZM",0,"MKR1","SET")
0
^W1REP("H","W4DMZM",0,"MKR1","SH")
1
^W1REP("H","W4DMZM",0,"MLZ")
lawn 'qn;5
^W1REP("H","W4DMZM",0,"MLZ","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","W4DMZM",0,"MLZ","M2")
S MLZ1=$$^W4NAME(MLZ)
^W1REP("H","W4DMZM",0,"MLZ","OUT")
MLZ1
^W1REP("H","W4DMZM",0,"MLZ","SET")
0
^W1REP("H","W4DMZM",0,"MLZ1")
lawn my;12H
^W1REP("H","W4DMZM",0,"MLZ1","SET")
0
^W1REP("H","W4DMZM",0,"MLZ1","SH")
1
^W1REP("H","W4DMZM",0,"NMB")
ogley;8
^W1REP("H","W4DMZM",0,"NMB","SET")
0
^W1REP("H","W4DMZM",0,"NMB","SH")
1
^W1REP("H","W4DMZM",0,"PART")
dcnr;4
^W1REP("H","W4DMZM",0,"PART","FILE")
^PLUK
^W1REP("H","W4DMZM",0,"PART","SH")
1
^W1REP("H","W4DMZM",0,"PSL")
gily;4
^W1REP("H","W4DMZM",0,"PSL","FILE")
^|$$^%W1UCI(JB)|P1SL
^W1REP("H","W4DMZM",0,"PSL","OUT")
PSL1
^W1REP("H","W4DMZM",0,"PSL","SET")
0
^W1REP("H","W4DMZM",0,"PSL1")
gily my;10
^W1REP("H","W4DMZM",0,"PSL1","SET")
0
^W1REP("H","W4DMZM",0,"PSL1","SH")
1
^W1REP("H","W4DMZM",0,"SHAA")
dry;5
^W1REP("H","W4DMZM",0,"SHAA","SET")
0
^W1REP("H","W4DMZM",0,"SHAA","SH")
1
^W1REP("H","W4DMZM",0,"SHULH")
ogley;5
^W1REP("H","W4DMZM",0,"SHULH","SH")
1
^W1REP("H","W4DMZM",0,"SUGHZ")
dpnfd beq;1
^W1REP("H","W4DMZM",0,"SUGHZ","FILE")
^|$$^%W1UCI(JB)|W4SUGHZ
^W1REP("H","W4DMZM",0,"SUGHZ","OUT")
SUGHZ1
^W1REP("H","W4DMZM",0,"SUGHZ","SET")
0
^W1REP("H","W4DMZM",0,"SUGHZ1")
beq xe`z;12H
^W1REP("H","W4DMZM",0,"SUGHZ1","SET")
0
^W1REP("H","W4DMZM",0,"SUGHZ1","SH")
1
^W1REP("H","W4DMZM",0,"SUGS")
ogley beq;5
^W1REP("H","W4DMZM",0,"SUGS","FILE")
^|$$^%W1UCI(JB)|SUGS
^W1REP("H","W4DMZM",0,"SUGS","OUT")
SUGS1
^W1REP("H","W4DMZM",0,"SUGS","SET")
0
^W1REP("H","W4DMZM",0,"SUGS1")
beq xe`z;6H
^W1REP("H","W4DMZM",0,"SUGS1","SET")
0
^W1REP("H","W4DMZM",0,"SUGS1","SH")
1
^W1REP("H","W4DMZM",0,"TRH")
jix`z;8D
^W1REP("H","W4DMZM",0,"TRH","SH")
1
^W1REP("H","W4DMZM",0,"TRHT")
jix`z;8D
^W1REP("H","W4DMZM",0,"TRHT","SET")
0
^W1REP("H","W4DMZM",0,"TRHT","SH")
1
^W1REP("H","W4DMZM",0,"x1")
melyzl;8,2
^W1REP("H","W4DMZM",0,"x2")
onefn;8,2
^W1REP("H","W4DMZM",0,"x3")
wiy;8,2
^W1REP("H","W4DMZM",0,"x4")
'a dxard;8,2
^W1REP("H","W4DMZM",0,"x5")
`"k;8,2
^W1REP("H","W4DMZM",0,"x6")
dtwd;8,2
^W1REP("H","W4DMZM",0,"x7")
dpzn yelz;7,2
^W1REP("H","W4DMZM",0,"x8")
tih;7,2
^W1REP("H","W4DMZM",0,"x9")
;,
^W1REP("H","W4DMZM","COD")
TRHT*SUGHZ*SUGHZ1*MKR*MKR1*PSL*PSL1*HZM*x1*x2
^W1REP("H","W4DMZM","CT")
0*0*0*0*0******
^W1REP("H","W4DMZM","FLD")
TRHT*SUGHZ*MKR*PSL*HZM*x1*x2
^W1REP("H","W4DMZM","FLD0")
**********
^W1REP("H","W4DMZM","GLOB1")
^|$$^%W1UCI(JB)|P1H
^W1REP("H","W4DMZM","GLOB2")
^|$$^%W1UCI(JB)|P1H(DATH,HZM)
^W1REP("H","W4DMZM","LPT")
B
^W1REP("H","W4DMZM","MAM")
********
^W1REP("H","W4DMZM","MIUN")
1*2*4*3*5******
^W1REP("H","W4DMZM","QUERY","migilye xewn itl g""ec","CT")
0*0*0*0*0******
^W1REP("H","W4DMZM","QUERY","migilye xewn itl g""ec","FLD0")
**********
^W1REP("H","W4DMZM","QUERY","migilye xewn itl g""ec","MIUN")
1*2*3*4*5******
^W1REP("H","W4DMZM","QUERY","migilye xewn itl g""ec","SIK0")
1*1*1*0*0******
^W1REP("H","W4DMZM","QUERY","xewne migily itl g""ec","CT")
0*0*0*0*0******
^W1REP("H","W4DMZM","QUERY","xewne migily itl g""ec","FLD0")
**********
^W1REP("H","W4DMZM","QUERY","xewne migily itl g""ec","MIUN")
1*2*4*3*5******
^W1REP("H","W4DMZM","QUERY","xewne migily itl g""ec","SIK0")
1*1*0*1*0******
^W1REP("H","W4DMZM","SIK")
1*1*1*1*1*1*1*1*
^W1REP("H","W4DMZM","SIK0")
1*1*0*1*0******
^W1REP("H","W4DMZM","US",-1)
D DATH^W4DPAYM
^W1REP("H","W4DMZM","US",1)
D DATH^W4DMZM
^W1REP("H","W4DMZM","US",2)
D HZM^W4DMZM
^W1REP("H","W4DPAY")
melyz ibeq itl illk g"ec
^W1REP("H","W4DPAY",0,"ATAR")
xz` 'qn;2
^W1REP("H","W4DPAY",0,"ATAR","FILE")
^|$$^%W1UCI(JB)|W4ATAR
^W1REP("H","W4DPAY",0,"ATAR","OUT")
ATAR1
^W1REP("H","W4DPAY",0,"ATAR","SET")
0
^W1REP("H","W4DPAY",0,"ATAR1")
xz` my;12H
^W1REP("H","W4DPAY",0,"ATAR1","SET")
0
^W1REP("H","W4DPAY",0,"ATAR1","SH")
1
^W1REP("H","W4DPAY",0,"EMDA")
dcnr;4
^W1REP("H","W4DPAY",0,"EMDA","SET")
0
^W1REP("H","W4DPAY",0,"EMDA","SH")
1
^W1REP("H","W4DPAY",0,"HZM")
dpnfd;8
^W1REP("H","W4DPAY",0,"HZM","SET")
1
^W1REP("H","W4DPAY",0,"HZM","SH")
1
^W1REP("H","W4DPAY",0,"MLZ")
lawn 'qn;5
^W1REP("H","W4DPAY",0,"MLZ","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","W4DPAY",0,"MLZ","M2")
S MLZ1=$$^W4NAME(MLZ)
^W1REP("H","W4DPAY",0,"MLZ","OUT")
MLZ1
^W1REP("H","W4DPAY",0,"MLZ","SET")
0
^W1REP("H","W4DPAY",0,"MLZ1")
lawn my;12H
^W1REP("H","W4DPAY",0,"MLZ1","SET")
0
^W1REP("H","W4DPAY",0,"MLZ1","SH")
1
^W1REP("H","W4DPAY",0,"NMB")
ogley;8
^W1REP("H","W4DPAY",0,"NMB","SET")
0
^W1REP("H","W4DPAY",0,"NMB","SH")
1
^W1REP("H","W4DPAY",0,"PART")
dcnr;4
^W1REP("H","W4DPAY",0,"PART","FILE")
^PLUK
^W1REP("H","W4DPAY",0,"PART","SH")
1
^W1REP("H","W4DPAY",0,"SHAA")
dry;5
^W1REP("H","W4DPAY",0,"SHAA","SET")
0
^W1REP("H","W4DPAY",0,"SHAA","SH")
1
^W1REP("H","W4DPAY",0,"SHULH")
ogley;5
^W1REP("H","W4DPAY",0,"SHULH","SH")
1
^W1REP("H","W4DPAY",0,"SUGS")
ogley beq;5
^W1REP("H","W4DPAY",0,"SUGS","FILE")
^|$$^%W1UCI(JB)|SUGS
^W1REP("H","W4DPAY",0,"SUGS","OUT")
SUGS1
^W1REP("H","W4DPAY",0,"SUGS","SET")
0
^W1REP("H","W4DPAY",0,"SUGS1")
beq xe`z;6H
^W1REP("H","W4DPAY",0,"SUGS1","SET")
0
^W1REP("H","W4DPAY",0,"SUGS1","SH")
1
^W1REP("H","W4DPAY",0,"TRH")
jix`z;8D
^W1REP("H","W4DPAY",0,"TRH","SH")
1
^W1REP("H","W4DPAY",0,"TRHT")
jix`z;8D
^W1REP("H","W4DPAY",0,"TRHT","SET")
0
^W1REP("H","W4DPAY",0,"TRHT","SH")
1
^W1REP("H","W4DPAY",0,"x1")
melyzl;8,2
^W1REP("H","W4DPAY",0,"x10")
;,
^W1REP("H","W4DPAY",0,"x2")
onefn;8,2
^W1REP("H","W4DPAY",0,"x3")
wiy;8,2
^W1REP("H","W4DPAY",0,"x4")
'a dxard;8,2
^W1REP("H","W4DPAY",0,"x5")
`"k;8,2
^W1REP("H","W4DPAY",0,"x6")
htib;8,2
^W1REP("H","W4DPAY",0,"x7")
dtwd;8,2
^W1REP("H","W4DPAY",0,"x8")
dpzn yelz;7,2
^W1REP("H","W4DPAY",0,"x9")
tih;7,2
^W1REP("H","W4DPAY","COD")
MLZ*MLZ1*TRHT*HZM*x1*x2*x3*x4*x5*x6*x7*x8*x9
^W1REP("H","W4DPAY","CT")
*2*0*******
^W1REP("H","W4DPAY","FLD")
MLZ*TRHT*HZM*x1*x2*x3*x4*x5*x6*x7*x8*x9
^W1REP("H","W4DPAY","FLD0")
-*********
^W1REP("H","W4DPAY","GLOB1")
^|$$^%W1UCI(JB)|P1H
^W1REP("H","W4DPAY","GLOB2")
^|$$^%W1UCI(JB)|P1H(DATH,HZM)
^W1REP("H","W4DPAY","LPT")
B
^W1REP("H","W4DPAY","MAM")
0*0*0*0*0*0*0*0*0*
^W1REP("H","W4DPAY","MIUN")
*1*2*******
^W1REP("H","W4DPAY","QUERY","fkexn mikix`z itl","CT")
*********
^W1REP("H","W4DPAY","QUERY","fkexn mikix`z itl","FLD0")
-**-*******
^W1REP("H","W4DPAY","QUERY","fkexn mikix`z itl","MIUN")
*********
^W1REP("H","W4DPAY","QUERY","fkexn mikix`z itl","SIK0")
*********
^W1REP("H","W4DPAY","QUERY","fkexn milawn itl","CT")
2*0********
^W1REP("H","W4DPAY","QUERY","fkexn milawn itl","FLD0")
**-*-*-*-****
^W1REP("H","W4DPAY","QUERY","fkexn milawn itl","MIUN")
1*2********
^W1REP("H","W4DPAY","QUERY","fkexn milawn itl","SIK0")
1*0********
^W1REP("H","W4DPAY","QUERY","hxetn mikix`z itl","CT")
*2*0*******
^W1REP("H","W4DPAY","QUERY","hxetn mikix`z itl","FLD0")
-*********
^W1REP("H","W4DPAY","QUERY","hxetn mikix`z itl","MIUN")
*1*2*******
^W1REP("H","W4DPAY","QUERY","hxetn mikix`z itl","SIK0")
*1*0*******
^W1REP("H","W4DPAY","QUERY","hxetn milawn itl","CT")
1*0*0*******
^W1REP("H","W4DPAY","QUERY","hxetn milawn itl","FLD0")
*********
^W1REP("H","W4DPAY","QUERY","hxetn milawn itl","MIUN")
1*2*3*******
^W1REP("H","W4DPAY","QUERY","hxetn milawn itl","SIK0")
1*1*0*******
^W1REP("H","W4DPAY","SIK")
1*1*1*1*1*1*1*1*1*
^W1REP("H","W4DPAY","SIK0")
*1*0*******
^W1REP("H","W4DPAY","US",-1)
D DATH^W4DPAYM
^W1REP("H","W4DPAY","US",1)
D DATH^W4DPAY
^W1REP("H","W4DPAY","US",2)
D HZM^W4DPAY
^W1REP("H","W4DPAYK")
melyz ibeq itl illk g"ec
^W1REP("H","W4DPAYK",0,"ATAR")
xz` 'qn;2
^W1REP("H","W4DPAYK",0,"ATAR","FILE")
^|$$^%W1UCI(JB)|W4ATAR
^W1REP("H","W4DPAYK",0,"ATAR","OUT")
ATAR1
^W1REP("H","W4DPAYK",0,"ATAR","SET")
0
^W1REP("H","W4DPAYK",0,"ATAR1")
xz` my;12H
^W1REP("H","W4DPAYK",0,"ATAR1","SET")
0
^W1REP("H","W4DPAYK",0,"ATAR1","SH")
1
^W1REP("H","W4DPAYK",0,"EMDA")
dcnr;4
^W1REP("H","W4DPAYK",0,"EMDA","SET")
0
^W1REP("H","W4DPAYK",0,"EMDA","SH")
1
^W1REP("H","W4DPAYK",0,"HZM")
dpnfd;8
^W1REP("H","W4DPAYK",0,"HZM","SET")
1
^W1REP("H","W4DPAYK",0,"HZM","SH")
1
^W1REP("H","W4DPAYK",0,"MLZ")
lawn 'qn;5
^W1REP("H","W4DPAYK",0,"MLZ","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","W4DPAYK",0,"MLZ","M2")
S MLZ1=$$^W4NAME(MLZ)
^W1REP("H","W4DPAYK",0,"MLZ","OUT")
MLZ1
^W1REP("H","W4DPAYK",0,"MLZ","SET")
0
^W1REP("H","W4DPAYK",0,"MLZ1")
lawn my;12H
^W1REP("H","W4DPAYK",0,"MLZ1","SET")
0
^W1REP("H","W4DPAYK",0,"MLZ1","SH")
1
^W1REP("H","W4DPAYK",0,"NMB")
ogley;8
^W1REP("H","W4DPAYK",0,"NMB","SET")
0
^W1REP("H","W4DPAYK",0,"NMB","SH")
1
^W1REP("H","W4DPAYK",0,"PART")
dcnr;4
^W1REP("H","W4DPAYK",0,"PART","FILE")
^PLUK
^W1REP("H","W4DPAYK",0,"PART","SH")
1
^W1REP("H","W4DPAYK",0,"SHAA")
dry;5
^W1REP("H","W4DPAYK",0,"SHAA","SET")
0
^W1REP("H","W4DPAYK",0,"SHAA","SH")
1
^W1REP("H","W4DPAYK",0,"SHULH")
ogley;5
^W1REP("H","W4DPAYK",0,"SHULH","SH")
1
^W1REP("H","W4DPAYK",0,"SUGS")
ogley beq;5
^W1REP("H","W4DPAYK",0,"SUGS","FILE")
^|$$^%W1UCI(JB)|SUGS
^W1REP("H","W4DPAYK",0,"SUGS","OUT")
SUGS1
^W1REP("H","W4DPAYK",0,"SUGS","SET")
0
^W1REP("H","W4DPAYK",0,"SUGS1")
beq xe`z;6H
^W1REP("H","W4DPAYK",0,"SUGS1","SET")
0
^W1REP("H","W4DPAYK",0,"SUGS1","SH")
1
^W1REP("H","W4DPAYK",0,"TRH")
jix`z;8D
^W1REP("H","W4DPAYK",0,"TRH","SH")
1
^W1REP("H","W4DPAYK",0,"TRHT")
jix`z;8D
^W1REP("H","W4DPAYK",0,"TRHT","SET")
0
^W1REP("H","W4DPAYK",0,"TRHT","SH")
1
^W1REP("H","W4DPAYK",0,"x1")
melyzl;8,2
^W1REP("H","W4DPAYK",0,"x2")
onefn;8,2
^W1REP("H","W4DPAYK",0,"x3")
wiy;8,2
^W1REP("H","W4DPAYK",0,"x4")
`"k;8,2
^W1REP("H","W4DPAYK",0,"x5")
dtwd;8,2
^W1REP("H","W4DPAYK",0,"x6")
dpzn 'lz;8,2
^W1REP("H","W4DPAYK",0,"x7")
tih;7,2
^W1REP("H","W4DPAYK",0,"x8")
;,
^W1REP("H","W4DPAYK","COD")
MLZ*MLZ1*TRHT*EMDA*HZM*x1*x2*x3*x4*x5*x6*x7
^W1REP("H","W4DPAYK","CT")
*2**0*0******
^W1REP("H","W4DPAYK","FLD")
MLZ*TRHT*EMDA*HZM*x1*x2*x3*x4*x5*x6*x7
^W1REP("H","W4DPAYK","FLD0")
-**-********-
^W1REP("H","W4DPAYK","GLOB1")
^|$$^%W1UCI(JB)|P1H
^W1REP("H","W4DPAYK","GLOB2")
^|$$^%W1UCI(JB)|P1H(DATH,HZM)
^W1REP("H","W4DPAYK","LPT")
B
^W1REP("H","W4DPAYK","MIUN")
*1**2*******
^W1REP("H","W4DPAYK","QUERY","fkexn mikix`z itl","CT")
*0***0******
^W1REP("H","W4DPAYK","QUERY","fkexn mikix`z itl","FLD0")
-**-*-*******-
^W1REP("H","W4DPAYK","QUERY","fkexn mikix`z itl","MIUN")
**********
^W1REP("H","W4DPAYK","QUERY","fkexn mikix`z itl","SIK0")
*0***0******
^W1REP("H","W4DPAYK","QUERY","fkexn milawn itl","CT")
0*0*0********
^W1REP("H","W4DPAYK","QUERY","fkexn milawn itl","FLD0")
***-*******-
^W1REP("H","W4DPAYK","QUERY","fkexn milawn itl","MIUN")
1*2*3********
^W1REP("H","W4DPAYK","QUERY","fkexn milawn itl","SIK0")
1*0*0********
^W1REP("H","W4DPAYK","QUERY","fkexn zecnr itl","CT")
*0*0********
^W1REP("H","W4DPAYK","QUERY","fkexn zecnr itl","FLD0")
-***-*******-
^W1REP("H","W4DPAYK","QUERY","fkexn zecnr itl","MIUN")
*2*1********
^W1REP("H","W4DPAYK","QUERY","fkexn zecnr itl","SIK0")
*0*1********
^W1REP("H","W4DPAYK","QUERY","hxetn mikix`z itl","CT")
*2**0*0******
^W1REP("H","W4DPAYK","QUERY","hxetn mikix`z itl","FLD0")
-**-********-
^W1REP("H","W4DPAYK","QUERY","hxetn mikix`z itl","MIUN")
*1**2*******
^W1REP("H","W4DPAYK","QUERY","hxetn mikix`z itl","SIK0")
*1**0*0******
^W1REP("H","W4DPAYK","QUERY","hxetn milawn itl","CT")
1*0*0*0*******
^W1REP("H","W4DPAYK","QUERY","hxetn milawn itl","FLD0")
**********-
^W1REP("H","W4DPAYK","QUERY","hxetn milawn itl","MIUN")
1*2*3*4*******
^W1REP("H","W4DPAYK","QUERY","hxetn milawn itl","SIK0")
1*1*0*0*******
^W1REP("H","W4DPAYK","QUERY","hxetn zecnr itl","CT")
*1*0*0*******
^W1REP("H","W4DPAYK","QUERY","hxetn zecnr itl","FLD0")
-**********-
^W1REP("H","W4DPAYK","QUERY","hxetn zecnr itl","MIUN")
*1*2*3*******
^W1REP("H","W4DPAYK","QUERY","hxetn zecnr itl","SIK0")
*1*1*0*******
^W1REP("H","W4DPAYK","SIK")
1*1*1*1*1*1*1*
^W1REP("H","W4DPAYK","SIK0")
*1**0*0******
^W1REP("H","W4DPAYK","US",-1)
D DATH^W4DPAYM
^W1REP("H","W4DPAYK","US",1)
D DATH^W4DPAYK
^W1REP("H","W4DPAYK","US",2)
D HZM^W4DPAYK
^W1REP("H","W4DPMH")
zeveawe zewlgn itl zexikn
^W1REP("H","W4DPMH",0,"DAT")
jix`z;8D
^W1REP("H","W4DPMH",0,"DAT","SH")
1
^W1REP("H","W4DPMH",0,"DATT")
jix`z;8D
^W1REP("H","W4DPMH",0,"DATT","SET")
0
^W1REP("H","W4DPMH",0,"DATT","SH")
1
^W1REP("H","W4DPMH",0,"HZM")
dpnfd;7
^W1REP("H","W4DPMH",0,"HZM","SET")
0
^W1REP("H","W4DPMH",0,"HZM","SH")
1
^W1REP("H","W4DPMH",0,"MH")
xign;7
^W1REP("H","W4DPMH",0,"MH","SH")
1
^W1REP("H","W4DPMH",0,"MH1")
xign;8
^W1REP("H","W4DPMH",0,"MH1","SET")
0
^W1REP("H","W4DPMH",0,"MH1","SH")
1
^W1REP("H","W4DPMH",0,"MHL")
dwlgn;5
^W1REP("H","W4DPMH",0,"MHL","FILE")
^|$$^%W1UCI(JB)|DEP
^W1REP("H","W4DPMH",0,"MHL","OUT")
MHL1
^W1REP("H","W4DPMH",0,"MHL","SET")
0
^W1REP("H","W4DPMH",0,"MHL1")
xe`z;12H
^W1REP("H","W4DPMH",0,"MHL1","SET")
0
^W1REP("H","W4DPMH",0,"MHL1","SH")
0
^W1REP("H","W4DPMH",0,"PARIT")
hixt cew;8
^W1REP("H","W4DPMH",0,"PARIT","FILE")
^|$$^%W1UCI(JB)|PAR
^W1REP("H","W4DPMH",0,"PARIT","M2")
D PAR1^W4DPMH
^W1REP("H","W4DPMH",0,"PARIT","OUT")
PARIT1
^W1REP("H","W4DPMH",0,"PARIT","SET")
1
^W1REP("H","W4DPMH",0,"PARIT1")
hixt xe`z;18H
^W1REP("H","W4DPMH",0,"PARIT1","SET")
0
^W1REP("H","W4DPMH",0,"PARIT1","SH")
0
^W1REP("H","W4DPMH",0,"SUGP")
dveaw;5
^W1REP("H","W4DPMH",0,"SUGP","FILE")
^|$$^%W1UCI(JB)|PARSUG
^W1REP("H","W4DPMH",0,"SUGP","OUT")
SUGP1
^W1REP("H","W4DPMH",0,"SUGP","SET")
0
^W1REP("H","W4DPMH",0,"SUGP1")
dveaw xe`z;12H
^W1REP("H","W4DPMH",0,"SUGP1","SET")
0
^W1REP("H","W4DPMH",0,"SUGP1","SH")
0
^W1REP("H","W4DPMH",0,"x1")
e`viy milehia zenk;8,1
^W1REP("H","W4DPMH",0,"x2")
milehia mekq;8,1
^W1REP("H","W4DPMH",0,"x3")
ehp zenk;8,1
^W1REP("H","W4DPMH",0,"x4")
hixtl zegpd;9,1
^W1REP("H","W4DPMH",0,"x5")
zeillk zegpd;9,1
^W1REP("H","W4DPMH",0,"x6")
zexye mitih;9,1
^W1REP("H","W4DPMH",0,"x7")
ehp mekq;9,1
^W1REP("H","W4DPMH",0,"x8")
n"rn iptl;9,1
^W1REP("H","W4DPMH",0,"x9")
;,
^W1REP("H","W4DPMH","COD")
MHL*MHL1*SUGP*SUGP1*PARIT*PARIT1*MH1*DATT*HZM*x1*x2*x3*x4*x5*x6*x7*x8
^W1REP("H","W4DPMH","CT")
1*1*0*0*2*********
^W1REP("H","W4DPMH","FLD")
MHL*SUGP*PARIT*MH1*DATT*HZM*x1*x2*x3*x4*x5*x6*x7*x8
^W1REP("H","W4DPMH","FLD0")
*****-********
^W1REP("H","W4DPMH","GLOB1")
^|$$^%W1UCI(JB)|VRM(PRTN)
^W1REP("H","W4DPMH","GLOB2")
^|$$^%W1UCI(JB)|VRM(PRTN,DAT,MRK,PARIT,MH,HZM)
^W1REP("H","W4DPMH","LPT")
B
^W1REP("H","W4DPMH","MIUN")
1*2*4*5*3*********
^W1REP("H","W4DPMH","QUERY","iztewz","CT")
1*2*0*0**********
^W1REP("H","W4DPMH","QUERY","iztewz","FLD0")
****-*-******-**
^W1REP("H","W4DPMH","QUERY","iztewz","MIUN")
1*2*3*4**********
^W1REP("H","W4DPMH","QUERY","iztewz","SIK0")
1*1*0*0**********
^W1REP("H","W4DPMH","QUERY","mikix`z itl hxetn","CT")
1*1*0*0*2*********
^W1REP("H","W4DPMH","QUERY","mikix`z itl hxetn","FLD0")
*****-********
^W1REP("H","W4DPMH","QUERY","mikix`z itl hxetn","MIUN")
1*2*4*5*3*********
^W1REP("H","W4DPMH","QUERY","mikix`z itl hxetn","SIK0")
1*1*0*0*1*********
^W1REP("H","W4DPMH","QUERY","zepnfde mikix`z itl hxetn","CT")
1*1*0*0*2*0********
^W1REP("H","W4DPMH","QUERY","zepnfde mikix`z itl hxetn","FLD0")
***********-**
^W1REP("H","W4DPMH","QUERY","zepnfde mikix`z itl hxetn","MIUN")
1*2*4*5*3*6********
^W1REP("H","W4DPMH","QUERY","zepnfde mikix`z itl hxetn","SIK0")
1*1*1*0*1*0********
^W1REP("H","W4DPMH","QUERY","zeveaw `ll iztewz","CT")
1**0*0********
^W1REP("H","W4DPMH","QUERY","zeveaw `ll iztewz","FLD0")
*-***-*-******
^W1REP("H","W4DPMH","QUERY","zeveaw `ll iztewz","MIUN")
1**2*3********
^W1REP("H","W4DPMH","QUERY","zeveaw `ll iztewz","SIK0")
1**0*0***0*****
^W1REP("H","W4DPMH","QUERY","zewlgne zeveaw `ll iztewz","CT")
**0*0********
^W1REP("H","W4DPMH","QUERY","zewlgne zeveaw `ll iztewz","FLD0")
-*-***-*-******
^W1REP("H","W4DPMH","QUERY","zewlgne zeveaw `ll iztewz","MIUN")
**1*2********
^W1REP("H","W4DPMH","QUERY","zewlgne zeveaw `ll iztewz","SIK0")
**0*0***0*0****
^W1REP("H","W4DPMH","SHP","KOD")
DPMH
^W1REP("H","W4DPMH","SHP","PROG")
S MAS(5)=SSOAD
^W1REP("H","W4DPMH","SIK")
1*1*1*1*1*1*1*1*
^W1REP("H","W4DPMH","SIK0")
1*1*0*0*1*********
^W1REP("H","W4DPMH","US",2)
D DAT^W4DPMH
^W1REP("H","W4DPMH","US",4)
D PAR^W4DPMH
^W1REP("H","W4DPMH","US",5)
D MH^W4DPMH
^W1REP("H","W4DPMH","US",6)
D HZM^W4DPMH
^W1REP("H","W4DPOS")
zecnr itl izyx g"ec
^W1REP("H","W4DPOS",0,"DAT")
jix`z;8D
^W1REP("H","W4DPOS",0,"DAT","SH")
1
^W1REP("H","W4DPOS",0,"DATCB")
dpnfd zlaw jix`z;9D
^W1REP("H","W4DPOS",0,"DATCB","SET")
0
^W1REP("H","W4DPOS",0,"DATCB","SH")
1
^W1REP("H","W4DPOS",0,"EMDA")
dcnr;5
^W1REP("H","W4DPOS",0,"EMDA","SET")
1
^W1REP("H","W4DPOS",0,"EMDA","SH")
1
^W1REP("H","W4DPOS",0,"HZ")
dpnfd;7
^W1REP("H","W4DPOS",0,"HZ","SET")
1
^W1REP("H","W4DPOS",0,"HZ","SH")
1
^W1REP("H","W4DPOS",0,"LK")
gewl e` ogley;11
^W1REP("H","W4DPOS",0,"LK","SET")
0
^W1REP("H","W4DPOS",0,"LK","SH")
1
^W1REP("H","W4DPOS",0,"LK1")
gewl my;12H
^W1REP("H","W4DPOS",0,"LK1","SET")
0
^W1REP("H","W4DPOS",0,"LK1","SH")
1
^W1REP("H","W4DPOS",0,"MKBL1")
lawn my;12H
^W1REP("H","W4DPOS",0,"MKBL1","SET")
0
^W1REP("H","W4DPOS",0,"MKBL1","SH")
1
^W1REP("H","W4DPOS",0,"MSD")
sipq;5
^W1REP("H","W4DPOS",0,"MSD","FILE")
^|$$^W3MAIN|TMPMSD(PRTN)
^W1REP("H","W4DPOS",0,"MSD","M2")
S MSD1=$$MSD^W3R(MSD)
^W1REP("H","W4DPOS",0,"MSD","OUT")
MSD1
^W1REP("H","W4DPOS",0,"MSD","SET")
1
^W1REP("H","W4DPOS",0,"MSD1")
sipq my;12H
^W1REP("H","W4DPOS",0,"MSD1","SET")
0
^W1REP("H","W4DPOS",0,"MSD1","SH")
1
^W1REP("H","W4DPOS",0,"MSDR")
zecrqn zveaw;5
^W1REP("H","W4DPOS",0,"MSDR","FILE")
^|$$^W3MAIN|W3MSDR
^W1REP("H","W4DPOS",0,"MSDR","OUT")
MSDR1
^W1REP("H","W4DPOS",0,"MSDR","SET")
1
^W1REP("H","W4DPOS",0,"MSDR1")
dveaw my;12H
^W1REP("H","W4DPOS",0,"MSDR1","SET")
0
^W1REP("H","W4DPOS",0,"MSDR1","SH")
1
^W1REP("H","W4DPOS",0,"NMB")
gewl e` ogley 'qn;11
^W1REP("H","W4DPOS",0,"NMB","SET")
0
^W1REP("H","W4DPOS",0,"NMB","SH")
1
^W1REP("H","W4DPOS",0,"SHAA")
dry;5
^W1REP("H","W4DPOS",0,"SHAA","SH")
1
^W1REP("H","W4DPOS",0,"SHAACB")
dpnfd zlaw zry;5
^W1REP("H","W4DPOS",0,"SHAACB","SET")
0
^W1REP("H","W4DPOS",0,"SHAACB","SH")
1
^W1REP("H","W4DPOS",0,"TRH")
jix`z;8D
^W1REP("H","W4DPOS",0,"TRH","SET")
0
^W1REP("H","W4DPOS",0,"TRH","SH")
1
^W1REP("H","W4DPOS",0,"x1")
melyzl;8,2
^W1REP("H","W4DPOS",0,"x2")
onefn;8,2
^W1REP("H","W4DPOS",0,"x3")
.wpa.ard;8,2
^W1REP("H","W4DPOS",0,"x4")
`"k;8,2
^W1REP("H","W4DPOS",0,"x5")
dtwd;8,2
^W1REP("H","W4DPOS","COD")
TRH*MSD*MSD1*EMDA*HZ*DATCB*SHAACB*NMB*MKBL1*x1*x2*x3*x4*x5
^W1REP("H","W4DPOS","CT")
0*0*0
^W1REP("H","W4DPOS","FLD")
TRH*MSD*EMDA*HZ*DATCB*SHAACB*NMB*MKBL1*x1*x2*x3*x4*x5
^W1REP("H","W4DPOS","FLD0")
DAT*MSD*HZ
^W1REP("H","W4DPOS","GLOB1")
^|$$^W3MAIN|W4POSNET(MSDR)
^W1REP("H","W4DPOS","GLOB2")
^|$$^W3MAIN|W4POSNET(MSDR,DT,MSD,EMDA,HZ)
^W1REP("H","W4DPOS","LPT")
B
^W1REP("H","W4DPOS","MAM")
1*1*1*1*1
^W1REP("H","W4DPOS","MIUN")
1*2*3
^W1REP("H","W4DPOS","QUERY","mikix`ze mitipq itl","CT")
0*0*0
^W1REP("H","W4DPOS","QUERY","mikix`ze mitipq itl","FLD0")
DAT*MSD*HZ
^W1REP("H","W4DPOS","QUERY","mikix`ze mitipq itl","MIUN")
2*1*3
^W1REP("H","W4DPOS","QUERY","mikix`ze mitipq itl","SIK0")
1*1*0
^W1REP("H","W4DPOS","QUERY","mitipqe mikix`z itl","CT")
0*0*0
^W1REP("H","W4DPOS","QUERY","mitipqe mikix`z itl","FLD0")
DAT*MSD*HZ
^W1REP("H","W4DPOS","QUERY","mitipqe mikix`z itl","MIUN")
1*2*3
^W1REP("H","W4DPOS","QUERY","mitipqe mikix`z itl","SIK0")
1*1*0
^W1REP("H","W4DPOS","SIK")
1*1*1*1*1
^W1REP("H","W4DPOS","SIK0")
1*1*0
^W1REP("H","W4DPOS","US",0)
D DT^W4MZB
^W1REP("H","W4DPOS","US",2)
D DT^W4DPOS
^W1REP("H","W4DPOS","US",3)
D MSD^W4DPOS
^W1REP("H","W4DPOS","US",5)
D HZ^W4DPOS
^W1REP("H","W4DTIP")
mitih itl g"ec
^W1REP("H","W4DTIP",0,"ATAR")
xz` 'qn;2
^W1REP("H","W4DTIP",0,"ATAR","FILE")
^|$$^%W1UCI(JB)|W4ATAR
^W1REP("H","W4DTIP",0,"ATAR","OUT")
ATAR1
^W1REP("H","W4DTIP",0,"ATAR","SET")
0
^W1REP("H","W4DTIP",0,"ATAR1")
xz` my;12H
^W1REP("H","W4DTIP",0,"ATAR1","SET")
0
^W1REP("H","W4DTIP",0,"ATAR1","SH")
1
^W1REP("H","W4DTIP",0,"EMDA")
dcnr;4
^W1REP("H","W4DTIP",0,"EMDA","SET")
0
^W1REP("H","W4DTIP",0,"EMDA","SH")
1
^W1REP("H","W4DTIP",0,"HZM")
dpnfd;8
^W1REP("H","W4DTIP",0,"HZM","SET")
1
^W1REP("H","W4DTIP",0,"HZM","SH")
1
^W1REP("H","W4DTIP",0,"MKBL")
lawn 'qn;5
^W1REP("H","W4DTIP",0,"MKBL","M2")
S MKBL1=$$^W4NAME(MKBL)
^W1REP("H","W4DTIP",0,"MKBL","OUT")
MKBL1
^W1REP("H","W4DTIP",0,"MKBL","SET")
0
^W1REP("H","W4DTIP",0,"MKBL1")
lawn my;12H
^W1REP("H","W4DTIP",0,"MKBL1","SET")
0
^W1REP("H","W4DTIP",0,"MKBL1","SH")
1
^W1REP("H","W4DTIP",0,"MLZ")
lawn 'qn;5
^W1REP("H","W4DTIP",0,"MLZ","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","W4DTIP",0,"MLZ","M2")
S MLZ1=$$^W4NAME(MLZ)
^W1REP("H","W4DTIP",0,"MLZ","OUT")
MLZ1
^W1REP("H","W4DTIP",0,"MLZ","SET")
0
^W1REP("H","W4DTIP",0,"MLZ1")
lawn my;12H
^W1REP("H","W4DTIP",0,"MLZ1","SET")
0
^W1REP("H","W4DTIP",0,"MLZ1","SH")
1
^W1REP("H","W4DTIP",0,"NMB")
ogley;8
^W1REP("H","W4DTIP",0,"NMB","SET")
0
^W1REP("H","W4DTIP",0,"NMB","SH")
1
^W1REP("H","W4DTIP",0,"PART")
dcnr;4
^W1REP("H","W4DTIP",0,"PART","FILE")
^PLUK
^W1REP("H","W4DTIP",0,"PART","SH")
1
^W1REP("H","W4DTIP",0,"SHAA")
dry;5
^W1REP("H","W4DTIP",0,"SHAA","SET")
0
^W1REP("H","W4DTIP",0,"SHAA","SH")
1
^W1REP("H","W4DTIP",0,"SHULH")
ogley;5
^W1REP("H","W4DTIP",0,"SHULH","SH")
1
^W1REP("H","W4DTIP",0,"SUGS")
ogley beq;5
^W1REP("H","W4DTIP",0,"SUGS","FILE")
^|$$^%W1UCI(JB)|SUGS
^W1REP("H","W4DTIP",0,"SUGS","OUT")
SUGS1
^W1REP("H","W4DTIP",0,"SUGS","SET")
0
^W1REP("H","W4DTIP",0,"SUGS1")
beq xe`z;6H
^W1REP("H","W4DTIP",0,"SUGS1","SET")
0
^W1REP("H","W4DTIP",0,"SUGS1","SH")
1
^W1REP("H","W4DTIP",0,"TRH")
jix`z;8D
^W1REP("H","W4DTIP",0,"TRH","SET")
0
^W1REP("H","W4DTIP",0,"TRH","SH")
1
^W1REP("H","W4DTIP",0,"TRHT")
jix`z;8D
^W1REP("H","W4DTIP",0,"TRHT","SET")
0
^W1REP("H","W4DTIP",0,"TRHT","SH")
1
^W1REP("H","W4DTIP",0,"x1")
mitih k"dq;8,2
^W1REP("H","W4DTIP",0,"x2")
onefna mitih;8,2
^W1REP("H","W4DTIP",0,"x3")
wiya mitih;8,2
^W1REP("H","W4DTIP",0,"x4")
`"ka mitih;8,2
^W1REP("H","W4DTIP",0,"x5")
dtwda mitih;8,2
^W1REP("H","W4DTIP",0,"x6")
;,
^W1REP("H","W4DTIP",0,"x7")
tih;7,2
^W1REP("H","W4DTIP",0,"x8")
;,
^W1REP("H","W4DTIP","COD")
MKBL*MKBL1*SHAA*TRH*HZM*x1*x2*x3*x4*x5
^W1REP("H","W4DTIP","CT")
0*0*0*0*****
^W1REP("H","W4DTIP","FLD")
MKBL*SHAA*TRH*HZM*x1*x2*x3*x4*x5
^W1REP("H","W4DTIP","FLD0")
********
^W1REP("H","W4DTIP","GLOB1")
^|$$^%W1UCI(JB)|VRM(PRTN)
^W1REP("H","W4DTIP","GLOB2")
^|$$^%W1UCI(JB)|VRM(PRTN,DT,MKBL,HZM)
^W1REP("H","W4DTIP","LPT")
B
^W1REP("H","W4DTIP","MAM")
****
^W1REP("H","W4DTIP","MIUN")
2*3*1*4*****
^W1REP("H","W4DTIP","MIUN","PROG")
TRH^W4DTIP
^W1REP("H","W4DTIP","QUERY","fkexn mikix`z itl","CT")
0**0******
^W1REP("H","W4DTIP","QUERY","fkexn mikix`z itl","FLD0")
*-**-*****
^W1REP("H","W4DTIP","QUERY","fkexn mikix`z itl","MIUN")
2**1******
^W1REP("H","W4DTIP","QUERY","fkexn mikix`z itl","SIK0")
0**1******
^W1REP("H","W4DTIP","QUERY","fkexn milawn itl","CT")
0**0******
^W1REP("H","W4DTIP","QUERY","fkexn milawn itl","FLD0")
*-**-*****
^W1REP("H","W4DTIP","QUERY","fkexn milawn itl","MIUN")
1**2******
^W1REP("H","W4DTIP","QUERY","fkexn milawn itl","SIK0")
1**0******
^W1REP("H","W4DTIP","QUERY","hxetn mikix`z itl","CT")
0*0*0*0*****
^W1REP("H","W4DTIP","QUERY","hxetn mikix`z itl","FLD0")
********
^W1REP("H","W4DTIP","QUERY","hxetn mikix`z itl","MIUN")
2*3*1*4*****
^W1REP("H","W4DTIP","QUERY","hxetn mikix`z itl","SIK0")
0*0*1*0*****
^W1REP("H","W4DTIP","QUERY","hxetn milawn itl","CT")
2*0*0*0*****
^W1REP("H","W4DTIP","QUERY","hxetn milawn itl","FLD0")
********
^W1REP("H","W4DTIP","QUERY","hxetn milawn itl","MIUN")
1*3*2*4*****
^W1REP("H","W4DTIP","QUERY","hxetn milawn itl","SIK0")
1*0*1*0*****
^W1REP("H","W4DTIP","SIK")
1*1*1*1*1**1*
^W1REP("H","W4DTIP","SIK0")
0*0*1*0*****
^W1REP("H","W4DTIP","US",-1)
D DATH^W4DPAYM
^W1REP("H","W4DTIP","US",2)
D DT^W4DTIP
^W1REP("H","W4DTIP","US",3)
D MKBL^W4DTIP
^W1REP("H","W4DTIP","US",4)
D HZM^W4DTIP
^W1REP("H","W4DZC4WB")
dtewl xz`dn miiekif g"ec
^W1REP("H","W4DZC4WB",0,"HZM")
dpnfd;7
^W1REP("H","W4DZC4WB",0,"HZM","SET")
1
^W1REP("H","W4DZC4WB",0,"HZM","SH")
1
^W1REP("H","W4DZC4WB",0,"HZMBIT")
zixewn dpnfd;7
^W1REP("H","W4DZC4WB",0,"HZMBIT","SH")
1
^W1REP("H","W4DZC4WB",0,"MLZ")
lawn 'qn;5
^W1REP("H","W4DZC4WB",0,"MLZ","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","W4DZC4WB",0,"MLZ","M2")
S MLZ1=$$^W4NAME(MLZ)
^W1REP("H","W4DZC4WB",0,"MLZ","OUT")
MLZ1
^W1REP("H","W4DZC4WB",0,"MLZ","SET")
0
^W1REP("H","W4DZC4WB",0,"MLZ1")
lawn my;12H
^W1REP("H","W4DZC4WB",0,"MLZ1","SET")
0
^W1REP("H","W4DZC4WB",0,"MLZ1","SH")
1
^W1REP("H","W4DZC4WB",0,"MNL")
lhia in;5
^W1REP("H","W4DZC4WB",0,"MNL","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","W4DZC4WB",0,"MNL","OUT")
MNL1
^W1REP("H","W4DZC4WB",0,"MNL1")
my;8H
^W1REP("H","W4DZC4WB",0,"MNL1","SH")
1
^W1REP("H","W4DZC4WB",0,"MSD")
sipq 'qn;5
^W1REP("H","W4DZC4WB",0,"MSD","M2")
S MSD1=$$MSD^W3R(MSD)
^W1REP("H","W4DZC4WB",0,"MSD","OUT")
MSD1
^W1REP("H","W4DZC4WB",0,"MSD","SET")
1
^W1REP("H","W4DZC4WB",0,"MSD1")
sipq my;14H
^W1REP("H","W4DZC4WB",0,"MSD1","SET")
0
^W1REP("H","W4DZC4WB",0,"MSD1","SH")
1
^W1REP("H","W4DZC4WB",0,"NOM")
;0
^W1REP("H","W4DZC4WB",0,"NOM","SET")
0
^W1REP("H","W4DZC4WB",0,"NOM","SH")
1
^W1REP("H","W4DZC4WB",0,"OK")
dglvd;1
^W1REP("H","W4DZC4WB",0,"OK","FILE")
^|$$^%W1UCI(JB)|W4OK
^W1REP("H","W4DZC4WB",0,"OK","OUT")
OK1
^W1REP("H","W4DZC4WB",0,"OK","SET")
0
^W1REP("H","W4DZC4WB",0,"OK1")
xe`z;5
^W1REP("H","W4DZC4WB",0,"OK1","SET")
0
^W1REP("H","W4DZC4WB",0,"OK1","SH")
1
^W1REP("H","W4DZC4WB",0,"OKZIC")
dglvd cew;1
^W1REP("H","W4DZC4WB",0,"OKZIC","FILE")
^|$$^%W1UCI(JB)|W4OK
^W1REP("H","W4DZC4WB",0,"OKZIC","OUT")
OKZIC1
^W1REP("H","W4DZC4WB",0,"OKZIC","SET")
0
^W1REP("H","W4DZC4WB",0,"OKZIC1")
xe`z;3
^W1REP("H","W4DZC4WB",0,"OKZIC1","SET")
0
^W1REP("H","W4DZC4WB",0,"OKZIC1","SH")
1
^W1REP("H","W4DZC4WB",0,"SHAA")
dry;5
^W1REP("H","W4DZC4WB",0,"SHAA","SET")
0
^W1REP("H","W4DZC4WB",0,"SHAA","SH")
1
^W1REP("H","W4DZC4WB",0,"SUGT")
melyz beq ly cew;2
^W1REP("H","W4DZC4WB",0,"SUGT","FILE")
^|$$^W3MAIN|W4SUGT
^W1REP("H","W4DZC4WB",0,"SUGT","OUT")
SUGT1
^W1REP("H","W4DZC4WB",0,"SUGT","SET")
1
^W1REP("H","W4DZC4WB",0,"SUGT1")
melyz beq;10
^W1REP("H","W4DZC4WB",0,"SUGT1","SET")
0
^W1REP("H","W4DZC4WB",0,"SUGT1","SH")
1
^W1REP("H","W4DZC4WB",0,"TRH")
jix`z;8D
^W1REP("H","W4DZC4WB",0,"TRH","SET")
0
^W1REP("H","W4DZC4WB",0,"TRH","SH")
1
^W1REP("H","W4DZC4WB",0,"x1")
zixewn dpnfd 'qn;7,0
^W1REP("H","W4DZC4WB",0,"x10")
;,
^W1REP("H","W4DZC4WB",0,"x2")
iekif ly ID;14,0
^W1REP("H","W4DZC4WB",0,"x3")
iekif mekq;7,2
^W1REP("H","W4DZC4WB",0,"x4")
d`iby zrced;18,0
^W1REP("H","W4DZC4WB",0,"x5")
iekif mekq;8,2
^W1REP("H","W4DZC4WB",0,"x6")
iekif zaiq;12,0
^W1REP("H","W4DZC4WB",0,"x7")
d`iby zrced;14,0
^W1REP("H","W4DZC4WB",0,"x8")
GGG;0,0
^W1REP("H","W4DZC4WB","BASE","CT")
0*0*0*0*0
^W1REP("H","W4DZC4WB","BASE","FLD0")

^W1REP("H","W4DZC4WB","BASE","MIUN")
1*2*3*4*5
^W1REP("H","W4DZC4WB","BASE","SIK0")
0*0*0*0*0
^W1REP("H","W4DZC4WB","COD")
TRH*MSD*MSD1*HZM*SUGT*SUGT1*OKZIC*OKZIC1*x1*x2*x3*x4
^W1REP("H","W4DZC4WB","CT")
0*0*0*0*0
^W1REP("H","W4DZC4WB","FLD")
TRH*MSD*HZM*SUGT*OKZIC*x1*x2*x3*x4
^W1REP("H","W4DZC4WB","FLD0")

^W1REP("H","W4DZC4WB","GLOB1")
^|$$^W3MAIN|W4NETZ4W(MSDR)
^W1REP("H","W4DZC4WB","GLOB2")
^|$$^W3MAIN|W4NETZ4W(MSDR,DT,MSD,HZM,SUGT,NOM)
^W1REP("H","W4DZC4WB","LPT")
B
^W1REP("H","W4DZC4WB","MAM")
0*0*1*0*1*0*0*0*0*
^W1REP("H","W4DZC4WB","MIUN")
1*2*3*4*5
^W1REP("H","W4DZC4WB","QUERY","1 - iekif zepnfde mikix`z itl","CT")
0*0*0*0*0
^W1REP("H","W4DZC4WB","QUERY","1 - iekif zepnfde mikix`z itl","MIUN")
1*2*3*4*5
^W1REP("H","W4DZC4WB","QUERY","1 - iekif zepnfde mikix`z itl","SIK0")
0*0*0*0*0
^W1REP("H","W4DZC4WB","QUERY","2 - mikix`ze iekif zglvd itl","CT")
0*0*0*0*0
^W1REP("H","W4DZC4WB","QUERY","2 - mikix`ze iekif zglvd itl","MIUN")
2*3*4*5*1
^W1REP("H","W4DZC4WB","QUERY","2 - mikix`ze iekif zglvd itl","SIK0")
1*0*0*0*1
^W1REP("H","W4DZC4WB","QUERY","3 - iekif zglvde mikix`z itl","CT")
0*0*0*0*0
^W1REP("H","W4DZC4WB","QUERY","3 - iekif zglvde mikix`z itl","MIUN")
1*3*4*5*2
^W1REP("H","W4DZC4WB","QUERY","3 - iekif zglvde mikix`z itl","SIK0")
1*0*0*0*1
^W1REP("H","W4DZC4WB","QUERY","4 - mikix`ze melyz ibeq itl","CT")
0*0*0*0*0
^W1REP("H","W4DZC4WB","QUERY","4 - mikix`ze melyz ibeq itl","MIUN")
2*3*1*4*5
^W1REP("H","W4DZC4WB","QUERY","4 - mikix`ze melyz ibeq itl","SIK0")
1*0*1*0*0
^W1REP("H","W4DZC4WB","QUERY","5 - melyz ibeqe mikix`z itl","CT")
0*0*0*0*0
^W1REP("H","W4DZC4WB","QUERY","5 - melyz ibeqe mikix`z itl","MIUN")
1*3*2*4*5
^W1REP("H","W4DZC4WB","QUERY","5 - melyz ibeqe mikix`z itl","SIK0")
1*0*1*0*0
^W1REP("H","W4DZC4WB","SIK")
0*0*1*0*1*0*0*0*1*
^W1REP("H","W4DZC4WB","SIK0")
0*0*0*0*0
^W1REP("H","W4DZC4WB","US",-1)
D TRH^W4DZIC
^W1REP("H","W4DZC4WB","US",0)
D TRH^W4DZC4WB
^W1REP("H","W4DZC4WB","US",1)

^W1REP("H","W4DZC4WB","US",2)
D TRH^W4DZC4WB
^W1REP("H","W4DZC4WB","US",3)

^W1REP("H","W4DZC4WB","US",4)

^W1REP("H","W4DZC4WB","US",5)

^W1REP("H","W4DZC4WB","US",6)
D NOM^W4DZC4WB
^W1REP("H","W4DZIC")
xz`l dtewn miekif g"ec
^W1REP("H","W4DZIC",0,"HZM")
iekif zpnfd 'qn;8
^W1REP("H","W4DZIC",0,"HZM","SET")
0
^W1REP("H","W4DZIC",0,"HZM","SH")
1
^W1REP("H","W4DZIC",0,"HZMKR")
xewn zpnfd 'qn;8
^W1REP("H","W4DZIC",0,"HZMKR","SET")
0
^W1REP("H","W4DZIC",0,"HZMKR","SH")
1
^W1REP("H","W4DZIC",0,"MLZ")
lawn 'qn;5
^W1REP("H","W4DZIC",0,"MLZ","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","W4DZIC",0,"MLZ","M2")
S MLZ1=$$^W4NAME(MLZ)
^W1REP("H","W4DZIC",0,"MLZ","OUT")
MLZ1
^W1REP("H","W4DZIC",0,"MLZ","SET")
0
^W1REP("H","W4DZIC",0,"MLZ1")
lawn my;12H
^W1REP("H","W4DZIC",0,"MLZ1","SET")
0
^W1REP("H","W4DZIC",0,"MLZ1","SH")
1
^W1REP("H","W4DZIC",0,"MNL")
lhia in;5
^W1REP("H","W4DZIC",0,"MNL","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","W4DZIC",0,"MNL","M2")
S MNL1=$$^W4NAME(MNL)
^W1REP("H","W4DZIC",0,"MNL","OUT")
MNL1
^W1REP("H","W4DZIC",0,"MNL","SET")
0
^W1REP("H","W4DZIC",0,"MNL1")
my;8H
^W1REP("H","W4DZIC",0,"MNL1","SET")
0
^W1REP("H","W4DZIC",0,"MNL1","SH")
1
^W1REP("H","W4DZIC",0,"NOM")
;0
^W1REP("H","W4DZIC",0,"NOM","SET")
0
^W1REP("H","W4DZIC",0,"NOM","SH")
1
^W1REP("H","W4DZIC",0,"OK")
dglvd;1
^W1REP("H","W4DZIC",0,"OK","FILE")
^|$$^%W1UCI(JB)|W4OK
^W1REP("H","W4DZIC",0,"OK","OUT")
OK1
^W1REP("H","W4DZIC",0,"OK","SET")
0
^W1REP("H","W4DZIC",0,"OK1")
xe`z;5
^W1REP("H","W4DZIC",0,"OK1","SET")
0
^W1REP("H","W4DZIC",0,"OK1","SH")
1
^W1REP("H","W4DZIC",0,"OKZIC")
dglvd cew;1
^W1REP("H","W4DZIC",0,"OKZIC","FILE")
^|$$^%W1UCI(JB)|W4OK
^W1REP("H","W4DZIC",0,"OKZIC","OUT")
OKZIC1
^W1REP("H","W4DZIC",0,"OKZIC","SET")
0
^W1REP("H","W4DZIC",0,"OKZIC1")
xe`z;3
^W1REP("H","W4DZIC",0,"OKZIC1","SET")
0
^W1REP("H","W4DZIC",0,"OKZIC1","SH")
1
^W1REP("H","W4DZIC",0,"SHAA")
dry;5
^W1REP("H","W4DZIC",0,"SHAA","SET")
0
^W1REP("H","W4DZIC",0,"SHAA","SH")
1
^W1REP("H","W4DZIC",0,"SUGT")
melyz beq ly cew;2
^W1REP("H","W4DZIC",0,"SUGT","FILE")
^|$$^%W1UCI(JB)|W4SUGT
^W1REP("H","W4DZIC",0,"SUGT","OUT")
SUGT1
^W1REP("H","W4DZIC",0,"SUGT","SET")
0
^W1REP("H","W4DZIC",0,"SUGT1")
melyz beq;0
^W1REP("H","W4DZIC",0,"SUGT1","SET")
0
^W1REP("H","W4DZIC",0,"SUGT1","SH")
1
^W1REP("H","W4DZIC",0,"TRH")
jix`z;8D
^W1REP("H","W4DZIC",0,"TRH","SET")
0
^W1REP("H","W4DZIC",0,"TRH","SH")
1
^W1REP("H","W4DZIC",0,"x1")
`"k ly zextq 4;4,0
^W1REP("H","W4DZIC",0,"x10")
;,
^W1REP("H","W4DZIC",0,"x2")
divwfpxh ly ID;8,0
^W1REP("H","W4DZIC",0,"x3")
iekif ly ID;8,0
^W1REP("H","W4DZIC",0,"x4")
iekif onf;14,0
^W1REP("H","W4DZIC",0,"x5")
iekif mekq;8,2
^W1REP("H","W4DZIC",0,"x6")
iekif zaiq;12,0
^W1REP("H","W4DZIC",0,"x7")
d`iby zrced;14,0
^W1REP("H","W4DZIC",0,"x8")
;,
^W1REP("H","W4DZIC","BASE","CT")
0*0*0*0*0
^W1REP("H","W4DZIC","BASE","FLD0")

^W1REP("H","W4DZIC","BASE","MIUN")
1*3*2*4*5
^W1REP("H","W4DZIC","BASE","SIK0")
0*0*0*0*0
^W1REP("H","W4DZIC","COD")
TRH*HZM*HZMKR*SUGT*SUGT1*MNL*MNL1*OKZIC*OKZIC1*x1*x2*x3*x4*x5*x6*x7
^W1REP("H","W4DZIC","CT")
0*0*0*0*0
^W1REP("H","W4DZIC","FLD")
TRH*HZM*HZMKR*SUGT*MNL*OKZIC*x1*x2*x3*x4*x5*x6*x7
^W1REP("H","W4DZIC","FLD0")

^W1REP("H","W4DZIC","GLOB1")
^|$$^%W1UCI(JB)|W4ZICRES
^W1REP("H","W4DZIC","GLOB2")
^|$$^%W1UCI(JB)|W4ZICRES(DT,HZM,HZMKR,SUGT,NOM)
^W1REP("H","W4DZIC","LPT")
B
^W1REP("H","W4DZIC","MAM")
0*0*0*0*1*0*0**0*
^W1REP("H","W4DZIC","MIUN")
1*2*3*4*5
^W1REP("H","W4DZIC","QUERY","1 - zepnfde mikix`z itl","CT")
0*0*0*0*0
^W1REP("H","W4DZIC","QUERY","1 - zepnfde mikix`z itl","MIUN")
1*2*3*4*5
^W1REP("H","W4DZIC","QUERY","1 - zepnfde mikix`z itl","SIK0")
1*0*0*0*0
^W1REP("H","W4DZIC","QUERY","2 - mikix`ze iekif zglvd itl","CT")
0*0*0*0*0
^W1REP("H","W4DZIC","QUERY","2 - mikix`ze iekif zglvd itl","MIUN")
2*3*4*5*1
^W1REP("H","W4DZIC","QUERY","2 - mikix`ze iekif zglvd itl","SIK0")
1*0*0*0*1
^W1REP("H","W4DZIC","QUERY","3 - iekif zglvde mikix`z itl","CT")
0*0*0*0*0
^W1REP("H","W4DZIC","QUERY","3 - iekif zglvde mikix`z itl","MIUN")
1*3*4*5*2
^W1REP("H","W4DZIC","QUERY","3 - iekif zglvde mikix`z itl","SIK0")
1*0*0*0*1
^W1REP("H","W4DZIC","QUERY","4 - mikix`ze iekif irvan itl","CT")
0*0*0*0*0
^W1REP("H","W4DZIC","QUERY","4 - mikix`ze iekif irvan itl","MIUN")
2*3*4*1*5
^W1REP("H","W4DZIC","QUERY","4 - mikix`ze iekif irvan itl","SIK0")
1*0*0*1*0
^W1REP("H","W4DZIC","QUERY","5 - iekif irvane mikix`z itl","CT")
0*0*0*0*0
^W1REP("H","W4DZIC","QUERY","5 - iekif irvane mikix`z itl","MIUN")
1*3*4*2*5
^W1REP("H","W4DZIC","QUERY","5 - iekif irvane mikix`z itl","SIK0")
1*0*0*1*0
^W1REP("H","W4DZIC","QUERY","6 - mikix`ze melyz ibeq itl","CT")
0*0*0*0*0
^W1REP("H","W4DZIC","QUERY","6 - mikix`ze melyz ibeq itl","MIUN")
2*3*1*4*5
^W1REP("H","W4DZIC","QUERY","6 - mikix`ze melyz ibeq itl","SIK0")
1*0*1*0*0
^W1REP("H","W4DZIC","QUERY","7 - melyz ibeqe mikix`z itl","CT")
0*0*0*0*0
^W1REP("H","W4DZIC","QUERY","7 - melyz ibeqe mikix`z itl","MIUN")
1*3*2*4*5
^W1REP("H","W4DZIC","QUERY","7 - melyz ibeqe mikix`z itl","SIK0")
1*0*1*0*0
^W1REP("H","W4DZIC","SIK")
0*0*0*0*1*0*0**1*
^W1REP("H","W4DZIC","SIK0")
1*0*0*0*0
^W1REP("H","W4DZIC","US",-1)
D TRH^W4DZIC
^W1REP("H","W4DZIC","US",1)
D TRH^W4DZIC
^W1REP("H","W4DZIC","US",5)
D NOM^W4DZIC
^W1REP("H","W4DZICS")
dtewl xz`n miekif g"ec
^W1REP("H","W4DZICS",0,"HZM")
dpnfd;7
^W1REP("H","W4DZICS",0,"HZM","SET")
1
^W1REP("H","W4DZICS",0,"HZM","SH")
1
^W1REP("H","W4DZICS",0,"HZMBIT")
zixewn dpnfd;7
^W1REP("H","W4DZICS",0,"HZMBIT","SH")
1
^W1REP("H","W4DZICS",0,"MLZ")
lawn 'qn;5
^W1REP("H","W4DZICS",0,"MLZ","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","W4DZICS",0,"MLZ","M2")
S MLZ1=$$^W4NAME(MLZ)
^W1REP("H","W4DZICS",0,"MLZ","OUT")
MLZ1
^W1REP("H","W4DZICS",0,"MLZ","SET")
0
^W1REP("H","W4DZICS",0,"MLZ1")
lawn my;12H
^W1REP("H","W4DZICS",0,"MLZ1","SET")
0
^W1REP("H","W4DZICS",0,"MLZ1","SH")
1
^W1REP("H","W4DZICS",0,"MNL")
lhia in;5
^W1REP("H","W4DZICS",0,"MNL","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","W4DZICS",0,"MNL","OUT")
MNL1
^W1REP("H","W4DZICS",0,"MNL1")
my;8H
^W1REP("H","W4DZICS",0,"MNL1","SH")
1
^W1REP("H","W4DZICS",0,"NOM")
;0
^W1REP("H","W4DZICS",0,"NOM","SET")
0
^W1REP("H","W4DZICS",0,"NOM","SH")
1
^W1REP("H","W4DZICS",0,"OK")
dglvd;1
^W1REP("H","W4DZICS",0,"OK","FILE")
^|$$^%W1UCI(JB)|W4OK
^W1REP("H","W4DZICS",0,"OK","OUT")
OK1
^W1REP("H","W4DZICS",0,"OK","SET")
0
^W1REP("H","W4DZICS",0,"OK1")
xe`z;5
^W1REP("H","W4DZICS",0,"OK1","SET")
0
^W1REP("H","W4DZICS",0,"OK1","SH")
1
^W1REP("H","W4DZICS",0,"OKZIC")
dglvd cew;1
^W1REP("H","W4DZICS",0,"OKZIC","FILE")
^|$$^%W1UCI(JB)|W4OK
^W1REP("H","W4DZICS",0,"OKZIC","OUT")
OKZIC1
^W1REP("H","W4DZICS",0,"OKZIC1")
xe`z;3
^W1REP("H","W4DZICS",0,"OKZIC1","SH")
1
^W1REP("H","W4DZICS",0,"SHAA")
dry;5
^W1REP("H","W4DZICS",0,"SHAA","SET")
0
^W1REP("H","W4DZICS",0,"SHAA","SH")
1
^W1REP("H","W4DZICS",0,"SUGT")
melyz beq ly cew;2
^W1REP("H","W4DZICS",0,"SUGT","FILE")
^|$$^%W1UCI(JB)|W4SUGT
^W1REP("H","W4DZICS",0,"SUGT","OUT")
SUGT1
^W1REP("H","W4DZICS",0,"SUGT","SET")
1
^W1REP("H","W4DZICS",0,"SUGT1")
melyz beq;0
^W1REP("H","W4DZICS",0,"SUGT1","SH")
1
^W1REP("H","W4DZICS",0,"TRH")
jix`z;8D
^W1REP("H","W4DZICS",0,"TRH","SH")
1
^W1REP("H","W4DZICS",0,"x1")
zixewn dpnfd 'qn;7,0
^W1REP("H","W4DZICS",0,"x10")
;,
^W1REP("H","W4DZICS",0,"x2")
iekif ly ID;14,0
^W1REP("H","W4DZICS",0,"x3")
iekif mekq;7,2
^W1REP("H","W4DZICS",0,"x4")
d`iby zrced;18,0
^W1REP("H","W4DZICS",0,"x5")
iekif mekq;8,2
^W1REP("H","W4DZICS",0,"x6")
iekif zaiq;12,0
^W1REP("H","W4DZICS",0,"x7")
d`iby zrced;14,0
^W1REP("H","W4DZICS",0,"x8")
;,
^W1REP("H","W4DZICS","BASE","CT")

^W1REP("H","W4DZICS","BASE","FLD0")

^W1REP("H","W4DZICS","BASE","MIUN")

^W1REP("H","W4DZICS","BASE","SIK0")

^W1REP("H","W4DZICS","COD")
TRH*HZM*SUGT*SUGT1*OKZIC*OKZIC1*x1*x2*x3*x4
^W1REP("H","W4DZICS","CT")
0*0*0*0*0
^W1REP("H","W4DZICS","FLD")
TRH*HZM*SUGT*OKZIC*x1*x2*x3*x4
^W1REP("H","W4DZICS","FLD0")

^W1REP("H","W4DZICS","GLOB1")
^|$$^W3MAIN|VRM(PRTN)
^W1REP("H","W4DZICS","GLOB2")
^|$$^W3MAIN|VRM(PRTN,DT,HZM,SUGT,NOM)
^W1REP("H","W4DZICS","LPT")
B
^W1REP("H","W4DZICS","MAM")
0*0*1*0*1*0*0**0*
^W1REP("H","W4DZICS","MIUN")
1*2*3*4*5
^W1REP("H","W4DZICS","MIUN","PROG")
PREP^W4DZICS
^W1REP("H","W4DZICS","QUERY","1 - iekif zepnfde mikix`z itl","CT")
0*0*0*0*0
^W1REP("H","W4DZICS","QUERY","1 - iekif zepnfde mikix`z itl","MIUN")
1*2*3*4*5
^W1REP("H","W4DZICS","QUERY","1 - iekif zepnfde mikix`z itl","SIK0")
0*0*0*0*0
^W1REP("H","W4DZICS","QUERY","2 - mikix`ze iekif zglvd itl","CT")
0*0*0*0*0
^W1REP("H","W4DZICS","QUERY","2 - mikix`ze iekif zglvd itl","MIUN")
2*3*4*5*1
^W1REP("H","W4DZICS","QUERY","2 - mikix`ze iekif zglvd itl","SIK0")
1*0*0*0*1
^W1REP("H","W4DZICS","QUERY","3 - iekif zglvde mikix`z itl","CT")
0*0*0*0*0
^W1REP("H","W4DZICS","QUERY","3 - iekif zglvde mikix`z itl","MIUN")
1*3*4*5*2
^W1REP("H","W4DZICS","QUERY","3 - iekif zglvde mikix`z itl","SIK0")
1*0*0*0*1
^W1REP("H","W4DZICS","QUERY","4 - mikix`ze melyz ibeq itl","CT")
0*0*0*0*0
^W1REP("H","W4DZICS","QUERY","4 - mikix`ze melyz ibeq itl","MIUN")
2*3*1*4*5
^W1REP("H","W4DZICS","QUERY","4 - mikix`ze melyz ibeq itl","SIK0")
1*0*1*0*0
^W1REP("H","W4DZICS","QUERY","5 - melyz ibeqe mikix`z itl","CT")
0*0*0*0*0
^W1REP("H","W4DZICS","QUERY","5 - melyz ibeqe mikix`z itl","MIUN")
1*3*2*4*5
^W1REP("H","W4DZICS","QUERY","5 - melyz ibeqe mikix`z itl","SIK0")
1*0*1*0*0
^W1REP("H","W4DZICS","SIK")
0*0*1*0*1*0*0**1*
^W1REP("H","W4DZICS","SIK0")
0*0*0*0*0
^W1REP("H","W4DZICS","US",-1)
D TRH^W4DZIC
^W1REP("H","W4DZICS","US",1)

^W1REP("H","W4DZICS","US",2)
D TRH^W4DZICS
^W1REP("H","W4DZICS","US",3)

^W1REP("H","W4DZICS","US",4)

^W1REP("H","W4DZICS","US",5)
D NOM^W4DZICS
^W1REP("H","W4GAPNTD")
mitipq itl zexikn g%22ec
^W1REP("H","W4GAPNTD",0,"DAT")
jix`z;8D
^W1REP("H","W4GAPNTD",0,"DAT","SET")
0
^W1REP("H","W4GAPNTD",0,"DAT","SH")
1
^W1REP("H","W4GAPNTD",0,"MSD")
sipq;5
^W1REP("H","W4GAPNTD",0,"MSD","FILE")
^|$$^W3MAIN|TMPSN
^W1REP("H","W4GAPNTD",0,"MSD","M2")
S MSD1=$$MSD^W3R(MSD)
^W1REP("H","W4GAPNTD",0,"MSD","OUT")
MSD1
^W1REP("H","W4GAPNTD",0,"MSD","SET")
1
^W1REP("H","W4GAPNTD",0,"MSD1")
sipq my;15H
^W1REP("H","W4GAPNTD",0,"MSD1","OUT")
1
^W1REP("H","W4GAPNTD",0,"MSD1","SET")
0
^W1REP("H","W4GAPNTD",0,"x1")
zegpd iptl zexikn;7,2
^W1REP("H","W4GAPNTD",0,"x10")
mewna zepnfd 'qn;5,0
^W1REP("H","W4GAPNTD",0,"x11")
zgwl zepnfd 'qn;5,0
^W1REP("H","W4GAPNTD",0,"x12")
zelhean zepnfd k"dq;7,2
^W1REP("H","W4GAPNTD",0,"x13")
zegpd;7,2
^W1REP("H","W4GAPNTD",0,"x14")
miiekif;7,2
^W1REP("H","W4GAPNTD",0,"x15")
mitih;7,2
^W1REP("H","W4GAPNTD",0,"x16")
;,
^W1REP("H","W4GAPNTD",0,"x2")
ehp zexikn;7,2
^W1REP("H","W4GAPNTD",0,"x3")
hpxhpi` zexikn;7,2
^W1REP("H","W4GAPNTD",0,"x4")
migelyn k"dq;7,2
^W1REP("H","W4GAPNTD",0,"x5")
mewna k"dq;7,2
^W1REP("H","W4GAPNTD",0,"x6")
zgwl k"dq;7,2
^W1REP("H","W4GAPNTD",0,"x7")
zepnfd 'qn;5,0
^W1REP("H","W4GAPNTD",0,"x8")
hpxhpi` zepnfd 'qn;5,0
^W1REP("H","W4GAPNTD",0,"x9")
migelyn 'qn;5,0
^W1REP("H","W4GAPNTD","COD")
DAT*MSD*MSD1*x1*x2*x3*x4*x5*x6*x7*x8*x9*x10*x11*x12*x13*x14*x15
^W1REP("H","W4GAPNTD","CT")
*0*0************
^W1REP("H","W4GAPNTD","FLD")
DAT*MSD*x1*x2*x3*x4*x5*x6*x7*x8*x9*x10*x11*x12*x13*x14*x15
^W1REP("H","W4GAPNTD","FLD0")
-*M*************
^W1REP("H","W4GAPNTD","GLOB1")
^|$$^W3MAIN|W4GAPNET(MSDR)
^W1REP("H","W4GAPNTD","GLOB2")
^|$$^W3MAIN|W4GAPNET(MSDR,DT,MSD)
^W1REP("H","W4GAPNTD","LPT")
B
^W1REP("H","W4GAPNTD","MAM")
1*1*1*1*1*1*******1*1*1*
^W1REP("H","W4GAPNTD","MIUN")
**************
^W1REP("H","W4GAPNTD","QUERY","iztewz g""ec","CT")
*0*0************
^W1REP("H","W4GAPNTD","QUERY","iztewz g""ec","FLD0")
-*M*************
^W1REP("H","W4GAPNTD","QUERY","iztewz g""ec","MIUN")
**************
^W1REP("H","W4GAPNTD","QUERY","iztewz g""ec","SIK0")
*0*0************
^W1REP("H","W4GAPNTD","QUERY","mikix`z itl hxetn g""ec","CT")
0*0
^W1REP("H","W4GAPNTD","QUERY","mikix`z itl hxetn g""ec","FLD0")
DAT*MSD
^W1REP("H","W4GAPNTD","QUERY","mikix`z itl hxetn g""ec","MIUN")
1*2
^W1REP("H","W4GAPNTD","QUERY","mikix`z itl hxetn g""ec","SIK0")
1*0
^W1REP("H","W4GAPNTD","SIK")
1*1*1*1*1*1*1*1*1*1*1*1*1*1*1**1*1*1*1*1*1*
^W1REP("H","W4GAPNTD","SIK0")
*0*0************
^W1REP("H","W4GAPNTD","US",2)
D DAT^W4GAPNTD
^W1REP("H","W4GAPNTD","US",3)
D MSD^W4GAPNTD
^W1REP("H","W4GAPNTM")
drbd xewn itl zexikn g"ec
^W1REP("H","W4GAPNTM",0,"DAT")
jix`z;8D
^W1REP("H","W4GAPNTM",0,"DAT","SET")
0
^W1REP("H","W4GAPNTM",0,"DAT","SH")
1
^W1REP("H","W4GAPNTM",0,"MKR")
xewn cew;5
^W1REP("H","W4GAPNTM",0,"MKR","FILE")
^|$$^W3MAIN|W3MKR
^W1REP("H","W4GAPNTM",0,"MKR","OUT")
MKR1
^W1REP("H","W4GAPNTM",0,"MKR","SET")
1
^W1REP("H","W4GAPNTM",0,"MKR1")
xewn my;14H
^W1REP("H","W4GAPNTM",0,"MKR1","SET")
0
^W1REP("H","W4GAPNTM",0,"MKR1","SH")
1
^W1REP("H","W4GAPNTM",0,"MSD")
sipq;5
^W1REP("H","W4GAPNTM",0,"MSD","FILE")
^|$$^W3MAIN|TMPSN
^W1REP("H","W4GAPNTM",0,"MSD","M2")
S MSD1=$$MSD^W3R(MSD)
^W1REP("H","W4GAPNTM",0,"MSD","OUT")
MSD1
^W1REP("H","W4GAPNTM",0,"MSD","SET")
1
^W1REP("H","W4GAPNTM",0,"MSD1")
sipq my;15H
^W1REP("H","W4GAPNTM",0,"MSD1","SET")
0
^W1REP("H","W4GAPNTM",0,"MSD1","SH")
0
^W1REP("H","W4GAPNTM",0,"x1")
zenk;5,0
^W1REP("H","W4GAPNTM",0,"x10")
mewna zepnfd 'qn;5,0
^W1REP("H","W4GAPNTM",0,"x11")
zgwl zepnfd 'qn;5,0
^W1REP("H","W4GAPNTM",0,"x12")
milehia;7,2
^W1REP("H","W4GAPNTM",0,"x13")
zegpd;7,2
^W1REP("H","W4GAPNTM",0,"x14")
p;7,2
^W1REP("H","W4GAPNTM",0,"x15")
t;7,2
^W1REP("H","W4GAPNTM",0,"x16")
x;7,2
^W1REP("H","W4GAPNTM",0,"x17")
q;7,2
^W1REP("H","W4GAPNTM",0,"x18")
x;7,2
^W1REP("H","W4GAPNTM",0,"x19")
y;7,2
^W1REP("H","W4GAPNTM",0,"x2")
mekq;7,2
^W1REP("H","W4GAPNTM",0,"x20")
z;7,2
^W1REP("H","W4GAPNTM",0,"x21")
``;7,2
^W1REP("H","W4GAPNTM",0,"x22")
aa;7,2
^W1REP("H","W4GAPNTM",0,"x23")
;,
^W1REP("H","W4GAPNTM",0,"x3")
;,
^W1REP("H","W4GAPNTM",0,"x4")
hlee k"dq;7,2
^W1REP("H","W4GAPNTM",0,"x5")
zepnfd 'qn qia oz;5,0
^W1REP("H","W4GAPNTM",0,"x6")
qia oz k"dq;7,2
^W1REP("H","W4GAPNTM",0,"x7")
;,
^W1REP("H","W4GAPNTM",0,"x8")
hpxhpi` zepnfd 'qn;5,0
^W1REP("H","W4GAPNTM",0,"x9")
migelyn 'qn;5,0
^W1REP("H","W4GAPNTM","COD")
DAT*MSD*MSD1*MKR*MKR1*x1*x2
^W1REP("H","W4GAPNTM","CT")
*0*0************
^W1REP("H","W4GAPNTM","FLD")
DAT*MSD*MKR*x1*x2
^W1REP("H","W4GAPNTM","FLD0")
-*M*************
^W1REP("H","W4GAPNTM","GLOB1")
^|$$^W3MAIN|TMP(PRTN)
^W1REP("H","W4GAPNTM","GLOB2")
^|$$^W3MAIN|TMP(PRTN,DT,MSD,MKR)
^W1REP("H","W4GAPNTM","LPT")
B
^W1REP("H","W4GAPNTM","MAM")
*1**1**1*
^W1REP("H","W4GAPNTM","MIUN")
*2*1************
^W1REP("H","W4GAPNTM","QUERY","iztewz - mitipqe zexewn itl","CT")
*0*0************
^W1REP("H","W4GAPNTM","QUERY","iztewz - mitipqe zexewn itl","FLD0")
-*M*************
^W1REP("H","W4GAPNTM","QUERY","iztewz - mitipqe zexewn itl","MIUN")
*2*1************
^W1REP("H","W4GAPNTM","QUERY","iztewz - mitipqe zexewn itl","SIK0")
*0*1************
^W1REP("H","W4GAPNTM","QUERY","iztewz - zexewne mitipq itl","CT")
*0*0************
^W1REP("H","W4GAPNTM","QUERY","iztewz - zexewne mitipq itl","FLD0")
-*M*************
^W1REP("H","W4GAPNTM","QUERY","iztewz - zexewne mitipq itl","MIUN")
*1*2************
^W1REP("H","W4GAPNTM","QUERY","iztewz - zexewne mitipq itl","SIK0")
*1*0************
^W1REP("H","W4GAPNTM","QUERY","mikix`ze drbd zexewn , mitipq itl","CT")
0*0
^W1REP("H","W4GAPNTM","QUERY","mikix`ze drbd zexewn , mitipq itl","FLD0")
DAT*MSD
^W1REP("H","W4GAPNTM","QUERY","mikix`ze drbd zexewn , mitipq itl","MIUN")
1*2
^W1REP("H","W4GAPNTM","QUERY","mikix`ze drbd zexewn , mitipq itl","SIK0")
1*1
^W1REP("H","W4GAPNTM","QUERY","mikix`ze mitipq drbd zexewn itl","CT")
0*0*0**
^W1REP("H","W4GAPNTM","QUERY","mikix`ze mitipq drbd zexewn itl","FLD0")
****
^W1REP("H","W4GAPNTM","QUERY","mikix`ze mitipq drbd zexewn itl","MIUN")
1*3*2**
^W1REP("H","W4GAPNTM","QUERY","mikix`ze mitipq drbd zexewn itl","SIK0")
0*0*1**
^W1REP("H","W4GAPNTM","SIK")
1*1**1*1*1**1*1*1*1*1*1*1*1*1*1*1*1*1*1*1*
^W1REP("H","W4GAPNTM","SIK0")
*0*1************
^W1REP("H","W4GAPNTM","US",2)
D DAT^W4GAPNTM
^W1REP("H","W4GAPNTM","US",3)
D MSD^W4GAPNTM
^W1REP("H","W4GAPNTM","US",4)
D MKR^W4GAPNTM
^W1REP("H","W4HZC")
i`xy` iqihxk g"ec
^W1REP("H","W4HZC",0,"ASM")
`zknq`;7
^W1REP("H","W4HZC",0,"ASM","SET")
0
^W1REP("H","W4HZC",0,"ASM","SH")
1
^W1REP("H","W4HZC",0,"DAT")
jix`z;8D
^W1REP("H","W4HZC",0,"DAT","SET")
0
^W1REP("H","W4HZC",0,"DAT","SH")
1
^W1REP("H","W4HZC",0,"NCA")
i`xy` qihxk 'qn;19
^W1REP("H","W4HZC",0,"NCA","SET")
0
^W1REP("H","W4HZC",0,"NCA","SH")
1
^W1REP("H","W4HZC",0,"NDOC")
jnqn 'qn;7
^W1REP("H","W4HZC",0,"NDOC","SET")
0
^W1REP("H","W4HZC",0,"NDOC","SH")
1
^W1REP("H","W4HZC",0,"NISKA")
dwqr 'qn;7
^W1REP("H","W4HZC",0,"NISKA","SET")
0
^W1REP("H","W4HZC",0,"NISKA","SH")
1
^W1REP("H","W4HZC",0,"SUG1")
jnqn beq;10H
^W1REP("H","W4HZC",0,"SUG1","SET")
0
^W1REP("H","W4HZC",0,"SUG1","SH")
1
^W1REP("H","W4HZC",0,"SUGCA")
`"k beq;8H
^W1REP("H","W4HZC",0,"SUGCA","SET")
0
^W1REP("H","W4HZC",0,"SUGCA","SH")
1
^W1REP("H","W4HZC",0,"x1")
mekq;8,2
^W1REP("H","W4HZC",0,"x2")
;,
^W1REP("H","W4HZC","COD")
DAT*SUG1*NDOC*NISKA*NCA*ASM*SUGCA*x1
^W1REP("H","W4HZC","FLD")
DAT*SUG1*NDOC*NISKA*NCA*ASM*SUGCA*x1
^W1REP("H","W4HZC","GLOB1")
^|$$^W3MAIN|VRM(PRTN)
^W1REP("H","W4HZC","GLOB2")
^|$$^W3MAIN|VRM(PRTN,DT,SUG,IND)
^W1REP("H","W4HZC","LPT")
B
^W1REP("H","W4HZC","MAM")
1*
^W1REP("H","W4HZC","MIUN","PROG")
GET^W4HZC
^W1REP("H","W4HZC","SIK")
1*
^W1REP("H","W4HZC","US",2)
D DT^W4HZC
^W1REP("H","W4HZC","US",4)
D IND^W4HZC
^W1REP("H","W4HZCA")

^W1REP("H","W4HZCA1","COD")

^W1REP("H","W4HZCA1","GLOB1")

^W1REP("H","W4HZCA1","GLOB2")

^W1REP("H","W4HZHQ")

^W1REP("H","W4LEVD")
xvewn micaer g"ec
^W1REP("H","W4LEVD",0,"KV")
dveaw 'qn;9
^W1REP("H","W4LEVD",0,"KV","FILE")
^|$$^%W1UCI(JB)|LEVKVZ
^W1REP("H","W4LEVD",0,"KV","M2")
S KV1=$G(@$$^W4GL("LEVKVZ")@(KV))
^W1REP("H","W4LEVD",0,"KV","OUT")
KV1
^W1REP("H","W4LEVD",0,"KV","SET")
1
^W1REP("H","W4LEVD",0,"KV1")
dveaw my;12H
^W1REP("H","W4LEVD",0,"KV1","SET")
0
^W1REP("H","W4LEVD",0,"KV1","SH")
1
^W1REP("H","W4LEVD",0,"NOM")
dxey;5
^W1REP("H","W4LEVD",0,"NOM","SET")
1
^W1REP("H","W4LEVD",0,"NOM","SH")
1
^W1REP("H","W4LEVD",0,"OV")
caer 'qn;5
^W1REP("H","W4LEVD",0,"OV","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","W4LEVD",0,"OV","OUT")
STRING1
^W1REP("H","W4LEVD",0,"OV","SET")
0
^W1REP("H","W4LEVD",0,"STRING")
caer 'qn;8
^W1REP("H","W4LEVD",0,"STRING","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","W4LEVD",0,"STRING","M2")
S STRING1=$$^W4NAME(STRING)
^W1REP("H","W4LEVD",0,"STRING","OUT")
STRING1
^W1REP("H","W4LEVD",0,"STRING","SET")
1
^W1REP("H","W4LEVD",0,"STRING1")
caer my;16H
^W1REP("H","W4LEVD",0,"STRING1","SET")
0
^W1REP("H","W4LEVD",0,"STRING1","SH")
1
^W1REP("H","W4LEVD",0,"x1")
dqipk jix`z;11,0
^W1REP("H","W4LEVD",0,"x2")
mei;3,0
^W1REP("H","W4LEVD",0,"x3")
dry;5,0
^W1REP("H","W4LEVD",0,"x4")
d`ivi jix`z;11,0
^W1REP("H","W4LEVD",0,"x5")
mei;3,0
^W1REP("H","W4LEVD",0,"x6")
dry;5,0
^W1REP("H","W4LEVD",0,"x7")
zery k"dq;9,2
^W1REP("H","W4LEVD",0,"x8")
;,
^W1REP("H","W4LEVD","COD")
KV*KV1*OV*STRING1*NOM*x1*x2*x3*x4*x5*x6*x7
^W1REP("H","W4LEVD","CT")
2*0*0
^W1REP("H","W4LEVD","FLD")
KV*OV*NOM*x1*x2*x3*x4*x5*x6*x7
^W1REP("H","W4LEVD","FLD0")
*********
^W1REP("H","W4LEVD","GLOB1")
^|$$^W3MAIN|TEMP(PRTN)
^W1REP("H","W4LEVD","GLOB2")
^|$$^W3MAIN|TEMP(PRTN,KV,STRING,NOM)
^W1REP("H","W4LEVD","LPT")
B
^W1REP("H","W4LEVD","MIUN")
1*2*3
^W1REP("H","W4LEVD","QUERY","xvewn micaer g""ec","CT")
2*0*0
^W1REP("H","W4LEVD","QUERY","xvewn micaer g""ec","FLD0")
KV*STRING*NOM
^W1REP("H","W4LEVD","QUERY","xvewn micaer g""ec","MIUN")
1*2*3
^W1REP("H","W4LEVD","QUERY","xvewn micaer g""ec","SIK0")
1*1*0
^W1REP("H","W4LEVD","SIK")
******1*
^W1REP("H","W4LEVD","SIK0")
1*1*0
^W1REP("H","W4LEVD","US",2)
D KV^W4LEVD
^W1REP("H","W4LEVD","US",3)
D OV^W4LEVD
^W1REP("H","W4LEVD","US",4)
D TM^W4LEVD
^W1REP("H","W4LKHZ")
zegewl itl migelyn gec
^W1REP("H","W4LKHZ",0,"EMAIL")
l"`ec;30
^W1REP("H","W4LKHZ",0,"EMAIL","SET")
0
^W1REP("H","W4LKHZ",0,"EMAIL","SH")
1
^W1REP("H","W4LKHZ",0,"KTV")
zaezk;25H
^W1REP("H","W4LKHZ",0,"KTV","SET")
0
^W1REP("H","W4LKHZ",0,"KTV","SH")
1
^W1REP("H","W4LKHZ",0,"LK")
gewl 'qn;10
^W1REP("H","W4LKHZ",0,"LK","FILE")
^|$$^%W1UCI(JB)|LKH
^W1REP("H","W4LKHZ",0,"LK","OUT")
LK1
^W1REP("H","W4LKHZ",0,"LK","SET")
0
^W1REP("H","W4LKHZ",0,"LK1")
gewl my;25H
^W1REP("H","W4LKHZ",0,"LK1","SET")
0
^W1REP("H","W4LKHZ",0,"LK1","SH")
1
^W1REP("H","W4LKHZ",0,"TEL")
'lh;21
^W1REP("H","W4LKHZ",0,"TEL","SET")
0
^W1REP("H","W4LKHZ",0,"TEL","SH")
1
^W1REP("H","W4LKHZ",0,"x1")
zepnfd 'qn;5,0
^W1REP("H","W4LKHZ",0,"x2")
mekq;8,2
^W1REP("H","W4LKHZ",0,"x3")
;,
^W1REP("H","W4LKHZ","COD")
LK*LK1*KTV*TEL*EMAIL*x1*x2
^W1REP("H","W4LKHZ","FLD")
LK*KTV*TEL*EMAIL*x1*x2
^W1REP("H","W4LKHZ","GLOB1")
^|$$^%W1UCI(JB)|VRM(PRTN)
^W1REP("H","W4LKHZ","GLOB2")
^|$$^%W1UCI(JB)|VRM(PRTN,LK)
^W1REP("H","W4LKHZ","SIK")
1*1*
^W1REP("H","W4LKHZ","US",2)
D LK^W4DLKHZ
^W1REP("H","W4LKTN")
zyx itipqa dtwda zexikn g"ec
^W1REP("H","W4LKTN",0,"HZ")
dpnfd;7
^W1REP("H","W4LKTN",0,"HZ","SET")
1
^W1REP("H","W4LKTN",0,"HZ","SH")
1
^W1REP("H","W4LKTN",0,"LK")
gewl zz 'qn;10
^W1REP("H","W4LKTN",0,"LK","FILE")
^|$$^W3MAIN|W4LK
^W1REP("H","W4LKTN",0,"LK","M2")
S LK1=$$LK1^W4LKTN(LK,$G(MSD))
^W1REP("H","W4LKTN",0,"LK","OUT")
LK1
^W1REP("H","W4LKTN",0,"LK","SET")
1
^W1REP("H","W4LKTN",0,"LK1")
gewl zz my;15H
^W1REP("H","W4LKTN",0,"LK1","SET")
0
^W1REP("H","W4LKTN",0,"LK1","SH")
1
^W1REP("H","W4LKTN",0,"LKG")
zegewl zveaw;5
^W1REP("H","W4LKTN",0,"LKG","FILE")
^|$$^W3MAIN|TMPLKG(PRTN)
^W1REP("H","W4LKTN",0,"LKG","OUT")
LKG1
^W1REP("H","W4LKTN",0,"LKG","SET")
0
^W1REP("H","W4LKTN",0,"LKG1")
dveaw my;12H
^W1REP("H","W4LKTN",0,"LKG1","SET")
0
^W1REP("H","W4LKTN",0,"LKG1","SH")
0
^W1REP("H","W4LKTN",0,"LKR")
gewl 'qn;10
^W1REP("H","W4LKTN",0,"LKR","FILE")
^|$$^W3MAIN|W4LK
^W1REP("H","W4LKTN",0,"LKR","M2")
S LKR1=$$LK1^W4LKTN(LKR,$G(MSD))
^W1REP("H","W4LKTN",0,"LKR","OUT")
LKR1
^W1REP("H","W4LKTN",0,"LKR","SET")
1
^W1REP("H","W4LKTN",0,"LKR1")
gewl my;15
^W1REP("H","W4LKTN",0,"LKR1","SET")
0
^W1REP("H","W4LKTN",0,"LKR1","SH")
1
^W1REP("H","W4LKTN",0,"MAZMIN")
oinfnd my;12H
^W1REP("H","W4LKTN",0,"MAZMIN","SET")
0
^W1REP("H","W4LKTN",0,"MAZMIN","SH")
1
^W1REP("H","W4LKTN",0,"MSD")
sipq;5
^W1REP("H","W4LKTN",0,"MSD","FILE")
^|$$^W3MAIN|TMPMSD(PRTN)
^W1REP("H","W4LKTN",0,"MSD","M2")
S MSD1=$$MSD^W3R(MSD)
^W1REP("H","W4LKTN",0,"MSD","OUT")
MSD1
^W1REP("H","W4LKTN",0,"MSD","SET")
1
^W1REP("H","W4LKTN",0,"MSD1")
sipq my;12H
^W1REP("H","W4LKTN",0,"MSD1","SET")
0
^W1REP("H","W4LKTN",0,"MSD1","SH")
1
^W1REP("H","W4LKTN",0,"TRH")
dlaw jix`z;8D
^W1REP("H","W4LKTN",0,"TRH","SET")
0
^W1REP("H","W4LKTN",0,"TRH","SH")
1
^W1REP("H","W4LKTN",0,"TRHTO")
cri jix`z;8D
^W1REP("H","W4LKTN",0,"TRHTO","SET")
0
^W1REP("H","W4LKTN",0,"TRHTO","SH")
1
^W1REP("H","W4LKTN",0,"x1")
mekq;8,2
^W1REP("H","W4LKTN",0,"x2")
oinfnd my;12,0
^W1REP("H","W4LKTN",0,"x3")
oetlh;11,0
^W1REP("H","W4LKTN",0,"x4")
cri jix`z;8,0
^W1REP("H","W4LKTN",0,"x5")
;,
^W1REP("H","W4LKTN","COD")
LKG*LKG1*LKR*LKR1*LK*LK1*TRH*MSD*MSD1*HZ*x1*x2*x3*x4
^W1REP("H","W4LKTN","CT")
2*0*0*0
^W1REP("H","W4LKTN","FLD")
LKG*LKR*LK*TRH*MSD*HZ*x1*x2*x3*x4
^W1REP("H","W4LKTN","FLD0")
LK*TRH*MSD*HZ
^W1REP("H","W4LKTN","GLOB1")
^|$$^W3MAIN|W4LKTN(MSDR)
^W1REP("H","W4LKTN","GLOB2")
^|$$^W3MAIN|W4LKTN(MSDR,DT,MSD,LKR,LK,HZ)
^W1REP("H","W4LKTN","LPT")
B
^W1REP("H","W4LKTN","MAM")
1****
^W1REP("H","W4LKTN","MIUN")
1*2*3*4
^W1REP("H","W4LKTN","QUERY","fkexn mikix`z itl zegewl","CT")
2*0*0*0**0
^W1REP("H","W4LKTN","QUERY","fkexn mikix`z itl zegewl","FLD0")
L*T*M*H*-*
^W1REP("H","W4LKTN","QUERY","fkexn mikix`z itl zegewl","MIUN")
1*2*3*4**
^W1REP("H","W4LKTN","QUERY","fkexn mikix`z itl zegewl","SIK0")
1*1*1*0**0
^W1REP("H","W4LKTN","QUERY","fkexn zegewl itl mikix`z","CT")
0*0*2*0**0
^W1REP("H","W4LKTN","QUERY","fkexn zegewl itl mikix`z","FLD0")
L*T*M*H*-*
^W1REP("H","W4LKTN","QUERY","fkexn zegewl itl mikix`z","MIUN")
2*3*1*4**
^W1REP("H","W4LKTN","QUERY","fkexn zegewl itl mikix`z","SIK0")
1*1*1*0**0
^W1REP("H","W4LKTN","QUERY","zepnfde mikix`z itl zegewl","CT")
2*0*0*0
^W1REP("H","W4LKTN","QUERY","zepnfde mikix`z itl zegewl","FLD0")
LK*TRH*MSD*HZ
^W1REP("H","W4LKTN","QUERY","zepnfde mikix`z itl zegewl","MIUN")
1*2*3*4
^W1REP("H","W4LKTN","QUERY","zepnfde mikix`z itl zegewl","SIK0")
1*1*1*0
^W1REP("H","W4LKTN","QUERY","zepnfde zegewl itl mikix`z","CT")
0*0*2*0
^W1REP("H","W4LKTN","QUERY","zepnfde zegewl itl mikix`z","FLD0")
LK*TRH*MSD*HZ
^W1REP("H","W4LKTN","QUERY","zepnfde zegewl itl mikix`z","MIUN")
2*3*1*4
^W1REP("H","W4LKTN","QUERY","zepnfde zegewl itl mikix`z","SIK0")
1*1*1*0
^W1REP("H","W4LKTN","SIK")
1****
^W1REP("H","W4LKTN","SIK0")
1*1*1*0
^W1REP("H","W4LKTN","US",-1)
D MSDR^W4LKTN
^W1REP("H","W4LKTN","US",2)
D DT^W4LKTN
^W1REP("H","W4LKTN","US",3)
D MSD^W4LKTN
^W1REP("H","W4LKTN","US",4)
D LKR^W4LKTN
^W1REP("H","W4LKTN","US",5)
D LK^W4LKTN
^W1REP("H","W4LKTN","US",6)
D HZ^W4LKTN
^W1REP("H","W4LVDT")
mikix`z itl micaer g"ec
^W1REP("H","W4LVDT",0,"DAT")
dqipk jix`z;8D
^W1REP("H","W4LVDT",0,"DAT","SET")
0
^W1REP("H","W4LVDT",0,"DAT","SH")
1
^W1REP("H","W4LVDT",0,"KV")
dveaw 'qn;9
^W1REP("H","W4LVDT",0,"KV","FILE")
^|$$^%W1UCI(JB)|LEVKVZ
^W1REP("H","W4LVDT",0,"KV","M2")
S KV1=$G(@$$^W4GL("LEVKVZ")@(KV))
^W1REP("H","W4LVDT",0,"KV","OUT")
KV1
^W1REP("H","W4LVDT",0,"KV","SET")
0
^W1REP("H","W4LVDT",0,"KV1")
dveaw my;12H
^W1REP("H","W4LVDT",0,"KV1","SET")
0
^W1REP("H","W4LVDT",0,"KV1","SH")
1
^W1REP("H","W4LVDT",0,"NOM")
dxey;5
^W1REP("H","W4LVDT",0,"NOM","SET")
1
^W1REP("H","W4LVDT",0,"NOM","SH")
1
^W1REP("H","W4LVDT",0,"OV")
caer 'qn;5
^W1REP("H","W4LVDT",0,"OV","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","W4LVDT",0,"OV","OUT")
STRING1
^W1REP("H","W4LVDT",0,"OV","SET")
0
^W1REP("H","W4LVDT",0,"STRING")
caer 'qn;8
^W1REP("H","W4LVDT",0,"STRING","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","W4LVDT",0,"STRING","M2")
S STRING1=$$^W4NAME(STRING)
^W1REP("H","W4LVDT",0,"STRING","OUT")
STRING1
^W1REP("H","W4LVDT",0,"STRING","SET")
1
^W1REP("H","W4LVDT",0,"STRING1")
caer my;16H
^W1REP("H","W4LVDT",0,"STRING1","SET")
0
^W1REP("H","W4LVDT",0,"STRING1","SH")
1
^W1REP("H","W4LVDT",0,"x1")
mei;3,0
^W1REP("H","W4LVDT",0,"x2")
dry;5,0
^W1REP("H","W4LVDT",0,"x3")
d`ivi jix`z;11,0
^W1REP("H","W4LVDT",0,"x4")
mei;3,0
^W1REP("H","W4LVDT",0,"x5")
dry;5,0
^W1REP("H","W4LVDT",0,"x6")
zery k"dq;7,2
^W1REP("H","W4LVDT",0,"x7")
xky;7,2
^W1REP("H","W4LVDT",0,"x8")
;,
^W1REP("H","W4LVDT","COD")
DAT*OV*STRING1*NOM*x1*x2*x3*x4*x5*x6*x7
^W1REP("H","W4LVDT","CT")
2*0*0
^W1REP("H","W4LVDT","FLD")
DAT*OV*NOM*x1*x2*x3*x4*x5*x6*x7
^W1REP("H","W4LVDT","FLD0")
K*S*N******
^W1REP("H","W4LVDT","GLOB1")
^|$$^%W1UCI(JB)|TEMP(PRTN)
^W1REP("H","W4LVDT","GLOB2")
^|$$^%W1UCI(JB)|TEMP(PRTN,DT,STRING,NOM)
^W1REP("H","W4LVDT","LPT")
B
^W1REP("H","W4LVDT","MIUN")
1*2*3
^W1REP("H","W4LVDT","QUERY","mikix`z itl micaer g""ec","CT")
2*0*0
^W1REP("H","W4LVDT","QUERY","mikix`z itl micaer g""ec","FLD0")
KV*STRING*NOM
^W1REP("H","W4LVDT","QUERY","mikix`z itl micaer g""ec","MIUN")
1*2*3
^W1REP("H","W4LVDT","QUERY","mikix`z itl micaer g""ec","SIK0")
1*0*0
^W1REP("H","W4LVDT","SIK")
*****1*1*
^W1REP("H","W4LVDT","SIK0")
1*0*0
^W1REP("H","W4LVDT","US",0)
D DT^W4LVDT
^W1REP("H","W4LVDT","US",2)
D DT^W4LVDT
^W1REP("H","W4LVDT","US",3)
D OV^W4LVDT
^W1REP("H","W4LVDT","US",4)
D TM^W4LVDT
^W1REP("H","W4MHRA")
zewlgn itl zexikn
^W1REP("H","W4MHRA",0,"DAT")
jix`z;8D
^W1REP("H","W4MHRA",0,"DAT","SH")
1
^W1REP("H","W4MHRA",0,"DATT")
jix`z;8D
^W1REP("H","W4MHRA",0,"DATT","SET")
0
^W1REP("H","W4MHRA",0,"DATT","SH")
1
^W1REP("H","W4MHRA",0,"MHL")
dwlgn;5
^W1REP("H","W4MHRA",0,"MHL","FILE")
^|$$^%W1UCI(JB)|DEP
^W1REP("H","W4MHRA",0,"MHL","OUT")
MHL1
^W1REP("H","W4MHRA",0,"MHL","SET")
0
^W1REP("H","W4MHRA",0,"MHL1")
xe`z;12H
^W1REP("H","W4MHRA",0,"MHL1","SET")
0
^W1REP("H","W4MHRA",0,"MHL1","SH")
0
^W1REP("H","W4MHRA",0,"PAR")
hixt;8
^W1REP("H","W4MHRA",0,"PAR","FILE")
^|$$^%W1UCI(JB)|PAR
^W1REP("H","W4MHRA",0,"PAR","M2")
S PAR1=$$SHEM^W4P(PAR)
^W1REP("H","W4MHRA",0,"PAR","OUT")
PAR1
^W1REP("H","W4MHRA",0,"PAR","SET")
0
^W1REP("H","W4MHRA",0,"PAR1")
hixt my;12H
^W1REP("H","W4MHRA",0,"PAR1","SET")
0
^W1REP("H","W4MHRA",0,"PAR1","SH")
1
^W1REP("H","W4MHRA",0,"PARIT")
hixt cew;8.
^W1REP("H","W4MHRA",0,"PARIT","FILE")
^PAR
^W1REP("H","W4MHRA",0,"PARIT","M2")
D PAR1^L2MHIRA
^W1REP("H","W4MHRA",0,"PARIT","OUT")
PARIT1
^W1REP("H","W4MHRA",0,"PARIT1")
hixt xe`z;18H
^W1REP("H","W4MHRA",0,"PARIT1","SH")
0
^W1REP("H","W4MHRA",0,"SUGP")
dveaw;5
^W1REP("H","W4MHRA",0,"SUGP","FILE")
^|$$^%W1UCI(JB)|PARSUG
^W1REP("H","W4MHRA",0,"SUGP","OUT")
SUGP1
^W1REP("H","W4MHRA",0,"SUGP","SET")
0
^W1REP("H","W4MHRA",0,"SUGP1")
dveaw xe`z;12H
^W1REP("H","W4MHRA",0,"SUGP1","SET")
0
^W1REP("H","W4MHRA",0,"SUGP1","SH")
0
^W1REP("H","W4MHRA",0,"x1")
zenk;7,2
^W1REP("H","W4MHRA",0,"x2")
mekq;10,2
^W1REP("H","W4MHRA",0,"x3")
zegpd;7,2
^W1REP("H","W4MHRA",0,"x4")
zegpd ixg`;10,2
^W1REP("H","W4MHRA",0,"x5")
rvenn xign;10,2
^W1REP("H","W4MHRA",0,"x6")
n"rn iptl;10,2
^W1REP("H","W4MHRA",0,"x7")
;,
^W1REP("H","W4MHRA","COD")
MHL*MHL1*SUGP*SUGP1*PAR*PAR1*DATT*x1*x2*x3*x4*x5*x6
^W1REP("H","W4MHRA","CT")
1*2*0*0*2*0*0
^W1REP("H","W4MHRA","FLD")
MHL*SUGP*PAR*DATT*x1*x2*x3*x4*x5*x6
^W1REP("H","W4MHRA","FLD0")
***-****
^W1REP("H","W4MHRA","GLOB1")
^|$$^%W1UCI(JB)|PLUTOT
^W1REP("H","W4MHRA","GLOB2")
^|$$^%W1UCI(JB)|PLUTOT(DAT,MRK,PARIT)
^W1REP("H","W4MHRA","LPT")
S
^W1REP("H","W4MHRA","MIUN")
1*2*3*4*3*4**0
^W1REP("H","W4MHRA","QUERY","mini itl fkexn","CT")
1*2*0*0*2*0*0
^W1REP("H","W4MHRA","QUERY","mini itl fkexn","FLD0")
-*-*-******-*
^W1REP("H","W4MHRA","QUERY","mini itl fkexn","MIUN")
1*3*4*1*3*4**0
^W1REP("H","W4MHRA","QUERY","mini itl fkexn","SIK0")
1*1*0*0*1*0*0
^W1REP("H","W4MHRA","QUERY","mini itl hxetn","CT")
1*2*0*2*2*0*0
^W1REP("H","W4MHRA","QUERY","mini itl hxetn","FLD0")
*******
^W1REP("H","W4MHRA","QUERY","mini itl hxetn","MIUN")
1*3*4*2*3*4**0
^W1REP("H","W4MHRA","QUERY","mini itl hxetn","SIK0")
1*1*0*1*1*0*0
^W1REP("H","W4MHRA","QUERY","zeveaw ila hxetn","CT")
1*2*0*0*2*0*0
^W1REP("H","W4MHRA","QUERY","zeveaw ila hxetn","FLD0")
*-**-****
^W1REP("H","W4MHRA","QUERY","zeveaw ila hxetn","MIUN")
1*2*3*4*3*4**0
^W1REP("H","W4MHRA","QUERY","zeveaw ila hxetn","SIK0")
1*1*0*0*1*0*0
^W1REP("H","W4MHRA","QUERY","zeveawe zewlgn itl fkexn","CT")
2*0*0*0*2*0*0
^W1REP("H","W4MHRA","QUERY","zeveawe zewlgn itl fkexn","FLD0")
**-*-*****-*
^W1REP("H","W4MHRA","QUERY","zeveawe zewlgn itl fkexn","MIUN")
1*2*3*4*3*4**0
^W1REP("H","W4MHRA","QUERY","zeveawe zewlgn itl fkexn","SIK0")
1*0*0*0*1*0*0
^W1REP("H","W4MHRA","QUERY","zeveawe zewlgn itl hxetn","CT")
1*2*0*0*2*0*0
^W1REP("H","W4MHRA","QUERY","zeveawe zewlgn itl hxetn","FLD0")
***-****
^W1REP("H","W4MHRA","QUERY","zeveawe zewlgn itl hxetn","MIUN")
1*2*3*4*3*4**0
^W1REP("H","W4MHRA","QUERY","zeveawe zewlgn itl hxetn","SIK0")
1*1*0*0*1*0*0
^W1REP("H","W4MHRA","SIK")
1*1*1*1*0*1**
^W1REP("H","W4MHRA","SIK0")
1*1*0*0*1*0*0
^W1REP("H","W4MHRA","US",1)
D DAT^W4DEPGR
^W1REP("H","W4MHRA","US",3)
D PAR^W4DEPGR
^W1REP("H","W4MHRB")
zewlgn itl zexikn
^W1REP("H","W4MHRB",0,"DAT")
jix`z;8D
^W1REP("H","W4MHRB",0,"DAT","SH")
1
^W1REP("H","W4MHRB",0,"DATT")
jix`z;8D
^W1REP("H","W4MHRB",0,"DATT","SET")
0
^W1REP("H","W4MHRB",0,"DATT","SH")
1
^W1REP("H","W4MHRB",0,"MHL")
dwlgn;5
^W1REP("H","W4MHRB",0,"MHL","FILE")
^|$$^%W1UCI(JB)|DEP
^W1REP("H","W4MHRB",0,"MHL","OUT")
MHL1
^W1REP("H","W4MHRB",0,"MHL","SET")
0
^W1REP("H","W4MHRB",0,"MHL1")
xe`z;12H
^W1REP("H","W4MHRB",0,"MHL1","SET")
0
^W1REP("H","W4MHRB",0,"MHL1","SH")
0
^W1REP("H","W4MHRB",0,"PAR")
hixt;8
^W1REP("H","W4MHRB",0,"PAR","FILE")
^|$$^%W1UCI(JB)|PAR
^W1REP("H","W4MHRB",0,"PAR","M2")
S PAR1=$$SHEM^W4P(PAR)
^W1REP("H","W4MHRB",0,"PAR","OUT")
PAR1
^W1REP("H","W4MHRB",0,"PAR","SET")
0
^W1REP("H","W4MHRB",0,"PAR1")
hixt my;12H
^W1REP("H","W4MHRB",0,"PAR1","SET")
0
^W1REP("H","W4MHRB",0,"PAR1","SH")
1
^W1REP("H","W4MHRB",0,"PARIT")
hixt cew;8.
^W1REP("H","W4MHRB",0,"PARIT","FILE")
^PAR
^W1REP("H","W4MHRB",0,"PARIT","M2")
D PAR1^L2MHIRA
^W1REP("H","W4MHRB",0,"PARIT","OUT")
PARIT1
^W1REP("H","W4MHRB",0,"PARIT1")
hixt xe`z;18H
^W1REP("H","W4MHRB",0,"PARIT1","SH")
0
^W1REP("H","W4MHRB",0,"SUGP")
dveaw;5
^W1REP("H","W4MHRB",0,"SUGP","FILE")
^|$$^%W1UCI(JB)|PARSUG
^W1REP("H","W4MHRB",0,"SUGP","OUT")
SUGP1
^W1REP("H","W4MHRB",0,"SUGP","SET")
0
^W1REP("H","W4MHRB",0,"SUGP1")
dveaw xe`z;12H
^W1REP("H","W4MHRB",0,"SUGP1","SET")
0
^W1REP("H","W4MHRB",0,"SUGP1","SH")
0
^W1REP("H","W4MHRB",0,"x1")
e`viy milehia;7,1
^W1REP("H","W4MHRB",0,"x2")
ehp zenk;7,1
^W1REP("H","W4MHRB",0,"x3")
mekq;10,2
^W1REP("H","W4MHRB",0,"x4")
zepnl zegpd;10,2
^W1REP("H","W4MHRB",0,"x5")
zegpd ixg`;10,2
^W1REP("H","W4MHRB",0,"x6")
rvenn xign;10,2
^W1REP("H","W4MHRB",0,"x7")
n"rn iptl;9,2
^W1REP("H","W4MHRB",0,"x8")
n"rn iptl;9,2
^W1REP("H","W4MHRB",0,"x9")
;,
^W1REP("H","W4MHRB","COD")
MHL*MHL1*SUGP*SUGP1*PAR*PAR1*DATT*x1*x2*x3*x4*x5*x6*x7
^W1REP("H","W4MHRB","CT")
1*2*0*0*2*0*0
^W1REP("H","W4MHRB","FLD")
MHL*SUGP*PAR*DATT*x1*x2*x3*x4*x5*x6*x7
^W1REP("H","W4MHRB","FLD0")
***-****
^W1REP("H","W4MHRB","GLOB1")
^|$$^%W1UCI(JB)|PLUTOT
^W1REP("H","W4MHRB","GLOB2")
^|$$^%W1UCI(JB)|PLUTOT(DAT,MRK,PARIT)
^W1REP("H","W4MHRB","LPT")
S
^W1REP("H","W4MHRB","MIUN")
1*2*3*4*3*4**0
^W1REP("H","W4MHRB","QUERY","mini itl fkexn","CT")
1*2*0*0*2*0*0
^W1REP("H","W4MHRB","QUERY","mini itl fkexn","FLD0")
-*-*-******-*
^W1REP("H","W4MHRB","QUERY","mini itl fkexn","MIUN")
1*3*4*1*3*4**0
^W1REP("H","W4MHRB","QUERY","mini itl fkexn","SIK0")
1*1*0*0*1*0*0
^W1REP("H","W4MHRB","QUERY","mini itl hxetn","CT")
1*2*0*2*2*0*0
^W1REP("H","W4MHRB","QUERY","mini itl hxetn","FLD0")
*******
^W1REP("H","W4MHRB","QUERY","mini itl hxetn","MIUN")
1*3*4*2*3*4**0
^W1REP("H","W4MHRB","QUERY","mini itl hxetn","SIK0")
1*1*0*1*1*0*0
^W1REP("H","W4MHRB","QUERY","zeveaw ila hxetn","CT")
1*2*0*0*2*0*0
^W1REP("H","W4MHRB","QUERY","zeveaw ila hxetn","FLD0")
*-**-****
^W1REP("H","W4MHRB","QUERY","zeveaw ila hxetn","MIUN")
1*2*3*4*3*4**0
^W1REP("H","W4MHRB","QUERY","zeveaw ila hxetn","SIK0")
1*1*0*0*1*0*0
^W1REP("H","W4MHRB","QUERY","zeveawe zewlgn itl fkexn","CT")
2*0*0*0*2*0*0
^W1REP("H","W4MHRB","QUERY","zeveawe zewlgn itl fkexn","FLD0")
**-*-*****-*
^W1REP("H","W4MHRB","QUERY","zeveawe zewlgn itl fkexn","MIUN")
1*2*3*4*3*4**0
^W1REP("H","W4MHRB","QUERY","zeveawe zewlgn itl fkexn","SIK0")
1*0*0*0*1*0*0
^W1REP("H","W4MHRB","QUERY","zeveawe zewlgn itl hxetn","CT")
1*2*0*0*2*0*0
^W1REP("H","W4MHRB","QUERY","zeveawe zewlgn itl hxetn","FLD0")
***-****
^W1REP("H","W4MHRB","QUERY","zeveawe zewlgn itl hxetn","MIUN")
1*2*3*4*3*4**0
^W1REP("H","W4MHRB","QUERY","zeveawe zewlgn itl hxetn","SIK0")
1*1*0*0*1*0*0
^W1REP("H","W4MHRB","SIK")
1*1*1*1*1*0*1*1*
^W1REP("H","W4MHRB","SIK0")
1*1*0*0*1*0*0
^W1REP("H","W4MHRB","US",1)
D DAT^W4DEPGR
^W1REP("H","W4MHRB","US",3)
D PAR^W4DEPGR
^W1REP("H","W4MLMIN")
menipin i`ln zgz mi`vnp mihixt g"ec
^W1REP("H","W4MLMIN",0,"DEP")
dwlgn 'qn;5
^W1REP("H","W4MLMIN",0,"DEP","FILE")
^|$$^%W1UCI(JB)|MLDEP
^W1REP("H","W4MLMIN",0,"DEP","M2")
S DEP1=$$DEP1^W4RMMLY(PAR)
^W1REP("H","W4MLMIN",0,"DEP","OUT")
DEP1
^W1REP("H","W4MLMIN",0,"DEP","SET")
0
^W1REP("H","W4MLMIN",0,"DEP1")
dwlgn xe`z;16H
^W1REP("H","W4MLMIN",0,"DEP1","SET")
0
^W1REP("H","W4MLMIN",0,"DEP1","SH")
1
^W1REP("H","W4MLMIN",0,"KVZ")
dveaw 'qn;7
^W1REP("H","W4MLMIN",0,"KVZ","FILE")
^|$$^%W1UCI(JB)|MLSUGP
^W1REP("H","W4MLMIN",0,"KVZ","M2")
S KVZ1=$$KVZ1^W4RMMLY(PAR)
^W1REP("H","W4MLMIN",0,"KVZ","OUT")
KVZ1
^W1REP("H","W4MLMIN",0,"KVZ","SET")
0
^W1REP("H","W4MLMIN",0,"KVZ1")
dveaw my;16H
^W1REP("H","W4MLMIN",0,"KVZ1","SET")
0
^W1REP("H","W4MLMIN",0,"KVZ1","SH")
1
^W1REP("H","W4MLMIN",0,"PAR")
hixt 'qn;8
^W1REP("H","W4MLMIN",0,"PAR","FILE")
^|$$^%W1UCI(JB)|MLPAR
^W1REP("H","W4MLMIN",0,"PAR","OUT")
PAR1
^W1REP("H","W4MLMIN",0,"PAR","SET")
0
^W1REP("H","W4MLMIN",0,"PAR1")
hixt my;18H
^W1REP("H","W4MLMIN",0,"PAR1","SET")
0
^W1REP("H","W4MLMIN",0,"PAR1","SH")
1
^W1REP("H","W4MLMIN",0,"SPK")
wtq 'qn;7
^W1REP("H","W4MLMIN",0,"SPK","FILE")
^|$$^%W1UCI(JB)|W4SPK
^W1REP("H","W4MLMIN",0,"SPK","OUT")
SPK1
^W1REP("H","W4MLMIN",0,"SPK","SET")
0
^W1REP("H","W4MLMIN",0,"SPK1")
wtq my;18H
^W1REP("H","W4MLMIN",0,"SPK1","SET")
0
^W1REP("H","W4MLMIN",0,"SPK1","SH")
1
^W1REP("H","W4MLMIN",0,"x1")
dcin zcigi;10,0
^W1REP("H","W4MLMIN",0,"x2")
menipin i`ln;7,2
^W1REP("H","W4MLMIN",0,"x3")
lreta zenk;7,2
^W1REP("H","W4MLMIN",0,"x4")
yxtd;7,2
^W1REP("H","W4MLMIN",0,"x5")
;,
^W1REP("H","W4MLMIN","COD")
SPK*SPK1*DEP*DEP1*KVZ*KVZ1*PAR*PAR1*x1*x2*x3*x4
^W1REP("H","W4MLMIN","CT")
1*2*2*0
^W1REP("H","W4MLMIN","FLD")
SPK*DEP*KVZ*PAR*x1*x2*x3*x4
^W1REP("H","W4MLMIN","FLD0")
SPK*DEP*KVZ*PAR
^W1REP("H","W4MLMIN","GLOB1")
^|$$^%W1UCI(JB)|MLPAR
^W1REP("H","W4MLMIN","GLOB2")
^|$$^%W1UCI(JB)|MLPAR(PAR)
^W1REP("H","W4MLMIN","LPT")
B
^W1REP("H","W4MLMIN","MAM")
****
^W1REP("H","W4MLMIN","MIUN")
1*2*3*4
^W1REP("H","W4MLMIN","QUERY","i`lnd znx zgz mi`vnpy mihixt g""ec","CT")
1*2*2*0
^W1REP("H","W4MLMIN","QUERY","i`lnd znx zgz mi`vnpy mihixt g""ec","FLD0")
SPK*DEP*KVZ*PAR
^W1REP("H","W4MLMIN","QUERY","i`lnd znx zgz mi`vnpy mihixt g""ec","MIUN")
1*2*3*4
^W1REP("H","W4MLMIN","QUERY","i`lnd znx zgz mi`vnpy mihixt g""ec","SIK0")
1*1*1*0
^W1REP("H","W4MLMIN","SIK")
*1*1*1*
^W1REP("H","W4MLMIN","SIK0")
1*1*1*0
^W1REP("H","W4MLMIN","US",1)
D PAR^W4RMMLY
^W1REP("H","W4MLTNQ")
izenk i`ln zerepz g"ec
^W1REP("H","W4MLTNQ",0,"DAT")
jix`z;8D
^W1REP("H","W4MLTNQ",0,"DAT","SET")
0
^W1REP("H","W4MLTNQ",0,"DAT","SH")
1
^W1REP("H","W4MLTNQ",0,"DAT1")
FF;0
^W1REP("H","W4MLTNQ",0,"DAT1","SET")
0
^W1REP("H","W4MLTNQ",0,"DAT1","SH")
1
^W1REP("H","W4MLTNQ",0,"DEP")
dwlgn 'qn;5
^W1REP("H","W4MLTNQ",0,"DEP","FILE")
^|$$^%W1UCI(JB)|MLDEP
^W1REP("H","W4MLTNQ",0,"DEP","OUT")
DEP1
^W1REP("H","W4MLTNQ",0,"DEP","SET")
0
^W1REP("H","W4MLTNQ",0,"DEP1")
dwlgn my;16H
^W1REP("H","W4MLTNQ",0,"DEP1","SET")
0
^W1REP("H","W4MLTNQ",0,"DEP1","SH")
1
^W1REP("H","W4MLTNQ",0,"EM")
dcin 'gi;7H
^W1REP("H","W4MLTNQ",0,"EM","SET")
0
^W1REP("H","W4MLTNQ",0,"EM","SH")
1
^W1REP("H","W4MLTNQ",0,"PAR")
hixt cew;8
^W1REP("H","W4MLTNQ",0,"PAR","FILE")
^|$$^%W1UCI(JB)|MLPRT
^W1REP("H","W4MLTNQ",0,"PAR","M2")
S PAR1=$$MLNAME^W4MLPRT(PAR)
^W1REP("H","W4MLTNQ",0,"PAR","OUT")
PAR1
^W1REP("H","W4MLTNQ",0,"PAR","SET")
1
^W1REP("H","W4MLTNQ",0,"PAR1")
hixt my;18H
^W1REP("H","W4MLTNQ",0,"PAR1","SET")
0
^W1REP("H","W4MLTNQ",0,"PAR1","SH")
1
^W1REP("H","W4MLTNQ",0,"SUG")
dveaw 'qn;5
^W1REP("H","W4MLTNQ",0,"SUG","FILE")
^|$$^%W1UCI(JB)|MLSUGP
^W1REP("H","W4MLTNQ",0,"SUG","OUT")
SUG1
^W1REP("H","W4MLTNQ",0,"SUG","SET")
0
^W1REP("H","W4MLTNQ",0,"SUG1")
dveaw my;14
^W1REP("H","W4MLTNQ",0,"SUG1","SET")
0
^W1REP("H","W4MLTNQ",0,"SUG1","SH")
1
^W1REP("H","W4MLTNQ",0,"x1")
dcin 'gi;8,0
^W1REP("H","W4MLTNQ",0,"x2")
okxvl xign;7,1
^W1REP("H","W4MLTNQ",0,"x3")
zizlgzd dxzi;7,1
^W1REP("H","W4MLTNQ",0,"x4")
dqpkd;7,1
^W1REP("H","W4MLTNQ",0,"x5")
xfgd;7,1
^W1REP("H","W4MLTNQ",0,"x6")
d`ved;7,1
^W1REP("H","W4MLTNQ",0,"x7")
ziteq dxzi;7,1
^W1REP("H","W4MLTNQ","COD")
DEP*DEP1*SUG*SUG1*PAR*PAR1*x1*x2*x3*x4*x5*x6*x7
^W1REP("H","W4MLTNQ","CT")
2*0*0
^W1REP("H","W4MLTNQ","FLD")
DEP*SUG*PAR*x1*x2*x3*x4*x5*x6*x7
^W1REP("H","W4MLTNQ","FLD0")
DEP*SUG*PAR
^W1REP("H","W4MLTNQ","GLOB1")
^|$$^%W1UCI(JB)|VRM(PRTN)
^W1REP("H","W4MLTNQ","GLOB2")
^|$$^%W1UCI(JB)|VRM(PRTN,PAR)
^W1REP("H","W4MLTNQ","LPT")
B
^W1REP("H","W4MLTNQ","MAM")
******
^W1REP("H","W4MLTNQ","MIUN")
1*2*3
^W1REP("H","W4MLTNQ","QUERY","izenk i`ln zerepz g""ec","CT")
2*0*0
^W1REP("H","W4MLTNQ","QUERY","izenk i`ln zerepz g""ec","FLD0")
DEP*SUG*PAR
^W1REP("H","W4MLTNQ","QUERY","izenk i`ln zerepz g""ec","MIUN")
1*2*3
^W1REP("H","W4MLTNQ","QUERY","izenk i`ln zerepz g""ec","SIK0")
1*1*0
^W1REP("H","W4MLTNQ","SIK")
*1*1*1*1*1*1
^W1REP("H","W4MLTNQ","SIK0")
1*1*0
^W1REP("H","W4MLTNQ","US",2)
D PAR^W4MLTNQ
^W1REP("H","W4MNYA")
mitipq itl itqk dwica g"ec
^W1REP("H","W4MNYA",0,"DAT")
jix`z;8D
^W1REP("H","W4MNYA",0,"DAT","SET")
0
^W1REP("H","W4MNYA",0,"DAT","SH")
1
^W1REP("H","W4MNYA",0,"MSD")
dcrqn;6
^W1REP("H","W4MNYA",0,"MSD","FILE")
^|$$^W3MAIN|W3MSD
^W1REP("H","W4MNYA",0,"MSD","OUT")
MSD1
^W1REP("H","W4MNYA",0,"MSD","SET")
1
^W1REP("H","W4MNYA",0,"MSD1")
dcrqn my;10H
^W1REP("H","W4MNYA",0,"MSD1","SET")
0
^W1REP("H","W4MNYA",0,"MSD1","SH")
0
^W1REP("H","W4MNYA",0,"MSDR")
zyx;6
^W1REP("H","W4MNYA",0,"MSDR","FILE")
^["/home/www2order/app/mumps/mumps.gld"]TMPMSDR("JB1")
^W1REP("H","W4MNYA",0,"MSDR","OUT")
MSDR1
^W1REP("H","W4MNYA",0,"MSDR","SET")
0
^W1REP("H","W4MNYA",0,"MSDR1")
zyx my;12H
^W1REP("H","W4MNYA",0,"MSDR1","SET")
0
^W1REP("H","W4MNYA",0,"MSDR1","SH")
1
^W1REP("H","W4MNYA",0,"TRH")
jix`z;8D
^W1REP("H","W4MNYA",0,"TRH","SET")
0
^W1REP("H","W4MNYA",0,"TRH","SH")
1
^W1REP("H","W4MNYA",0,"x1")
itqk g"ec oeict;8,2
^W1REP("H","W4MNYA",0,"x10")
xcey;7,2
^W1REP("H","W4MNYA",0,"x11")
CAJ;7,2
^W1REP("H","W4MNYA",0,"x12")
yxtd;7,2
^W1REP("H","W4MNYA",0,"x13")
;,
^W1REP("H","W4MNYA",0,"x14")
;,
^W1REP("H","W4MNYA",0,"x2")
cf oeict;8,2
^W1REP("H","W4MNYA",0,"x3")
yxtd;7,2
^W1REP("H","W4MNYA",0,"x4")
itqk g"ec dtwd;8,2
^W1REP("H","W4MNYA",0,"x5")
cf ztwd;8,2
^W1REP("H","W4MNYA",0,"x6")
yxtd;7,2
^W1REP("H","W4MNYA",0,"x7")
zyx zexikn;8,2
^W1REP("H","W4MNYA",0,"x8")
yxtd;7,2
^W1REP("H","W4MNYA",0,"x9")
`"k;7,2
^W1REP("H","W4MNYA","COD")
TRH*MSDR*MSDR1*MSD*MSD1*x1*x2*x3*x4*x5*x6*x7*x8*x9*x10*x11*x12
^W1REP("H","W4MNYA","CT")
0*2*0
^W1REP("H","W4MNYA","FLD")
TRH*MSDR*MSD*x1*x2*x3*x4*x5*x6*x7*x8*x9*x10*x11*x12
^W1REP("H","W4MNYA","FLD0")
TRH*MSDR*MSD
^W1REP("H","W4MNYA","GLOB1")
^|$$^W3MAIN|W4MNYALL
^W1REP("H","W4MNYA","GLOB2")
^|$$^W3MAIN|W4MNYALL(DT,MSD)
^W1REP("H","W4MNYA","LPT")
B
^W1REP("H","W4MNYA","MAM")
1*1*1*1*1*1*1*1*1*1*1*1**
^W1REP("H","W4MNYA","MIUN")
3*1*2
^W1REP("H","W4MNYA","QUERY","mikix`ze zecrqn itl oein","CT")
0*2*0
^W1REP("H","W4MNYA","QUERY","mikix`ze zecrqn itl oein","FLD0")
TRH*MSDR*MSD
^W1REP("H","W4MNYA","QUERY","mikix`ze zecrqn itl oein","MIUN")
3*1*2
^W1REP("H","W4MNYA","QUERY","mikix`ze zecrqn itl oein","SIK0")
0*1*1
^W1REP("H","W4MNYA","QUERY","zecrqne mikix`z itl oein","CT")
2*0*0
^W1REP("H","W4MNYA","QUERY","zecrqne mikix`z itl oein","FLD0")
TRH*MSDR*MSD
^W1REP("H","W4MNYA","QUERY","zecrqne mikix`z itl oein","MIUN")
1*2*3
^W1REP("H","W4MNYA","QUERY","zecrqne mikix`z itl oein","SIK0")
1*1*0
^W1REP("H","W4MNYA","SIK")
1*1*1*1*1*1*1*1*1*1*1*1**
^W1REP("H","W4MNYA","SIK0")
0*1*1
^W1REP("H","W4MNYA","US",1)
D DT^W4MNYA
^W1REP("H","W4MNYA","US",2)
D MSD^W4MNYA
^W1REP("H","W4MNYZ")
mitipq itl onefn g"ec
^W1REP("H","W4MNYZ",0,"DAT")
jix`z;8D
^W1REP("H","W4MNYZ",0,"DAT","SH")
1
^W1REP("H","W4MNYZ",0,"MSD")
sipq;5
^W1REP("H","W4MNYZ",0,"MSD","FILE")
^|$$^W3MAIN|TMPSN
^W1REP("H","W4MNYZ",0,"MSD","M2")
S MSD1=$$MSD^W3R(MSD)
^W1REP("H","W4MNYZ",0,"MSD","OUT")
MSD1
^W1REP("H","W4MNYZ",0,"MSD1")
sipq my;15H
^W1REP("H","W4MNYZ",0,"MSD1","OUT")
1
^W1REP("H","W4MNYZ",0,"x1")
Z 'qn;5,0
^W1REP("H","W4MNYZ",0,"x10")
mewna zepnfd 'qn;5,0
^W1REP("H","W4MNYZ",0,"x11")
zgwl zepnfd 'qn;5,0
^W1REP("H","W4MNYZ",0,"x12")
zelhean zepnfd k"dq;7,2
^W1REP("H","W4MNYZ",0,"x13")
zegpd;7,2
^W1REP("H","W4MNYZ",0,"x14")
miiekif;7,2
^W1REP("H","W4MNYZ",0,"x15")
;,
^W1REP("H","W4MNYZ",0,"x2")
ehp oeict;8,2
^W1REP("H","W4MNYZ",0,"x3")
dtew onefn;8,2
^W1REP("H","W4MNYZ",0,"x4")
zelaw onefn;7,2
^W1REP("H","W4MNYZ",0,"x5")
onefn k"dq;7,2
^W1REP("H","W4MNYZ",0,"x6")
zgwl k"dq;7,2
^W1REP("H","W4MNYZ",0,"x7")
zepnfd 'qn;5,0
^W1REP("H","W4MNYZ",0,"x8")
hpxhpi` zepnfd 'qn;5,0
^W1REP("H","W4MNYZ",0,"x9")
migelyn 'qn;5,0
^W1REP("H","W4MNYZ","COD")
DAT*MSD*MSD1*x1*x2*x3*x4*x5
^W1REP("H","W4MNYZ","CT")
0*0
^W1REP("H","W4MNYZ","FLD")
DAT*MSD*x1*x2*x3*x4*x5
^W1REP("H","W4MNYZ","FLD0")
DAT*MSD
^W1REP("H","W4MNYZ","GLOB1")
^|M|W4MNYZ
^W1REP("H","W4MNYZ","GLOB2")
^|M|W4MNYZ(DT,MSD)
^W1REP("H","W4MNYZ","LPT")
B
^W1REP("H","W4MNYZ","MAM")
0*1*1*1*1*1*******1*1*
^W1REP("H","W4MNYZ","MIUN")
1*2
^W1REP("H","W4MNYZ","MIUN","PROG")

^W1REP("H","W4MNYZ","QUERY","iztewz g""ec","CT")
*0*0************
^W1REP("H","W4MNYZ","QUERY","iztewz g""ec","FLD0")
-*M*************
^W1REP("H","W4MNYZ","QUERY","iztewz g""ec","MIUN")
**************
^W1REP("H","W4MNYZ","QUERY","iztewz g""ec","SIK0")
*0*0************
^W1REP("H","W4MNYZ","QUERY","mikix`z itl hxetn g""ec","CT")
0*0
^W1REP("H","W4MNYZ","QUERY","mikix`z itl hxetn g""ec","FLD0")
DAT*MSD
^W1REP("H","W4MNYZ","QUERY","mikix`z itl hxetn g""ec","MIUN")
1*2
^W1REP("H","W4MNYZ","QUERY","mikix`z itl hxetn g""ec","SIK0")
1*0
^W1REP("H","W4MNYZ","SIK")
0*1*1*1*1*1*1*1*1*1*1*1*1*1**1*1*1*1*1*1*1*
^W1REP("H","W4MNYZ","SIK0")
1*0
^W1REP("H","W4MNYZ","US",1)
D DAT^W4MNYZ
^W1REP("H","W4MNYZ","US",2)
D MSD^W4MNYZ
^W1REP("H","W4MNYZ","US",3)
D MSD^W4GAPNTD
^W1REP("H","W4MZB")
(onefn) zepnfd ilehia g"ec
^W1REP("H","W4MZB",0,"DAT")
jix`z;8D
^W1REP("H","W4MZB",0,"DAT","SH")
1
^W1REP("H","W4MZB",0,"HZ")
dpnfd;7
^W1REP("H","W4MZB",0,"HZ","SH")
1
^W1REP("H","W4MZB",0,"MSD")
sipq;5
^W1REP("H","W4MZB",0,"MSD","FILE")
^|$$^W3MAIN|TMPMSD(PRTN)
^W1REP("H","W4MZB",0,"MSD","M2")
S MSD1=$$MSD^W3R(MSD)
^W1REP("H","W4MZB",0,"MSD","OUT")
MSD1
^W1REP("H","W4MZB",0,"MSD1")
sipq my;12H
^W1REP("H","W4MZB",0,"MSD1","SH")
1
^W1REP("H","W4MZB",0,"MSDR")
zecrqn zveaw;5
^W1REP("H","W4MZB",0,"MSDR","FILE")
^|$$^W3MAIN|W3MSDR
^W1REP("H","W4MZB",0,"MSDR","OUT")
MSDR1
^W1REP("H","W4MZB",0,"MSDR","SET")
1
^W1REP("H","W4MZB",0,"MSDR1")
dveaw my;12H
^W1REP("H","W4MZB",0,"MSDR1","SET")
0
^W1REP("H","W4MZB",0,"MSDR1","SH")
1
^W1REP("H","W4MZB",0,"x1")
Z 'qn;5,0
^W1REP("H","W4MZB",0,"x2")
dry;5,0
^W1REP("H","W4MZB",0,"x3")
oinfnd my;12,0
^W1REP("H","W4MZB",0,"x4")
oetlh;10,0
^W1REP("H","W4MZB",0,"x5")
lehia mekq;8,2
^W1REP("H","W4MZB","COD")
DAT*MSD*MSD1*HZ*x1*x2*x3*x4*x5
^W1REP("H","W4MZB","CT")
0*0*0
^W1REP("H","W4MZB","FLD")
DAT*MSD*HZ*x1*x2*x3*x4*x5
^W1REP("H","W4MZB","FLD0")
DAT*MSD*HZ
^W1REP("H","W4MZB","GLOB1")
^|$$^W3MAIN|W4MZB(MSDR)
^W1REP("H","W4MZB","GLOB2")
^|$$^W3MAIN|W4MZB(MSDR,DT,MSD,HZ)
^W1REP("H","W4MZB","LPT")
B
^W1REP("H","W4MZB","MAM")
0*0*0*0*1
^W1REP("H","W4MZB","MIUN")
2*1*3
^W1REP("H","W4MZB","MIUN","PROG")

^W1REP("H","W4MZB","QUERY","mikix`ze mitipq itl","CT")
0*0*0
^W1REP("H","W4MZB","QUERY","mikix`ze mitipq itl","FLD0")
DAT*MSD*HZ
^W1REP("H","W4MZB","QUERY","mikix`ze mitipq itl","MIUN")
2*1*3
^W1REP("H","W4MZB","QUERY","mikix`ze mitipq itl","SIK0")
1*1*0
^W1REP("H","W4MZB","QUERY","mitipqe mikix`z itl","CT")
0*0*0
^W1REP("H","W4MZB","QUERY","mitipqe mikix`z itl","FLD0")
DAT*MSD*HZ
^W1REP("H","W4MZB","QUERY","mitipqe mikix`z itl","MIUN")
1*2*3
^W1REP("H","W4MZB","QUERY","mitipqe mikix`z itl","SIK0")
1*1*0
^W1REP("H","W4MZB","SIK")
0*0*0*0*1
^W1REP("H","W4MZB","SIK0")
1*1*0
^W1REP("H","W4MZB","US",0)
D DT^W4MZB
^W1REP("H","W4MZB","US",2)
D DT^W4MZB
^W1REP("H","W4MZB","US",3)
D MSD^W4MZB
^W1REP("H","W4MZB","US",4)
D HZ^W4MZB
^W1REP("H","W4MZBIT")
onefna minelyz ilehia g"ec
^W1REP("H","W4MZBIT",0,"DAT")
jix`z;8D
^W1REP("H","W4MZBIT",0,"DAT","SH")
1
^W1REP("H","W4MZBIT",0,"HZ")
dpnfd;7
^W1REP("H","W4MZBIT",0,"HZ","SH")
1
^W1REP("H","W4MZBIT",0,"x1")
dry;5,0
^W1REP("H","W4MZBIT",0,"x2")
oinfnd my;12,0
^W1REP("H","W4MZBIT",0,"x3")
oetlh;10,0
^W1REP("H","W4MZBIT",0,"x4")
lehia mekq;8,2
^W1REP("H","W4MZBIT",0,"x5")
;,
^W1REP("H","W4MZBIT","BASE","CT")

^W1REP("H","W4MZBIT","BASE","FLD0")

^W1REP("H","W4MZBIT","BASE","MIUN")

^W1REP("H","W4MZBIT","BASE","SIK0")

^W1REP("H","W4MZBIT","COD")
DAT*HZ*x1*x2*x3*x4
^W1REP("H","W4MZBIT","FLD")
DAT*HZ*x1*x2*x3*x4
^W1REP("H","W4MZBIT","GLOB1")
^VRM(PRTN)
^W1REP("H","W4MZBIT","GLOB2")
^VRM(PRTN,DT,HZ)
^W1REP("H","W4MZBIT","LPT")
B
^W1REP("H","W4MZBIT","MAM")
***1*
^W1REP("H","W4MZBIT","MIUN","PROG")
TRH^W4MZBIT
^W1REP("H","W4MZBIT","QUERY","mikix`z itl","FLD0")
*-*-*-*-*
^W1REP("H","W4MZBIT","QUERY","zepnfde mikix`z itl","CT")
0*0
^W1REP("H","W4MZBIT","QUERY","zepnfde mikix`z itl","FLD0")
DAT*HZ
^W1REP("H","W4MZBIT","QUERY","zepnfde mikix`z itl","MIUN")
1*2
^W1REP("H","W4MZBIT","QUERY","zepnfde mikix`z itl","SIK0")
1*0
^W1REP("H","W4MZBIT","SIK")
***1*
^W1REP("H","W4MZBIT","US",2)
D DT^W4MZBIT
^W1REP("H","W4MZBIT","US",3)
D HZ^W4MZBIT
^W1REP("H","W4MZPR")
mixvln itl mihixt g"ec
^W1REP("H","W4MZPR",0,"MLZR")
xvln;5.
^W1REP("H","W4MZPR",0,"MLZR","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","W4MZPR",0,"MLZR","M2")
S MLZR1=$$^W4NAME(MLZR)
^W1REP("H","W4MZPR",0,"MLZR","OUT")
MLZR1
^W1REP("H","W4MZPR",0,"MLZR","SET")
1
^W1REP("H","W4MZPR",0,"MLZR1")
xvln my;12H
^W1REP("H","W4MZPR",0,"MLZR1","SET")
0
^W1REP("H","W4MZPR",0,"MLZR1","SH")
1
^W1REP("H","W4MZPR",0,"PAR")
hixt;8
^W1REP("H","W4MZPR",0,"PAR","FILE")
^|$$^%W1UCI(JB)|PAR
^W1REP("H","W4MZPR",0,"PAR","M2")
S PAR1=$$SHEM^W4P(PAR)
^W1REP("H","W4MZPR",0,"PAR","OUT")
PAR1
^W1REP("H","W4MZPR",0,"PAR","SET")
1
^W1REP("H","W4MZPR",0,"PAR1")
hixt xe`z;20H
^W1REP("H","W4MZPR",0,"PAR1","SET")
0
^W1REP("H","W4MZPR",0,"PAR1","SH")
0
^W1REP("H","W4MZPR",0,"SUGP")
hixt beq;3
^W1REP("H","W4MZPR",0,"SUGP","FILE")
^|$$^%W1UCI(JB)|PARSUG
^W1REP("H","W4MZPR",0,"SUGP","OUT")
SUGP1
^W1REP("H","W4MZPR",0,"SUGP","SET")
1
^W1REP("H","W4MZPR",0,"SUGP1")
beq xe`z;10H
^W1REP("H","W4MZPR",0,"SUGP1","SET")
0
^W1REP("H","W4MZPR",0,"SUGP1","SH")
1
^W1REP("H","W4MZPR",0,"x1")
zenk;5,0
^W1REP("H","W4MZPR",0,"x2")
hixtl dgpd;10,2
^W1REP("H","W4MZPR",0,"x3")
ehp mekq;10,2
^W1REP("H","W4MZPR",0,"x4")
;,
^W1REP("H","W4MZPR","COD")
MLZR*MLZR1*SUGP*SUGP1*PAR*PAR1*x1*x2*x3
^W1REP("H","W4MZPR","CT")
0*2*0*0*0*0*0
^W1REP("H","W4MZPR","FLD")
MLZR*SUGP*PAR*x1*x2*x3
^W1REP("H","W4MZPR","FLD0")
*****
^W1REP("H","W4MZPR","GLOB1")
^|$$^%W1UCI(JB)|VRM(PRTN)
^W1REP("H","W4MZPR","GLOB2")
^|$$^%W1UCI(JB)|VRM(PRTN,MLZR,SUGP,PAR)
^W1REP("H","W4MZPR","LPT")
S
^W1REP("H","W4MZPR","MIUN")
3*1*2*4*2*0*0
^W1REP("H","W4MZPR","QUERY","mihixt itl mixvln","CT")
1*0*0****
^W1REP("H","W4MZPR","QUERY","mihixt itl mixvln","FLD0")
******
^W1REP("H","W4MZPR","QUERY","mihixt itl mixvln","MIUN")
1*2*3****
^W1REP("H","W4MZPR","QUERY","mihixt itl mixvln","SIK0")
1*1*0****
^W1REP("H","W4MZPR","QUERY","mixvln itl mihixt","CT")
0*2*0*0*0*0*0
^W1REP("H","W4MZPR","QUERY","mixvln itl mihixt","FLD0")
*****
^W1REP("H","W4MZPR","QUERY","mixvln itl mihixt","MIUN")
3*1*2*4*2*0*0
^W1REP("H","W4MZPR","QUERY","mixvln itl mihixt","SIK0")
0*1*1*0*0*0*0
^W1REP("H","W4MZPR","SHP","KOD")
P1DMZPR
^W1REP("H","W4MZPR","SHP","PROG")
S MAS(5)=MEDAT,MAS(10)=ADDAT
^W1REP("H","W4MZPR","SIK")
1*1*1*
^W1REP("H","W4MZPR","SIK0")
0*1*1*0*0*0*0
^W1REP("H","W4MZPR","US",4)
D PAR^W4DMZPR
^W1REP("H","W4NETZIC")
xz%60l dtewn miekif g%22ec
^W1REP("H","W4NETZIC",0,"HZM")
dpnfd;7
^W1REP("H","W4NETZIC",0,"HZM","SET")
1
^W1REP("H","W4NETZIC",0,"HZM","SH")
1
^W1REP("H","W4NETZIC",0,"MSD")
sipq 'qn;5
^W1REP("H","W4NETZIC",0,"MSD","FILE")
^|$$^%W1UCI(JB)|MSD1
^W1REP("H","W4NETZIC",0,"MSD","M2")
S MSD1=$$MSD^W3R(MSD)
^W1REP("H","W4NETZIC",0,"MSD","SET")
1
^W1REP("H","W4NETZIC",0,"MSD","SH")
1
^W1REP("H","W4NETZIC",0,"MSD1")
sipq my;14H
^W1REP("H","W4NETZIC",0,"MSD1","SET")
0
^W1REP("H","W4NETZIC",0,"MSD1","SH")
1
^W1REP("H","W4NETZIC",0,"OKZIC")
dglvd cew;1
^W1REP("H","W4NETZIC",0,"OKZIC","FILE")
^|$$^%W1UCI(JB)|W4OK
^W1REP("H","W4NETZIC",0,"OKZIC","OUT")
OKZIC1
^W1REP("H","W4NETZIC",0,"OKZIC","SET")
0
^W1REP("H","W4NETZIC",0,"OKZIC1")
xe`z;3
^W1REP("H","W4NETZIC",0,"OKZIC1","SET")
0
^W1REP("H","W4NETZIC",0,"OKZIC1","SH")
1
^W1REP("H","W4NETZIC",0,"SUGT")
melyz beq ly cew;3
^W1REP("H","W4NETZIC",0,"SUGT","FILE")
^|$$^W3MAIN|W4SUGT
^W1REP("H","W4NETZIC",0,"SUGT","OUT")
SUGT1
^W1REP("H","W4NETZIC",0,"SUGT","SET")
1
^W1REP("H","W4NETZIC",0,"SUGT1")
melyz beq;10H
^W1REP("H","W4NETZIC",0,"SUGT1","SET")
0
^W1REP("H","W4NETZIC",0,"SUGT1","SH")
1
^W1REP("H","W4NETZIC",0,"TRH")
jix`z;8D
^W1REP("H","W4NETZIC",0,"TRH","SET")
0
^W1REP("H","W4NETZIC",0,"TRH","SH")
1
^W1REP("H","W4NETZIC",0,"x1")
i`xy`.k 'qn;16,0
^W1REP("H","W4NETZIC",0,"x2")
iekif ly ID;16,0
^W1REP("H","W4NETZIC",0,"x3")
divwfpxh ly ID;16,0
^W1REP("H","W4NETZIC",0,"x4")
iekif ly onf;14,0
^W1REP("H","W4NETZIC",0,"x5")
ikif mekq;7,2
^W1REP("H","W4NETZIC",0,"x6")
daiq;14,0
^W1REP("H","W4NETZIC",0,"x7")
xy`n ly my;14,0
^W1REP("H","W4NETZIC",0,"x8")
d`iby zrced;16,0
^W1REP("H","W4NETZIC","COD")
TRH*MSD*MSD1*HZM*SUGT*SUGT1*OKZIC*OKZIC1*x1*x2*x3*x4*x5*x6*x7*x8
^W1REP("H","W4NETZIC","FLD")
TRH*MSD*MSD1*HZM*SUGT*OKZIC*x1*x2*x3*x4*x5*x6*x7*x8
^W1REP("H","W4NETZIC","GLOB1")
^|$$^W3MAIN|W4NETZIC(MSDR)
^W1REP("H","W4NETZIC","GLOB2")
^|$$^W3MAIN|W4NETZIC(MSDR,DT,MSD,HZM,SUGT,NOM)
^W1REP("H","W4NETZIC","LPT")
B
^W1REP("H","W4NETZIC","MAM")
0*0*0*0*1*0*0*0
^W1REP("H","W4NETZIC","SIK")
0*0*0*0*1*0*0*0
^W1REP("H","W4NETZIC","US",2)
D TRH^W4NETZIC
^W1REP("H","W4NETZIC","US",3)
S MSD1=$$MSD^W3R(MSD)
^W1REP("H","W4NETZIC","US",6)
D NOM^W4NETZIC
^W1REP("H","W4PAR")
mihixt zlah
^W1REP("H","W4PAR",0,"KVZ")
mihixt zveaw;8
^W1REP("H","W4PAR",0,"KVZ","FILE")
^|$$^%W1UCI(JB)|PARSUG
^W1REP("H","W4PAR",0,"KVZ","OUT")
KVZ1
^W1REP("H","W4PAR",0,"KVZ","SET")
0
^W1REP("H","W4PAR",0,"KVZ1")
dveaw my;14H
^W1REP("H","W4PAR",0,"KVZ1","SET")
0
^W1REP("H","W4PAR",0,"KVZ1","SH")
1
^W1REP("H","W4PAR",0,"MH")
xign;8
^W1REP("H","W4PAR",0,"MH","SET")
0
^W1REP("H","W4PAR",0,"MH","SH")
1
^W1REP("H","W4PAR",0,"PAR")
hixt 'qn;8
^W1REP("H","W4PAR",0,"PAR","FILE")
^|$$^%W1UCI(JB)|PAR
^W1REP("H","W4PAR",0,"PAR","OUT")
PAR1
^W1REP("H","W4PAR",0,"PAR","SET")
0
^W1REP("H","W4PAR",0,"PAR1")
hixt my;22H
^W1REP("H","W4PAR",0,"PAR1","SET")
0
^W1REP("H","W4PAR",0,"PAR1","SH")
1
^W1REP("H","W4PAR","COD")
KVZ*KVZ1*PAR*PAR1*MH
^W1REP("H","W4PAR","FLD")
KVZ*PAR*MH
^W1REP("H","W4PAR","GLOB1")
^|$$^%W1UCI(JB)|PAR
^W1REP("H","W4PAR","GLOB2")
^|$$^%W1UCI(JB)|PAR(PAR)
^W1REP("H","W4PARMH")
mixign iiepiy lexehext
^W1REP("H","W4PARMH",0,"CD")
hixt cew;8
^W1REP("H","W4PARMH",0,"CD","FILE")
^|$$^%W1UCI(JB)|PAR
^W1REP("H","W4PARMH",0,"CD","OUT")
CD1
^W1REP("H","W4PARMH",0,"CD1")
hixt my;20H
^W1REP("H","W4PARMH",0,"CD1","SH")
1
^W1REP("H","W4PARMH",0,"TRH")
jix`z;8D
^W1REP("H","W4PARMH",0,"TRH","SH")
1
^W1REP("H","W4PARMH",0,"x1")
oyi xign;7,2
^W1REP("H","W4PARMH",0,"x2")
ycg xign;7,2
^W1REP("H","W4PARMH",0,"x3")
;,
^W1REP("H","W4PARMH","BASE","CT")
0*0
^W1REP("H","W4PARMH","BASE","FLD0")
TRH*CD
^W1REP("H","W4PARMH","BASE","MIUN")
1*2
^W1REP("H","W4PARMH","BASE","SIK0")
0*0
^W1REP("H","W4PARMH","COD")
TRH*CD*CD1*x1*x2
^W1REP("H","W4PARMH","CT")
0*0
^W1REP("H","W4PARMH","FLD")
TRH*CD*x1*x2
^W1REP("H","W4PARMH","FLD0")
TRH*CD
^W1REP("H","W4PARMH","GLOB1")
^PARMH
^W1REP("H","W4PARMH","GLOB2")
^PARMH(DT,CD)
^W1REP("H","W4PARMH","LPT")
B
^W1REP("H","W4PARMH","MAM")
0*0*
^W1REP("H","W4PARMH","MIUN")
2*1
^W1REP("H","W4PARMH","QUERY","mihixte mikix`z itl lewehext","CT")
0*0
^W1REP("H","W4PARMH","QUERY","mihixte mikix`z itl lewehext","FLD0")
TRH*CD
^W1REP("H","W4PARMH","QUERY","mihixte mikix`z itl lewehext","MIUN")
1*2
^W1REP("H","W4PARMH","QUERY","mihixte mikix`z itl lewehext","SIK0")
0*0
^W1REP("H","W4PARMH","QUERY","mikix`ze mihixt itl lewehext","CT")
0*0
^W1REP("H","W4PARMH","QUERY","mikix`ze mihixt itl lewehext","FLD0")
TRH*CD
^W1REP("H","W4PARMH","QUERY","mikix`ze mihixt itl lewehext","MIUN")
2*1
^W1REP("H","W4PARMH","QUERY","mikix`ze mihixt itl lewehext","SIK0")
0*0
^W1REP("H","W4PARMH","SIK")
0*0*
^W1REP("H","W4PARMH","SIK0")
0*0
^W1REP("H","W4PARMH","US",-1)
S TRH=$ZD(DT,"DD.MM.YY")
^W1REP("H","W4PARMH","US",1)
D DT^W4PARMH
^W1REP("H","W4PARMH","US",2)
D PAR^W4PARMH
^W1REP("H","W4PARS")
zery itl mihixt g"ec
^W1REP("H","W4PARS",0,"DAT")
;0
^W1REP("H","W4PARS",0,"DAT","SH")
1
^W1REP("H","W4PARS",0,"DEP")
dwlgn;5
^W1REP("H","W4PARS",0,"DEP","FILE")
^|$$^%W1UCI(JB)|DEP
^W1REP("H","W4PARS",0,"DEP","OUT")
DEP1
^W1REP("H","W4PARS",0,"DEP","SET")
0
^W1REP("H","W4PARS",0,"DEP1")
dwlgn my;12H
^W1REP("H","W4PARS",0,"DEP1","SET")
0
^W1REP("H","W4PARS",0,"DEP1","SH")
1
^W1REP("H","W4PARS",0,"PAR")
hixt;8
^W1REP("H","W4PARS",0,"PAR","FILE")
^|$$^%W1UCI(JB)|PAR
^W1REP("H","W4PARS",0,"PAR","M2")
S PAR1=$$SHEM1^W4P(PAR)
^W1REP("H","W4PARS",0,"PAR","OUT")
PAR1
^W1REP("H","W4PARS",0,"PAR","SET")
1
^W1REP("H","W4PARS",0,"PAR1")
hixt xe`z;20H
^W1REP("H","W4PARS",0,"PAR1","SET")
0
^W1REP("H","W4PARS",0,"PAR1","SH")
0
^W1REP("H","W4PARS",0,"SHAA")
dry;5
^W1REP("H","W4PARS",0,"SHAA","SH")
1
^W1REP("H","W4PARS",0,"SHAA1")
dry;8
^W1REP("H","W4PARS",0,"SHAA1","SET")
0
^W1REP("H","W4PARS",0,"SHAA1","SH")
1
^W1REP("H","W4PARS",0,"SUGP")
dveaw;5
^W1REP("H","W4PARS",0,"SUGP","FILE")
^|$$^%W1UCI(JB)|PARSUG
^W1REP("H","W4PARS",0,"SUGP","OUT")
SUGP1
^W1REP("H","W4PARS",0,"SUGP","SET")
0
^W1REP("H","W4PARS",0,"SUGP1")
dveaw xe`z;11H
^W1REP("H","W4PARS",0,"SUGP1","SET")
0
^W1REP("H","W4PARS",0,"SUGP1","SH")
1
^W1REP("H","W4PARS",0,"TRH")
jix`z;8D
^W1REP("H","W4PARS",0,"TRH","SET")
0
^W1REP("H","W4PARS",0,"TRH","SH")
1
^W1REP("H","W4PARS",0,"x1")
zenk;6,0
^W1REP("H","W4PARS",0,"x2")
mekq;9,2
^W1REP("H","W4PARS",0,"x3")
dgpd;8,2
^W1REP("H","W4PARS",0,"x4")
k"dq;9,2
^W1REP("H","W4PARS",0,"x5")
;,
^W1REP("H","W4PARS","COD")
DEP*DEP1*SHAA1*TRH*SUGP*SUGP1*PAR*PAR1*x1*x2*x3*x4
^W1REP("H","W4PARS","CT")
2*2**2*0****
^W1REP("H","W4PARS","FLD")
DEP*SHAA1*TRH*SUGP*PAR*x1*x2*x3*x4
^W1REP("H","W4PARS","FLD0")
**-******
^W1REP("H","W4PARS","GLOB1")
^|$$^%W1UCI(JB)|PLUTOT
^W1REP("H","W4PARS","GLOB2")
^|$$^%W1UCI(JB)|PLUTOT(DAT,MRK,PAR,SHAA)
^W1REP("H","W4PARS","LPT")
B
^W1REP("H","W4PARS","MIUN")
2*1**3*4****
^W1REP("H","W4PARS","QUERY",".mihixte zery itl hxetn","CT")
2*2**2*0****
^W1REP("H","W4PARS","QUERY",".mihixte zery itl hxetn","FLD0")
**-******
^W1REP("H","W4PARS","QUERY",".mihixte zery itl hxetn","MIUN")
2*1**3*4****
^W1REP("H","W4PARS","QUERY",".mihixte zery itl hxetn","SIK0")
1*1**1*0****
^W1REP("H","W4PARS","QUERY",".zerye mihixt itl hxetn","CT")
1*1**2*0****
^W1REP("H","W4PARS","QUERY",".zerye mihixt itl hxetn","FLD0")
**-******
^W1REP("H","W4PARS","QUERY",".zerye mihixt itl hxetn","MIUN")
1*2**3*4****
^W1REP("H","W4PARS","QUERY",".zerye mihixt itl hxetn","SIK0")
1*1**1*0****
^W1REP("H","W4PARS","QUERY","fkexn","CT")
1*0*2*2*0
^W1REP("H","W4PARS","QUERY","fkexn","FLD0")
-**-*-*-*-***
^W1REP("H","W4PARS","QUERY","fkexn","MIUN")
1*1*1*2*3
^W1REP("H","W4PARS","QUERY","fkexn","SIK0")
1*0*1*1*0
^W1REP("H","W4PARS","QUERY","fkexn mihixt itl g""ec","CT")
1***2*0****
^W1REP("H","W4PARS","QUERY","fkexn mihixt itl g""ec","FLD0")
*-*-******
^W1REP("H","W4PARS","QUERY","fkexn mihixt itl g""ec","MIUN")
1***2*3****
^W1REP("H","W4PARS","QUERY","fkexn mihixt itl g""ec","SIK0")
1***1*0*0***
^W1REP("H","W4PARS","QUERY","mikix`z itl hxetn","CT")
1*1*2*2*0***
^W1REP("H","W4PARS","QUERY","mikix`z itl hxetn","FLD0")
*******
^W1REP("H","W4PARS","QUERY","mikix`z itl hxetn","MIUN")
1*2*3*4*5***
^W1REP("H","W4PARS","QUERY","mikix`z itl hxetn","SIK0")
1*1*1*1*0***
^W1REP("H","W4PARS","SHP","KOD")
PARS
^W1REP("H","W4PARS","SHP","PROG")
S MAS(5)=$$^%L1DC(METRH,1),MAS(10)=$$^%L1DC(ADTRH,1),MAS(15)=MESHAA1#24,MAS(20)=$S(ADSHAA1<40:ADSHAA1#24,1:ADSHAA1)
^W1REP("H","W4PARS","SIK")
1*1*1*1*
^W1REP("H","W4PARS","SIK0")
1*1**1*0****
^W1REP("H","W4PARS","US",1)
D DAT^W4DPARS
^W1REP("H","W4PARS","US",3)
D PAR^W4DPARS
^W1REP("H","W4PARS","US",4)
D SHAA^W4DPARS
^W1REP("H","W4PRHL")
zegewl itl mihixt zxikn g"ec 
^W1REP("H","W4PRHL",0,"HB")
zipeayg;8
^W1REP("H","W4PRHL",0,"HZM")
dpnfd;7
^W1REP("H","W4PRHL",0,"HZM","SET")
1
^W1REP("H","W4PRHL",0,"HZM","SH")
1
^W1REP("H","W4PRHL",0,"LKH")
gewl 'qn;10
^W1REP("H","W4PRHL",0,"LKH","FILE")
^LKH
^W1REP("H","W4PRHL",0,"LKH","OUT")
LKH1
^W1REP("H","W4PRHL",0,"LKH1")
gewl my;20H
^W1REP("H","W4PRHL",0,"LKHN")
gewl 'qn;11
^W1REP("H","W4PRHL",0,"LKHN","FILE")
^|$$^%W1UCI(JB)|LKH
^W1REP("H","W4PRHL",0,"LKHN","OUT")
LKHN1
^W1REP("H","W4PRHL",0,"LKHN","SET")
1
^W1REP("H","W4PRHL",0,"LKHN1")
gewl my;14H
^W1REP("H","W4PRHL",0,"LKHN1","SET")
0
^W1REP("H","W4PRHL",0,"LKHN1","SH")
1
^W1REP("H","W4PRHL",0,"NAME")
gewl my;12H
^W1REP("H","W4PRHL",0,"NAME","SH")
1
^W1REP("H","W4PRHL",0,"NCAB")
zipeayg;6
^W1REP("H","W4PRHL",0,"NCAB","SH")
0
^W1REP("H","W4PRHL",0,"NMB")
gewl xtqn;10
^W1REP("H","W4PRHL",0,"NMB","FILE")
^LKH
^W1REP("H","W4PRHL",0,"NMB","OUT")
NAME
^W1REP("H","W4PRHL",0,"PAR")
hixt 'qn;8
^W1REP("H","W4PRHL",0,"PAR","FILE")
^|$$^%W1UCI(JB)|PAR
^W1REP("H","W4PRHL",0,"PAR","M2")
S PAR1=$$SHEM^W4P(PAR)
^W1REP("H","W4PRHL",0,"PAR","OUT")
PAR1
^W1REP("H","W4PRHL",0,"PAR","SET")
1
^W1REP("H","W4PRHL",0,"PAR1")
hixt xe`z;16H
^W1REP("H","W4PRHL",0,"PAR1","SET")
0
^W1REP("H","W4PRHL",0,"PAR1","SH")
1
^W1REP("H","W4PRHL",0,"PSL")
gily cew;3
^W1REP("H","W4PRHL",0,"PSL","FILE")
^P1SL
^W1REP("H","W4PRHL",0,"PSL","OUT")
PSL1
^W1REP("H","W4PRHL",0,"PSL1")
gily my;10H
^W1REP("H","W4PRHL",0,"PSL1","SH")
1
^W1REP("H","W4PRHL",0,"SHAA")
dryl;7
^W1REP("H","W4PRHL",0,"SHAA","SET")
1
^W1REP("H","W4PRHL",0,"SHAA","SH")
1
^W1REP("H","W4PRHL",0,"SL")
gily cew;5
^W1REP("H","W4PRHL",0,"SL","FILE")
^P1SL
^W1REP("H","W4PRHL",0,"SL","OUT")
SL1
^W1REP("H","W4PRHL",0,"SL1")
gily my;12H
^W1REP("H","W4PRHL",0,"SUGL")
zegewl zveaw;8
^W1REP("H","W4PRHL",0,"SUGL","FILE")
^|$$^%W1UCI(JB)|SUGL
^W1REP("H","W4PRHL",0,"SUGL","OUT")
SUGL1
^W1REP("H","W4PRHL",0,"SUGL","SET")
1
^W1REP("H","W4PRHL",0,"SUGL1")
dveaw my;12H
^W1REP("H","W4PRHL",0,"SUGL1","SET")
0
^W1REP("H","W4PRHL",0,"SUGL1","SH")
1
^W1REP("H","W4PRHL",0,"SUGT")
melyz beq;5
^W1REP("H","W4PRHL",0,"SUGT","SH")
1
^W1REP("H","W4PRHL",0,"TRH")
jix`z;8D
^W1REP("H","W4PRHL",0,"TRH","M2")
S TRH=$ZD(DT,"DD.MM.YY")
^W1REP("H","W4PRHL",0,"TRH","SET")
0
^W1REP("H","W4PRHL",0,"TRH","SH")
1
^W1REP("H","W4PRHL",0,"TS")
melyzl;8
^W1REP("H","W4PRHL",0,"TSHL")
melyzl;8
^W1REP("H","W4PRHL",0,"TSHL","OUT")
TSHL
^W1REP("H","W4PRHL",0,"x1")
zenk;4,0
^W1REP("H","W4PRHL",0,"x2")
mekq;8,2
^W1REP("H","W4PRHL",0,"x3")
hixtl dgpd;8,2
^W1REP("H","W4PRHL",0,"x4")
dgpd ixg`;8,2
^W1REP("H","W4PRHL",0,"x5")
;,
^W1REP("H","W4PRHL","COD")
SUGL*SUGL1*LKHN*LKHN1*TRH*HZM*PAR*PAR1*x1*x2*x3*x4
^W1REP("H","W4PRHL","CT")
1*1*0**0****
^W1REP("H","W4PRHL","FLD")
SUGL*LKHN*TRH*HZM*PAR*x1*x2*x3*x4
^W1REP("H","W4PRHL","FLD0")
***-*****
^W1REP("H","W4PRHL","GLOB1")
^|$$^%W1UCI(JB)|VRM(PRTN)
^W1REP("H","W4PRHL","GLOB2")
^|$$^%W1UCI(JB)|VRM(PRTN,SUGL,LKHN,DT,HZM,PAR)
^W1REP("H","W4PRHL","LPT")
B
^W1REP("H","W4PRHL","MAM")
*1*1*1*
^W1REP("H","W4PRHL","MIUN")
1*2*3**4****
^W1REP("H","W4PRHL","MIUN","PROG")
TRH^W4PRHL
^W1REP("H","W4PRHL","QUERY","mikix`ze zegewl itl mihixt g""ec","CT")
1*1*0**0****
^W1REP("H","W4PRHL","QUERY","mikix`ze zegewl itl mihixt g""ec","FLD0")
***-*****
^W1REP("H","W4PRHL","QUERY","mikix`ze zegewl itl mihixt g""ec","MIUN")
1*2*3**4****
^W1REP("H","W4PRHL","QUERY","mikix`ze zegewl itl mihixt g""ec","SIK0")
1*1*1**0****
^W1REP("H","W4PRHL","QUERY","zegewl itl mihixt g""ec","CT")
1*2***0****
^W1REP("H","W4PRHL","QUERY","zegewl itl mihixt g""ec","FLD0")
**-*-*****
^W1REP("H","W4PRHL","QUERY","zegewl itl mihixt g""ec","MIUN")
1*2***3****
^W1REP("H","W4PRHL","QUERY","zegewl itl mihixt g""ec","SIK0")
1*1***0****
^W1REP("H","W4PRHL","QUERY","zepnfde mikix`z zegewl itl mihixt g""ec","CT")
1*1*0*0*0****
^W1REP("H","W4PRHL","QUERY","zepnfde mikix`z zegewl itl mihixt g""ec","FLD0")
********
^W1REP("H","W4PRHL","QUERY","zepnfde mikix`z zegewl itl mihixt g""ec","MIUN")
1*2*3*4*5****
^W1REP("H","W4PRHL","QUERY","zepnfde mikix`z zegewl itl mihixt g""ec","SIK0")
1*1*1*0*0****
^W1REP("H","W4PRHL","SHP","KOD")
P1HZH
^W1REP("H","W4PRHL","SHP","PROG")
S MAS(5)="zegewl itl mihixt g""ec"
^W1REP("H","W4PRHL","SIK")
1*1*1*1*
^W1REP("H","W4PRHL","SIK0")
1*1*1**0****
^W1REP("H","W4PRHL","US",4)
  S TRH=$ZD(DT,"DD.MM.YY")
^W1REP("H","W4PRHL","US",6)
D PAR^W4PRHL
^W1REP("H","W4PRHZ")
zepnfd itl mihixt zxikn g"ec 
^W1REP("H","W4PRHZ",0,"HB")
zipeayg;8
^W1REP("H","W4PRHZ",0,"HZM")
dpnfd;7
^W1REP("H","W4PRHZ",0,"HZM","SET")
1
^W1REP("H","W4PRHZ",0,"HZM","SH")
1
^W1REP("H","W4PRHZ",0,"LKH")
gewl 'qn;10
^W1REP("H","W4PRHZ",0,"LKH","FILE")
^LKH
^W1REP("H","W4PRHZ",0,"LKH","OUT")
LKH1
^W1REP("H","W4PRHZ",0,"LKH1")
gewl my;20H
^W1REP("H","W4PRHZ",0,"LKHN")
gewl 'qn;11
^W1REP("H","W4PRHZ",0,"LKHN","FILE")
^|$$^%W1UCI(JB)|LKH
^W1REP("H","W4PRHZ",0,"LKHN","OUT")
LKHN1
^W1REP("H","W4PRHZ",0,"LKHN","SET")
1
^W1REP("H","W4PRHZ",0,"LKHN1")
gewl my;14H
^W1REP("H","W4PRHZ",0,"LKHN1","SET")
0
^W1REP("H","W4PRHZ",0,"LKHN1","SH")
1
^W1REP("H","W4PRHZ",0,"NAME")
gewl my;12H
^W1REP("H","W4PRHZ",0,"NAME","SH")
1
^W1REP("H","W4PRHZ",0,"NCAB")
zipeayg;6
^W1REP("H","W4PRHZ",0,"NCAB","SH")
0
^W1REP("H","W4PRHZ",0,"NMB")
gewl xtqn;10
^W1REP("H","W4PRHZ",0,"NMB","FILE")
^LKH
^W1REP("H","W4PRHZ",0,"NMB","OUT")
NAME
^W1REP("H","W4PRHZ",0,"PAR")
hixt 'qn;8
^W1REP("H","W4PRHZ",0,"PAR","FILE")
^|$$^%W1UCI(JB)|PAR
^W1REP("H","W4PRHZ",0,"PAR","M2")
S PAR1=$$SHEM^W4P(PAR)
^W1REP("H","W4PRHZ",0,"PAR","OUT")
PAR1
^W1REP("H","W4PRHZ",0,"PAR","SET")
1
^W1REP("H","W4PRHZ",0,"PAR1")
hixt xe`z;16H
^W1REP("H","W4PRHZ",0,"PAR1","SET")
0
^W1REP("H","W4PRHZ",0,"PAR1","SH")
1
^W1REP("H","W4PRHZ",0,"PSL")
gily cew;3
^W1REP("H","W4PRHZ",0,"PSL","FILE")
^P1SL
^W1REP("H","W4PRHZ",0,"PSL","OUT")
PSL1
^W1REP("H","W4PRHZ",0,"PSL1")
gily my;10H
^W1REP("H","W4PRHZ",0,"PSL1","SH")
1
^W1REP("H","W4PRHZ",0,"SHAA")
dryl;7
^W1REP("H","W4PRHZ",0,"SHAA","SET")
1
^W1REP("H","W4PRHZ",0,"SHAA","SH")
1
^W1REP("H","W4PRHZ",0,"SHAA1")
dry;5
^W1REP("H","W4PRHZ",0,"SHAA1","SET")
0
^W1REP("H","W4PRHZ",0,"SHAA1","SH")
1
^W1REP("H","W4PRHZ",0,"SL")
gily cew;5
^W1REP("H","W4PRHZ",0,"SL","FILE")
^P1SL
^W1REP("H","W4PRHZ",0,"SL","OUT")
SL1
^W1REP("H","W4PRHZ",0,"SL1")
gily my;12H
^W1REP("H","W4PRHZ",0,"SUGL")
zegewl zveaw;8
^W1REP("H","W4PRHZ",0,"SUGL","FILE")
^|$$^%W1UCI(JB)|SUGL
^W1REP("H","W4PRHZ",0,"SUGL","OUT")
SUGL1
^W1REP("H","W4PRHZ",0,"SUGL","SET")
1
^W1REP("H","W4PRHZ",0,"SUGL1")
dveaw my;12H
^W1REP("H","W4PRHZ",0,"SUGL1","SET")
0
^W1REP("H","W4PRHZ",0,"SUGL1","SH")
1
^W1REP("H","W4PRHZ",0,"SUGP")
hixt beq;5
^W1REP("H","W4PRHZ",0,"SUGP","FILE")
^|$$^%W1UCI(JB)|PARSUG
^W1REP("H","W4PRHZ",0,"SUGP","M2")
S SUGP1=$$SUG1^W4P(SUGP)
^W1REP("H","W4PRHZ",0,"SUGP","OUT")
SUGP1
^W1REP("H","W4PRHZ",0,"SUGP","SET")
0
^W1REP("H","W4PRHZ",0,"SUGP1")
beq xe`z;12H
^W1REP("H","W4PRHZ",0,"SUGP1","SET")
0
^W1REP("H","W4PRHZ",0,"SUGP1","SH")
1
^W1REP("H","W4PRHZ",0,"SUGT")
melyz beq;5
^W1REP("H","W4PRHZ",0,"SUGT","SH")
1
^W1REP("H","W4PRHZ",0,"TRH")
jix`z;8D
^W1REP("H","W4PRHZ",0,"TRH","M2")
S TRH=$ZD(DT,"DD.MM.YY")
^W1REP("H","W4PRHZ",0,"TRH","SET")
0
^W1REP("H","W4PRHZ",0,"TRH","SH")
1
^W1REP("H","W4PRHZ",0,"TS")
melyzl;8
^W1REP("H","W4PRHZ",0,"TSHL")
melyzl;8
^W1REP("H","W4PRHZ",0,"TSHL","OUT")
TSHL
^W1REP("H","W4PRHZ",0,"x1")
zenk;8,3
^W1REP("H","W4PRHZ",0,"x2")
mekq;8,2
^W1REP("H","W4PRHZ",0,"x3")
hixtl dgpd;8,2
^W1REP("H","W4PRHZ",0,"x4")
dgpd ixg`;8,2
^W1REP("H","W4PRHZ",0,"x5")
;,
^W1REP("H","W4PRHZ","COD")
TRH*SHAA1*HZM*SUGP*SUGP1*PAR*PAR1*x1*x2*x3*x4
^W1REP("H","W4PRHZ","CT")
***0*0****
^W1REP("H","W4PRHZ","FLD")
TRH*SHAA1*HZM*SUGP*PAR*x1*x2*x3*x4
^W1REP("H","W4PRHZ","FLD0")
-*-*-******
^W1REP("H","W4PRHZ","GLOB1")
^|$$^%W1UCI(JB)|VRM(PRTN)
^W1REP("H","W4PRHZ","GLOB2")
^|$$^%W1UCI(JB)|VRM(PRTN,DT,SHAA,HZM,PAR)
^W1REP("H","W4PRHZ","LPT")
B
^W1REP("H","W4PRHZ","MAM")
*1*1*1*
^W1REP("H","W4PRHZ","MIUN")
***1*2****
^W1REP("H","W4PRHZ","MIUN","PROG")
TRH^W4PRHZ
^W1REP("H","W4PRHZ","QUERY","iztewz mihixt itl","CT")
***0*0****
^W1REP("H","W4PRHZ","QUERY","iztewz mihixt itl","FLD0")
-*-*-******
^W1REP("H","W4PRHZ","QUERY","iztewz mihixt itl","MIUN")
***1*2****
^W1REP("H","W4PRHZ","QUERY","iztewz mihixt itl","SIK0")
***1*0****
^W1REP("H","W4PRHZ","QUERY","mikix`z itl mihixt zxikn","CT")
0***0*0***
^W1REP("H","W4PRHZ","QUERY","mikix`z itl mihixt zxikn","FLD0")
*-*-*****
^W1REP("H","W4PRHZ","QUERY","mikix`z itl mihixt zxikn","MIUN")
1***2*3***
^W1REP("H","W4PRHZ","QUERY","mikix`z itl mihixt zxikn","SIK0")
1***1*0***
^W1REP("H","W4PRHZ","QUERY","zepnfde mihixt mikix`z itl oein -  hxetn","CT")
0**0*0*0***
^W1REP("H","W4PRHZ","QUERY","zepnfde mihixt mikix`z itl oein -  hxetn","FLD0")
*-******
^W1REP("H","W4PRHZ","QUERY","zepnfde mihixt mikix`z itl oein -  hxetn","MIUN")
1**4*2*3***
^W1REP("H","W4PRHZ","QUERY","zepnfde mihixt mikix`z itl oein -  hxetn","SIK0")
1**0*1*0***
^W1REP("H","W4PRHZ","QUERY","zepnfde mikix`z itl oein -  hxetn","CT")
0**0*0****
^W1REP("H","W4PRHZ","QUERY","zepnfde mikix`z itl oein -  hxetn","FLD0")
*-******
^W1REP("H","W4PRHZ","QUERY","zepnfde mikix`z itl oein -  hxetn","MIUN")
1**2*3****
^W1REP("H","W4PRHZ","QUERY","zepnfde mikix`z itl oein -  hxetn","SIK0")
1**0*0****
^W1REP("H","W4PRHZ","QUERY","zepnfde zery , mikix`z itl oein -  hxetn","CT")
2*0*0**0*0***
^W1REP("H","W4PRHZ","QUERY","zepnfde zery , mikix`z itl oein -  hxetn","FLD0")
***-*****
^W1REP("H","W4PRHZ","QUERY","zepnfde zery , mikix`z itl oein -  hxetn","MIUN")
1*2*3**4****
^W1REP("H","W4PRHZ","QUERY","zepnfde zery , mikix`z itl oein -  hxetn","SIK0")
1*1*0**0*0***
^W1REP("H","W4PRHZ","SHP","KOD")
P1HZH
^W1REP("H","W4PRHZ","SHP","PROG")
S MAS(5)="zepnfd itl mihixt g""ec"
^W1REP("H","W4PRHZ","SIK")
1*1*1*1*
^W1REP("H","W4PRHZ","SIK0")
***1*0****
^W1REP("H","W4PRHZ","US",2)
S TRH=$ZD(DT,"DD.MM.YY")
^W1REP("H","W4PRHZ","US",4)
D HZM^W4PRHZ
^W1REP("H","W4PRHZ","US",5)
D PAR^W4PRHZ
^W1REP("H","W4PRHZ","US",7)
D PAR^W4PRHZ
^W1REP("H","W4PRPS")
migily itl mihixt g"ec
^W1REP("H","W4PRPS",0,"MKBL")
lawn;5.
^W1REP("H","W4PRPS",0,"MKBL","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","W4PRPS",0,"MKBL","M2")
S MLZR1=$$^W4NAME(MLZR)
^W1REP("H","W4PRPS",0,"MKBL","OUT")
MLZR1
^W1REP("H","W4PRPS",0,"MKBL","SET")
1
^W1REP("H","W4PRPS",0,"MKBL1")
lawnd my;12H
^W1REP("H","W4PRPS",0,"MKBL1","SET")
0
^W1REP("H","W4PRPS",0,"MKBL1","SH")
1
^W1REP("H","W4PRPS",0,"MLZR")
xvln;5.
^W1REP("H","W4PRPS",0,"MLZR","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","W4PRPS",0,"MLZR","M2")
S MLZR1=$$^W4NAME(MLZR)
^W1REP("H","W4PRPS",0,"MLZR","OUT")
MLZR1
^W1REP("H","W4PRPS",0,"MLZR","SET")
1
^W1REP("H","W4PRPS",0,"MLZR1")
xvln my;12H
^W1REP("H","W4PRPS",0,"MLZR1","SET")
0
^W1REP("H","W4PRPS",0,"MLZR1","SH")
1
^W1REP("H","W4PRPS",0,"PAR")
hixt;8
^W1REP("H","W4PRPS",0,"PAR","FILE")
^|$$^%W1UCI(JB)|PAR
^W1REP("H","W4PRPS",0,"PAR","M2")
S PAR1=$$SHEM^W4P(PAR)
^W1REP("H","W4PRPS",0,"PAR","OUT")
PAR1
^W1REP("H","W4PRPS",0,"PAR","SET")
1
^W1REP("H","W4PRPS",0,"PAR1")
hixt xe`z;20H
^W1REP("H","W4PRPS",0,"PAR1","SET")
0
^W1REP("H","W4PRPS",0,"PAR1","SH")
0
^W1REP("H","W4PRPS",0,"PSL")
gily;4
^W1REP("H","W4PRPS",0,"PSL","FILE")
^|$$^%W1UCI(JB)|P1SL
^W1REP("H","W4PRPS",0,"PSL","M2")
D PSL1^W4DLVP
^W1REP("H","W4PRPS",0,"PSL","OUT")
PSL1
^W1REP("H","W4PRPS",0,"PSL","SET")
1
^W1REP("H","W4PRPS",0,"PSL1")
gily my;12H
^W1REP("H","W4PRPS",0,"PSL1","SET")
0
^W1REP("H","W4PRPS",0,"PSL1","SH")
1
^W1REP("H","W4PRPS",0,"SUGP")
hixt beq;3
^W1REP("H","W4PRPS",0,"SUGP","FILE")
^|$$^%W1UCI(JB)|PARSUG
^W1REP("H","W4PRPS",0,"SUGP","OUT")
SUGP1
^W1REP("H","W4PRPS",0,"SUGP","SET")
1
^W1REP("H","W4PRPS",0,"SUGP1")
beq xe`z;10H
^W1REP("H","W4PRPS",0,"SUGP1","SET")
0
^W1REP("H","W4PRPS",0,"SUGP1","SH")
1
^W1REP("H","W4PRPS",0,"x1")
zenk;5,0
^W1REP("H","W4PRPS",0,"x2")
hixtl dgpd;10,2
^W1REP("H","W4PRPS",0,"x3")
ehp mekq;10,2
^W1REP("H","W4PRPS",0,"x4")
;,
^W1REP("H","W4PRPS","COD")
PSL*PSL1*SUGP*SUGP1*PAR*PAR1*x1*x2*x3
^W1REP("H","W4PRPS","CT")
1**0***
^W1REP("H","W4PRPS","FLD")
PSL*SUGP*PAR*x1*x2*x3
^W1REP("H","W4PRPS","FLD0")
*-****
^W1REP("H","W4PRPS","GLOB1")
^|$$^%W1UCI(JB)|VRM(PRTN)
^W1REP("H","W4PRPS","GLOB2")
^|$$^%W1UCI(JB)|VRM(PRTN,PSL,SUGP,PAR)
^W1REP("H","W4PRPS","LPT")
S
^W1REP("H","W4PRPS","MIUN")
1*****
^W1REP("H","W4PRPS","QUERY","( hixt beq `ll ) migily itl mihixt","CT")
1**0***
^W1REP("H","W4PRPS","QUERY","( hixt beq `ll ) migily itl mihixt","FLD0")
*-****
^W1REP("H","W4PRPS","QUERY","( hixt beq `ll ) migily itl mihixt","MIUN")
1*****
^W1REP("H","W4PRPS","QUERY","( hixt beq `ll ) migily itl mihixt","SIK0")
1**0***
^W1REP("H","W4PRPS","QUERY","( mihixt ibeq itl dwelg ) migily itl mihixt","CT")
1*2*0***
^W1REP("H","W4PRPS","QUERY","( mihixt ibeq itl dwelg ) migily itl mihixt","FLD0")
*****
^W1REP("H","W4PRPS","QUERY","( mihixt ibeq itl dwelg ) migily itl mihixt","MIUN")
1*2*3***
^W1REP("H","W4PRPS","QUERY","( mihixt ibeq itl dwelg ) migily itl mihixt","SIK0")
1*1*0***
^W1REP("H","W4PRPS","SHP","KOD")
P1DMZPR
^W1REP("H","W4PRPS","SHP","PROG")
S MAS(5)=MEDAT,MAS(10)=ADDAT
^W1REP("H","W4PRPS","SIK")
1*1*1*
^W1REP("H","W4PRPS","SIK0")
1**0***
^W1REP("H","W4PRPS","US",2)
I PSL=9999 S PSL1="dpznda"
^W1REP("H","W4PRPS","US",4)
D PAR^W4DLVP
^W1REP("H","W4REPCA")
SOLEK REPORT
^W1REP("H","W4REPCA",0,"ATAR")
xz` 'qn;2
^W1REP("H","W4REPCA",0,"ATAR","FILE")
^|$$^%W1UCI(JB)|W4ATAR
^W1REP("H","W4REPCA",0,"ATAR","OUT")
ATAR1
^W1REP("H","W4REPCA",0,"ATAR","SET")
0
^W1REP("H","W4REPCA",0,"ATAR1")
xz` my;12H
^W1REP("H","W4REPCA",0,"ATAR1","SET")
0
^W1REP("H","W4REPCA",0,"ATAR1","SH")
1
^W1REP("H","W4REPCA",0,"EMDA")
dcnr;4
^W1REP("H","W4REPCA",0,"EMDA","SET")
0
^W1REP("H","W4REPCA",0,"EMDA","SH")
1
^W1REP("H","W4REPCA",0,"HZM")
dpnfd;8
^W1REP("H","W4REPCA",0,"HZM","SET")
1
^W1REP("H","W4REPCA",0,"HZM","SH")
1
^W1REP("H","W4REPCA",0,"MKBL")
lawn 'qn;5
^W1REP("H","W4REPCA",0,"MKBL","M2")
S MKBL1=$$^W4NAME(MKBL)
^W1REP("H","W4REPCA",0,"MKBL","OUT")
MKBL1
^W1REP("H","W4REPCA",0,"MKBL","SET")
0
^W1REP("H","W4REPCA",0,"MKBL1")
lawn my;12H
^W1REP("H","W4REPCA",0,"MKBL1","SET")
0
^W1REP("H","W4REPCA",0,"MKBL1","SH")
1
^W1REP("H","W4REPCA",0,"MLZ")
lawn 'qn;5
^W1REP("H","W4REPCA",0,"MLZ","FILE")
^|$$^%W1UCI(JB)|NAME
^W1REP("H","W4REPCA",0,"MLZ","M2")
S MLZ1=$$^W4NAME(MLZ)
^W1REP("H","W4REPCA",0,"MLZ","OUT")
MLZ1
^W1REP("H","W4REPCA",0,"MLZ","SET")
0
^W1REP("H","W4REPCA",0,"MLZ1")
lawn my;12H
^W1REP("H","W4REPCA",0,"MLZ1","SET")
0
^W1REP("H","W4REPCA",0,"MLZ1","SH")
1
^W1REP("H","W4REPCA",0,"NMB")
ogley;8
^W1REP("H","W4REPCA",0,"NMB","SET")
0
^W1REP("H","W4REPCA",0,"NMB","SH")
1
^W1REP("H","W4REPCA",0,"PART")
dcnr;4
^W1REP("H","W4REPCA",0,"PART","FILE")
^PLUK
^W1REP("H","W4REPCA",0,"PART","SH")
1
^W1REP("H","W4REPCA",0,"SHAA")
dry;5
^W1REP("H","W4REPCA",0,"SHAA","SET")
0
^W1REP("H","W4REPCA",0,"SHAA","SH")
1
^W1REP("H","W4REPCA",0,"SHULH")
ogley;5
^W1REP("H","W4REPCA",0,"SHULH","SH")
1
^W1REP("H","W4REPCA",0,"SUGS")
ogley beq;5
^W1REP("H","W4REPCA",0,"SUGS","FILE")
^|$$^%W1UCI(JB)|SUGS
^W1REP("H","W4REPCA",0,"SUGS","OUT")
SUGS1
^W1REP("H","W4REPCA",0,"SUGS","SET")
0
^W1REP("H","W4REPCA",0,"SUGS1")
beq xe`z;6H
^W1REP("H","W4REPCA",0,"SUGS1","SET")
0
^W1REP("H","W4REPCA",0,"SUGS1","SH")
1
^W1REP("H","W4REPCA",0,"TRH")
jix`z;8D
^W1REP("H","W4REPCA",0,"TRH","SET")
0
^W1REP("H","W4REPCA",0,"TRH","SH")
1
^W1REP("H","W4REPCA",0,"TRHT")
jix`z;8D
^W1REP("H","W4REPCA",0,"TRHT","SET")
0
^W1REP("H","W4REPCA",0,"TRHT","SH")
1
^W1REP("H","W4REPCA",0,"x1")
mitih k"dq;8,2
^W1REP("H","W4REPCA",0,"x2")
onefna mitih;8,2
^W1REP("H","W4REPCA",0,"x3")
wiya mitih;8,2
^W1REP("H","W4REPCA",0,"x4")
`"ka mitih;8,2
^W1REP("H","W4REPCA",0,"x5")
dtwda mitih;8,2
^W1REP("H","W4REPCA",0,"x6")
;,
^W1REP("H","W4REPCA",0,"x7")
tih;7,2
^W1REP("H","W4REPCA",0,"x8")
;,
^W1REP("H","W4REPCA","COD")
TRH*SOLEK*MANP*x1*x2
^W1REP("H","W4REPCA","CT")
0*0*0*0*****
^W1REP("H","W4REPCA","FLD")
MKBL*SHAA*TRH*HZM*x1*x2*x3*x4*x5
^W1REP("H","W4REPCA","FLD0")
********
^W1REP("H","W4REPCA","GLOB1")
^|$$^%W1UCI(JB)|VRM(PRTN)
^W1REP("H","W4REPCA","GLOB2")
^|$$^%W1UCI(JB)|VRM(PRTN,DT,MKBL,HZM)
^W1REP("H","W4REPCA","LPT")
B
^W1REP("H","W4REPCA","MIUN")
2*3*1*4*****
^W1REP("H","W4REPCA","MIUN","PROG")
TRH^W4DTIP
^W1REP("H","W4REPCA","QUERY","fkexn mikix`z itl","CT")
0**0******
^W1REP("H","W4REPCA","QUERY","fkexn mikix`z itl","FLD0")
*-**-*****
^W1REP("H","W4REPCA","QUERY","fkexn mikix`z itl","MIUN")
2**1******
^W1REP("H","W4REPCA","QUERY","fkexn mikix`z itl","SIK0")
0**1******
^W1REP("H","W4REPCA","QUERY","fkexn milawn itl","CT")
0**0******
^W1REP("H","W4REPCA","QUERY","fkexn milawn itl","FLD0")
*-**-*-*-**-*
^W1REP("H","W4REPCA","QUERY","fkexn milawn itl","MIUN")
1**2******
^W1REP("H","W4REPCA","QUERY","fkexn milawn itl","SIK0")
1**0******
^W1REP("H","W4REPCA","QUERY","hxetn mikix`z itl","CT")
0*0*0*0*****
^W1REP("H","W4REPCA","QUERY","hxetn mikix`z itl","FLD0")
********
^W1REP("H","W4REPCA","QUERY","hxetn mikix`z itl","MIUN")
2*3*1*4*****
^W1REP("H","W4REPCA","QUERY","hxetn mikix`z itl","SIK0")
0*0*1*0*****
^W1REP("H","W4REPCA","QUERY","hxetn milawn itl","CT")
2*0*0*0*****
^W1REP("H","W4REPCA","QUERY","hxetn milawn itl","FLD0")
********
^W1REP("H","W4REPCA","QUERY","hxetn milawn itl","MIUN")
1*3*2*4*****
^W1REP("H","W4REPCA","QUERY","hxetn milawn itl","SIK0")
1*0*1*0*****
^W1REP("H","W4REPCA","SIK")
1*1*1*1*1**1*
^W1REP("H","W4REPCA","SIK0")
0*0*1*0*****
^W1REP("H","W4REPCA","US",-1)
D DATH^W4DPAYM
^W1REP("H","W4REPCA","US",2)
D DT^W4DTIP
^W1REP("H","W4REPCA","US",3)
D MKBL^W4DTIP
^W1REP("H","W4REPCA","US",4)
D HZM^W4DTIP
^W1REP("H","W4REPT")
dpzn iyelz g"ec
^W1REP("H","W4RMLMIN")

^W1REP("H","W4RMLMIN",0,"DEP")
dwlgn 'qn;5
^W1REP("H","W4RMLMIN",0,"DEP","FILE")
^|$$^%W1UCI(JB)|MLDEP
^W1REP("H","W4RMLMIN",0,"DEP","OUT")
DEP1
^W1REP("H","W4RMLMIN",0,"DEP","SET")
0
^W1REP("H","W4RMLMIN",0,"DEP1")
dwlgn xe`z;16H
^W1REP("H","W4RMLMIN",0,"DEP1","SET")
0
^W1REP("H","W4RMLMIN",0,"DEP1","SH")
1
^W1REP("H","W4RMLMIN",0,"KVZ")
dveaw 'qn;7
^W1REP("H","W4RMLMIN",0,"KVZ","FILE")
^|$$^%W1UCI(JB)|MLSUG
^W1REP("H","W4RMLMIN",0,"KVZ","OUT")
KVZ1
^W1REP("H","W4RMLMIN",0,"KVZ","SET")
0
^W1REP("H","W4RMLMIN",0,"KVZ1")
dveaw my;16H
^W1REP("H","W4RMLMIN",0,"KVZ1","SET")
0
^W1REP("H","W4RMLMIN",0,"KVZ1","SH")
1
^W1REP("H","W4RMLMIN",0,"PAR")
hixt 'qn;8
^W1REP("H","W4RMLMIN",0,"PAR","FILE")
^|$$^%W1UCI(JB)|MLPAR
^W1REP("H","W4RMLMIN",0,"PAR","OUT")
PAR1
^W1REP("H","W4RMLMIN",0,"PAR","SET")
0
^W1REP("H","W4RMLMIN",0,"PAR1")
hixt my;18H
^W1REP("H","W4RMLMIN",0,"PAR1","SET")
0
^W1REP("H","W4RMLMIN",0,"PAR1","SH")
1
^W1REP("H","W4RMLMIN",0,"SPK")
wtq 'qn;7
^W1REP("H","W4RMLMIN",0,"SPK","FILE")
^|$$^%W1UCI(JB)|W4SPK
^W1REP("H","W4RMLMIN",0,"SPK","OUT")
SPK1
^W1REP("H","W4RMLMIN",0,"SPK","SET")
0
^W1REP("H","W4RMLMIN",0,"SPK1")
wtq my;18H
^W1REP("H","W4RMLMIN",0,"SPK1","SET")
0
^W1REP("H","W4RMLMIN",0,"SPK1","SH")
1
^W1REP("H","W4RMLMIN",0,"x1")
i`gn menipin;7,2
^W1REP("H","W4RMLMIN",0,"x2")
lreta zenk;7,2
^W1REP("H","W4RMLMIN",0,"x3")
yxtd;7,2
^W1REP("H","W4RMLMIN",0,"x4")
;,
^W1REP("H","W4RMLMIN","COD")
SPK*SPK1*DEP*DEP1*KVZ*KVZ1*PAR*PAR1*x1*x2*x3
^W1REP("H","W4RMLMIN","FLD")
SPK*DEP*KVZ*PAR*x1*x2*x3
^W1REP("H","W4RMLMIN","GLOB1")
^|$$^%W1UCI(JB)|MLPAR
^W1REP("H","W4RMLMIN","GLOB2")
^|$$^%W1UCI(JB)|MLPAR(PAR)
^W1REP("H","W4RMLMIN","MAM")
***
^W1REP("H","W4RMLMIN","SIK")
***
^W1REP("H","W4RMMLY")
dpnfd zcewp zgz mi`vnp mihixt g"ec
^W1REP("H","W4RMMLY",0,"DEP")
dwlgn 'qn;5
^W1REP("H","W4RMMLY",0,"DEP","FILE")
^|$$^%W1UCI(JB)|MLDEP
^W1REP("H","W4RMMLY",0,"DEP","M2")
S DEP1=$$DEP1^W4RMMLY(PAR)
^W1REP("H","W4RMMLY",0,"DEP","OUT")
DEP1
^W1REP("H","W4RMMLY",0,"DEP","SET")
0
^W1REP("H","W4RMMLY",0,"DEP1")
dwlgn xe`z;16H
^W1REP("H","W4RMMLY",0,"DEP1","SET")
0
^W1REP("H","W4RMMLY",0,"DEP1","SH")
1
^W1REP("H","W4RMMLY",0,"KVZ")
dveaw 'qn;7
^W1REP("H","W4RMMLY",0,"KVZ","FILE")
^|$$^%W1UCI(JB)|MLSUGP
^W1REP("H","W4RMMLY",0,"KVZ","M2")
S KVZ1=$$KVZ1^W4RMMLY(PAR)
^W1REP("H","W4RMMLY",0,"KVZ","OUT")
KVZ1
^W1REP("H","W4RMMLY",0,"KVZ","SET")
0
^W1REP("H","W4RMMLY",0,"KVZ1")
dveaw my;16H
^W1REP("H","W4RMMLY",0,"KVZ1","SET")
0
^W1REP("H","W4RMMLY",0,"KVZ1","SH")
1
^W1REP("H","W4RMMLY",0,"PAR")
hixt 'qn;8
^W1REP("H","W4RMMLY",0,"PAR","FILE")
^|$$^%W1UCI(JB)|MLPAR
^W1REP("H","W4RMMLY",0,"PAR","OUT")
PAR1
^W1REP("H","W4RMMLY",0,"PAR","SET")
0
^W1REP("H","W4RMMLY",0,"PAR1")
hixt my;18H
^W1REP("H","W4RMMLY",0,"PAR1","SET")
0
^W1REP("H","W4RMMLY",0,"PAR1","SH")
1
^W1REP("H","W4RMMLY",0,"SPK")
wtq 'qn;7
^W1REP("H","W4RMMLY",0,"SPK","FILE")
^|$$^%W1UCI(JB)|W4SPK
^W1REP("H","W4RMMLY",0,"SPK","OUT")
SPK1
^W1REP("H","W4RMMLY",0,"SPK","SET")
0
^W1REP("H","W4RMMLY",0,"SPK1")
wtq my;18H
^W1REP("H","W4RMMLY",0,"SPK1","SET")
0
^W1REP("H","W4RMMLY",0,"SPK1","SH")
1
^W1REP("H","W4RMMLY",0,"x1")
dcin zcigi;10,
^W1REP("H","W4RMMLY",0,"x2")
i`lnd znx;7,2
^W1REP("H","W4RMMLY",0,"x3")
lreta zenk;7,2
^W1REP("H","W4RMMLY",0,"x4")
yxtd;7,2
^W1REP("H","W4RMMLY",0,"x5")
;,
^W1REP("H","W4RMMLY","COD")
SPK*SPK1*DEP*DEP1*KVZ*KVZ1*PAR*PAR1*x1*x2*x3*x4
^W1REP("H","W4RMMLY","CT")
1*2*2*0
^W1REP("H","W4RMMLY","FLD")
SPK*DEP*KVZ*PAR*x1*x2*x3*x4
^W1REP("H","W4RMMLY","FLD0")
SPK*DEP*KVZ*PAR
^W1REP("H","W4RMMLY","GLOB1")
^|$$^%W1UCI(JB)|MLPAR
^W1REP("H","W4RMMLY","GLOB2")
^|$$^%W1UCI(JB)|MLPAR(PAR)
^W1REP("H","W4RMMLY","LPT")
B
^W1REP("H","W4RMMLY","MAM")
****
^W1REP("H","W4RMMLY","MIUN")
1*2*3*4
^W1REP("H","W4RMMLY","QUERY","i`lnd znx zgz mi`vnpy mihixt g""ec","CT")
1*2*2*0
^W1REP("H","W4RMMLY","QUERY","i`lnd znx zgz mi`vnpy mihixt g""ec","FLD0")
SPK*DEP*KVZ*PAR
^W1REP("H","W4RMMLY","QUERY","i`lnd znx zgz mi`vnpy mihixt g""ec","MIUN")
1*2*3*4
^W1REP("H","W4RMMLY","QUERY","i`lnd znx zgz mi`vnpy mihixt g""ec","SIK0")
1*1*1*0
^W1REP("H","W4RMMLY","SIK")
*1*1*1*
^W1REP("H","W4RMMLY","SIK0")
1*1*1*0
^W1REP("H","W4RMMLY","US",1)
D PAR^W4RMMLY
^W1REP("H","W4SHPR")
zepgley itl mihixt g"ec
^W1REP("H","W4SHPR",0,"DEP")
dwlgn;5
^W1REP("H","W4SHPR",0,"DEP","FILE")
^|$$^%W1UCI(JB)|DEP
^W1REP("H","W4SHPR",0,"DEP","OUT")
DEP1
^W1REP("H","W4SHPR",0,"DEP","SET")
1
^W1REP("H","W4SHPR",0,"DEP1")
xe`z;12H
^W1REP("H","W4SHPR",0,"DEP1","SET")
0
^W1REP("H","W4SHPR",0,"DEP1","SH")
1
^W1REP("H","W4SHPR",0,"MLZR")
xvln;9
^W1REP("H","W4SHPR",0,"MLZR","M2")
S MLZR1=$$^P1NAME(MLZR)
^W1REP("H","W4SHPR",0,"MLZR","OUT")
MLZR1
^W1REP("H","W4SHPR",0,"MLZR1")
xvln my;12H
^W1REP("H","W4SHPR",0,"MLZR1","SH")
0
^W1REP("H","W4SHPR",0,"PAR")
hixt;8
^W1REP("H","W4SHPR",0,"PAR","FILE")
^|$$^%W1UCI(JB)|PAR
^W1REP("H","W4SHPR",0,"PAR","M2")
S PAR1=$$SHEM^W4P(PAR)
^W1REP("H","W4SHPR",0,"PAR","OUT")
PAR1
^W1REP("H","W4SHPR",0,"PAR","SET")
1
^W1REP("H","W4SHPR",0,"PAR1")
hixt xe`z;20H
^W1REP("H","W4SHPR",0,"PAR1","SET")
0
^W1REP("H","W4SHPR",0,"PAR1","SH")
1
^W1REP("H","W4SHPR",0,"SHULH")
ogley;3
^W1REP("H","W4SHPR",0,"SHULH","SET")
1
^W1REP("H","W4SHPR",0,"SHULH","SH")
1
^W1REP("H","W4SHPR",0,"SUGP")
hixt beq;3
^W1REP("H","W4SHPR",0,"SUGP","FILE")
^|$$^%W1UCI(JB)|PARSUG
^W1REP("H","W4SHPR",0,"SUGP","OUT")
SUGP1
^W1REP("H","W4SHPR",0,"SUGP","SET")
1
^W1REP("H","W4SHPR",0,"SUGP1")
beq xe`z;10H
^W1REP("H","W4SHPR",0,"SUGP1","SET")
0
^W1REP("H","W4SHPR",0,"SUGP1","SH")
0
^W1REP("H","W4SHPR",0,"SUGS")
ogley beq;8
^W1REP("H","W4SHPR",0,"SUGS","FILE")
^|$$^%W1UCI(JB)|SUGS
^W1REP("H","W4SHPR",0,"SUGS","OUT")
SUGS1
^W1REP("H","W4SHPR",0,"SUGS","SET")
1
^W1REP("H","W4SHPR",0,"SUGS1")
xe`z;12H
^W1REP("H","W4SHPR",0,"SUGS1","SET")
0
^W1REP("H","W4SHPR",0,"SUGS1","SH")
1
^W1REP("H","W4SHPR",0,"x1")
zenk;5,0
^W1REP("H","W4SHPR",0,"x2")
dgpd iptl;10,2
^W1REP("H","W4SHPR",0,"x3")
hixtl dgpd;10,2
^W1REP("H","W4SHPR",0,"x4")
OTH dgpd;8,2
^W1REP("H","W4SHPR",0,"x5")
zegpd ixg`;10,2
^W1REP("H","W4SHPR",0,"x6")
;,
^W1REP("H","W4SHPR","COD")
SUGS*SUGS1*SHULH*DEP*DEP1*SUGP*SUGP1*PAR*PAR1*x1*x2*x3*x4*x5
^W1REP("H","W4SHPR","CT")
1***2*0*****
^W1REP("H","W4SHPR","FLD")
SUGS*SHULH*DEP*SUGP*PAR*x1*x2*x3*x4*x5
^W1REP("H","W4SHPR","FLD0")
*-*-*******
^W1REP("H","W4SHPR","GLOB1")
^|$$^%W1UCI(JB)|VRM(PRTN)
^W1REP("H","W4SHPR","GLOB2")
^|$$^%W1UCI(JB)|VRM(PRTN,SUGS,SHULH,DEP,SUGP,PAR)
^W1REP("H","W4SHPR","LPT")
S
^W1REP("H","W4SHPR","MIUN")
1***3******
^W1REP("H","W4SHPR","QUERY","mihixt ibeqe ogley beq itl","CT")
1***2*0*****
^W1REP("H","W4SHPR","QUERY","mihixt ibeqe ogley beq itl","FLD0")
*-*-*******
^W1REP("H","W4SHPR","QUERY","mihixt ibeqe ogley beq itl","MIUN")
1***3******
^W1REP("H","W4SHPR","QUERY","mihixt ibeqe ogley beq itl","SIK0")
1***1*0*****
^W1REP("H","W4SHPR","QUERY","mihixte ogley beq itl","CT")
1****0*****
^W1REP("H","W4SHPR","QUERY","mihixte ogley beq itl","FLD0")
*-*-*-******
^W1REP("H","W4SHPR","QUERY","mihixte ogley beq itl","MIUN")
1*********
^W1REP("H","W4SHPR","QUERY","mihixte ogley beq itl","SIK0")
1****0*0****
^W1REP("H","W4SHPR","QUERY","zepgley itl","CT")
1*2***0*****
^W1REP("H","W4SHPR","QUERY","zepgley itl","FLD0")
**-*-******
^W1REP("H","W4SHPR","QUERY","zepgley itl","MIUN")
1*2********
^W1REP("H","W4SHPR","QUERY","zepgley itl","SIK0")
1*1***0*****
^W1REP("H","W4SHPR","SHP","KOD")
P1DMZPR
^W1REP("H","W4SHPR","SHP","PROG")
S MAS(5)=MEDAT,MAS(10)=ADDAT
^W1REP("H","W4SHPR","SIK")
1*1*1*1*1*
^W1REP("H","W4SHPR","SIK0")
1***1*0*****
^W1REP("H","W4SHPR","US",6)
D PAR^W4DPSHL
^W1REP("H","W4SNOU")
zipevig dpkezl dxardl mipezp zpkd
^W1REP("H","W4SNOU",0,"DEP")
dwlgn;5
^W1REP("H","W4SNOU",0,"DEP","FILE")
^|$$^%W1UCI(JB)|DEP
^W1REP("H","W4SNOU",0,"DEP","OUT")
DEP1
^W1REP("H","W4SNOU",0,"DEP","SET")
0
^W1REP("H","W4SNOU",0,"DEP1")
dwlgn my;15H
^W1REP("H","W4SNOU",0,"DEP1","SET")
0
^W1REP("H","W4SNOU",0,"DEP1","SH")
1
^W1REP("H","W4SNOU",0,"HB")
zipeayg;8
^W1REP("H","W4SNOU",0,"HZM")
dpnfd;7
^W1REP("H","W4SNOU",0,"HZM","SET")
1
^W1REP("H","W4SNOU",0,"HZM","SH")
1
^W1REP("H","W4SNOU",0,"LKH")
gewl 'qn;10
^W1REP("H","W4SNOU",0,"LKH","FILE")
^LKH
^W1REP("H","W4SNOU",0,"LKH","OUT")
LKH1
^W1REP("H","W4SNOU",0,"LKH1")
gewl my;20H
^W1REP("H","W4SNOU",0,"MRK")
sipq;7
^W1REP("H","W4SNOU",0,"MRK","FILE")
^|$$^%W1UCI(JB)|MRKZ
^W1REP("H","W4SNOU",0,"MRK","OUT")
MRK1
^W1REP("H","W4SNOU",0,"MRK","SET")
0
^W1REP("H","W4SNOU",0,"MRK1")
sipq my;15H
^W1REP("H","W4SNOU",0,"MRK1","SET")
0
^W1REP("H","W4SNOU",0,"MRK1","SH")
1
^W1REP("H","W4SNOU",0,"NAME")
gewl my;12H
^W1REP("H","W4SNOU",0,"NAME","SH")
1
^W1REP("H","W4SNOU",0,"NCAB")
zipeayg;6
^W1REP("H","W4SNOU",0,"NCAB","SH")
0
^W1REP("H","W4SNOU",0,"NMB")
gewl xtqn;10
^W1REP("H","W4SNOU",0,"NMB","FILE")
^LKH
^W1REP("H","W4SNOU",0,"NMB","OUT")
NAME
^W1REP("H","W4SNOU",0,"PAR")
hixt 'qn;8
^W1REP("H","W4SNOU",0,"PAR","FILE")
^|$$^%W1UCI(JB)|PAR
^W1REP("H","W4SNOU",0,"PAR","M2")
S PAR1=$$SHEM^W4P(PAR)
^W1REP("H","W4SNOU",0,"PAR","OUT")
PAR1
^W1REP("H","W4SNOU",0,"PAR","SET")
1
^W1REP("H","W4SNOU",0,"PAR1")
hixt xe`z;16H
^W1REP("H","W4SNOU",0,"PAR1","SET")
0
^W1REP("H","W4SNOU",0,"PAR1","SH")
1
^W1REP("H","W4SNOU",0,"PSL")
gily cew;3
^W1REP("H","W4SNOU",0,"PSL","FILE")
^P1SL
^W1REP("H","W4SNOU",0,"PSL","OUT")
PSL1
^W1REP("H","W4SNOU",0,"PSL1")
gily my;10H
^W1REP("H","W4SNOU",0,"PSL1","SH")
1
^W1REP("H","W4SNOU",0,"SHAA")
dryl;7
^W1REP("H","W4SNOU",0,"SHAA","SET")
1
^W1REP("H","W4SNOU",0,"SHAA","SH")
1
^W1REP("H","W4SNOU",0,"SL")
gily cew;5
^W1REP("H","W4SNOU",0,"SL","FILE")
^P1SL
^W1REP("H","W4SNOU",0,"SL","OUT")
SL1
^W1REP("H","W4SNOU",0,"SL1")
gily my;12H
^W1REP("H","W4SNOU",0,"SUGL")
gewl beq;8
^W1REP("H","W4SNOU",0,"SUGL","FILE")
^|$$^%W1UCI(JB)|SUGL
^W1REP("H","W4SNOU",0,"SUGL","OUT")
SUGL1
^W1REP("H","W4SNOU",0,"SUGL","SET")
1
^W1REP("H","W4SNOU",0,"SUGL1")
gewl beq xe`z;15H
^W1REP("H","W4SNOU",0,"SUGL1","SET")
0
^W1REP("H","W4SNOU",0,"SUGL1","SH")
1
^W1REP("H","W4SNOU",0,"SUGP")
mihixt zveaw;12
^W1REP("H","W4SNOU",0,"SUGP","FILE")
^|$$^%W1UCI(JB)|PARSUG
^W1REP("H","W4SNOU",0,"SUGP","OUT")
SUGP1
^W1REP("H","W4SNOU",0,"SUGP","SET")
0
^W1REP("H","W4SNOU",0,"SUGP1")
mihixt zveaw my;15H
^W1REP("H","W4SNOU",0,"SUGP1","SET")
0
^W1REP("H","W4SNOU",0,"SUGP1","SH")
1
^W1REP("H","W4SNOU",0,"SUGS")
ogley beq;5
^W1REP("H","W4SNOU",0,"SUGS","FILE")
^|$$^%W1UCI(JB)|SUGS
^W1REP("H","W4SNOU",0,"SUGS","OUT")
SUGS1
^W1REP("H","W4SNOU",0,"SUGS","SET")
0
^W1REP("H","W4SNOU",0,"SUGS1")
'ley beq xe`z;12
^W1REP("H","W4SNOU",0,"SUGS1","OUT")
1
^W1REP("H","W4SNOU",0,"SUGS1","SET")
0
^W1REP("H","W4SNOU",0,"SUGT")
melyz beq;5
^W1REP("H","W4SNOU",0,"SUGT","SH")
1
^W1REP("H","W4SNOU",0,"TRH")
jix`z;8D
^W1REP("H","W4SNOU",0,"TRH","M2")
S TRH=$ZD(DT,3)
^W1REP("H","W4SNOU",0,"TRH","SET")
0
^W1REP("H","W4SNOU",0,"TRH","SH")
1
^W1REP("H","W4SNOU",0,"TRH1")
YYYYMMDD;8
^W1REP("H","W4SNOU",0,"TRH1","SET")
0
^W1REP("H","W4SNOU",0,"TRH1","SH")
1
^W1REP("H","W4SNOU",0,"TS")
melyzl;8
^W1REP("H","W4SNOU",0,"TSHL")
melyzl;8
^W1REP("H","W4SNOU",0,"TSHL","OUT")
TSHL
^W1REP("H","W4SNOU",0,"x1")
zenk;4,0
^W1REP("H","W4SNOU",0,"x2")
mekq;8,2
^W1REP("H","W4SNOU",0,"x3")
;,
^W1REP("H","W4SNOU","COD")
MRK*MRK1*TRH*TRH1*SHAA*SUGL*SUGL1*SUGS*SUGS1*DEP*DEP1*SUGP*SUGP1*PAR*PAR1*HZM*x1*x2
^W1REP("H","W4SNOU","CT")
0*0*0*0*0*1*1*2*0*0
^W1REP("H","W4SNOU","FLD")
MRK*TRH*TRH1*SHAA*SUGL*SUGS*DEP*SUGP*PAR*HZM*x1*x2
^W1REP("H","W4SNOU","FLD0")
*-****-******
^W1REP("H","W4SNOU","GLOB1")
^|$$^W3MAIN|VRM(PRTN)
^W1REP("H","W4SNOU","GLOB2")
^|$$^W3MAIN|VRM(PRTN,DT,SHAA,SUGL,HZM,PAR)
^W1REP("H","W4SNOU","LPT")
B
^W1REP("H","W4SNOU","MIUN")
1*4*6*7*2*1*3*4*8*5
^W1REP("H","W4SNOU","MIUN","PROG")
TRH^W4SNDOUT
^W1REP("H","W4SNOU","QUERY","zewlgne zegewl ibeq , mitipq itl","CT")
0*0*0*0*0*1*1*2*0*0
^W1REP("H","W4SNOU","QUERY","zewlgne zegewl ibeq , mitipq itl","FLD0")
*-****-******
^W1REP("H","W4SNOU","QUERY","zewlgne zegewl ibeq , mitipq itl","MIUN")
1*5*6*7*2*3*3*4*8*5
^W1REP("H","W4SNOU","QUERY","zewlgne zegewl ibeq , mitipq itl","SIK0")
0*0*0*0*0*0*0*0*0*0
^W1REP("H","W4SNOU","SHP","KOD")
P1HZH
^W1REP("H","W4SNOU","SIK")
1*1*
^W1REP("H","W4SNOU","SIK0")
0*1*0*0*0*1*0*0*0*0
^W1REP("H","W4SNOU","US",2)
D DT^W4SNDOUT
^W1REP("H","W4SNOU","US",5)
D HZM1^W4SNDOUT
^W1REP("H","W4SNOU","US",6)
D PAR^W4SNDOUT
^W1REP("H","W4TFKNET")
izyx micaer zwetz g"ec
^W1REP("H","W4TFKNET",0,"DAT")
jix`z;8D
^W1REP("H","W4TFKNET",0,"DAT","SET")
0
^W1REP("H","W4TFKNET",0,"DAT","SH")
1
^W1REP("H","W4TFKNET",0,"MSD")
sipq;5
^W1REP("H","W4TFKNET",0,"MSD","FILE")
^|$$^W3MAIN|TMPSN
^W1REP("H","W4TFKNET",0,"MSD","M2")
S MSD1=$$MSD^W3R(MSD)
^W1REP("H","W4TFKNET",0,"MSD","OUT")
MSD1
^W1REP("H","W4TFKNET",0,"MSD","SET")
1
^W1REP("H","W4TFKNET",0,"MSD1")
sipq my;12H
^W1REP("H","W4TFKNET",0,"MSD1","SET")
0
^W1REP("H","W4TFKNET",0,"MSD1","SH")
1
^W1REP("H","W4TFKNET",0,"NP")
dxey 'qn;4
^W1REP("H","W4TFKNET",0,"NP","SET")
1
^W1REP("H","W4TFKNET",0,"NP","SH")
1
^W1REP("H","W4TFKNET",0,"NP1")
dxey 'qn;4
^W1REP("H","W4TFKNET",0,"NP1","SET")
0
^W1REP("H","W4TFKNET",0,"NP1","SH")
1
^W1REP("H","W4TFKNET",0,"x1")
zery;11,0
^W1REP("H","W4TFKNET",0,"x10")
mipt icaer zwetz;5,2
^W1REP("H","W4TFKNET",0,"x11")
migily zwetz;5,2
^W1REP("H","W4TFKNET",0,"x12")
;,
^W1REP("H","W4TFKNET",0,"x2")
mewna k"dq;7,2
^W1REP("H","W4TFKNET",0,"x3")
mewna zepnfd;5,0
^W1REP("H","W4TFKNET",0,"x4")
TA k"dq;7,2
^W1REP("H","W4TFKNET",0,"x5")
TA zepnfd;5,0
^W1REP("H","W4TFKNET",0,"x6")
migelyn k"dq;7,2
^W1REP("H","W4TFKNET",0,"x7")
migelyn zepnfd;5,0
^W1REP("H","W4TFKNET",0,"x8")
mipt icaer 'qn;5,0
^W1REP("H","W4TFKNET",0,"x9")
migily 'qn;5,0
^W1REP("H","W4TFKNET","COD")
DAT*MSD*MSD1*NP1*x1*x2*x3*x4*x5*x6*x7*x8*x9*x10*x11
^W1REP("H","W4TFKNET","CT")
0*0
^W1REP("H","W4TFKNET","FLD")
DAT*MSD*NP1*x1*x2*x3*x4*x5*x6*x7*x8*x9*x10*x11
^W1REP("H","W4TFKNET","FLD0")
DAT*MSD
^W1REP("H","W4TFKNET","GLOB1")
^|$$^W3MAIN|W4TFKNET(MSDR)
^W1REP("H","W4TFKNET","GLOB2")
^|$$^W3MAIN|W4TFKNET(MSDR,DT,MSD,NP)
^W1REP("H","W4TFKNET","LPT")
B
^W1REP("H","W4TFKNET","MAM")
*1**1**1******
^W1REP("H","W4TFKNET","MIUN")
1*2
^W1REP("H","W4TFKNET","QUERY","mikix`ze mitipq itl","CT")
0*0
^W1REP("H","W4TFKNET","QUERY","mikix`ze mitipq itl","FLD0")
DAT*MSD
^W1REP("H","W4TFKNET","QUERY","mikix`ze mitipq itl","MIUN")
2*1
^W1REP("H","W4TFKNET","QUERY","mikix`ze mitipq itl","SIK0")
1*1
^W1REP("H","W4TFKNET","QUERY","mitipqe mikix`z itl","CT")
0*0
^W1REP("H","W4TFKNET","QUERY","mitipqe mikix`z itl","FLD0")
DAT*MSD
^W1REP("H","W4TFKNET","QUERY","mitipqe mikix`z itl","MIUN")
1*2
^W1REP("H","W4TFKNET","QUERY","mitipqe mikix`z itl","SIK0")
1*1
^W1REP("H","W4TFKNET","SIK")
*1*1*1**1******
^W1REP("H","W4TFKNET","SIK0")
1*1
^W1REP("H","W4TFKNET","US",2)
D DAT^W4TFKNET
^W1REP("H","W4TFKNET","US",4)
D NP^W4TFKNET
^W1REP("H","WBREP")
wi'bel qpfia ly zeahde minelyz
^W1REP("H","WBREP",0,"ASM")
l-a dzknq`;8
^W1REP("H","WBREP",0,"ASM","SET")
0
^W1REP("H","WBREP",0,"ASM","SH")
1
^W1REP("H","WBREP",0,"CARD")
qihxk 'qn;10
^W1REP("H","WBREP",0,"CARD","SET")
0
^W1REP("H","WBREP",0,"CARD","SH")
1
^W1REP("H","WBREP",0,"CLUB")
oecren 'qn;10
^W1REP("H","WBREP",0,"CLUB","FILE")
^|$$^%W1UCI(JB)|B1CLUB
^W1REP("H","WBREP",0,"CLUB","M2")
S CLUB1=$$CLUB1^WBREP(CLUB)
^W1REP("H","WBREP",0,"CLUB","OUT")
CLUB1
^W1REP("H","WBREP",0,"CLUB","SET")
1
^W1REP("H","WBREP",0,"CLUB1")
oecren my;12H
^W1REP("H","WBREP",0,"CLUB1","SET")
0
^W1REP("H","WBREP",0,"CLUB1","SH")
1
^W1REP("H","WBREP",0,"HB")
zipeayg;8
^W1REP("H","WBREP",0,"HZM")
dpnfd;8
^W1REP("H","WBREP",0,"HZM","SET")
1
^W1REP("H","WBREP",0,"HZM","SH")
1
^W1REP("H","WBREP",0,"LKH")
gewl 'qn;10
^W1REP("H","WBREP",0,"LKH","FILE")
^LKH
^W1REP("H","WBREP",0,"LKH","OUT")
LKH1
^W1REP("H","WBREP",0,"LKH1")
gewl my;20H
^W1REP("H","WBREP",0,"NAME")
gewl my;12H
^W1REP("H","WBREP",0,"NAME","SET")
0
^W1REP("H","WBREP",0,"NAME","SH")
1
^W1REP("H","WBREP",0,"NCAB")
zipeayg;6
^W1REP("H","WBREP",0,"NCAB","SH")
0
^W1REP("H","WBREP",0,"NMB")
gewl xtqn;10
^W1REP("H","WBREP",0,"NMB","FILE")
^LKH
^W1REP("H","WBREP",0,"NMB","OUT")
NAME
^W1REP("H","WBREP",0,"NP")
dxey;8
^W1REP("H","WBREP",0,"NP","SET")
1
^W1REP("H","WBREP",0,"NP","SH")
1
^W1REP("H","WBREP",0,"PAR")
hixt 'qn;8
^W1REP("H","WBREP",0,"PAR","FILE")
^PAR
^W1REP("H","WBREP",0,"PAR","M2")
S PAR1=$$SHEM^P1P(PAR)
^W1REP("H","WBREP",0,"PAR","OUT")
PAR1
^W1REP("H","WBREP",0,"PAR1")
hixt xe`z;16H
^W1REP("H","WBREP",0,"PAR1","SH")
1
^W1REP("H","WBREP",0,"PSL")
gily cew;3
^W1REP("H","WBREP",0,"PSL","FILE")
^P1SL
^W1REP("H","WBREP",0,"PSL","OUT")
PSL1
^W1REP("H","WBREP",0,"PSL1")
gily my;10H
^W1REP("H","WBREP",0,"PSL1","SH")
1
^W1REP("H","WBREP",0,"SHAA")
dryl;5
^W1REP("H","WBREP",0,"SHAA","SH")
1
^W1REP("H","WBREP",0,"SL")
gily cew;5
^W1REP("H","WBREP",0,"SL","FILE")
^P1SL
^W1REP("H","WBREP",0,"SL","OUT")
SL1
^W1REP("H","WBREP",0,"SL1")
gily my;12H
^W1REP("H","WBREP",0,"SUGT")
melyz beq;5
^W1REP("H","WBREP",0,"SUGT","SH")
1
^W1REP("H","WBREP",0,"TRH")
jix`z;8D
^W1REP("H","WBREP",0,"TRH","M2")
S TRH=$$^%L1DC(DT,1)
^W1REP("H","WBREP",0,"TRH","SET")
0
^W1REP("H","WBREP",0,"TRH","SH")
1
^W1REP("H","WBREP",0,"TS")
melyzl;8
^W1REP("H","WBREP",0,"TSHL")
melyzl;8
^W1REP("H","WBREP",0,"TSHL","OUT")
TSHL
^W1REP("H","WBREP",0,"x1")
gewl my;12,0
^W1REP("H","WBREP",0,"x2")
qihxk 'qn;12,0
^W1REP("H","WBREP",0,"x3")
`zknq`;10,0
^W1REP("H","WBREP",0,"x4")
zegpd;7,1
^W1REP("H","WBREP",0,"x5")
'wp yenin;7,1
^W1REP("H","WBREP",0,"x6")
mley;7,1
^W1REP("H","WBREP",0,"x7")
;,
^W1REP("H","WBREP","COD")
TRH*CLUB*CLUB1*HZM*NP*x1*x2*x3*x4*x5*x6
^W1REP("H","WBREP","CT")
2*1*0*0*0*0
^W1REP("H","WBREP","FLD")
TRH*CLUB*HZM*NP*x1*x2*x3*x4*x5*x6
^W1REP("H","WBREP","FLD0")
********
^W1REP("H","WBREP","GLOB1")
^|$$^%W1UCI(JB)|VRM(PRTN)
^W1REP("H","WBREP","GLOB2")
^|$$^%W1UCI(JB)|VRM(PRTN,DT,CLUB,HZM,NP)
^W1REP("H","WBREP","LPT")
S
^W1REP("H","WBREP","MIUN")
2*1*3*4*5*6
^W1REP("H","WBREP","QUERY","mikix`z itl mipecren","CT")
2*1*0*0*0*0
^W1REP("H","WBREP","QUERY","mikix`z itl mipecren","FLD0")
********
^W1REP("H","WBREP","QUERY","mikix`z itl mipecren","MIUN")
2*1*3*4*5*6
^W1REP("H","WBREP","QUERY","mikix`z itl mipecren","SIK0")
1*1*0*0*0*0
^W1REP("H","WBREP","QUERY","mipecren itl mikix`z","CT")
1*2*0*0*0*0
^W1REP("H","WBREP","QUERY","mipecren itl mikix`z","FLD0")
*****
^W1REP("H","WBREP","QUERY","mipecren itl mikix`z","MIUN")
1*2*3*4*0*0
^W1REP("H","WBREP","QUERY","mipecren itl mikix`z","SIK0")
1*1*0*0*0*0
^W1REP("H","WBREP","SHP","KOD")
P1HZH
^W1REP("H","WBREP","SIK")
0*0*0*1*1*1*
^W1REP("H","WBREP","SIK0")
1*1*0*0*0*0
^W1REP("H","WBREP","US",2)
D HZM^WBREP
^W1REP("H","WBREP","US",3)
S CLUB1=$$CLUB1^WBREP(CLUB)
^W1REP("H","WBREP","US",4)
D HZM^WBREP
^W1REP("H","WBREP","US",5)
D NP^WBREP
^W1REP("H","WTIP")

^W1REP("H","ZMRK")
mifkxn itl Z-im fekix
^W1REP("H","ZMRK",0,"DAT")
jix`z;8D
^W1REP("H","ZMRK",0,"DAT","SH")
1
^W1REP("H","ZMRK",0,"MRK")
fkxn;4
^W1REP("H","ZMRK",0,"MRK","FILE")
^MRKZ
^W1REP("H","ZMRK",0,"MRK","OUT")
MRKZ1
^W1REP("H","ZMRK",0,"MRK1")
fkxn my;12H
^W1REP("H","ZMRK",0,"MRKZ")
fkxn;6
^W1REP("H","ZMRK",0,"MRKZ","FILE")
^MRKZ
^W1REP("H","ZMRK",0,"MRKZ","OUT")
MRKZ1
^W1REP("H","ZMRK",0,"MRKZ1")
fkxn my;12H
^W1REP("H","ZMRK",0,"MRKZ1","SH")
1
^W1REP("H","ZMRK",0,"TRH")
jix`z;8D
^W1REP("H","ZMRK",0,"TRH","SH")
1
^W1REP("H","ZMRK",0,"x1")
onefn;9,1
^W1REP("H","ZMRK",0,"x2")
scer;9,1
^W1REP("H","ZMRK",0,"x3")
wiy;9,1
^W1REP("H","ZMRK",0,"x4")
`"k;9,1
^W1REP("H","ZMRK",0,"x5")
oeict k"dq;9,1
^W1REP("H","ZMRK",0,"x6")
dtwd;9,1
^W1REP("H","ZMRK",0,"x7")
zexiknd k"dq;9,1
^W1REP("H","ZMRK",0,"x8")
;,
^W1REP("H","ZMRK","COD")
TRH*MRKZ*MRKZ1*x1*x2*x3*x4*x5*x6*x7
^W1REP("H","ZMRK","CT")
2*2
^W1REP("H","ZMRK","FLD")
TRH*MRKZ*x1*x2*x3*x4*x5*x6*x7
^W1REP("H","ZMRK","FLD0")
-********
^W1REP("H","ZMRK","GLOB1")
^Z1MRK
^W1REP("H","ZMRK","GLOB2")
^Z1MRK(DAT,MRKZ,NM,VT)
^W1REP("H","ZMRK","LPT")
B
^W1REP("H","ZMRK","MIUN")
2*1
^W1REP("H","ZMRK","MIUN","PROG")
CP^P1ZMRK
^W1REP("H","ZMRK","QUERY","iztewz mekiq mifkxn","CT")
2*2
^W1REP("H","ZMRK","QUERY","iztewz mekiq mifkxn","FLD0")
-********
^W1REP("H","ZMRK","QUERY","iztewz mekiq mifkxn","MIUN")
2*1
^W1REP("H","ZMRK","QUERY","iztewz mekiq mifkxn","SIK0")
1*1
^W1REP("H","ZMRK","QUERY","mifkxn itl mikix`z","CT")
2*2
^W1REP("H","ZMRK","QUERY","mifkxn itl mikix`z","FLD0")

^W1REP("H","ZMRK","QUERY","mifkxn itl mikix`z","MIUN")
1*2
^W1REP("H","ZMRK","QUERY","mifkxn itl mikix`z","SIK0")
1*0
^W1REP("H","ZMRK","QUERY","mikix`z itl mifkxn","CT")
2*2
^W1REP("H","ZMRK","QUERY","mikix`z itl mifkxn","FLD0")
********
^W1REP("H","ZMRK","QUERY","mikix`z itl mifkxn","MIUN")
2*1
^W1REP("H","ZMRK","QUERY","mikix`z itl mifkxn","SIK0")
1*1
^W1REP("H","ZMRK","SIK")
1*1*1*1*1*1*1*
^W1REP("H","ZMRK","SIK0")
1*1
^W1REP("H","ZMRK","US",1)
D DAT^P1ZMRK
^W1REP("H","ZMRK","US",4)
D VT^P1ZMRK
^W1REP("H","w4mltnq")



