W4MLLAST(PAR,DTI) ; [ 01.06.23 15:55 ] [ 01.07.21 19:24 ] [ 31.01.21 14:16 ] 
 N (JB,%ARG,%REM,PAR,DTI)
 D DEFGLM^W4SETMLY ; --> GLML,GLSP
 S GLSPKMH=$$GLSPKMH^W4SPKMH
 S GLSPKMHP=$$GLSPKMHP^W4SPKMH
 I $G(DTI)="" S DTI=+$H
 S ORG=""
 I PAR["^" D
 .S ORG=$P(PAR,"^",2)
 .S PAR=$P(PAR,"^")
 ;
 S DT=$O(@GLMLS@(PAR,"I",DTI+1),-1)
 S DTM=$O(@GLSPKMHP@(PAR,DTI+1),-1)
 ;
 I DT="" D  S:'DT DT=+$H
 .S DT=$O(@GLMLS@(PAR,$H+1),-1)
 ;
 I $G(ORG)="" S ORG=$O(@GLMLS@(PAR,"I",DT,""))
 I ORG="" S ORG=0
 ;
 I DTM="" D
 .S DTM=$O(@GLSPKMHP@(PAR,$H+1),-1)
 .I DTM="" S DTM=+$H
 ;
 S VD="",MHL=""
 I ORG S VD=$O(@GLMLS@(PAR,"I",DT,ORG,""))
 ;
 I DTM'<DT!'ORG!(VD="") D GETMH(DT,DTM) I $G(MHL)?1N.E Q MHL_"\"_ORG_"\"_DTM_"\!MHSP\\"_DISC
 ;
 I ORG="" Q ""
 I VD="" Q ""
 ;
 S NOM=$O(@GLMLS@(PAR,"I",DT,ORG,VD,""),-1)
 S MHL=$$MH(ORG,PAR,DT)
 S DISC=$$DISC(ORG,PAR,DT)
 ;
 I VD=""!(NOM="") Q MHL_"\"_ORG_"\"_DT_"\!MHSPM\\"_DISC
 Q MHL_"\"_ORG_"\"_DT_"\"_VD_"\"_NOM_"\"_DISC
 ;
MH(ORG,PAR,DT) ;
 I '$G(DT) S DT=+$H
 Q $J($$LASTEL(ORG,PAR,DT),6,6)
 ;
DISC(ORG,PAR,DT) ;
 Q $J($P($$LASTEL(ORG,PAR,DT),"\",4),2,2)
 ;
GETMH(DT,DTM)
 ;;I '$G(ORG) S ORG=$O(@GLSPKMHP@(PAR,DTM,"")) Q:'ORG
 S A=$G(@GLSPKMH@(ORG,PAR,DTM))
 S MHL=+A
 S DISC=$$DISC(ORG,PAR,DT)
 Q
 ;
LASTEL(ORG,PAR,DT) ; 
 N GLSP
 S GLSP=$$GLSP^W4SETMLY
 I $D(@GLSP@(ORG,"MH",PAR,DT))#2 Q ^(DT)
 N DTL S DTL=$O(@GLSP@(ORG,"MH",PAR,DT),-1) I DTL="" Q ""
 Q $G(@GLSP@(ORG,"MH",PAR,DTL))
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
