%L1WEBJS(FILE,TITLE,KOT) ; [ 10.09.07 16:33 ] [ 26.07.07 15:20 ] [ 28.04.07 16:10 ]
 S FFILE=$$FULL(FILE)
 I $$^%L1ZOS(10,FFILE)>0 U 0 W !!," FILE "_FFILE_" EXIST ! " H 1 Q
 O FFILE:(WRITE:NEWVERSION:REWIND)
 U FFILE
 W "<html>",!
 W "<head>",!
 W "<title>"_TITLE_"</title>",!
 W "<%@ taglib uri=""http://cav.co.il/taglibs/mumps"" prefix=""m"" %>",!
 W "<m:session namespace=""USER"">",!
 W "</head>",!
 W "<body>",!
 W "<%@ include file=""w1jbarg.jsp"" %>",!
 W "</m:session>",!
 W "</body>",!
 W "</html>",!
 C FFILE
 Q
PATHJSP(STAM) ;
 N PJSP S PJSP=$$WEBL^W3MAIN
 I $E(PJSP,$L(PJSP))'="/" S PJSP=PJSP_"/"
 Q PJSP
FULL(FILE) ;
 N FFILE
 S %PATHJSP=$$PATHJSP
 S FILE=$$FUNC^%LCASE(FILE)
 I FILE'["." S FILE=FILE_".jsp"
 S FFILE=%PATHJSP_FILE
 Q FFILE
