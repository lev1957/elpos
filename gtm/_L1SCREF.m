%L1SCREF ;   [ 10.12.03 18:18 ] [ 15.02.02 11:39 AM ] [ 14.11.01  2:34 PM ]
GET ;
 N %R,%MKT,%V,%I
 S %MKT=^SCR(%SCRN,"P","REF",%L1SCREF("N"),"STR")
 S %R=^("RZD")
 F %I=1:1:$L(%MKT,%R) S %V=$P(%MKT,%R,%I) I %V?."%"1U.E S @%V=$P(%L1SCREF("S"),%R,%I)
 Q
GETALL G GA1 ;
 ; INPUT - %L1SCREF - GLOBAL REFERENCE , %SCRN - SCREEN NAME
 ; OUTPUT - ALL VARIABLES
GA(%SCRN,%L1SCREF,%GLB1) ;
 I %L1SCREF["\V" S %L1SCREF("SCV")="",%L1SCREF=$P(%L1SCREF,"\")
GA1 N %GLB,%GLBO,%OST,%MKT,%R,%II,%V,%I
 I '$D(%GLB1) S %GLB1=$G(^SCR(%SCRN,"P","REF",1))
 I %L1SCREF["=" S %GLB1=$P(%L1SCREF,"=",2),%L1SCREF=$P(%L1SCREF,"=")
 I $E(%GLB1,$L(%GLB1))=")" S %GLB1=$E(%GLB1,1,$L(%GLB1)-1)_","
 S:%GLB1'["(" %GLB1=%GLB1_"("
 F %II=1:1 Q:'$D(^SCR(%SCRN,"P","REF",%II,"STR"))  D
 .N %R,%MKT,%V,%I,%GLB
 .S %MKT=^("STR"),%R=^("RZD"),%GLB=^SCR(%SCRN,"P","REF",%II) Q:%GLB'[%GLB1&(%II>1)
 .S %OST=$P(%GLB,%GLB1,2,10)
 .I '$L(%OST) S %GLBO=$G(@%L1SCREF)
 .I $L(%OST),$E(%L1SCREF,$L(%L1SCREF))=")" S %GLBO=$G(@($E(%L1SCREF,1,$L(%L1SCREF)-1)_","_%OST))
 .I $L(%OST),%L1SCREF'["(" S %GLBO=$G(@(%L1SCREF_"("_%OST))
 .F %I=1:1:$L(%MKT,%R) S %V=$P(%MKT,%R,%I) D
 ..I $D(%L1SCREF("SCV")),%V?."%"1U.E S %SCV("MS",%V)=$P(%GLBO,%R,%I) Q
 ..I %V?."%"1U.E S @%V=$P(%GLBO,%R,%I)
 Q
GET1(%REF,%SCRN,%NMB,%NAME) ;
 N %R,%MKT,%V,%I,%OK
 S %MKT=^SCR(%SCRN,"P","REF",%NMB,"STR")
 S %R=^("RZD"),%OK=0
 F %I=1:1:$L(%MKT,%R) S %V=$P(%MKT,%R,%I) I $L(%V),%V=%NAME S %OK=1 Q
 I %OK Q $P(%REF,%R,%I)
 Q "?????"
 Q
PUT(%REF,%SCRN,%NMB,%NAME) ;
 ; %REF - GLOBAL REFERENCE, %NMB - MACKET NUMBER, %NAME - LIST VARIABLE NAMES("%NM1,%NM2,...
 N %R,%MKT,%V,%I
 S %MKT=^SCR(%SCRN,"P","REF",%NMB,"STR")
 S %R=^("RZD")
 N %N,%NM F %N=1:1:$L(%NAME,",") D
 .S %NM=$P(%NAME,",",%N)
 .F %I=1:1:$L(%MKT,%R) S %V=$P(%MKT,%R,%I) I %V=%NM S $P(@%REF,%R,%I)=$G(@%NM) Q
 Q
PUT1(%SCRN,%FNAME) ;
 Q:$G(%FNAME)=""  Q:$G(%SCRN)=""  N %F,%FN
 F %F=1:1:$L(%FNAME,",") D
 .S %FN=$P(%FNAME,",",%F)
 .Q:'$D(^SCR(%SCRN,"P","NAME",%FN,"REF1"))
 .X "S "_^("REF1")_"=$G(@%FN)"
 Q
PUTALL(%REF,%SCRN,%NMB) ;
 ;  %NMB - MACKET NUMBER (IF %NMB="A" - ALL MACKETS, %REF=^SCR(%SCRN,"P","REF",%NMB)
 I %NMB="A" D  Q
 .F %NMB=1:1 Q:'$D(^SCR(%SCRN,"P","REF",%NMB))  S %REF=^(%NMB) D PA
PA S %MKT=^SCR(%SCRN,"P","REF",%NMB,"STR")
 S %R=^("RZD")
 F %I=1:1:$L(%MKT,%R) S %V=$P(%MKT,%R,%I) I %V?1U.E,$D(@%V) D
 .S $P(@%REF,%R,%I)=@%V
 Q
