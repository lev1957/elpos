W4SHVDMP(TRDATE,REFID) ; [ 07.03.17 11:22 ] [ 12.09.13 13:00 ] [ 05.11.12 09:57 ] 
 N (JB,%REM,%ARG,TRDATE,REFID,ER,ER1)
 D PUT^%W3DEB("W4SHVDMP","TRDATE=TRDATE & REFID=REFID")
 S MASOF=@$$^W4PRM@("ASH","MASOF")
 S USERNAME=@$$^W4PRM@("ASH","USERNAME")
 S PASSWORD=@$$^W4PRM@("ASH","PASSWORD")
 S FUNC="GetDepositMoreInformation"
 S FILE=@$$^W4PRM@("ASH","PATHINTIN")_"dump"_$$^W4MYDVN
 S POST=FILE
 D ^%L1TS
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
 W "   <GetDepositMoreInformation xmlns=""http://shva.co.il/xmlwebservices/"">",!
 ;
 W "     <MerchantNumber>"_MASOF_"</MerchantNumber>",!
 W "     <UserName>"_USERNAME_"</UserName>",!
 W "     <Password>"_PASSWORD_"</Password>",!
 W "     <TransmitDate_yyyyMMdd>"_TRDATE_"</TransmitDate_yyyyMMdd>",!
 W "     <ReferenceNumber>"_REFID_"</ReferenceNumber>",!
 W "   </GetDepositMoreInformation>",!
 W " </soap:Body>",!
 W "</soap:Envelope>",!
 C FILE
 ;
 D GL S RES=-9
 D CON(FUNC,POST) I ER G END
 S TAGRES="GetDepositMoreInformationResult"
 S ER=0,ER1=""
 N I F I=1:1 Q:'$D(@GL@(I))  I $G(@GL@(I))[TAGRES D  Q:ER
 .S ER=$$GETVL($G(^(I)),TAGRES)
 ;
END Q
 ;
 ;
GETVL(A,EL) ;
 S ZN=$P(A,"<"_EL_">",2)
 S ZN=$P(ZN,"</"_EL_">")
 Q $$SPA^%L1FRM(ZN)
 ;
CON(FUNC,POST) ;
 D ^W4DMPCON(FUNC,POST)
 Q
 ;
GL D GL^W4DMPCON
 Q
 
