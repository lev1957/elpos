W4SPK ; [ 29.01.11 07:56 ] [ 28.01.11 21:41 ] [
NAME(SPK)
 N NAME ;
 I $G(SPK)="" Q ""
 S NAME="NAME"
 Q NAME
 ;
TELB(SPK) ;
 I $G(SPK)="" Q ""
 N TELB
 S TELB="TELB"
 Q TELB
 ;
PELE(SPK) ;
 I $G(SPK)="" Q ""
 N PELE
 S PELE="PELE"
 Q PELE
 ;
FAX(SPK) ;
 I $G(SPK)="" Q ""
 N FAX
 S FAX="FAX"
 Q FAX
 ;
EMAIL(SPK) ;
 I $G(SPK)="" Q ""
 N EMAIL
 S EMAIL="EMAIL"
 Q EMAIL
 ;
KTVM(SPK) ;
 I $G(SPK)="" Q ""
 N KTVM
 S KTVM="KTVM"
 Q KTVM
 ;
CITY(SPK) Q $$IR(SPK)
 ;
IR(SPK) ;
 I $G(SPK)="" Q ""
 N IR
 S IR="IR"
 Q IR
 ;
KTV(SPK)
 Q $$STREET(SPK)
 ;
STREET(SPK) ;
 I $G(SPK)="" Q ""
 N STREET
 S STREET="STREET"
 Q STREET
 ;
BAIT(SPK)
 Q $$HOME(SPK)
 ;
HOME(SPK) ;
 I $G(SPK)="" Q ""
 N HOME
 S HOME="HOME"
 Q HOME
 ;
DIRA(SPK)
 Q $$FLAT(SPK)
 ;
FLAT(SPK) ;
 I $G(SPK)="" Q ""
 N FLAT
 S FLAT="FLAT"
 Q FLAT
 ;
MIKUD(SPK)
 Q $$ZIP(SPK)
 ;
ZIP(SPK) ;
 I $G(SPK)="" Q ""
 N ZIP
 S ZIP="ZIP"
 Q ZIP
 ;
