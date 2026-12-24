W3ITCLR ; [ 21.07.12 11:27 ] [ 31.07.11 06:55 ] [ 30.07.11 11:07 ]
 N (JB,%ARG,%REM)
 S STEPC=13056 ;51
 ;
 S BT(1)="000000"
 S BT(2)="A0A0A0"
 S BT(3)="D32F14"
 S BT(4)="FF0000"
 S BT(5)="0000FF"
 S BT(6)="FF00FF"
 ;
 S BL(1)="DDFFDD"
 S BL(2)="E5E5E5"
 S BL(3)="FFD8D8"
 S BL(4)="FFF6D6"
 S BL(5)="D1FFFF"
 S BL(6)="FFE8FB"
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
 ;
 W "<table dir="""_$$^%W1DIR_""">",!
 W " <tr>",!
 W "  <td>",!
 W "  </td>",!
 W "  <td id=""preview"" style=""border:solid 1px;font-weight:bold"
 I $L($G(%ARG("BG"))) W ";background-color:"_%ARG("BG")
 I $L($G(%ARG("FG"))) W ";color:"_%ARG("FG")
 W """>&nbsp;",!
 W "PREVIEW&nbsp;"
 W "  </td>",!
 W "  <td>&nbsp;</td>",!
 W "  <td>",!
    D SUBMIT
 W "  </td>",!
 W "  <td>",!
    D CANCEL
 W "  </td>",!
 W " </tr>",!
 W "</table>",!
 W "<br>",!
 ;
 W "<table>"
 W " <tr>"
 W "  <td>"
   D TBLCLR("BG")
 W "  </td>",!
 W "  <td>&nbsp;</td>",!
 W "  <td>",!
   D TBLCLR("FG")
 W "  </td>",!
 W " </tr>",!
 W "</table>",!
 ;
 Q
 ;
 ;
TBLCLR(PRM) ;
 N LJ,LI,KOT
 S LJ=7,LI=$O(BT(99),-1)
 I PRM="BG" S KOT=$$^%W1DICT("BACKGROUNDCOLOR")
 I PRM="FG" S KOT=$$^%W1DICT("FOREGROUNDCOLOR")
 ;
 W "<table border=""1"" cellpadding=""0"" cellspacing=""0"" dir=""LTR"">",!
 W "<caption>"_KOT_"</cabtion>",!
  F I=1:1:LI D
  .W "<tr>"
  .S B=BT(I)
  .F J=1:1:LJ D
  ..S BH=$E(B,$L(B)-5,$L(B))
  ..W "<td id=""id"_BH_""" style=""background-color:#"_BH_";cursor:pointer"""
  ..;;I BH=$G(%ARG("CUR")) W ";border:ridge"
  ..W """"
  ..W " onClick=""ChoiceColor('"_BH_"','"_PRM_"')"" "
  ..W ">&nbsp;&nbsp;&nbsp;&nbsp;</td>",!
  ..S B=$S(J<(LJ-1):$$FUNC^%DH($$HD(B)+STEPC),1:BL(I))
  ..I I=LI,J=(LJ-1) S B="FFFFFF"
  ..I I=LI,J=(LJ-2) S B="FFE8FB"
  .W "</tr>",!
 W "</table>",!
 Q
 ;
HD(N) Q $$FUNC^%HD(N)
 ;
SUBMIT ;
  D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMIT"),"Submit()","color:green")
 Q
 ;
CANCEL ;
  D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red")
 Q
