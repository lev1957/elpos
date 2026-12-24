W4INPDIR(STAM) ; [ 04.02.24 15:40 ] [ 03.06.18 09:38 ] [ 17.10.14 12:17 ] 
 Q $$^W4GL("W4INPDIR")
 ;
KILL(DT,ORG,VDOC,NOM) ;
 N (JB,%ARG,DT,ORG,VDOC,NOM)
 S NOM=+NOM
 N NP S NP="" F  S NP=$O(@$$^W4GL("W4INP")@(ORG,VDOC,NOM,NP)) Q:NP=""  I NP D
 .S A=$G(^(NP))
 .S PAR=$P(A,"\") I PAR=""!(DT="")!(VDOC="")!(NOM="") Q
 .K @$$I@(PAR,DT,ORG,VDOC,NOM)
 .D ^%S3GLSV($$I_"("""_PAR_""","""_DT_""","""_ORG_""","""_VDOC_""","""_NOM_""")",$$^W4FGIB,"K")
 .
 K @$$^W4INPDIR@(DT,ORG,VDOC,NOM)
 D ^%S3GLSV($$^W4INPDIR_"("""_DT_""","""_ORG_""","""_VDOC_""","""_NOM_""")",$$^W4FGIB,"K")
 Q
 ;
 ;
SET(DT,ORG,VDOC,NOM) ;
 N (JB,%ARG,DT,ORG,VDOC,NOM)
 S NOM=+NOM
 I ORG=""!(VDOC="")!(NOM="") Q
 N NP S NP="" F  S NP=$O(@$$^W4GL("W4INP")@(ORG,VDOC,NOM,NP)) Q:NP=""  I NP D
 .S A=$G(^(NP))
 .S PAR=$P(A,"\") Q:PAR=""
 .S EM=$P(A,"\",7)
 .S QN=$P(A,"\",4) Q:'QN
 .S @$$I@(PAR,DT,ORG,VDOC,NOM)=QN*$$KF^W4SETMLY(PAR,EM)_"\"_EM_"\"_QN
 .D ^%S3GLSV($$I_"("""_PAR_""","""_DT_""","""_ORG_""","""_VDOC_""","""_NOM_""")",$$^W4FGIB)
 .
 I VDOC="ITM"!(VDOC="ITZ") D
 .I $D(@$$^W4INPDIR@(DT,ORG,VDOC,NOM)) Q
 .S @$$^W4GL("W4FREEDOC")@(ORG,VDOC,NOM)=DT_"\"_$ZD($H,"DD.MM.YY  24:60")
 ;
 S @$$^W4INPDIR@(DT,ORG,VDOC,NOM)=$H
 D ^%S3GLSV($$^W4INPDIR_"("""_DT_""","""_ORG_""","""_VDOC_""","""_NOM_""")",$$^W4FGIB)
 ;
 Q
 ;
 ;
I(STAM) ;
 Q $$^W4GL("W4INPI")
 
 
 
