INSES ; [ 002/009/00  5:39 PM ]
 ;I $G(^PLUK)["MLY" S %SAY=" i`ln zkxrna xcben wqrd oeiv " X %XMSGV(1) Q
 N %SCRN,NAME,TEL,KTOV,MURSH,%BS,YES,%FNAME,%GET
 S %SCRN="INSES",FRST=1
 S NAME=$G(^PL("ESEK",1))
 S KTOV=$G(^PL("ESEK",2))
 S TEL=$G(^PL("ESEK",3))
 S MURSH=$G(^PL("ESEK",4))
 S SNIF=$G(^PL("SNIF"))
 S LOGO=$G(^PL("LOGO"))
VV S %SC("A")="" D ^%L1SC
Z S %GETIN=2,%GET="0 - rval `l ,2 - rval ,1 - owzl " D N^%L1GET
 I %S=1 G VV
 I %S=0 Q
 I %S'=2 W *7 G Z
 K ^PL("ESEK")
 S ^PL("ESEK",1)=NAME
 S ^PL("ESEK",2)=KTOV
 S ^PL("ESEK",3)=TEL
 S ^PL("ESEK",4)=MURSH
 S ^PL("SNIF")=SNIF
 S ^PL("LOGO")=LOGO
 Q
