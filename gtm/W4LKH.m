W4LKH(STAM) ; [ 16.03.21 19:16 ] [ 25.09.18 11:43 ] [ 09.12.16 20:56 ] 
 Q +$$GET^%W1PRM("W4LKH")
 ;
INIT ;
 D KILL
 ;
 D PUT^%W1PRM("W4LKH",1),^W4BGBODY
 D ^W3CSS
 S EEFROM="W4LKH" I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))
 I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")
 D:$G(%REM) PUT^%W1PRM("REM",%REM)
 I $G(%ARG("ADMIN")) D PUT^%W1PRM("ADMIN",%ARG("ADMIN"))
 D KILL^%W1PRM("IFRURSH")
 Q
 ;
KILL ;
 D KILL^%W1PRM("VD")
 D KILL^%W1PRM("DOC")
 D KILL^%W1PRM("LKH")
 D KILL^%W1PRM("DAT")
 D KILL^%W1PRM("MKRYD")
 D KILL^%W1PRM("CHKDET")
 D KILL^%W1PRM("PSWMGR")
 D KILL^%W1PRM("PRKUP")
 I $G(%REM) K @$$^W4GL("ISHUR")@(%REM,+$H)
 Q
 ;
NOSG(STAM) ;
 I $H-$$^W4DZ>1 Q 1
 I $H-$$^W4DZ=1,$P($H,",",2)\3600>5 Q 1
 Q 0
 ;
CAJ(STAM) ;
 I $G(@$$^W4GL("W3PRM")@("CAJ"))?1N Q ^("CAJ")
 Q $$CAJ^W4PRM
 ;
PRMAM(STAM) ;
 Q +$G(@$$^W4GL("W3PRM")@("PRMAM"))
 ;
HSHV(STAM) ;
 Q +$G(@$$^W4GL("W3PRM")@("HSHV"))
 ;
COLOR(STAM) ;
 Q +$G(@$$^W4GL("W3PRM")@("COLOR"))
 ;
SIZE(STAM) ;
 Q +$G(@$$^W4GL("W3PRM")@("SIZE"))
 ;
NODISCST(STAM) ;
 Q +$G(@$$^W4GL("W3PRM")@("NODISCST"))
 ;
CMNST(STAM) ;
 Q +$G(@$$^W4GL("W3PRM")@("CMNST"))
 ;
MTB(STAM) ;
 Q +$G(@$$^W4GL("W3PRM")@("MTB"))
 ;
DIRFROM(STAM) ;
 Q $G(@$$^W4GL("W3PRM")@("MAIL","DIRFROM"))
 ;
FROM(STAM) ;
 Q $G(@$$^W4GL("W3PRM")@("MAIL","FROM"))
 ;
SMTP(STAM) ;
 Q $G(@$$^W4GL("W3PRM")@("MAIL","SMTP"))
 ;
USER(STAM) ;
 Q $G(@$$^W4GL("W3PRM")@("MAIL","USER"))
 ;
PSW(STAM) ;
 Q $G(@$$^W4GL("W3PRM")@("MAIL","PSW"))
 ;
HD2MAIL(PRM) ;
 I PRM="H"!(PRM="HBW")!(PRM="") Q "Invoices%20list"
 I PRM="HI" Q "Deal%20invoices%20list"
 I PRM="HZ" Q "Orders%20list"
 I PRM="HZMH" Q "Bids%20list"
 I PRM="TM" Q "Shipping%20documents&20list"
 I PRM["HMK" Q "Invoices%2Freceipt%20list"
 I PRM["HBZ" Q "Credit%20Invoices%20list"
 Q "Documents%20list"
 ;
SETPSW ;
 D PUT^%W1PRM("PSW",1)
 S @$$^W4GL("ISHUR")@(%REM,+$H)=1
 Q
 
 
 
 
 
 
