W3FAX(HZM) ;                    [ 08.11.07 16:40 ] [ 21.10.07 11:26 ] [ 15.07.07 11:31 ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,HZM,MSD,P1HZIMP) D ^%L1C
BG K ^VRM(HZM)
 Q:$P($G(^W3ORD(HZM)),"\",11)<0
 S MSD=$G(^W3ORD(HZM,"MSD")) Q:MSD=""
 ;
 F I=1:1 Q:'$D(^W3ORD(HZM,I))  D
 .M ^VRM(HZM,MSD,I)=^W3ORD(HZM,I)
 S ^VRM(HZM,MSD)=$G(^W3ORD(HZM))
 S N="" F  S N=$O(^TXTFAX(N)) Q:N=""  I $P($G(^(N)),"\",6)=HZM K ^(N)
 K ^TMPS111(HZM)
 S SM=74,PG=0
 I $$^%W1DIR="LTR" S SM=5
 S MSD="" F  S MSD=$O(^VRM(HZM,MSD)) Q:MSD=""  D
 .S SHET=0 Q:'$$FAX(MSD)
BEG .S A=^VRM(HZM,MSD),SHFX=$O(^TMPS111(HZM,99999),-1)+1
 .S (GLBV,GLBV1)="^VRM(HZM,"""_MSD_""")"
 .
 .D KOT
 .
 .S SMSD=0
 .S LINEPC="S TXT="""" D S1"
 .F I=1:1 Q:'$D(^W3ORD(HZM,I))  D
 ..N A S A=$G(^(I))
 ..S CMST=$$GETST("CMST",A),QN=$$GETST("QN",A)
 ..S MH=$$GETST("MH",A),NMST=$$GETST("NMST",A)
 ..S CD=$$GETST("CD",A)
 ..
 ..I $$^%W1DIR="RTL" D
 ...N SM S SM=$S($$GETST("LV",A)=0:78,1:70)
 ...D DLG^%L1FRM(CMST,18)
 ...S CMST1=%CHAST(1,1),CMST2=$G(%CHAST(1,2))
 ...D DLG^%L1FRM(NMST,18)
 ...S NMST1=%CHAST(1,1),NMST2=$G(%CHAST(1,2))
 ...S TXT=$J(CMST1,18)_"  "_$J(QN*MH,7,2)_"  "_$J(QN,5)_"  "_$J(MH,6,2)_"  "_$J(NMST1,18)_"  "_$J(CD,6)
 ...D S1
 ...S TXT=$J(CMST2,18)_"  "_$J("",23)_$J(NMST2,18)
 ...D S1
 ..
 ..I $$^%W1DIR="LTR" D
 ...N SM S SM=$S($$GETST("LV",A)=0:5,1:10)
 ...S TXT=$$ENG^%L1FRM(CD,6)_"  "_$$ENG^%L1FRM($$SPA^%L1FRM($E(NMST,1,18)),18)_"  "_$J(MH,6,2)_"  "_$J(QN,4)_"  "_$J(QN*MH,7,2)_"  "_$$ENG^%L1FRM($$SPA^%L1FRM($E(CMST,1,18)),18)
 ...D S1
 ...S TXT=$J("",8)_$$ENG^%L1FRM($$SPA^%L1FRM($E(NMST,19,36)),18)_$J("",25)_$$ENG^%L1FRM($$SPA^%L1FRM($E(CMST,19,38)),18)
 ...D S1
 .
 .D HEADN
 .
 .S NUM=$$^%L1DC($$GET("DAT"),3)_$TR($J($P($$GET("SHAA"),":")*3600+($P($$GET("SHAA"),":",2)*60),5)," ",0)
 .F I=1:1 Q:'$D(^TXTFAX(NUM_I))
 .S NUM=NUM_I
 .F I=1:1 Q:'$D(^TMPS111(HZM,I))  S ^TMPS111(HZM,I)=$$CLST^%L1FRM(^TMPS111(HZM,I),"","")
 .S MAC1="^TMPS111("_HZM_")",MAC2="^TXTFAX("_NUM_")" D ^%S1GC1
 .S ^TXTFAX(NUM)=$$FAX(MSD)_"\"_$$TEL(MSD)_"\"_$$NAME(MSD)_"\"_$$GET("NMB")_"\"_$$GET("NAME")_"\"_HZM_"\"_SMSD_"\"_$$GET("TSHL")_"\"_$$GET("DMSH")
 .K ^TMPS111(HZM)
 .D SHIDUR(NUM,MSD)
 ;
 K ^VRM(HZM)
 Q
 ;
KOT ;
 I $$^%W1LNG="H" D
 .S ^TMPS111(HZM,SHFX)=$J($$GET("NAME")_" :  gewl",SM)
 .S SHFX=SHFX+1
 .S ^TMPS111(HZM,SHFX)=$J($$GET("CITY")_","_$$GET("STREET")_" :  aegx",SM)
 .S SHFX=SHFX+1
 .S ^TMPS111(HZM,SHFX)=$J($$GET("ENTRANCE")_" : dqipk    "_$$GET("FLOOR")_" : dnew    "_$$GET("FLAT")_" : dxic    "_$$GET("HOME")_" :   'qn",SM)
 .S SHFX=SHFX+1
 .S ^TMPS111(HZM,SHFX)=$J($$GET("PELE")_" : ciip   "_$$GET("NMB")_" :    lh",SM)
 .S SHFX=SHFX+1
 .S ^TMPS111(HZM,SHFX)=""
 .S SHFX=SHFX+1
 .S ^TMPS111(HZM,SHFX)=$J(HZM_" : dpnfd 'qn",SM)
 .S SHFX=SHFX+1
 .S ^TMPS111(HZM,SHFX)=$J($$GET("SHAA")_" : dry  "_$$GET("DAT")_" : jix`zl",SM)
 .S SHFX=SHFX+1
 .S ^TMPS111(HZM,SHFX)=""
 .I $L($G(CMNT)) S ^TMPS111(HZM,$O(^TMPS111(HZM,9999),-1)+1)=$J($$GET("COMMENT")_" : dxrd ",SM)
 .S ^TMPS111(HZM,$O(^TMPS111(HZM,9999),-1)+1)=""
 .S ^TMPS111(HZM,$O(^TMPS111(HZM,9999),-1)+1)=$J("",8)_$TR($J("",70)," ","-")
 .S ^TMPS111(HZM,$O(^TMPS111(HZM,9999),-1)+1)=$J("",8)_":       dxrd       :  mekq  : zenk :  xign  :      hixt my     :  cew :"
 .S ^TMPS111(HZM,$O(^TMPS111(HZM,9999),-1)+1)=$J("",8)_$TR($J("",70)," ","-")
 ;
 I $$^%W1LNG'="H" D
 .N SM,TXT S SM=3
 .S TXT=$$^%W1DICT("CUST")_" : "_$$GET("NAME") D S1
 .S TXT=$$^%W1DICT("ADDR")_" : "_$$GET("STREET")_","_$$GET("CITY") D S1
 .S TXT=$$^%W1DICT("ENTRANCE")_" : "_$$GET("ENTRANCE")_"   "
 .S TXT=TXT_$$^%W1DICT("FLOOR")_" : "_$$GET("FLOOR")_"   "
 .S TXT=TXT_$$GET("FLAT")_" : "_$$GET("FLAT")_"   "
 .S TXT=TXT_$$^%W1DICT("HOME")_" : "_$$GET("HOME") D S1
 .S TXT=$$^%W1DICT("TEL")_" : "_$$GET("NMB")_"   "
 .S TXT=TXT_$$^%W1DICT("PELE")_" : "_$$GET("PELE") D S1
 .S TXT="" D S1
 .S TXT=$$^%W1DICT("ORDER")_" : "_HZM D S1
 .S TXT=$$^%W1DICT("DAT")_" : "_$$GET("DAT")_"   "
 .S TXT=TXT_$$^%W1DICT("SHAA")_" : "_$$GET("SHAA") D S1
 .S TXT=$$^%W1DICT("COMMENT")_" : "_$$GET("COMMENT") D S1
 .S TXT="" D S1
 .S TXT=$TR($J("",75)," ","-") D S1
 .S TXT=":"_$$CENTR^%L1FRM($$^%W1DICT("CODE"),8)_":"
 .S TXT=TXT_$$CENTR^%L1FRM($$^%W1DICT("ITEMNAME"),18)_": "
 .S TXT=TXT_$$CENTR^%L1FRM($$^%W1DICT("PRICE"),8)_":"
 .S TXT=TXT_$$CENTR^%L1FRM($$^%W1DICT("QUANT"),6)_":"
 .S TXT=TXT_$$CENTR^%L1FRM($$^%W1DICT("TOTAL"),9)_":"
 .S TXT=TXT_$J($$^%W1DICT("COMMENT"),18)_": "
 .D S1
 .S TXT=$TR($J("",75)," ","-") D S1
 Q
 ;
HEADN ;
 S TXT="" D S1
 I $$^%W1LNG="H" D
 .N SM S SM=48
 .S TXT=$J("",28)_" : dpnfdl k""dq" D S1
 .S TXT=$J("",28)_" --------------" D S1
 .S TXT="" D S1
 .I $$GET("HNH") S TXT=$J("",21)_$J($$GET("HNH"),7,2)_" : dgpd     " D S1
 .I $$GET("DMSH") S TXT=$J("",21)_$J($$GET("DMSH"),7,2)_" : gelyn inc" D S1
 .S TXT=$J("",21)_$J($$GET("TSHL"),7,2)_" : melyzl   " D S1
 .S TXT="" D S1
 ;
 I $$^%W1LNG'="H" D
 .N ORDTOT S ORDTOT=$$^%W1DICT("ORDERTOT")
 .S TXT=$J("",28)_ORDTOT
 .S TXT=$J("",28)_$TR($J("",$L(ORDTOT))," ","-") D S1
 .I $$GET("HNH") S TXT=$J("",18)_$$ENG^%L1FRM($$^%W1DICT("DISCOUNT",$$AHUZ^W3HZTFR),12)_" : "_$J($$GET("HNH"),7,2) D S1
 .I $$GET("DMSH") S TXT=$J("",18)_$$ENG^%L1FRM($$^%W1DICT("DLVPAY"),12)_" : "_$J($$GET("DMSH"),7,2) D S1
 .S TXT=$J("",18)_$$ENG^%L1FRM($$^%W1DICT("TOTAL"),12)_" : "_$J($$GET("TSHL"),7,2) D S1
 .S TXT="" D S1
 Q
TEL(MSD) ;
 N TEL S TEL=$$TEL^W3MSD(MSD,0)
 Q $S(TEL["&nbsp":"",1:TEL)
FAX(MSD) ;
 N FAX
 S FAX=$$FAX^W3MSD(MSD,0)
 Q $S(FAX["&nbsp":"",1:FAX)
NAME(MSD) ;
 S NAME=$$NAME^W3MSD(MSD,0)
 Q $S(NAME["&nbsp":"",1:NAME)
 ;
SHIDUR(NUM,MSD) ;
 S HZM=$P($G(^TXTFAX(NUM)),"\",6) Q:HZM=""
 N I
 I '$D(TS0) D ^%L1TS
 I $G(^P1PRM("FAX"))!($G(P1HZIMP)="WEB") D
 .N FAXFL S FAXFL=MSD_"_"_NUM_"_"_HZM_".TXT"
 .O FAXFL:(REWIND:NEWVERSION) U FAXFL
 .F I=1:1 Q:'$D(^TXTFAX(NUM,I))  W ?10,$TR(^(I),TS0,TSS),!
 .C FAXFL
 .;;ZSY "prepfax.sh "_$$FAX(MSD)_" "_FAXFL
 .N CMDFAX S CMDFAX="mail -n -s ""Order "_HZM_""" "_$$FAX(MSD)_"@fax.tc < "_FAXFL
 .N JB S JB=HZM
 .D PUT^%W3DEB("W3FAX","CMDFAX=CMDFAX")
 .ZSY CMDFAX
 .M ^TXTFAXA(NUM)=^TXTFAX(NUM) K ^TXTFAX(NUM)
 Q
GET(RKV) ;
 Q @("$$"_RKV_"^W3HZMST("_HZM_",""^W3ORD"")")
GETST(RKV,ST) ;
 I $G(RKV)="" Q ""
 I $G(ST)="" Q ""
 I RKV="LV" Q $P(ST,"~")
 I RKV="CD" Q $P(ST,"~",2)
 I RKV="NMST" Q $P(ST,"~",3)
 I RKV="MH" Q $P(ST,"~",4)
 I RKV="QN" Q $P(ST,"~",5)
 I RKV="CMST" Q $P(ST,"~",7)
 Q ""
S1 ;
 I $$^%W1DIR="RTL" D  Q
 .S ^TMPS111(HZM,$O(^TMPS111(HZM,999999),-1)+1)=$J(TXT,$G(SM))
 .K TXT
 ;
 S ^TMPS111(HZM,$O(^TMPS111(HZM,999999),-1)+1)=$J("",SM)_TXT
 Q
