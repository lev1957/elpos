W3UPLPIC(PRM) ; [ 11.10.26 02:33 ] [ 12.02.20 13:12 ] [ 01.10.17 12:56 ] 
 N OK,FL,CD,MSD,PRE,TO
 S ^BB=PRM_" JB="_$G(JB)
 S OK=$P(PRM,";",1) I OK'="true" Q "NOTOK"
 S FL=$P(PRM,";",2)
 ;;I FL'[".jpg"&(FL'[".jpeg")&(FL'[".gif")&(FL'[".png")&(FL'[".bmp") Q "FILETYPEISWRONG"
 S CD=$P(PRM,";",3)
 S MSD=$P(PRM,";",4)
 S PRE=$P(PRM,";",5)
 I PRE="" S PRE="pic"
 I CD="" S CD=$P(FL,".")
 I PRE="crul" S CD=$$FUNC^%LCASE(CD)
 S TO=PRE_CD_".jpg"
 N A S A="sudo -u gtmuser /bin/mv /home/gtmuser/img/"""_FL_""" "_$$PATH(MSD)_TO
 I $G(^W3MAIN("WEB"))["2order" D
 .S A="/bin/mv /home/gtmuser/img/"""_FL_""" "_$$PATH(MSD)_TO
 D PUT^%W3DEB("W3UPLPIC","A=A")
 ZSY A
 I '$ZSY D
 .S ^[$$^W3MAIN]TMPIMG(JB,CD)=1
 .D PUT^%W1PRM("UPLPICFILE",TO)
 ;
 D PUT^%W1PRM("CRULSHCN",1)
 ;;S ^BB(1)=A
 ;;S ^BB("ZSY")=$ZSY
 ;
 Q $ZSY
 ;
PATH(MSD) ;
 I '$G(MSD) S MSD=1
 Q $$WEBL^W3MAIN_MSD_"/itp/"
PATHWEB(MSD) ;
 I '$G(MSD) S MSD=1
 Q $$WEB^W3MAIN_MSD_"/itp/"
 
 
 
