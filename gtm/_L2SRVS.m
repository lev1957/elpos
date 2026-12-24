%L2SRVS ; [ 29.01.06 14:37 ] [ 16.12.05 13:06 ] [ 09.12.05 22:13 ]
 N N,OTB
LOOP D SHOW
 R !!!,">",OTB:20
 I $T U $P:(NOECHO:NOWRAP) W ! Q
 G LOOP
 ;
PORT(N) Q $P($G(^SCKSERV(N,1)),"|",3)
TIME(N) Q $P($G(^SCKSERV(N,"H")),"~",2)
STAT(N) ;
 N TM
 S TM=$G(^SCKSERV(N,"H"))
 I '($H-TM),$P($H,",",2)-$P(TM,",",2)<10 Q "+"
 Q "-"
CONN(N) Q $P($G(^SCKSERV(N,2)),"|",3)
CMD(N) ;
 N CMD,LI S CMD=""
 S LI=$O(^SCKSERV(N,9999999),-1)
 I LI>2 S CMD=$G(^SCKSERV(N,LI,1))
 Q CMD
ERR(N) I $G(^SCKSERV(N))<0 Q $TR($P(^(N),",",2),%TSMALL,%TBIG)
 Q ""
SHOW ;
 N N,PORT,STAT,LCMD,COMM,ERR
 U 0 ;
 W !,"-----------------------------------------------------------------------------"
 W !,":JOB NUMBER:PORT:STATUS:  CONNECT TO  :     LAST COMMAND     :  START TIME  : "
 W !,"-----------------------------------------------------------------------------"
 S N="" F  S N=$O(^SCKSERV(N)) Q:N=""  D
 .S PORT=$$PORT(N),STAT=$$STAT(N),LCMD=$$CMD(N),CONN=$$CONN(N),ERR=$$ERR(N)
 .S TIME=$$TIME(N)
 .I ERR'="" S LCMD=ERR
 .W !?5,N,?12,PORT,?20,STAT,?25,CONN,?40,LCMD,?62,TIME
 ;
 Q
