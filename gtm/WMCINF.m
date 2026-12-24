WMCINF(HZM,CLCOD) ; [ 09.02.15 13:11 ] [ 08.02.15 13:58 ] [ 06.02.15 10:33 ]
 N (JB,%ARG,%REM,CLCOD,HZM)
 S MYDVN=$$^W4MYDVN,UR=1
 ;
 N I D GL^WMCHCON
 ;
 S I="" F  S I=$O(@GL@(I)) Q:I=""  D
 .S A=$G(^(I))
 .I $E(A)="""",A[":" D GETRKV(A)
 ;
 D TMP
 K @TMP
 S OK=0
 ;
 I $D(AtavaType)=1 D
 .I AtavaType="Item" D
 ..I $G(ClientCode)="" Q
 ..I $G(ID)="" Q
 ..I $G(SerialID)="" Q
 ..I $G(Quantity)="" Q
 ..I $G(Price)="" Q
 ..I $G(Discount)="" Q
 ..D ATVIT^WMCRDPY($G(HZM),ClientCode,ID,SerialID,Quantity,Price,Discount)  Q
 ;
 I $D(AtavaType)>1 D
 .N N S N="" F  S N=$O(AtavaType(N)) Q:N=""  D
 ..I AtavaType(N)="Item" D
 ..I $G(ClientCode(N))="" Q
 ..I $G(ID(N))="" Q
 ..I $G(SerialID(N))="" Q
 ..I $G(Quantity(N))="" Q
 ..I $G(Price(N))="" Q
 ..I $G(Discount(N))="" Q
 ..D ATVIT^WMCRDPY($G(HZM),ClientCode(N),ID(N),SerialID(N),Quantity(N),Price(N),Discount(N))  Q
 ;
 I $$FUNC^%LCASE($G(Success))="false" D  ;
 .S @TMP@(1)=$G(ReturnString)
 .S @TMP@(2)=$G(Items)
 ;
 I $$FUNC^%LCASE($G(Success))="true" D
 .S @TMP@(1)=$G(ReturnString)
 .S @TMP@(2)=$G(CustomerName)_" : gewl my"
 .S @TMP@(3)=$G(CustomerWeight)_" : gewl lwyn"
 .S @TMP@(3)=$G(AtavaType)
 .S @TMP@(4)=$G(Items)
 .S @TMP@(5)=$G(Title)
 .
 .M @$$^W4TMPORD@("MYCH","CLIENT")=@TMP
 .S OK=1
 ;
END ;
 Q OK
 ;
 ;
GETRKV(%A) ;
 N %RKV,%VL,%LSMB
 S %RKV=$P(%A,":")
 I $E(%RKV)="""" S %RKV=$P(%RKV,"""",2)
 Q:%RKV=""
 ;
 I $D(@%RKV) D  Q
 .I '$D(@%RKV@(1)) D  Q
 ..S @%RKV@(1)=$G(@%RKV)
 ..S @%RKV@(2)=$$VL(%A)
 .S @%RKV($O(@%RKV@(9999),-1)+1)=$$VL(%A)
 ;
 S @%RKV=$$VL(%A)
 Q
 ;
 ;
VL(%A) ;
 I %A[":" S %VL=$P(%A,":",2,200)
 E  S %VL=%A
 I $E(%VL)="""" S %VL=$P(%VL,"""",2)
 S %LSMB=$E(%VL,$L(%VL))
 I %LSMB=","!(%LSMB="}")!(%LSMB="{")!(%LSMB="]")!(%LSMB="[") D
 .S %VL=$E(%VL,1,$L(%VL)-1)
 S %VL=$$U2H^%L1CNV(%VL)
 Q %VL
 ;
TMP S TMP=$$^W4MAIN("TMPMC")
 Q
