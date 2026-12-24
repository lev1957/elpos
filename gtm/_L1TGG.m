%L1TGG ; [ 28.04.00  5:53 PM ] [ 06/30/94  6:09 PM ]
GET ;
 N %R,%MKT,%V,%I,%PRALL
GETBG S %PRALL=0 I '$G(%L1TGG) S %L1TGG=1,%PRALL=1 ;
 S %MKT=$G(^tg(%NG,"REF",%L1TGG,"STR")) Q:%MKT=""
 S %R=$G(^("RZD"),"*"),%REF=$G(@("^"_%NG_"("_^tg(%NG,"REF",%L1TGG)_")"))
 F %I=1:1:$L(%MKT,%R) S %V=$P(%MKT,%R,%I) I %V?."%"1U.E S @%V=$P(%REF,%R,%I)
 I %PRALL S %L1TGG=%L1TGG+1 G GETBG
 Q
GET1(%NG,%KEY,%NAME) ;
 I '$D(^tg(%NG,"NAME",%NAME,"REF")) Q "?????"
 S %REF=^("REF") X %KEY S @("%REF="_%REF) Q %REF
GET2(%NG,%KEY,%NAME) ;
 N I F I=1:1:$L(%NAME,",") S %NAME1=$P(%NAME,",",I) S %REF="?????" I $D(^tg(%NG,"NAME",%NAME1,"REF")) D
 .S %REF=^("REF") X %KEY S @("%NAME1="_%REF)
 Q
PUT(%NG,%KEY,%NAME) ;
 N I F I=1:1:$L(%NAME,",") S %NAME1=$P(%NAME,",",I) I $D(^tg(%NG,"NAME",%NAME1,"REF1")) D
 .S %REF=^("REF1") X %KEY S @(%REF_"="_%NAME1)
 Q
