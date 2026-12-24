W4SHV ; [ 03.05.18 11:58 ] [ 17.10.16 14:27 ] [ 04.11.12 07:53 ] 
INIT(FUNC) ;
 S HEADER="""Content-Type:text/xml"""
 S HEADER1="""SOAPAction:http://shva.co.il/xmlwebservices/"_FUNC_""""
 S URL="https://www.shva-online.co.il/ash/test/abscheck/absrequest.asmx"
 I $$PRM^W4STRINW("MASOF")'["0962305" D
 .S URL="https://www.shva-online.co.il/ash/abscheck/absrequest.asmx"
 Q
 ;
INTIN(STAM) ;
 Q $$DIR_"intin"_$$^W4MYDVN
 ;
DIR(STAM) N DIR S DIR=$$PRM^W4STRINW("PATHINTIN")
 I $E(DIR,$L(DIR))'="/" S DIR=DIR_"/"
 Q DIR
 ;
INDT(ASM) ;
 N IND
 S IND=$G(@$$^W4GL("TRANL")@("ASM",ASM))
 Q $P(IND,"^",2)
 
 
