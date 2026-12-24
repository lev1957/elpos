W3KAKA1 ; [ 21.02.23 13:57 ] [ 
 S FLIN="/tmp/PK1"
 S FLOU="/tmp/PK1OU"
 O FLIN:(WRITE:NEWVERSION:REWIND)
 U FLIN
 W "{",!
 W """terminal"": ""0882577012"",",!
 W """user"": ""damkatest"",",!
 W """password"": ""Y7sOiTur"",",!
 W """ActionType"": ""J4"",",!
 W """Currency"": ""1"",",!
 W """Total"": ""30000"",",!
 W """CancelURL"": ""https://www.2order.org/mumps-examples/jsp/w3pay.jsp?JB=380867383&ORD=380867383&CODE=086881815&FIRST=1"",",!
 W """ErrorURL"": ""https://www.2order.org/mumps-examples/jsp/w3pay.jsp?JB=380867383&ORD=380867383&CODE=086881815&FIRST=1"",",!
 W """GoodURL"": ""https://www.2order.org/mumps-examples/jsp/w3pay.jsp?JB=380867383&ORD=380867383&CODE=086881815&FIRST=1"",",!
 W """PlaceholderCaptions"": ""False"",",!
 W """ShowBrandLogo"": ""False"",",!
 W """TakeIshurPopUp"": ""False"",",!
 W """SupportedCards"": {",!
  W """Amex"": ""True"",",!
  W """Diners"": ""True"",",!
  W " ""Isra"": ""True"",",!
  W " ""Master"": ""True"",",!
  W """Visa"": ""True""",!
 W "}",!
 W "}",!
 C FLIN
 S URL="https://gateway20.pelecard.biz/PaymentGW/init"
 S CMD="curl -X POST """_URL_""" -H ""Content-Type:application/json"" -d@"_FLIN_" > "_FLOU
 S IND=$O(^PKCMD(999999),-1)+1
 S ^PKCMD(IND)=CMD
 ZSY CMD
 W "CMD="_CMD,!
 W !
 W "ZSY="_$ZSY,!
 W !
 O FLOU:(REWIND:READONLY)
 U FLOU R A U 0 W A,!
 C FLOU
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
