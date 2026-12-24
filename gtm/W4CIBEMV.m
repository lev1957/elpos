W4CIBEMV ; [ 05.02.26 12:41 ] [ 04.07.24 16:37 ] [ 03.07.24 11:52 ] 
 N (JB,UIDBIT,OUT,RES)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 D KILL^%W1PRM("CIBEMVER")
 ;
 S VT=7
 D PUT^W4TMPPAY(VT,"CARDNUMBER","")
 ;
 S GLCIBEMV="^[$$^W3MAIN]W4CIBEMV(DZ)"
 S DZ=$$^W4DZ
 N SH S SH=$O(@GLCIBEMV@(99999999),-1)+1
 ;
 S (ER,RES,RESMSG,MSG)=""
 ;
 S DV=$$^W4MYDVN
 ;
 I $$EMV^W4PRM=4 D  G END
 .N DZ,SEC,VUID,PRM
 .S DZ=$$^W4DZ
 .S SEC=$P($H,",",2) 
 .S HZM=+$$GETP^%W1PRM("HZM") I 'HZM S RES="NOORD" Q
 .S VUID=DZ_"_"_DV_"_"_SEC_"_"_HZM
 .S PRM=VUID
 .
 .N IND S IND=$O(@$$^W4ORD@(HZM,"EMVCIB",9999),-1)+1
 .S @$$^W4ORD@(HZM,"EMVCIB",IND,"VUID")=VUID
 .S @$$^W4ORD@(HZM,"EMVCIB",IND,"DV")=$$^W4MYDVN
 .K OUT
 .D ^W4EMVN("EMVCIB",PRM,HZM)
 .;;N TMPRSP S TMPRSP=$$TMPRSP^W4EMVN ; ***
 .;;K @TMPRSP M @TMPRSP=^W4EMVNPR(67024,5,"RESP",145,67091) ; ***
 .
 .S OUT("ER")=$$GET("result_code")
 .S ER=OUT("ER")
 .N SUCCESS S SUCCESS=$$GET("success")
 .I SUCCESS="eurt" S SUCCESS="true"
 .I 'ER,$$FUNC^%UCASE(SUCCESS)'="TRUE" S ER=998,RES=998
 .I $$FUNC^%UCASE(SUCCESS)="TRUE" S ER=0,RES=0
 .
 .S RESMSG=$$GET("result_msg")
 . 
 .I RESMSG=""!(RESMSG="-") S RESMSG=$$GET("message")
 .I RESMSG=""!(RESMSG="-") S RESMSG=$$GET("ERROR")
 .I RESMSG=""!(RESMSG="-") S RESMSG="ERROR "_ER
 .
 .S RES=ER
 .S OUT("ER")=ER
 .S OUT("RES")=RES
 .S OUT("SUCCESS")=SUCCESS
 .S OUT("RESMSG")=RESMSG
 .S (CARD,OUT("CARD"))=$$GET("track2")
 .;
 .M @$$^W4ORD@(HZM,"EMVCIB",IND,"OUT")=OUT
 .
 .M ^AA("W4CIBEMV")=OUT
 ;
 ;
 ;
 S ID=DV_JB_$R(1000)
 ;
 S HD="{"
 S HD=HD_$$RKV("jsonrpc","2.0",1)
 S HD=HD_","_$$RKV("method","displaySwipeCard",1)
 S HD=HD_","_$$RKV("id",ID,1)
 S HD=HD_",""params"":["
 S HD=HD_"""ashrait"",{"
 ;
 S DV=$$^W4MYDVN
 S HZM=$$GETP^%W1PRM("HZM")
 S MSG="DONE"
 I 'HZM S ER=-1,MSG="NOORD" G END
 ;
 S FLIND=DV_"_"_JB_"_"_HZM
 ;
 S MSG1="Hello"
 S MSG2="Swipe SODEXO Card"
 S MSG3=""
 ;
 S ST=$$RKV("string1",MSG1) 
 S ST=ST_","_$$RKV("string2",MSG2,1)
 S ST=ST_","_$$RKV("string3",MSG3,1)
 S ST=ST_","_$$RKV("OpenMSR","true")
 S ST=ST_","_$$RKV("timeout",30)
 ;
 S FOOT="}]}"
 ;
 ;
 S STR=HD_ST_FOOT
 ;
 S FL=$$PATH_"cibemv"_FLIND
 ;
 C FL:(DELETE)
 O FL:(NEWVERSION:REWIND) U FL
  W STR
 C FL
 ;
 S ADR=$$EMVADR^W4POSEMV(DV)
 I ADR="" S ADR=$$EMVADR^W4POSEMV(1)
 I ADR="" S ER=-2,MSG="NOADR" G END
 ;
 I ADR'[":" S ADR=ADR_":8080"
 S URL="http://"_ADR_"/SPICy"
 S FLOU=$$PATH_"cibemvou"_FLIND
 S CMD="curl -s -m 90 -k -H ""Content-Type:application/json"" -d@"_FL_" "_URL_" -o "_FLOU
 S @GLCIBEMV@(SH,"CMD")=CMD
 ZSY CMD
 S ER=$ZSY
 S @GLCIBEMV@(SH,"ZSY")=ER
 ;;ZSY "rm -f "_FL ; --- *** VERNUT !
 I '$$EXIST^%L1ZOS(FLOU) S ER=-3,MSG="NOANSWER" G END
 ;
TV D FL2ARR^W4EMV3(FLOU)
 N A,I S A=""
 M @GLCIBEMV@(SH,"ARR")=ARR
 ;
 F I=1:1 Q:'$D(ARR(I))  S A=A_ARR(I)
 K ARR
 ;
 I $$GET(A,"id")'=ID S ER=-4,MSG="IDWRONG" G END
 ;
 S RES=$$GET(A,"statusCode")
 S RESMSG=$$FUNC^%UCASE($$GET(A,"statusMessage"))
 ;
 S OUT("RES")=RES
 S OUT("RESMSG")=$$U2H($$CLR(RESMSG))
 S OUT("ID")=$$GET(A,"id")
 ;
 S (CARD,OUT("CARD"))=$$GET(A,"track2")
 I 'CARD S ER=-5,MSG="NOCARD" G END 
 ;
 M @GLCIBEMV@(SH,"OUT")=OUT
 ;
END ;
 S @GLCIBEMV@(SH,"ER")=$G(ER)
 S @GLCIBEMV@(SH,"MSG")=$G(MSG)
 ;
 I ER D
 .D PUT^%W1PRM("CIBEMVER",RES)
 .I $G(RES) S ER=RES
 .S MSG=$G(RESMSG)
 .S MSG=$$FUNC^%UCASE(MSG)
 .S RES=ER_"*"_$G(MSG) ; --19/11/23
 ;
 S @GLCIBEMV@(SH,"RES")=$G(RES)
 S @GLCIBEMV@(SH,"HZM")=$G(HZM)
 S @GLCIBEMV@(SH,"CARD")=$G(CARD)
 ; 
 I RES=0,$G(HZM),$G(CARD) D
 .D PUT^W4TMPPAY(VT,"CARDNUMBER",CARD)
 .D PAYCIB^W4PAYKB(HZM)
 .Q:'$$NEWCIB^W4PRM
 .N IND S IND=$O(@$$^W4ORD@(HZM,"CIBN",999),-1) Q:'IND
 .S RES=$G(@$$^W4ORD@(HZM,"CIBN",IND,"ADDORDERRESULT"))
 .S RES=RES_"*"_$$FUNC^%UCASE($G(@$$^W4ORD@(HZM,"CIBN",IND,"ERRORMESSAGE")))
 ;
 D PUT^%W1PRM("CIBEMVER",RES)
 ;
 Q
 ;
 ;
TR(VL,LN) ;
 Q $$TR^W4STRINW(VL,LN)
 ;
RKV(NM,VL,PRTX) ;
 Q $$RKV^W4EMV3($G(NM),$G(VL),$G(PRTX))
 ;
GET(A,NM)
 I $$EMV^W4PRM=4 Q $$GET^W4EMV4(A)
 Q $$GET^W4EMV3($G(A),$G(NM))
 ;
CLR(B) ;
 Q $$CLR^W4EMV3($G(B))
 ;
 ;
U2H(ST)
 S OU=$$CLRQ^W3SORD(ST)
 Q OU
 ;
DIR(STAM) ;
 Q $$EMVDIR^W4PRM
 ;
PATH(STAM) ;
 Q $$PATH^W4EMV3
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
