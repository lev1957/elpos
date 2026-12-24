%S2ERGM ; [ 07/15/96 12:46 PM ]
CA X %chista
Q Q:%S=""!($G(%TO)="END")
G S %GET=" ++,,HH#++,E,I" D ^%L1GET Q:%S=""!($G(%TO)="END")
GN S %GET=" " D N^%L1GET Q:%S=""!($G(%TO)="END")
S S %SCRN="",(%SCVA,%SCVG)=1 D A^%L1SC K %SCVA,%SCVG S %FNAME="",FRST=1
NU S MAC=" " K %L1 S %L1("EU")=1,%L1("BE")=6
N N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
AE K %Q S %Q("Z")="",%Q("U")="N" D ^%S1ASK I YES
A K %Q S %Q("Z")="",%Q("X")="",%Q("Y")="",%Q("U")="" D ^%S2ASK I YES
D S %GET=":jix`z++3,70,HH#"_$TR($$^%L1DC($H,1),"/.","")_"++8,D,I" D ^%L1GET Q:%S=""!($G(%TO)="END")
