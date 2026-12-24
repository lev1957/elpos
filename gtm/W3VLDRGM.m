W3VLDRGM ; [ 05.11.15 11:44 ] [ 08.01.14 22:44 ] [ 04.05.08 18:29 ]
 W "function ValidateRG()",!
 W "{ var a;",!
 W " var fld;",!
 W " var fl;",!
 F I="CODE","PSW","EMAIL","FAX" D
 .W " var "_I_"=ClearFld('"_I_"');",!
 ;;W " alert ('PSW1='+PSW)",!
 W " if (PSW.indexOf(""~"")>-1) { PSW=Parse(PSW,""~"",2,2) ;}",!
 ;;W " alert ('PSW2='+PSW)",!
 W !
 W " if (BDIKA('CODE','USERCODE','1-11','N-M')===false) {return false;}",!
 ;;W " if (BDIKA('PSW','PASSWORD','4-10','-M')===false) {return false;}",!
 W " if (BDIKA('EMAIL','EMAIL','7','EM-M')===false) {return false;}",!
 ;;W " alert('W3VLDRGM-3')",!
 W " if (BDIKA('FAX','FAX','7','TEL')===false) {return false;}",!
 ;;W " alert('W3VLDRGM-4')",!
 W !
 W " if (ValidateHD() === false) { return false; }",!
 W !
 W "return true;",!
 W "}",!
 Q
SUBMIT ;
 W "<input type=""submit"" value="""_$$^%W1DICT("SUBMIT")_""" style=""color:green"" />",!
 Q
