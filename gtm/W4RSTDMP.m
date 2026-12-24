W4CRTRN ; [ 24.07.11 16:51 ] [ 25.10.09 11:10 ] [ 20.08.09 11:49 ]
 N (JB,%ARG,%REM)
 N FL
 S FL=$G(@$$^W4PRM@("ASH","PATHTRAN"))_"tran"_JB
 C FL:DELETE
 O FL:(WRITE:NEWVERSION:REWIND)
 U FL
 W "<?xml version=""1.0"" encoding=""utf-8""?>",!
 ;
 W "<soap:Envelope xmlns:xsi=""http://www.w3.org/2001/XMLSchema-instance"""
 W " xmlns:xsd=""http://www.w3.org/2001/XMLSchema"""
 W " xmlns:soap=""http://schemas.xmlsoap.org/soap/envelope/"">",!
 ;
 W " <soap:Body>",!
 W "   <DepositTransactionsEx xmlns=""http://shva.co.il/xmlwebservices/"">",!
 W "       <MerchantNumber>"_$G(@$$^W4PRM@("ASH","MASOF"))_"</MerchantNumber>",!
 W "         <UserName>"_$G(@$$^W4PRM@("ASH","USERNAME"))_"</UserName>",!
 W "         <Password>"_$G(@$$^W4PRM@("ASH","PASSWORD"))_"</Password>",!
 ;
 N I
 S TRANW=$$^W4GL("W4TRAN")
 W "<TransArr>",!
 F I=1:1 Q:'$D(@TRANW@(901,I))  D
 .N A S A=$G(^(I))
 .W "<string>"_A_"</string>",!
 W "</TransArr>",!
 ;
 W "   </DepositTransactionsEx>",!
 W "  </soap:Body>",!
 W "</soap:Envelope>",!
 ;
 C FL
 ;
 ;;W "<div align=""center"" dir="""_$$^%W1DIR_""" ><span style="""_$$FONTFM^W3CSS_""">"_$$^%W1DICT("WAIT")_"</span></div>",!
 S TRRES=$$^W4SHVTRN
 I TRRES D  ;-- ERROR
 .W "<div align=""center""><br /><br /><br />",!
 .W "<div dir="""_$$^%W1DIR_""" style=""top:200px;width:400px;border:2px solid black;background-color:yellow;color:black;font-weight:bold;font-size:"_$$^W3FSZ(14)_";"_$$FONTFM^W3CSS_""">",!
 .N ERRCD S ERRCD=+TRRES
 .W "<br /><br />"_$$^%W1DICT("ERROR")_" "_ERRCD_"<br /><br />",!
 .W $$H2U^%L1FRM($G(^[$$^W3MAIN]W4SHVER($$COUNTRY^W3PRM,ERRCD))),!
 .W "<br /><br />",!
 .W "</div>",!
 .W "<br /><br >",!
 .D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red",",,,60")
 .W "</div>",!
 Q:TRRES
 ;
 K @TRANW
 K @$$^W4GL("TRAN")
 ;
 L +@$$^W4GL("DUMP"):2
 S IND=$O(@$$^W4GL("DUMP")@(999999),-1)+1
 S DAT=$ZD($H,"DD/MM/YEAR")
 S TIME=$ZD($H,"24:60")
 S HOV=$P(TRRES,"~",4)
 S ZHT=$P(TRRES,"~",3)
 S ASM=$P(TRRES,"~",2)
 S TN=$P(TRRES,"~",5)
 ;
 S @$$^W4GL("DUMP")@(IND)=(HOV-ZHT)_"|"_ZHT_"|"_HOV_"|"_TN_"|"_ASM_"|"_TIME_"|"_DAT
 S IND1=+$H_$P($H,",",2)_1
 S @$$^W4GL("DUMP1")@(IND1)=IND
 L -@$$^W4GL("DUMP")
 ;
 W "<div align=""center"">",!
 W "<br /><br />",!
 W "<span style=""font-size:"_$$^W3FSZ(18)_";color:green;"_$$FONTFM^W3CSS_""">"
 W $$^%W1DICT("SENDINGSUCCESSFULL"),!
 W "</span>",!
 W "<br /><br />",!
 ;
 W "<table dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" cellpadding=""5"" >",!
 W "<tr style=""background-color:"_$$BGCOLOR^W4CSS_";color:white;font-size:"_$$^W3FSZ(12)_""">",!
 W " <th>"_$$^%W1DICT("DATE")_"</th>",!
 W " <th>"_$$^%W1DICT("TIME")_"</th>",!
 W " <th>"_$$^%W1DICT("AUTHNO")_"</th>",!
 W " <th>"_$$^%W1DICT("HOVA")_"</th>",!
 W " <th>"_$$^%W1DICT("ZHUT")_"</th>",!
 W " <th>"_$$^%W1DICT("NETO")_"</th>",!
 W "</tr>",!
 ;
 W "<tr style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold"">",!
 W " <td align=""center"">"_DAT_"</td>",!
 W " <td align=""center"">"_TIME_"</td>",!
 W " <td>"_ASM_"</td>",!
 W " <td>"_$J(HOV,2,2)_"</td>",!
 W " <td>"_$J(ZHT,2,2)_"</td>",!
 W " <td>"_$J(HOV-ZHT,2,2)_"</td>",!
 W "</tr>",!
 W "</table>",!
 W "<br /><br >",!
 W " <div id=""divbut"" align=""center"">",!
 W "<table dir="""_$$^%W1DIR_""" "
 W " <tr>",!
 W "  <td>"
 D ROUNDBUT^%W1JS("Print",$$^%W1DICT("PRINT"),"Print()","color:green",",,,60")
 W "  </td>",!
 W "  <td>&nbsp;</td>",!
 W "  <td>"
 D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red",",,,60")
 W "  </td>",!
 W " </tr>",!
 W "</table>",!
 W " </div>",!
 W "</div>",!
 W "</div>",!
 Q
