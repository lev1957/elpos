W3IMG(SRC,PROC) ; [ 19.01.12 04:59 ] [
 N OU,IMG S OU=""
 S IMG=$$PRM(SRC)
 I IMG'?.P,IMG["." D
 .S IMG=$$FUNC^%LCASE(IMG)
 .S OU="<img src="""_IMG_""" "
 .I $G(PROC)'="" D
 ..S OU=OU_" onClick="""_PROC_""" style=""cursor:pointer"" "
 .S OU=OU_" />"
 Q OU
 ;
PRM(SRC) ;
 N CL S CL=$$COLOR
 Q $G(^[$$^W3MAIN]W3COLOR(CL,SRC))
 ;
COLOR(STAM) ;
 I $G(%ARG("COLOR"))'="" Q %ARG("COLOR")
 N COLOR S COLOR=$$GET^%W1PRM("COLOR") I COLOR'["UNDEF",COLOR'="" Q COLOR
 Q $$COLOR^W3PRM
