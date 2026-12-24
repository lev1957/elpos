W4RCPIMG(CD) ; [ 12.05.25 16:10 ] [ 
 N FL,FLOU,MSD
 S MSD=$$GETP^%W1PRM("MSD")
 I 'MSD S MSD=1
 S FLOU=$$WEB^W3MAIN_MSD_"/itp/rcpno.png"
 S FL=$$WEBL^W3MAIN_MSD_"/itp/rcp"_CD_".png"
 I $$EXIST^%L1ZOS(FL) S FLOU=$$WEB^W3MAIN_MSD_"/itp/rcp"_CD_".png"
 Q FLOU
 ;
EX(CD) ;
 N FLOU S FLOU=$$W4RCPIMG(CD)
 I FLOU'="",FLOU["/rcp",FLOU'["/rcpno." Q 1
 Q 0
 
 
