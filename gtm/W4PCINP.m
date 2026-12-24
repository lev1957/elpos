W4PCINP(PRM) ; [ 05.12.24 20:08 ] [ 10.03.16 15:08 ] [ 11.01.13 09:12 ] 
 N (JB,%ARG,%REM,PRM)
 N MKRYD S MKRYD=$$GET^%W1PRM("MKRYD")
 D PUT^%W3DEB("W4PCINP","PRM=PRM & MKRYD=MKRYD")
 S NUMBER=$P(PRM,";")
 ;
 I $P(PRM,";",2)="",NUMBER,NUMBER'?1N.N D
 .N VD S VD=$TR(NUMBER,"0123456789","")
 .I VD="T" S VD="ITM"
 .I VD="Z" S VD="ITZ"
 .S $P(PRM,";",2)=VD
 ;
 S VD=$$VD
 S CODDOC=$$CODDOC^W4KOTHSB(VD)
 S DOPNOM=$$DOPNOM(CODDOC)
 S NOM=+NUMBER
 S NMB=NOM_DOPNOM
 S WHO=$P(PRM,";",3)
 I WHO="" S WHO=$$GETLKH^W4DOC
 I WHO="" Q "NOSPK"
 ;
 S MAKOR=$$MAKOR(NOM_CODDOC)
 ;
 D ^W4MDPPC I '$G(PRINT) Q "PRINTERNOTDEFINED"
 ;
 ; ---------------------- PECH KOT ------------
 D PUT^%W3DEB("W4PCINP","PRINT=PRINT&NUMBER=NUMBER&NMB=NMB&NOM=NOM")
 K @$$^W4MAIN("TMPS111")
 ;
 S OK=$$HD(NOM_";"_CODDOC_";"_MAKOR_";"_WHO) I OK'=1 Q OK
 D ST^W4HZTH
 K @$$^W4MAIN("TMPS111")
 ;
 S GL=$$^W4GL("W4INP")_"("""_WHO_""")"
 S PRMAM=$$PRMAM^W4DOC(NOM)
 ;
 D KAV
 S TXT=":  mekq :         xe`z       :   cew  :" D W
 D KAV
 ;
 D PCINP
 D KAV
 ;
 D FOOT(NMB)
 I MAKOR D KILL^%W1PRM("MKRYD")
 D CUT
 D PTH
 Q "OK"
 ;
 ;
HD(PRM) ;
 Q $$^W4HDHMK(PRM)
 ;
FOOT(NMB) ;
 S PRMAM=$G(PRMAM)
 N NOM S NOM=+NMB
 D TOT^W4DOC(NOM)
FOOT1 ;
 N TXT
 D NIS
 S TXT=NIS_$J(SAH,7,2)_$S(PRMAM:" : k""dq",1:" : n""rn iptl k""dq") D W
 I 'PRMAM D
 .S SAHM=SAH*(100+AHMAM)*.01
 .S TXT=NIS_$J(SAHM,7,2)_" : n""rn llek k""dq" D W
 ;
 I DISCA!DISCPRC S TXT=NIS_$J(DISCA,7,2)_" : "_DISCPRC_"% dgpd" D W
 I DISCNIS S TXT=NIS_$J(DISCNIS,7,2)_" : g""y dgpd" D W
 I DMSH S TXT=NIS_$J(DMSH,7,2)_" : gelyn inc" D W
 I PRMAM,LMAM S TXT=NIS_$J(LMAM,7,2)_" : n""rn iptl" D W
 I MAM S TXT=NIS_$J(MAM,7,2)_" : n""rn" D W
 I IGUL S TXT=NIS_$J(IGUL,7,2)_" : lebir" D W
 S TXT=NIS_"<B>"_$J(SHUM,7,2)_"<N> : melyzl" D W
 Q
 ;
KAV ;
 S TXT=$TR($J("",39)," ","-") D W
 Q
 ;
W S SM=+$G(SM) D S1^W4HZTH
 Q
W1 S SM=+$G(SM) D S12^W4HZTH
 Q
 ;
PCINP ;
 N I S SAH=0
 F I=1:1 Q:'$D(@GL@(NOM,I))  D
 .S ST=$G(^(I))
 .S CD=$$CODE^W4DOC(NOM,I)
 .S NM=$$NAME^W4DOC(NOM,I)
 .S PRC=$$PRC^W4DOC(NOM,I)
 .S QN=$$QN^W4DOC(NOM,I)
 .S DISCAH=$$DISC^W4DOC(NOM,I)
 .S BFTAX=$$BFTAX^W4DOC(NOM,I)
 .S AFTAX=$$AFTAX^W4DOC(NOM,I)
 .
 .S TXT=""
 .I +QN=1 D
 ..S TXT=TXT_$J(PRC,8,2)
 ..S TXT=TXT_$J(NM,21)
 .E  D
 ..S TXT=TXT_$J(NM,29)
 ..S TXT=TXT_$J(CD,9)
 .D W
 .
 .I +QN'=1!DISCAH D
 ..S TXT=$J($S(PRMAM:AFTAX,1:BFTAX),8,2)_" = "
 ..I DISCAH D
 ...S TXT=TXT_"-"_+DISCAH_"%  "
 ..I +QN'=1 S TXT=TXT_" "_$J(PRC,7,2)_" X "_QN
 ..D W
 ..N ST S ST="" D W1
 .;
 .S SAH=SAH+$S(PRMAM:AFTAX,1:BFTAX)
 Q
 ;
 ;
 ;
VD(STAM)
 I $L($P(PRM,";",2)) Q $P(PRM,";",2)
 Q "IHB"
 ;
MAKOR(NMB)
 I $$GET^%W1PRM("MKRYD")=NMB Q 1
 Q 0
 ;
NIS S NIS="g""y "
 Q
DOPNOM(CODDOC) ;
 Q $S(CODDOC="ITM":"T",CODDOC="ITZ":"Z",1:"")
 ;
CUT ;
 D ^W4CUT(PRINT,%MDP("CUT"))
 Q
PTH ;
 Q:$$MZSM^W4PRM
 S @$$^W4PC@(PRINT,$ZP(@$$^W4PC@(PRINT,""))+1)=$G(%MDP("P"))
 D ^W4PTHDLY
 Q
 
 
 
