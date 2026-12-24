W3SNDMSG(EMAIL,FROM,MSGBODY,HD) ; [ 10.08.26 17:38 ] [ 20.03.25 13:57 ] [ 09.04.24 17:20 ] 
 ;;S MSG="echo ""<html><body>"_FROM_"<br>"_$$RPL^%L1FRM($$H2U^%L1FRM(MSGBODY),"_","<br>")_"</body></html>"" | mail -n -a ""content-type: text/html"" -s ""You have new customer message from Back office"" "_$$FUNC^%LCASE(EMAIL)
 ;;zsy MSG
 ;;Q $ZSY
 ;
 I $G(HD)="" S HD="Customer-Message"
 ;
 N MSD,MSG,LINK,SMTP,USER,FILE
 ;
 S MSD=$$GET^%W1PRM("MSD") I 'MSD Q "RESTNOTEXIST"
 I $G(FROM)="" S FROM=$$EMAIL^W3R(MSD)
 S SMTP=$$SMTP^W3R(MSD)
 S USER=$$USER^W3R(MSD)
 S PSW=$$PSWMAIL^W3R(MSD)
 ;
 Q $$MSG(MSGBODY,HD,EMAIL,FROM,SMTP,USER,PSW) ;
 ;
 ;
MSG(MSGBODY,HD,EMAIL,FROM,SMTP,USER,PSW) ;
 N FILE
 D FILE(MSGBODY)
 S HD=$$RPL^%L1FRM(HD,"'","\'")
 S MSG="/pos/sbin/smail.py -m """_SMTP_""" -u """_USER_""" -p """_PSW_""" -j """_HD_"""  -s """_FROM_""" -y """_FROM_""" -r """_EMAIL_""" -b """_FILE_""""
 S ^AL(JB,"MSG")=$E(MSG,1,800)
 zsy MSG
 S ^AL(JB,"MSG","ZSY")=$ZSY
 Q $ZSY
 ;
FILE(MSGBODY) ;
 S FILE="/tmp/sndmail"_$G(JB)
 ;;I $E(MSGBODY)="<" S FILE=$E(MSGBODY,2,200)
 ;
 C FILE:(DELETE)
 O FILE:(NEWVERSION:REWIND:WRITE) U FILE
  W "<html><body dir="""_$$^%W1DIR_""">",!
   W MSGBODY
  W "</body></html>",!
 C FILE
 ;
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
