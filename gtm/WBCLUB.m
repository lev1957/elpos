WBCLUB ; [ 05.08.15 14:02 ] [ 28.07.15 12:21 ] [ 23.06.15 15:45 ]
 Q
 ;
 ;
ONE(STAM) ;
 S IND=$O(@$$B1CLUB@(""))
 I IND="" Q -1
 N CLUB S CLUB=IND
 S IND=$O(@$$B1CLUB@(IND)) I IND="" Q CLUB
 Q 0
 ;
MULTY(STAM)
 Q '$$ONE  ; =0
 ;
UID(STAM) ;
 N IND S IND=$$IND I IND="" Q ""
 Q $$UIDI(IND)
 ;
UIDI(IND) ;
 I $G(IND)="" Q ""
 Q $G(@$$B1CLUB@(IND))
 ;
NAME(STAM) ;
 N IND S IND=$$IND I IND="" Q ""
 Q $$NAMEI(IND)
 ;
NAMEI(IND) ;
 I $G(IND)="" Q ""
 Q $P($G(@$$B1CLUB@(IND,1)),"\",3)
 ;
 ;
LINK(STAM) ;
 N IND S IND=$$IND I IND="" Q ""
 Q $$LINKI(IND)
 ;
LINKI(IND) ;
 I $G(IND)="" Q ""
 Q $P($G(@$$B1CLUB@(IND,1)),"\",1)
 ;
 ;
PSW(STAM) ;
 N IND S IND=$$IND I IND="" Q ""
 Q $$PSWI(IND)
 ;
PSWI(IND) ;
 I $G(IND)="" Q ""
 Q $P($G(@$$B1CLUB@(IND,1)),"\",2)
 ;
 ;
LKH(STAM) ;
 N IND S IND=$$IND I IND="" Q ""
 Q $$LKHI(IND)
 ;
LKHI(IND) ;
 I $G(IND)="" Q ""
 Q $P($G(@$$B1CLUB@(IND,1)),"\",4)
 ;
IND(STAM) ;
 N IND
 I $$ONE>0 S IND=$O(@$$B1CLUB@("")) D  Q IND
 .D SET^WBPARAM("CLUB",IND)
 Q $$CLUB
 ;
CARD(STAM) ;
 Q $$^WBPARAM("BSCARD")
 ;
CLUB(STAM) ;
 N CLUB
 I $$ONE>0 D  Q CLUB
 .S CLUB=$O(@$$B1CLUB@(""))
 .D SET^WBPARAM("CLUB",CLUB)
 ;
 N CLUB S CLUB=$$^WBPARAM("CLUB")
 I 'CLUB D
 .N HZM S HZM=$$GETP^%W1PRM("HZM") Q:HZM'>0
 .S CLUB=$$BSCLUB^W4HZMST(HZM)
 ;
 Q CLUB
 ;
 ;
B1CLUB(STAM) ;
 Q $$^W4GL("B1CLUB")
