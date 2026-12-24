W3MSLPIC(JB) ; [ 11.10.11 16:27 ] [ 21.06.10 10:26 ] [ 20.06.10 23:11 ]
 N (JB,%ARG,%REM)
 ;
 D TMP K @TMP S SH=0,SHSY=0
 ;
 S W3MSLPIC=""
 S MSD=$$GET^%W1PRM("MSD") Q:'MSD
 D TRNPIC^W3TRM
 ;
 D PUT^%W1PRM("ENDSENDING",1)
 Q
 ;
 ;
W(TXT,COLOR,DIR) ;
 I '$D(DIR) S DIR=$$^%W1DIR
 N A
 S A="<div dir="""_DIR_""" style=""text-align:center;"_$$FONTFM^W3CSS
 I $L($G(COLOR)) S A=A_";color:"_COLOR
 S A=A_""">"
 S A=A_"<h2" N PRM S PRM=""
 S A=A_">"
  I $E(TXT,1,2)="<>" S A=A_$E(TXT,3,$L(TXT))
  E  D
  .I TXT[";" S PRM=$P(TXT,";",2,20)
  .S A=A_$$^%W1DICT($P(TXT,";"),PRM)
 S A=A_"</h2>"
 S A=A_"</div>"
 D TMP S SH=SH+1,@TMP@(SH)=A
 Q
 ;
TMP ;
 S TMP=$$^W4MAIN("TMP")
 Q
 ;
SPACE(COUNT) ;
 D TMP
 N I F I=1:1:COUNT S SH=SH+1,@TMP@(SH)="<br>"
 Q
 ;
ZSY(CMD) ;
 ZSY CMD
 D W("<E>"_CMD_"  $ZSY="_$ZSY_"<E>","black")
 S SHSY=SHSY+1
 Q
