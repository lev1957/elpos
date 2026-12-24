W4SERV ; [ 11.02.24 08:39 ] [ 09.02.24 07:21 ] [ 30.04.23 10:15 ] 
 ;
DELPRNFL ;
 K @$$^W4PC
 Q
 ;
LOADPRNPRG ;
 D ^W4RLD
 Q
 ;
CHECKPRN ;
 N N
 S N="" F  S N=$O(@$$PLUK@(N)) Q:N=""  I $G(@$$PLUK@(N,"LP")) S PORT=^("LP") D PC(PORT)
 I $D(@$$^W4PRM@("MDPMSL")) D
 .N MDPMSL S MDPMSL=$$MDPMSL^W4PRM
 .N I F I=1:1:$L(MDPMSL,",") S PORT=$P(MDPMSL,",",I) D PC(PORT)
 S N="" F  S N=$O(@$$^W4PRM@("MDP",N)) Q:N=""  S PORT=$P($G(^(N)),"\",3) I PORT D PC(PORT)
 Q
 ;
PC(PORT) ;
 Q:'$G(PORT)
 Q:'$D(@$$DEV@(PORT))
 ;
 I $G(PORT)>4,PORT<51!(PORT>54),'$D(PC41(PORT)) D
 .G MDP
 .ZSY "echo > "_@$$DEV@(PORT)
 .ZSY "echo > "_@$$DEV@(PORT)
 .S TXT="echo ""  PRINTER PORT: "_PORT_" "_@$$DEV@(PORT)_""" > "_@$$DEV@(PORT)
 .W !,TXT,!!
 .ZSY TXT
 .ZSY "echo -e ""\n\n\n\n\n\n\n\n"" > "_@$$DEV@(PORT)
 .S PC41(PORT)=""
 .Q
MDP .D OPN^P1PC(PORT) Q:'$G(OK)
 .D UDEV^P1PC(PORT)
 .W !!!,"PRINTER PORT : ",PORT," ",@$$DEV@(PORT),!!!!!!!!
 .N %MDP D TV^P1MDP(6)
 .D UDEV^P1PC(PORT) W %MDP("CUT"),!!! H 1
 .S PC41(PORT)="" D CLN^P1PC(PORT,1)
 Q
 ;
DEV(STAM) ;
 Q $$^W4GL("dev")
 ;
PLUK(STAM) ;
 Q $$^W4GL("PLUK")
 
 
 
 
 
 
