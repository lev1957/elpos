W4DEFMN(CMT) ; [ 13.07.23 16:58 ] [ 17.02.21 18:00 ] [ 24.08.20 14:20 ] 
 N MANA S MANA=0
 I CMT'?.P D
 .I $TR(CMT," ","")["-I-" S MANA=1
 .I $TR(CMT," ","")["-II-" S MANA=2
 .I $TR(CMT," ","")["-III-" S MANA=3
 .I $TR(CMT," ","")["-IV-" S MANA=4
 .I $TR(CMT," ","")["-V-" S MANA=5
 .I $TR(CMT," ","")["-VI-" S MANA=6
 .I $TR(CMT," ","")["-VII-" S MANA=7
 .I $TR(CMT," ","")["-VIII-" S MANA=8
 .I $TR(CMT," ","")["-IX-" S MANA=9
 .I $TR(CMT," ","")["-X-" S MANA=10
 .I $TR(CMT," ","")["-XI-" S MANA=11
 .I $TR(CMT," ","")["-XII-" S MANA=12
 .I $TR(CMT," ","")["-XIII-" S MANA=13
 .I $TR(CMT," ","")["-XIV-" S MANA=14
 .I $TR(CMT," ","")["-XV-" S MANA=15
 .I $TR(CMT," ","")["-XVI-" S MANA=16
 .I $TR(CMT," ","")["-XVII-" S MANA=17
 .I $TR(CMT," ","")["-XVIII-" S MANA=18
 .I $TR(CMT," ","")["-XIX-" S MANA=19
 .I $TR(CMT," ","")["-XX-" S MANA=19
 .I $TR(CMT," ","")["-M-" S MANA=1000
 .I $TR(CMT," ","")["-MI-" S MANA=1001
 .I $TR(CMT," ","")["-MII-" S MANA=1002
 .I $TR(CMT," ","")["-MIII-" S MANA=1003
 .I $TR(CMT," ","")["-MIV-" S MANA=1004
 .I $TR(CMT," ","")["-MV-" S MANA=1005
 .I $TR(CMT," ","")["-MVI-" S MANA=1006
 .I $TR(CMT," ","")["-MVII-" S MANA=1007
 .I $TR(CMT," ","")["-MVIII-" S MANA=1008
 .I $TR(CMT," ","")["-MIX-" S MANA=1009
 .I $TR(CMT," ","")["-MX-" S MANA=1010
 .I $TR(CMT," ","")["-MXI-" S MANA=1011
 .I $TR(CMT," ","")["-MXII-" S MANA=1012
 .I $TR(CMT," ","")["-MXIII-" S MANA=1013
 .I $TR(CMT," ","")["-MXIV-" S MANA=1014
 .I $TR(CMT," ","")["-MXV-" S MANA=1015
 .I $TR(CMT," ","")["-ztqez-" S MANA="T"
 Q MANA
 ;
GETI(MANA) ;
 S MANA=+$G(MANA)
 I MANA=1 Q "-I-"
 I MANA=2 Q "-II-"
 I MANA=3 Q "-III-"
 I MANA=4 Q "-IV-"
 I MANA=5 Q "-V-"
 I MANA=6 Q "-VI-"
 I MANA=7 Q "-VII-"
 I MANA=8 Q "-VIII-"
 I MANA=9 Q "-IX-"
 I MANA=10 Q "-X-"
 I MANA=11 Q "-XI-"
 I MANA=12 Q "-XII-"
 I MANA=13 Q "-XIII-"
 I MANA=14 Q "-XIV-"
 I MANA=15 Q "-XV-"
 I MANA=16 Q "-XVI-"
 I MANA=17 Q "-XVII-"
 I MANA=18 Q "-XVIII-"
 I MANA=19 Q "-XIX-"
 I MANA=20 Q "-XX-"
 I MANA=1000 Q "-M-"
 I MANA=1001 Q "-MI-"
 I MANA=1002 Q "-MII-"
 I MANA=1003 Q "-MIII-"
 I MANA=1004 Q "-MIV-"
 I MANA=1005 Q "-MV-"
 I MANA=1006 Q "-MVI-"
 I MANA=1007 Q "-MVII-"
 I MANA=1008 Q "-MVIII-"
 I MANA=1009 Q "-MIX-"
 I MANA=1010 Q "-MX-"
 I MANA=1011 Q "-MXI-"
 I MANA=1012 Q "-MXII-"
 I MANA=1013 Q "-MXIII-"
 I MANA=1014 Q "-MXIV-"
 I MANA=1015 Q "-MXV-"
 Q ""
 
 
 
 
