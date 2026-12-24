W4HSVLK(REG) ;  ---- HAAVARA KOVEZ LAKOHOT [ 14.01.25 13:47 ] [ 29.12.21 07:38 ] [ 24.02.17 15:08 ] 
 N (JB,%ARG,REG)
ARX ;
 K ^W4MAIN("S222")
 S FL=$$PATH_"HESHIN.PRM"
ZI ;
 ; --------- PARAMETERS FILE --------
 F I=1:1 S ST=$T(TOHEN+I) Q:ST["Q  ;"  S ST=$P(ST,";",2,20) D
 .S @$$^W4MAIN("S222")@(I)=ST
 ;
 D WFL(FL,1)
 I '$ZSY ZSY "zip -j "_$TR(FL,".","")_" "_FL
 ;
 ;--------------- DATA FILE ----------
 S FL=$$PATH_"HESHIN.DAT"
 ;
 D GL(REG)
 ;
 D CREATES2(GL)
 ;
 S IND=$$IND
 ;
 K @$$^W4GL("W4HSVL")@(IND)
 M @$$^W4GL("W4HSVL")@(IND)=@$$^W4MAIN("S222")
 S @$$^W4GL("W4HSVL")@(IND)=REG
 ;
 D WFL(FL,1)
 I '$ZSY ZSY "zip -j "_$TR(FL,".","")_" "_FL
 ;
END K ^W4MAIN("S222")
 Q
 ;
 ;
WFL(FILE,PRM) ;
 C FILE:(DELETE) D ^%L1TS
 O FILE:(NEWVERSION:WRITE:REWIND)
 N I F I=1:1 Q:'$D(@$$^W4MAIN("S222")@(I))  D
 .U FILE W $TR($TR(^(I),"""","'"),TS0,TSS),!
 S OK=1 C FILE
EFL Q
 ;
 ;
TOHEN ;
 ; 121    ;           dniyx jxe`   1 dxey
 ; 1   8  ;           oeayg gztn   2 dxey
 ; 10 37  ;             oeayg my   3 dxey
 ; 0   0  ;             oein cew   4 dxey
 ; 0   0  ;                  jzg   5 dxey
 ; 40 49  ;                oetlh   6 dxey
 ; 52 81  ;                zaezk   7 dxey
 ; 0   0  ;                dpeky   8 dxey
 ; 0   0  ;                  xir   9 dxey
 ; 84 88  ;                cewin  10 dxey
 ; 0   0  ;                weqir  11 dxey
 ; 0   0  ;           g"ex dxard  12 dxey
 ; 0   0  ;                mihxt  13 dxey
 ; 0   0  ;         1 sqep jix`z  14 dxey
 ; 0   0  ;         2 sqep jix`z  15 dxey
 ; 0   0  ;          1 sqep mekq  16 dxey
 ; 0   0  ;          2 sqep mekq  17 dxey
 ; 0   0  ;          3 sqep mekq  18 dxey
 ; 0   0  ;          4 sqep mekq  19 dxey
 ; 0   0  ;        i`xy` meniqwn  20 dxey
 ; 0   0  ;       'xy` 'qwn rahn  21 dxey
 ; 0   0  ;       ebilae` 'niqwn  22 dxey
 ; 0   0  ;    ebilae` 'qwn rahn  23 dxey
 ; 0   0  ;               dgpd %  24 dxey
 ; 0   0  ;          gewll drced  25 dxey
 ; 0   0  ;           fkxn oeayg  26 dxey
 ; 0   0  ;                 okeq  27 dxey
 ; 91 95  ;        xekna iekip %  28 dxey
 ; 98 105 ;       jix`z cr sweza  29 dxey
 ; 108 119 ;       dyxen wqer 'qn  30 dxey
 ; 0   0  ;              wpa cew  31 dxey
 ; 0   0  ;             sipq cew  32 dxey
 ; 0   0  ;        wpa oeayg 'qn  33 dxey
 ; 0   0  ;      zncew dpy zexikn 34
 ; 0   0  ; zncew dpy zexikn rahn 35
 ; 0   0  ; zncew dpy zeipw       36
 ; 0   0  ; zncew dpy zeipw rahn  37
 ; 0   0  ;                       38
 ; 0   0  ;                       39
 ; 0   0  ;                       40
 Q  ;
 ;
PATH(STAM) ;
 Q $$DIRL^%W1PCEX
 ;
 N PATH
 S PATH=$G(@$$^W4PL@("HSV","PATH"))
 I $L(PATH),$E(PATH,$L(PATH))'="/" S PATH=PATH_"/"
 Q PATH
 ;
 ;
IND(STAM) ;
 Q +$H_$TR($J($P($H,",",2),5)," ",0)
 ;
GL(REG)
 D GL^W3L ; -->GL
 I $G(REG)=2 D
 .S GL=$G(@$$^W4GL("VRML"))
 Q
 ;
CREATES2(GL) ;
 N I,II,N,HESB,ST
 K @$$^W4MAIN("S222") S I=0
 S N=999 F II=1:1 S N=$O(@GL@(N)) Q:N=""  D
 .Q:'$$MAZAV^W4L(N)
 .Q:'$$ISCR^W4L(N)
 .;;Q:'$$TZ^W4L(N)
 .S HESB=$$DEFNHSB^W4HSVCB(N)
 .S ST=$$FRMST(N,HESB)
 .S I=I+1,@$$^W4MAIN("S222")@(I)=ST
 Q
 ;
FRMST(N,HESB) ;
 N ST
 S ST=$$ENG^%L1FRM(HESB,8)_" "_$$HBR^%L1FRM($$LKH^W4L(N),28)
 S ST=ST_"  "_$$ENG^%L1FRM($TR($$TELA^W4L(N),"-",""),10) ;  TEL
 S ST=ST_"  "_$$HBR^%L1FRM($$KTVM^W4L(N),30)  ;  KTV
 S ST=ST_"  "_$$ENG^%L1FRM($$MIKUD^W4L(N),5)   ;  MIKUD
 S ST=ST_"  "_$J("",5)  ;  % NIKUJ NAS
 S TKFNIK="      "
 S ST=ST_"  "_$$ENG^%L1FRM($TR(TKFNIK,".","/"),8) ; TOKEF NIKUJ
 S ST=ST_"  "_$$ENG^%L1FRM($$TZ^W4L(N),12) ; ESEK MURSHE
 Q ST
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
