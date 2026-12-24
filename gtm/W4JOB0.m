W4JOB ; [ 04.01.13 13:05 ] [ 17.08.12 10:33 ] [ 08.08.12 17:25 ]
 D KILL
 J ^P1PCDOS
 S MSD=$G(^P1PRM("WEB","MSD")) I 'MSD S MSD=1
 I $G(^P1PRM("REMGIB")),MSD J ^W4REMGIB(MSD)
 F I=-99:1:-1 K @$$^W4PC@(I)
 K @$$^W4PC@(54)
 ;;D CLEARJSP
TV ;
 S N="" F  S N=$O(@$$PLUK@(N)) Q:N=""  I $G(@$$PLUK@(N,"LP")) S PORT=^("LP") D JPC(PORT)
 I $D(@$$PRM@("MDPMSL")) N I F I=1:1:$L($G(@$$PRM@("MDPMSL")),",") S PORT=$P(@$$PRM@("MDPMSL"),",",I) S:PORT<-1 PORT=-PORT D JPC(PORT)
 S N="" F  S N=$O(@$$PRM@("MDP",N)) Q:N=""  S PORT=$P($G(^(N)),"\",3) I PORT D JPC(PORT)
 ;;I $G(@$$^W4GL("LEV")@("LP")) D JPC(@$$^W4GL("LEV")@("LP"))
 ;;I '$D(@$$^W4GL("P1INIT")@(+$H)),'$D(P3LOADPC) D
 .D ^W4INIT S ^P1INIT(+$H)=$P($H,",",2)
 Q
 ;
JPC(PORT) ;
 Q:$D(^VIEWONLY)
 S PORTN=PORT ;$G(^PORT(PORT)) Q:PORTN=""
 Q:PORT<3  Q:PORT=54
 J JPC^P1PC(PORTN)
 Q
PLUK(STAM) Q "^PLUK"
 Q
PRM(STAM) Q "^P1PRM"
 ;
CLEARJSP ;
 I $D(^[$$^W3MAIN]ClearJSP(+$H)) Q
 N N S N=""
 F  S N=$O(^[$$^W3MAIN]CacheTempJSP(N)) Q:N=""  Q:$E(N,1,5)>($H-2)  D
 .I $E(N,1,5)<($H-1) K ^(N)
 F  S N=$O(^[$$^W3MAIN]AJ(N)) Q:N=""  Q:N>($H-2)  D
 .I N<($H-1) K ^(N)
 S ^[$$^W3MAIN]ClearJSP(+$H)=$ZD($H,"DD.MM.YY  24:60")
 Q
 ;
KILL ;
 K ^FLAG,^KLINC,^HBFL
 K ^P1RCVF,^pc(54),^pc(-1)
 K ^PC,^mlyshl
 K ^flag,^flagio
 K ^STLOOP
 Q
