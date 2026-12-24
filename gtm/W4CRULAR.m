W4CRULAR ; [ 16.05.13 14:59 ] [ 15.05.13 19:51 ] [ 20.02.13 19:31 ]
 N (JB,%ARG,%REM)
 W "<div align=""center"" >",!
 W "<br>",!
     D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,60")
 W "<br>",!
 ;
 W "<table dir="""_$$^%W1DIR_""" padding=""5px"" >",!
 N ULAM S ULAM=$$GETP^%W1PRM("CRULAM") Q:ULAM=""
 ;
 S NM="" F  S NM=$O(@$$^W4GL("W4ULAMA")@(NM)) Q:NM=""  D
 .I '$D(@$$^W4GL("W4ULAMA")@(NM,ULAM)) Q
 .W " <tr>",!
 .W "  <td style=""color:blue;cursor:pointer;text-decorated:underline"" "
 .
 .W "  onClick=""ClickArch('"_$$CLWEB^%L1FRM(NM)_"','"_$$CLWEB^%L1FRM($$INVH^%L1FRM(NM))_"')"">"
 . W $$H2U^%L1FRM($$INVH^%L1FRM(NM)),!
 .W "  </td>"
 .W " </tr>",!
 W "</table>",!
 ;
 W "</div>",!
 Q
 ;
 ;
LOAD(NM) ;
 N TMPUL,TMPULI,TMPULZ,TMPULS,TMPULSI
 D KILLTMPUL^W4CRULAM
 ;
 D TMPBC^W4CRULAM
 ;
 N ULAM S ULAM=$$GETP^%W1PRM("CRULAM") Q:ULAM=""
 K @TMPBC
 S NM=$$CNWEB^%L1FRM(NM)
 D PUT^%W3DEB("W4CRULAR","NM=NM & ULAM=ULAM")
 M @TMPBC=@$$^W4GL("W4ULAMA")@(NM,ULAM)
 ;
 S UR=0
 D PUT^%W1PRM("CRULPR",UR)
 D GETTMP^W4CRULAM(UR)
 D PUT^%W1PRM("NMARCH",NM)
 D SET^W4CRULCN
 Q
 ;
DEL(NM) ;
 I $G(NM)="" Q
 N ULAM S ULAM=$$GETP^%W1PRM("CRULAM") Q:ULAM=""
 S NM=$$CNWEB^%L1FRM(NM)
 K @$$^W4GL("W4ULAMA")@(NM,ULAM)
 Q
