W4HSVHV ;  ---- HAAVARA LE HASHAVSHEVET       [ 21.01.26 13:29 ] [ 15.12.25 15:09 ] [ 14.12.25 15:11 ] 
 ;--- REG = 0 - KUPA
 ;--- REG = 1 - MLY
 ;--- REG = 3 - PRITIM
 ;
 ; DT - TO DATE
 ; DT1 - FROM DATE
 ;-------------------------------------------
ZI N I ;
 D ^%L1TS
 N PRPRM S PRPRM=0
 I $G(REG)=3!($G(REG)=1&$$NEWHSV^W4PRM) S PRPRM=1
 D WFL(FILE,PRPRM)
 ;
 S HFKD=$$^W4HSVGLA(REG)
ARX ;
 K @HFKD@(DT,"OK")
 F I=1:1 Q:'$D(@$$^W4MAIN("S222")@(I))  D
 .S @HFKD@(DT,"OK",I)=$G(@$$^W4MAIN("S222")@(I))
 ;
 K @HFKD@(DT,"ER")
 F I=1:1 Q:'$D(@$$^W4MAIN("TMPS111")@(I))  D
 .S @HFKD@(DT,"ER",I)=$G(@$$^W4MAIN("TMPS111")@(I))
 ;
 I $G(DBL) D  K DBL
 .S $P(@HFKD@(DBL),"\",4)=$G(DBL("NAME"))_" i""r aey xared "
 ;
 S @HFKD@(DT)=DT1_"\"_DT_"\"_$H
 ;
 I $G(REG)=3 D  ; -- SAVE PARAMETERS FILE
 .K @$$^W4MAIN("S222")
 .N FL,I,ST
 .S FL=$P(FILE,"/",1,$L(FILE,"/")-1)_"/IMOVEIN.PRM"
 .F I=1:1 S ST=$T(TOHEN+I) Q:ST["Q  ;"  D
 ..S ST=$TR($P(ST,";",2,20),TS0,TSS)
 ..S @$$^W4MAIN("S222")@(I)=ST
 .D WFL(FL,1)
 ;
 I $G(REG)=2,$$NEWHSV^W4PRM D  ; -- SAVE PARAMETERS FILE
 .K @$$^W4MAIN("S222")
 .N FL,I,ST
 .S FL=$P(FILE,"/",1,$L(FILE,"/")-1)_"/MOVEIN.PRM"
 .F I=1:1 S ST=$T(MVPRM+I) Q:ST["Q  ;"  D
 ..S ST=$TR($P(ST,";",2,20),TS0,TSS)
 ..S @$$^W4MAIN("S222")@(I)=ST
 .D WFL(FL,1)
 ;
END K @$$^W4MAIN("S222") Q
 ;
 ;
WFL(FILE,PRM) ;--- PRM=1 ----------- HAAVARAT PRITIM
 C FILE:(DELETE)
 O FILE:(REWIND:NEWVERSION)
 ;
 I 'PRM,$$^W4HSV180 D  ; -- AROH
 .U FILE W "  0"_$J("",175),!
 I 'PRM,$$^W4HSV90 D  ; -- KAZAR
 .U FILE W "  0"_$J("",85),!
 N I
 F I=1:1 Q:'$D(@$$^W4MAIN("S222")@(I))  D
 .U FILE W $TR($TR(^(I),"""","'"),TS0,TSS),!
 ;
 I 'PRM,$$^W4HSV180 D
 .U FILE W $TR($J("",178)," ",9),!
 I 'PRM,$$^W4HSV90 D
 .U FILE W $TR($J("",88)," ",9),!
 ;
 S OK=1
 ;
 C FILE
 ;
 H 1
 ;
 I '$ZSY ZSY "zip -j "_$TR(FILE,".","")_" "_FILE
 ;
 N FL S FL=$ZPARSE(FILE,"NAME")
 ;
 I $G(@$$^W4PRM@("MAILHV")) D
 .D PRM^W4MAIL
 .N PATH,KOT,TO,CMD
 .S PATH=$P(FILE,"/",1,$L(FILE,"/")-1)
 .I PATH="" S PATH=$ZDIR
 .I $L(PATH),$E(PATH,$L(PATH))'="/" S PATH=PATH_"/"
 .S PATH=$$FUNC^%LCASE(PATH)
 .I FILE["/" S FILE=$P(FILE,"/",$L(FILE,"/"))
 .S KOT=$G(@$$^W4PRM@("MAILHV","HEAD"))_"-"_FILE
 .S TO=$G(@$$^W4PRM@("MAILHV","TO")) Q:TO=""
 .S CMD="/pos/sbin/smail.py -m """_SMTP_""" -u """_USER_""" -p """_PSW_""" "
 .S CMD=CMD_"-j """_KOT_"""  -s """_FROM_""" -y """_FROM_""" -r """_TO_""" "
 .S CMD=CMD_"-b """_FL_"""" ;;;;;;;;;; -- b - body, -a - attach
 .;U 0 W $$FUNC^%UCASE(CMD),! H 3
 .ZSY CMD
 ;
EFL Q
 ;
 ;
TOHEN ;
 ;86      ;   dniyx jxe`   1 dxey
 ; 0   0  ;    gewl gztn   2 dxey
 ; 1   5  ;       `zknq`   3 dxey
 ;16  17  ;     jnqn beq   4 dxey
 ; 0   0  ;      gewl my   5 dxey
 ; 0   0  ;      1 zaezk   6 dxey
 ; 0   0  ;      2 zaezk   7 dxey
 ; 0   0  ;     2 `zknq`   8 dxey
 ; 7  14  ; `zknq` jix`z   9 dxey
 ; 0   0  ;    jxr jix`z  10 dxey
 ; 0   0  ;         okeq  11 dxey
 ; 0   0  ;         oqgn  12 dxey
 ; 0   0  ;        mihxt  13 dxey
 ; 0   0  ;   mipal oqgn  14 dxey
 ; 0   0  ;   mipal okeq  15 dxey
 ; 0   0  ; mipal oexign  16 dxey
 ; 0   0  ; zillk dgpd %  17 dxey
 ;80  84  ;       n"rn %  18 dxey
 ; 0   0  ;    miwzer'qn  19 dxey
 ; 0   0  ;         rahn  20 dxey
 ; 0   0  ;          xry  21 dxey
 ;19  30  ;    hixt gztn  22 dxey
 ;58  67  ;         zenk  23 dxey
 ;69  78  ;         xign  24 dxey
 ; 0   0  ;         rahn  25 dxey
 ; 0   0  ;       dgpd %  26 dxey
 ; 0   0  ;          xry  27 dxey
 ;32  56  ;      hixt my  28 dxey
 ; 0   0  ;  zecin zcigi  29 dxey
 ; 0   0  ;   diipw qn %  30 dxey
 ; 0   0  ;   itilg gztn  31 dxey
 ; 0   0  ;       dlnr %  32 dxey
 ; 0   0  ;       zefix`  33 dxey
 Q  ;
 ;
 ;
HV(PRM) ; --- T.VH
 N DT1 S DT1=$$^%L1DC($P(PRM,";"),3)
 N DT S ADDAT=$$^%L1DC($P(PRM,";",2),2)
 S DT=$$^%L1DC(ADDAT,4)
 N REG S REG=$P(PRM,";",3)
 N DIR S DIR=$$DIRL^%W1FREPX
 S FILE=$$FL(DIR,DT,REG)
 ;
 ;;C FILE:(DELETE)
 ;;ZSY "rm "_FILE
 ;
 ;;O FILE:(REWIND:NEWVERSION:WRITE)
 ;
 G ZI
 ;
FL(DIR,DT,REG) ;
 I +$G(REG)=0!($G(REG)=2) S REG=""
 N COD S COD="H"_REG_"-"_$ZD(DT,"YYMMDD")
 N FILE S FILE=DIR_COD
 Q FILE
 ;
MVPRM ; 
 ;    292  ;        dneyx jxe`  1 dxey
 ; 1   3   ;     drepz beq cew  2 dxey
 ; 4   12  ;     dpey`x `zknq`  3 dxey
 ; 13  21  ;     dipy `zknq`    4 dxey
 ; 22  31  ;      `zknq` jix`z  5 dxey
 ; 32  41  ;         jxr jix`z  6 dxey
 ; 0   0   ;         xignz cew  7 dxey
 ; 42  46  ;          rahn cew  8 dxey
 ; 47  96  ;             mihxt  9 dxey
 ; 97 111  ;     1 daeg oeayg  10 dxey
 ;112 126  ;     2 daeg oeayg  11 dxey
 ;127 141  ;     1 zekf oeayg  12 dxey
 ;142 156  ;    2 zekf oeayg   13 dxey
 ;157 168  ; g"ya 1 daeg mekq  14 dxey
 ;169 180  ; g"ya 2 daeg mekq  15 dxey
 ;181 192  ; g"ya 2 zekf mekq  16 dxey
 ;193 204  ; g"ya 2 zekf mekq  17 dxey
 ;205 216  ;g"hna 1 daeg mekq  18 dxey
 ;217 228  ;g"hna 2 daeg mekq  19 dxey
 ;229 240  ;g"hna 1 zekf mekq  20 dxey
 ;241 252  ;g"hna 2 zekf mekq  21 dxey
 ; 0   0   ;          3 jix`z  22 dxey
 ; 0   0   ;         3 `zknq`  23 dxey
 ; 0   0   ;             zenk  24 dxey
 ;253  272 ;             uaew  25 dxey
 ; 0   0   ;     zetqep zexrd  26 dxey
 ; 0   0   ;   2 zetqep zexrd  27 dxey
 ; 0   0   ;             sipq  28 dxey
 ;273 281  ;   dyxen wqr xtqn  29 dxey
 ; 0   0   ;        yeniya `l  30 dxey
 ; 0   0   ;         4 `zknq`  31 dxey
 ; 0   0   ;         5 `zknq`  32 dxey
 ; 0   0   ;          4 jix`z  33 dxey
 ; 0   0   ;          5 jix`z  34 dxey
 ;282  290 ;       d`vwd xtqn  35 dxey
 Q  ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
