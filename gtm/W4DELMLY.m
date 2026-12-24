W4DELMLY(DT,VDOC,ORG,NOM) ; [ 01.12.12 14:35 ] [ 29.11.12 06:50 ] [ 24.10.12 18:12 ]
 N (JB,%ARG,%REM,DT,VDOC,ORG,NOM)
 S NOM=+$G(NOM)
 N GLMLY S GLMLY=$$^W4GL("W4MLY")
 N GLML S GLMLY=$$^W4GL("W4ML")
 ;
 K @$$^W4MAIN("VRM")
 ;
 S PAR="" F  S PAR=$O(@GLMLY@(DT,PAR)) Q:PAR=""  D
 .S QNM=$G(@GLMLY@(DT,PAR,"I",ORG,VDOC,NOM)) Q:'QNM
 .S @$$^W4MAIN("VRM")@(DT,PAR)=""
 .I VDOC="IHB"!(VDOC="ITM") D
 ..S $P(@GLMLY@(DT,PAR),"*")=$P($G(@GLMLY@(DT,PAR)),"*")-QNM
 ..S $P(@GLML@(PAR),"*")=$P($G(@GLML@(PAR)),"*")-QNM
 .I VDOC="IHBZ"!(VDOC="ITZ") D
 ..S $P(@GLMLY@(DT,PAR),"*",3)=$P($G(@GLMLY@(DT,PAR)),"*",3)-QNM
 ..S $P(@GLML@(PAR),"*",3)=$P($G(@GLML@(PAR)),"*",3)-QNM
 .I VDOC="ITK" D
 ..S $P(@GLMLY@(DT,PAR),"*",4)=$P($G(@GLMLY@(DT,PAR)),"*",4)-QNM
 ..S $P(@GLML@(PAR),"*",4)=$P($G(@GLML@(PAR)),"*",4)-QNM
 .K @GLMLY@(DT,PAR,"I",ORG,VDOC,NOM)
 .D ^%S2GLSV(GLMLY_"("""_DT_""","""_PAR_""",""I"","""_ORG_""","""_VDOC_""","""_NOM_""")",$$^W4FGIB,"K")
 ;
 S DT="" F  S DT=$O(@$$^W4MAIN("VRM")@(DT)) Q:DT=""  D
 .S PAR="" F  S PAR=$O(@$$^W4MAIN("VRM")@(DT,PAR)) Q:PAR=""  D
 ..D ^%S2GLSV(GLMLY_"("""_DT_""","""_PAR_""")",$$^W4FGIB)
 ..D ^%S2GLSV(GLML_"("""_PAR_""")",$$^W4FGIB)
 ;
 K @$$^W4MAIN("VRM")
 Q
