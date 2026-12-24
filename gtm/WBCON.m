WBCON(FUNC,POST) ; [ 04.09.23 12:04 ] [ 03.09.23 16:41 ] [ 07.02.18 14:32 ] 
 N HEADER,HEADER1,URL,CMD,PROT,COUNTER
 S BZLER=0,BZLER1=""
 S HEADER="""Content-Type:text/xml"""
 S HEADER1="""SOAPAction:https://api.shellyonline.net/API/Alpos.asmx/"_FUNC_""""
 ;;S HEADER1="""SOAPAction:http://testapi.shellyonline.net/API/DemoPos.asmx/"_FUNC_""""
 ;
 S IND=$$IND^WBCLUB
 I 'IND S BZLER1="xcbed `l oecren" G ER
 ;
 S URL=$$LINKI^WBCLUB(IND)
 S FLSTAT=$$TMP_"bzlstat"_+$$^W4MYDVN
 ;;S URL="http://testapi.shellyonline.net/api/demopos.asmx"
 ;
 S BZLURL=$$TMP_"bzlurl"_+$$^W4MYDVN
 O BZLURL:(NEWVERSION:REWIND)
 U BZLURL W "url="_URL C BZLURL
 ;
 S BZLTMP=$$TMP_"bztmp"_+$$^W4MYDVN
 O BZLTMP:(NEWVERSION:REWIND:GROUP="rw")
 U BZLTMP W $C(239,187,191) C BZLTMP
 ;
 S FLOUT=$$FLOUT^WBZPRM
 C FLOUT:(DELETE) ; *** LEV 26/12
 ;
 S CMD0="/usr/bin/iconv -c -f cp862 -t utf-8 "_POST_" >> "_BZLTMP_";/bin/cp "_BZLTMP_" "_POST
 D CMD(CMD0,"CMD0")
 ;
 ;;ZSY "/bin/cp "_BZLTMP_" "_POST
 ;
 S CMD="/usr/bin/curl -m 30 -N -s -H "_HEADER_" -H "_HEADER1_" -d@"_POST_" -o "_FLOUT_" -K "_BZLURL
 S CMD1="export TERM=linux;/usr/bin/xmllint --format --encode cp862 "_FLOUT_" -o "_FLOUT
 ;
 S MYDVN=+$$^W4MYDVN,H=+$H
 ;
 D PROT("FLOUT",FLOUT)
 ;
 D CMD(CMD,"CMD") ;; --- SUCCESS OF THIS COMMAND SHOUD BE CHECKED BEFORE CMD1
 I $ZSY S BZLER=-$ZSY,BZLER1="zxeywza d`iby" G ER
 ;
 I $$^%L1ZOS(10,FLOUT)<0 S BZLER=-.2,BZLER1="dlawzd `l daeyz" G ER
 ;
 D CMD(CMD1,"CMD1")
 ;
 I $ZSY S BZLER=-$ZSY,BZLER1=BZLER_" d`iby" G ER
 ;
 D GL
 K @GL S I=0
 ;
 C FLOUT
 O FLOUT:(REWIND:READONLY)
 F  D  Q:$ZEOF
 .U FLOUT R A Q:$ZEOF
 .S I=I+1,@GL@(I)=$E(A,1,450)
 ;
 D PROT("WBGT",GL,1)
 ;
END ;
 I $L($G(FLOUT)) C FLOUT:(DELETE)
 Q
 ;
 ;
PROT(NM,VL,M,ZSY) ;
 ;;Q:'$G(WBDEB)
 N COUNTER
 S COUNTER=$O(@($$WBGPCON_",9999999)"),-1)+1
 S PROT=$$WBGPCON_","_COUNTER_")"
 S @PROT=$ZD($H,"DD.MM.YY 24:60")_" "_$TR($J("",30)," ","-")_" \ "_$$GETP^%W1PRM("HZM")
 ;;U 0 W "NM="_NM_"  VL="_VL_"  M="_$G(M),!
 I '$G(M) S @PROT@(FUNC,NM)=VL
 I $G(M) M @PROT@(FUNC,NM)=@VL
 I $L($G(ZSY)) S @PROT@(FUNC,NM,"ZSY")=ZSY
 Q
 ;
PROTGT ;
 Q:'$G(MULADEB)
 M @PROT@("GT")=@GL
 Q
 ;
GL ;
 S GL=$$^W4MAIN("WBGT")
 Q
 ;
TMP(STAM) ;
 Q $$^WBTMP
 ;
ER ;
 D PROT("BZLER",$G(BZLER))
 D PROT("BZLER1",$G(BZLER1))
 G END
 ;
WBGP(STAM) ;
 Q $$^W4GL("WBGP")
 ;
WBGPCON(STAM) ;
 N WBGP S WBGP=$$WBGP
 ;;S WBGP=$E(WBGP,1,$L(WBGP)-1)
 Q WBGP_"("_+$H_",""CON"""
 ;
CMD(CMD,IND) ; 
 ZSY CMD 
 D PROT(IND,CMD,"",$ZSY) 
 Q
 
 
 
 
 
 
 
 
 
 
