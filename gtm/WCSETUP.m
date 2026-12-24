WCSETUP ; [ 20.09.23 15:19 ] [ 19.09.23 07:25 ] [ 30.01.20 06:44 ] 
GET ;
 ;;K @$$^WCGP
 D ^WCIN
 S IPA=$G(@$$^WCG@("IPA"))
 S PORT=$G(@$$^WCG@("PORTN"))
 S TOUT=$G(@$$^WCG@("TOUT"))
 S RSID=$G(@$$^WCG@("RID"))
 S KUP=$G(@$$^WCG@("PID"))
 S LKCIB=$G(@$$^W4PRM@("CIBUS"))
 S LKCIBH=$G(@$$^W4PRM@("CIBUSYAD"))
 S CMPID=$G(@$$^WCG@("CID"))
 S AHUZ=$G(@$$^WCG@("AHUZ"))
 Q
 ;
 ;
PUT(PRM) ;
 D PUT^%W3DEB("WCSETUP","PRM=PRM")
 D ^%W1GETPR(PRM)
 ;
 K @$$^WCG
 ;
 S @$$^WCG@("IPA")=IPA
 S @$$^WCG@("PORTN")=PORT
 S @$$^WCG@("PORT")=$S(PORT="":"",$L(PORT)<3:@$$^W4DEV@(PORT),1:PORT)
 S @$$^WCG@("TOUT")=TOUT
 S @$$^WCG@("RID")=RSID
 S @$$^WCG@("PID")=KUP
 S @$$^WCG@("NCOID")=0
 S @$$^W4PRM@("CIBUS")=LKCIB
 S @$$^W4PRM@("CIBUSYAD")=LKCIBH
 S @$$^WCG@("CID")=CMPID
 S @$$^WCG@("AHUZ")=AHUZ
 Q
 ;
 ;
GETPRM(IND)
 S RES=""
 ;
 I $$NEWCIB^W4PRM D  Q RES
 .D LOAD^WCNPAY
 .I $G(RES)=0 S RES="0::DONE" Q
 .S RES=RES_"::"_$$CLWEB^%L1FRM($$H2U^%L1FRM($G(@$$^WCMSG@(RES))))
 ;
 N PROG S PROG="WCGPOS"
 I IND="msg" S PROG="WCLOADM"
 I IND="rep" S PROG="WCLOADR"
 I IND="cmp" S PROG="WCLOADC"
 ;
 N RES X "S RES=$$^"_PROG
 I RES=WCC("OK") Q WCC("OK")
 Q RES_"::"_$$CLWEB^%L1FRM($$H2U^%L1FRM($G(@$$^WCMSG@(RES))))
 ;
 ;
SETUP ;
 D MSG("prm")
 S RES=$$^WCGPOS
 I $G(WCC("OK"))="" Q
 I RES'=WCC("OK") D MSGER(RES,"prm") Q
 D MSG("msg")
 S RES=$$^WCLOADM
 I RES'=WCC("OK") D MSGER(RES,"msg") Q
 D MSG("rep")
 S RES=$$^WCLOADR
 I RES'=WCC("OK") D MSGER(RES,"rep") Q
 D MSG("cmp")
 S RES=$$^WCLOADC
 I RES'=WCC("OK") D MSGER(RES,"cmp") Q
 ;
END C:$D(@$$^WCG@("PORT")) @$$^WCG@("PORT")
 Q
 ;
MSG(IND) ;
 N INDB S INDB=$$FUNC^%UCASE(IND)
 W "<script>",!
 W "GetID(""msg"_IND_""").innerHTML='"_$$^%W1DICT("RCV"_INDB_"FILE")_"'"
 W !,"</script>",!
 Q
 ;
MSGER(RES,IND) ;
 N INDB S INDB=$$FUNC^%UCASE(IND)
 W "<script>",!
 W " if (GetID('res"_IND_"') !== null && GetID('res"_IND_"') !== undefined ) ",!
 W "  {",!
 W "   GetID('res"_IND_"').innerHTML='"_RES_" "_$$H2U^%L1FRM($G(@$$^WCMSG@(RES)))_"'",!
 W "  }",!
 W " if (GetID('er"_IND_"') !== null && GetID('er"_IND_"') !== undefined ) ",!
 W "  {",!
 W "    GetID(""er"_IND_""").innerHTML='"_$$^%W1DICT("RCV"_INDB_"FILEERR")_"'",!
 W "  }",!
 W !,"</script>",!
 Q
 
 
 
 
 
 
