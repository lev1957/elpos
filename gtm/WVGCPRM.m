WVGCPRM(CARDNUM,PRM) ; [ 19.08.11 19:35 ] [ 18.08.11 13:25 ] [ 14.08.11 08:43 ]
 N IP S IP=$$^WVIP I $P(IP,";")="NOK" Q IP
 S IP=IP_$$^WVCYCN
 S IP=IP_"&OpCode="_$$GET("OPCODE")
 S IP=IP_"&PIN="_$$GET("PIN")
 S IP=IP_"&CouponNum="_$$GET("COUPON")
 S IP=IP_"&DelTransId="_$$GET("DELTRANSID")
 S IP=IP_"&TransSum="_$$GET("TRANSSUM")
 S IP=IP_"&CardNum="_CARDNUM
 S IP=IP_"&BudgetSum="_$$GET("BUDGETSUM")
 S IP=IP_"&TransItems="_$$GET("TRANSITEMS")
 S A=$$^WVCON(IP)
 Q A
 ;
 ;
GET(PRMNM) ;
 I $G(PRM)="" Q ""
 I PRM'[PRMNM Q ""
 Q $$^WVPRS(PRM,PRMNM)
