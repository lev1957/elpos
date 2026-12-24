W3ANSIT ; [ 31.12.23 16:15 ] [ 06.02.23 13:50 ] [ 05.01.23 18:05 ] 
 ; -- W4PRTNET - WHAT ITEMS ACT  IN EITHER BRANCH
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 M ^AA("W3ANSIT","ARG")=%ARG
 I '$G(%ARG("MSD")) D ERR("NOTREST") Q
 S MSD=$P(%ARG("MSD"),",")
 S MSDR=$G(%ARG("MSDR"))
 ; 
 I MSDR="" D
 .N N S N="" F  S N=$O(^[$$^W3MAIN]W3MSDR(N)) Q:N=""  I $D(^(N,MSD)) S MSDR=N Q
 ;
 I 'MSDR D ERR("NOTMSDR") Q
 ;
 D INIT^W4PRTNET ; -- 31.12.23
 K @$$^W4MAIN("TMPMA")
 ;
 D WRITEIT(MSDR,MSD)
 Q
 ;
 ;
WRITEIT(MSDR,MSD) ;
 N MSDF,UCI
 S MSDF=$O(^[$$^W3MAIN]W3MSDR(MSDR,""))
 S UCI=$G(^[$$^W3MAIN]UCI(+MSDF))
 I UCI="" D ERR("UCINOTFOUND") Q
 ;
 N N
 S FLAG=0
 ;
 U 0:(NOECHO:NOWRAP)
 ;
 D WRITEFLIT(UCI,MSD) 
 D WRITEFLGR(UCI,MSD) ;
 Q
 ;
 ;
WRITEFLIT(UCI,MSD) ;
 W "<ItemsGlobals>",!
 ;
 S N="" F  S N=$O(^[$$^W3MAIN]SHP("%GSPAR",N)) Q:N=""  D
 .N GL S GL=$$SPA^%L1FRM($G(^(N))) Q:$E(GL)'?1U
 .N GL1 S GL1="ITSRV"_GL
 .N CMD
 .S CMD="K ^|"""_UCI_"""|"_GL1 X CMD
 .S CMD="M ^|"""_UCI_"""|"_GL1_"=^|"""_UCI_"""|"_GL
 .X CMD
 .N GL11 S GL11="^|"""_UCI_"""|"_GL1
 .I '$D(@GL11) Q
 .D WR^W3G2F(GL11) ; --> SEND TO CLIENT
 .S FLAG=1
 ;
 I $G(^|UCI|P1PRM("LKNETSND")) D
 .N GL S GL="LKH"
 .N GL1 S GL1="LKSRV"
 .N CMD
 .S CMD="K ^|"""_UCI_"""|"_GL1 X CMD
 .S CMD="M ^|"""_UCI_"""|"_GL1_"=^|"""_UCI_"""|"_GL
 .X CMD
 .N GL11 S GL11="^|"""_UCI_"""|"_GL1
 .I '$D(@GL11) Q
 .D WR^W3G2F(GL11) ; --> SEND TO CLIENT
 .S FLAG=1
 ;
 I 'FLAG D ERR("NOTGLOBALS") G ITEND
 D
 .N GL1 S GL1="ITNET"
 .N GL11 S GL11="^|"""_UCI_"""|"_GL1
 .K @GL11
 .S CMD="M ^|"""_UCI_"""|"_GL1_"=^|"""_$$^W3MAIN_"""|W4PRTNET("""_MSD_""")"
 .X CMD
 .S @GL11=MSD
 .M ^|UCI|ITNET0(MSD)=@GL11
 .I '$D(@GL11) Q
 .D WR^W3G2F(GL11) ; -- SEND 2 CLIENT
 .S FLAG=2
 ;
 D ERR("OK")
ITEND W "</ItemsGlobals>",!
 Q
 ;
 ;
WRITEFLGR(UCI,MSD) ;
 W "<ItemGroups>",!
 D
 .N GL1 S GL1="GRNET"
 .N CMD S CMD="K ^|"""_UCI_"""|"_GL1 X CMD
 .S CMD="M ^|"""_UCI_"""|"_GL1_"=^|"""_$$^W3MAIN_"""|W4KVZNET("""_MSD_""")"
 .X CMD
 .N GL11 S GL11="^|"""_UCI_"""|"_GL1
 .I '$D(@GL11) Q
 .D WR^W3G2F(GL11) ; -- SEND 2 CLIENT
 .S FLAG=2
 ;
 D ERR("OK")
GREND W "</ItemGroups>",!
 Q
 ;
 ;
ERR(MSG) W "<Error>"_MSG_"</Error>",!
 Q
 ;
SEND(PRM) ; --- SEND 2 NET
 N DIR S DIR=$G(@$$^W4PRM@("IT2NET","DIR"))
 I DIR="" S DIR="/tmp/"
 N UCI,MSD
 S MSD=$G(@$$^W4PRM@("IT2NET","MSD"))
 I MSD="" S MSD=1
 S UCI=$G(^[$$^W3MAIN]UCI(MSD))
 I UCI="" Q "UCINOTFOUND"
 
 S FL=DIR_"w4it4net"
 C FL:(DELETE)
 O FL:(WRITE:NEWVERSION) U FL
 D WRITEFLIT(UCI,MSD) ;
 C FL
 ;
 N ADR S ADR=$G(@$$^W4PRM@("IT2NET","ADR"))
 I ADR="" Q "ADDRESSNOTDEFINED"
 N DIR2 S DIR2=$G(@$$^W4PRM@("IT2NET","DIR2"))
 I DIR2="" S DIR2="/tmp/"
 N PSW S PSW=""
 I $G(@$$^W4PRM@("IT2NET","PSW")) S PSW="-P 2222"
 N CMD S CMD="scp "_PSW_" "_FL_" "_ADR_":"_DIR2
 ZSY CMD
 I $ZSY'=0 Q "ERROR $ZSY="_$ZSY
 ZSY "rm "_FL
 Q 1 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
