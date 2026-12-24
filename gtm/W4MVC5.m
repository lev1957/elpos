W4MVC5 ; [ 17.06.26 10:56 ] [ 26.07.24 10:25 ] [ 24.07.24 14:34 ] 
GETNM(MVC) ;
 N NM S NM=$P($G(@$$GL@(MVC)),"\",1)
 Q NM
 ;
GETSET(MVC) ;
 N SET S SET=$P($G(@$$GL@(MVC)),"\",2)
 Q SET
 ;
GETMH(MVC) ;
 N MH S MH=$P($G(@$$GL@(MVC)),"\",3)
 Q MH
 ;
GETMAX(MVC) ;
 N MAX S MAX=$P($G(@$$GL@(MVC)),"\",4)
 Q MAX
 ;
GETMEDAT(MVC) ;
 N MEDAT S MEDAT=$P($G(@$$GL@(MVC)),"\",5)
 Q MEDAT
 ;
GETADDAT(MVC) ;
 N ADDAT S ADDAT=$P($G(@$$GL@(MVC)),"\",6)
 Q ADDAT
 ;
 ;
SAVE(PRM)
 ;;S ^AA("W4MVC5-SAVE","PRM")=PRM
 N MVC,NMMVC,SET,MH,MAX,MEDAT,ADDAT
 S MVC=$P(PRM,";") Q:MVC=""
 S NMMVC=$P(PRM,";",2)
 S SET=$P(PRM,";",3) Q:SET=""
 S MH=$P(PRM,";",4)
 S MAX=$P(PRM,";",5)
 S MEDAT=$P(PRM,";",6)
 S ADDAT=$P(PRM,";",7)
 S @$$^W4GL("W4MVC5")@(MVC)=NMMVC_"\"_SET_"\"_MH_"\"_MAX_"\"_MEDAT_"\"_ADDAT
 Q
 ;
 ;
VLD(PRM) ;
 D PRS^%L1FRM(PRM,"NM;SET;MH;QNMAX;MEDAT;ADDAT",";")
 I QNMAX'>0 Q "QNNOTVALID;name"_MVC_"dop2"
 ;;S ^AA("W4MVC5-VLD","MEDAT")=MEDAT
 ;;S ^AA("W4MVC5-VLD","ADDAT")=ADDAT
 I $$^%L1DC(MEDAT,3)>$$^%L1DC(ADDAT,3) Q "RANGENOTVALID;name"_MVC_"dop5IDdd"
 Q 1
 ;
GL() ;
 Q $$^W4GL("W4MVC5")
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
