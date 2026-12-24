INSHSV ;   [ 09.01.02  5:26 PM ] [ 25.10.00  5:01 PM ] [ 003/31/00  1:25 PM ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
 F I="HKNIJOT","MAMT","HMHIROT","MAMI","HNKMM","MZMK","TIP","CHKK","CHKKM","ZK","ISRK","ISR","VISAK","VISA","DINERSK","DINERS","AMEXPK","AMEXP","JCBK","JCB","ALPHAK","ALPHA","BANK","KUPA","PATH" D
 .S @I=$G(^PL("HSV",I))
 S A=$G(^PL("HSV"))
 S FORMAT=$S(A="":1,A=90:2,A="FID":3,1:1)
INP S %SCRN="HSV",%SC("A")="" D ^%L1SC
Z S %GETIN=2,%GET="0 - rval `l, 2 - rval, 1 - owzl" D N^%L1GET
 I %S=1 G INP
 I %S=0 G 1
 I "012"'[%S G Z
 F I="HKNIJOT","MAMT","HMHIROT","MAMI","HNKMM","MZMK","TIP","CHKK","CHKKM","ZK","ISRK","ISR","VISAK","VISA","DINERSK","DINERS","AMEXPK","AMEXP","JCBK","JCB","ALPHAK","ALPHA","BANK","KUPA","PATH" D
 .I $L($G(@I)) S ^PL("HSV",I)=@I
 .E  K ^PL("HSV",I)
 S ^PL("HSV")=$S(FORMAT=2:90,FORMAT=3:"FID",1:"")
 I $G(^PL("MATB")) D ^INSHSVMB
1 F I="HMK","HML","CB","HMS","HMSB","TSH","HFMZ","HFTP","HFCH","HFIJ","HFVJ","HFDJ","HFAEJ","HFIA","HFVA","HFDA","HFAEA" D
 .S @I=$G(^PL("HSV","TN",I))
INP1 S %SCRN="HSV1",%SC("A")="" D ^%L1SC
Z1 S %GETIN=2,%GET="0 - rval `l, 2 - rval, 1 - owzl" D N^%L1GET
 I %S=1 G INP1
 I %S=0 Q
 I "012"'[%S G Z
 F I="HMK","HML","CB","HMS","HMSB","TSH","HFMZ","HFTP","HFCH","HFIJ","HFVJ","HFDJ","HFAEJ","HFIA","HFVA","HFDA","HFAEA","HFJCA","HFALA" D
 .I $L($G(@I)) S ^PL("HSV","TN",I)=@I
 .E  K ^PL("HSV","TN",I)
2 F I="NOHMK","NOHFK","NOMLY" D
 .S @I='$G(^PL("HSV",I))
 S KPH=$G(^PL("HSV","KPH"))
INP2 S %SCRN="HSV2",%SC("A")="" D ^%L1SC
Z2 S %GETIN=2,%GET="0 - rval `l, 2 - rval, 1 - owzl" D N^%L1GET
 I %S=1 G INP2
 I %S=0 Q
 I "012"'[%S G Z
 F I="NOHMK","NOHFK","NOMLY" D
 .I $L(@I) S ^PL("HSV",I)='(@I)
 .E  K ^PL("HSV",I)
 S ^PL("HSV","KPH")=KPH
 I '$G(^PL("HSV","NOHFK")) D
 .S %GET=" 0 - dtewdn zexiyi , 1 - dcwtd 'z itl dcwtd++18,70,HH#"_+$G(^PL("HSV","HFKT"))_"++1,E,I"
 .D ^%L1GET Q:%S=""!(%TO="END")
 .S ^PL("HSV","HFKT")=%S
 I '$G(^PL("HSV","NOMLY")) D ^INSHSVML
 Q
