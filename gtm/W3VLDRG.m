W3VLDRG ; [ 08.01.14 22:32 ] [ 29.05.11 20:16 ] [ 16.12.07 22:33 ]
 W "function ValidateRG()",!
 W "{ var a;",!
 W " var fld;",!
 W " var fl;",!
 F I="CODE","PSW","EMAIL" D
 .W " var "_I_"=ClearFld('"_I_"');",!
 ;
 I '$$^W4SMALL F I="FAX" D
 .W " var "_I_"=ClearFld('"_I_"');",!
 ;
 W " if (PSW.indexOf(""~"")>-1) { PSW=Parse(PSW,""~"",2,2) ;}",!
 ;;W " alert ('PSW2='+PSW)",!
 W !
 W " if (BDIKA('CODE','USERCODE','4-11','N-M')===false) {return false;}",!
 ;;W " alert('W3VLDRG-1')",!
 W " if (BDIKA('PSW','PASSWORD','4-10','-M')===false) {return false;}",!
 ;;W " alert('W3VLDRG-2')",!
 W " if (BDIKA('EMAIL','EMAIL','7','EM-M')===false) {return false;}",!
 ;;W " alert('W3VLDRG-3')",!
 I '$$^W4SMALL W " if (BDIKA('FAX','FAX','7','TEL')===false) {return false;}",!
 ;;W " alert('W3VLDRG-4')",!
 W !
 W " if (ValidateHD() === false) { return false; }",!
 ;;W " alert('W3VLDRG-5')",!
 W !
 W "return true;",!
 W "}",!
 Q
SUBMIT ;
 W "<input type=""submit"" value="""_$$^%W1DICT("SUBMIT")_""" style=""color:green"" />",!
 Q
