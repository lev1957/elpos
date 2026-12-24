WLMGET(LKMCARD,TMPDET,WLMGET,LKMER) ; [ 17.06.26 11:01 ] [ 28.09.25 06:18 ] [ 23.09.25 03:57 ] 
 N (JB,%ARG,LKMCARD,TMPDET,WLMGET,LKMER)
 N A,ST S LKMER=""
 K WLMGET
 S TMP=$$TMP^WLKM K @TMP
 S GL=$$GL^WLKM
 S CODE=LKMCARD
 ;
 I $$LKMLOCAL^W4PRM D  Q
 .S LKMER=0
 .S LKMNAME=$$LKH^W4L(CODE,GL)
 .I LKMNAME="" S LKMER="CLUBCUSTNOTDEFINED",LKMER1="" Q
 .N GL S GL=$$GL^WLKM
 .N I F I="LKH","TZ","TEL","EMAIL","PELE","IR","KTV","BAIT","DIRA","KOMA","CNISA","JOMH","LKMNKD" D
 ..N CMD S CMD="S WLMGET("""_I_""")=$$"_I_"^W4L(CODE,GL)"
 ..X CMD
 .
 .S WLMGET("LKMNAME")=WLMGET("LKH")
 .S N="" F  S N=$O(WLMGET(N)) Q:N=""  S @N=$G(WLMGET(N))
 .I $G(TMPDET) D CRTMPDET^WLMSTAT("CUSTDET")
 ;
 ;------------------------------------------------FROM SERVER
 ;
 D ^W4SNDSRV("GETLKH","w3anslkm","CODE="_CODE,.STANS,.ER)
 ;
 ;;S ^AA("WLMGET","STANS0")=STANS
 ;;S ^AA("WLMGET","ER")=ER
 ;
 I ER'=0 D
 .W "<script>",!
 . W "MsgA('CONNECTERROR<>"_ER_"')",! 
 .W "</script>",!
 .S LKMER=ER
 ;
 I STANS?1U.U D  Q
 .W "<script>",!
 . W "MsgA('"_STANS_"')" 
 .W "</script>",!
 .S LKMER=STANS
 ;
 S LKMER=0
 S TAG="CustomData"
 S STANS=$P(STANS,"<"_TAG_">",2)
 S STANS=$P(STANS,"</"_TAG_">")
 ;
 ;;S ^AA("WLMGET","STANS")=STANS
 D ALL^WLMGETVL(STANS)
 ;
 ;;I $D(WLMGET)>9 D
 .M ^AA("WLMGET","WLMGET")=WLMGET
 ;
 I $G(WLMGET("LKMNAME"))="" S LKMER="CLUBCUSTNOTDEFINED",LKMER1="" Q
 ;
 S N="" F  S N=$O(WLMGET(N)) Q:N=""  I N?1U.E S @N=$G(WLMGET(N))
 I $G(TMPDET) D CRTMPDET^WLMSTAT("CUSTDET")
 Q
 ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
