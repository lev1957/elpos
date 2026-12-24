W3VLDMSD ; [ 12.02.25 14:04 ] [ 23.06.08 15:06 ] [ 28.04.08 19:35 ] 
 ;
 D ^%W1JS
 D TBLSEL^%W1JS
 ;
 W "</script>",!
 W "<script>",!
 W "function ValidateHD()",!
 W "{ var a; ",!
 F I="NMB","PELE","NAME","STREET","CITY","HOME" D
 .W " var "_I_"=ClearFld('"_I_"');",!
 W !
 W " if (BDIKA('NMB','PHONE',7,'TEL-M')===false) {return false;}",!
 W " if (BDIKA('PELE','PELE',10,'TEL')===false) {return false;}",!
 W " if (BDIKA('NAME','NAME',2,'TX-M')===false) {return false;}",!
 W " if (CITY !== 'TAKEAWAY') ",!
 W "  {",!
 ;;W "    if (BDIKA('STREET','STREET',2,'-M')===false) {return false;}",! ; -- 12/02/25
 W "    if (BDIKA('HOME','HOME','1-5','NA-M')===false) {return false;}",!
 W "    if (BDIKA('CITY','CITY',2,'TX-M')===false) {return false;}",!
 W "  }",!
 W !
 W "return true",!
 W "}",!
 W !
 Q
 
