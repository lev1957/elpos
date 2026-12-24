W4PICS() ; [ 23.05.25 08:52 ] [ 22.05.25 05:39 ] [ 
 N (JB,%ARG)
BG S MSD=$G(%ARG("MSD"))
 I 'MSD S MSD=1
 S HIP=$$WEBL^W3MAIN_MSD_"/itp/pic*.jpg"
 S FL=$ZSEARCH(HIP) I FL="" Q ""
 S FL1=^|$$^W3MAIN|W3MAIN("WEB")_MSD_"/itp/"_$P(FL,"/itp/",2)
 Q "<img style=""position:relative;left:0;width:100%;height:100%"" src="""_FL1_""" />"
 ;
COLPIC()
 Q $G(@$$^W4PRM@("ZAG","COLPIC"))
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
