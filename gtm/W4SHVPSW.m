W4SHVPSW(NEWPASSWORD) ; [ 17.10.16 14:28 ] [ 13.09.16 12:08 ] [ 12.08.11 08:38 ] 
 N (JB,%REM,NEWPASSWORD)
 S FILE=@$$^W4PRM@("ASH","PATHINTIN")_"psw"_$$^W4MYDVN ;JB
 S POST="@"_FILE
 D ^%L1TS
 ;
 S MASOF=$G(@$$^W4PRM@("ASH","MASOF")) I MASOF="" Q -1
 S USERNAME=$G(@$$^W4PRM@("ASH","USERNAME")) I USERNAME="" Q -2
 S OLDPASSWORD=$G(@$$^W4PRM@("ASH","PASSWORD")) I OLDPASSWORD?.P Q -3
 I $G(NEWPASSWORD)?.P Q -4
 I NEWPASSWORD?1N.N Q -5
 I $L(NEWPASSWORD)<6 Q -6
 I NEWPASSWORD=OLDPASSWORD Q -7
 ;
 C FILE:(DELETE)
 O FILE:(NEWVERSION)
 U FILE
 W "<?xml version=""1.0"" encoding=""utf-8""?>",!
 ;
 ;W "<soap:Envelope xmlns:xsi=""http://www.w3.org/2001/XMLSchema-instance"""
 ;W " xmlns:xsd=""http://www.w3.org/2001/XMLSchema"""
 ;W " xmlns:soap=""http://schemas.xmlsoap.org/soap/envelope/"">",!
 ;
 W "<soap:Envelope xmlns:soap=""http://schemas.xmlsoap.org/soap/envelope/"""
 W " xmlns:xsi=""http://www.w3.org/2001/XMLSchema-instance"""
 W " xmlns:xsd=""http://www.w3.org/2001/XMLSchema"">",!
 ;
 W " <soap:Body>",!
 ;
 W "   <ChangePassword xmlns=""http://shva.co.il/xmlwebservices/"">",!
 ;
 W "     <MerchantNumber>"_MASOF_"</MerchantNumber>",!
 W "     <UserName>"_USERNAME_"</UserName>",!
 W "     <Password>"_OLDPASSWORD_"</Password>",!
 W "     <NewPassword>"_NEWPASSWORD_"</NewPassword>",!
 W "   </ChangePassword>",!
 W " </soap:Body>",!
 W "</soap:Envelope>",!
 C FILE
 ;
 D INIT^W4SHV("ChangePassword") ; --> HEADER,HEADER1,URL
 S CMD="curl -s "_$$^W4IHTPPS_" -H "_HEADER_" -H "_HEADER1_" -d "_POST_" "_URL
 S CMD=CMD_" | xmllint --format - "
 ;;S ^CMD=CMD
 ;
 S CON="SHVA"
 O CON:(COMMAND=CMD:READONLY)::"PIPE"
 U CON S I=0
 S RES=-9
 D
 .S GL="^[$$^W3MAIN]TMPSHV(JB)"
 .N NOM S NOM=$O(@GL@(999999),-1)+1
 .F  R A Q:$ZEOF  D
 ..S I=I+1,@GL@(NOM,I)=$TR(A,TSS,TS0)
 ..I A["ChangePasswordResult" D
 ...S RES=$$GETVL(A,"ChangePasswordResult")
 ;
 C CON
 I RES=0 S @$$^W4PRM@("ASH","PASSWORD")=NEWPASSWORD
 Q RES
 ;
GETVL(A,EL) ;
 S ZN=$P(A,"<"_EL_">",2)
 S ZN=$P(ZN,"</"_EL_">")
 Q $$SPA^%L1FRM(ZN)
 
 
 
