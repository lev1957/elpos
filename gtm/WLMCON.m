WLMCON(FUNC,POST) ; [ 12.08.25 09:06 ] [ 29.06.21 08:23 ] [ 07.02.18 14:32 ] 
 N HEADER,HEADER1,URL,CMD,PROT,COUNTER
 S LKMER=0,LKMER1=""
 S HEADER="""Content-Type:text/xml"""
 S HEADER1="""SOAPAction:https://api.shellyonline.net/API/Alpos.asmx/"_FUNC_""""
 ;;S HEADER1="""SOAPAction:http://testapi.shellyonline.net/API/DemoPos.asmx/"_FUNC_""""
 ;
 S LKMURL=$$TMP_"bzlurl"_+$$^W4MYDVN
 O LKMURL:(NEWVERSION:REWIND)
 U LKMURL W "url="_URL C LKMURL
 ;
 S LKMTMP=$$TMP_"bztmp"_+$$^W4MYDVN
 O LKMTMP:(NEWVERSION:REWIND:GROUP="rw")
 U LKMTMP W $C(239,187,191) C LKMTMP
 ;
 S FLOUT=$$FLOUT^WLMZPRM
 C FLOUT:(DELETE) ; *** LEV 26/12
 ;
 S CMD0="/usr/bin/iconv -c -f cp862 -t utf-8 "_POST_" >> "_LKMTMP_";/bin/cp "_LKMTMP_" "_POST
 D CMD(CMD0,"CMD0")
 ;
 ;;ZSY "/bin/cp "_LKMTMP_" "_POST
 ;
 S CMD="/usr/bin/curl -m 30 -N -s -H "_HEADER_" -H "_HEADER1_" -d@"_POST_" -o "_FLOUT_" -K "_LKMURL
 S CMD1="export TERM=linux;/usr/bin/xmllint --format --encode cp862 "_FLOUT_" -o "_FLOUT
 ;
 S MYDVN=+$$^W4MYDVN,H=+$H
 ;
 D PROT("FLOUT",FLOUT)
 ;
 D CMD(CMD,"CMD") ;; --- SUCCESS OF THIS COMMAND SHOUD BE CHECKED BEFORE CMD1
 I $ZSY S LKMER=-$ZSY,LKMER1="zxeywza d`iby" G ER
 ;
 I $$^%L1ZOS(10,FLOUT)<0 S LKMER=-.2,LKMER1="dlawzd `l daeyz" G ER
 ;
 D CMD(CMD1,"CMD1")
 ;
 I $ZSY S LKMER=-$ZSY,LKMER1=LKMER_" d`iby" G ER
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
 D PROT("WLMGT",GL,1)
 ;
END ;
 I $L($G(FLOUT)) C FLOUT:(DELETE)
 Q
 ;
 ;
PROT(NM,VL,M,ZSY) ;
 ;;Q:'$G(WLMDEB)
 N COUNTER
 S COUNTER=$O(@($$WLMGPCON_",9999999)"),-1)+1
 S PROT=$$WLMGPCON_","_COUNTER_")"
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
 S GL=$$^W4MAIN("WLMGT")
 Q
 ;
TMP(STAM) ;
 Q $$^WLMTMP
 ;
ER ;
 D PROT("LKMER",$G(LKMER))
 D PROT("LKMER1",$G(LKMER1))
 G END
 ;
WLMGP(STAM) ;
 Q $$^W4MAIN("WLMGP")
 ;
WLMGPCON(STAM) ;
 N WLMGP S WLMGP=$$WLMGP
 S WLMGP=$E(WLMGP,1,$L(WLMGP)-1)
 Q WLMGP_","_+$H_",""CON"""
 ;
CMD(CMD,IND) ; 
 ZSY CMD 
 D PROT(IND,CMD,"",$ZSY) 
 Q
 
 
 
 
 
 
 
