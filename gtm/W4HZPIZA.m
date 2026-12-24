W4HZPIZA ; [ 11.04.17 09:19 ] [ 22.06.14 09:46 ] [ 12.06.14 15:35 ] [
 S SELPAR=0
 W "<td>"
 W " <table dir=""LTR"">",!
 W "  <tr id=""pizza"_I_""">",!
 N QNPIZZA S QNPIZZA=$$QN(I)
 N CHC N J F J=1:1:4 I $E(QNPIZZA,J)="+" S CHC(J)="c",SELPAR=1
 I $D(CHC(1)),$D(CHC(2)),$D(CHC(3)),$D(CHC(4)) S CHC(5)="c"
 F J=1:1:5 D
 .N TDID S TDID="pizza"_I_"img"_J
 .W " <td id="""_TDID_""">"
 . W " <img src=""w4pizza"_J_$G(CHC(J))_".jpg"" "
 . W "  onClick=""ClickPizza('"_TDID_"',"_J_",'"_$G(CHC(J))_"',"_+BGA_","_+PRA_")"" />"
 .W "</td>",!
 W "  </tr>",!
 W " </table>",!
 W "</td>",!
 Q
 ;
HALF ;
 S SELPAR=0
 W "<td>"
 W " <table dir=""LTR"">",!
 W "  <tr id=""pizza"_I_""">",!
 N QNPIZZA S QNPIZZA=$$QN(I)
 N CHC,J
 F J=1:1:2 I $E(QNPIZZA,J)="+" S CHC(J)="c",SELPAR=1
 I $D(CHC(1)),$D(CHC(2)) S CHC(3)="c"
 N SMB
 F J=1:1:3 D
 .N TDID S TDID="pizza"_I_"img"_J
 .W " <td id="""_TDID_""">"
 . S SMB=$S(J=1:"l",J=2:"r",1:5)
 . W " <img src=""w4pizzah"_SMB_$G(CHC(J))_".jpg"" "
 . W "  onClick=""ClickPizza('"_TDID_"',"_J_",'"_$G(CHC(J))_"',"_+BGA_","_+PRA_")"" />"
 .W "</td>",!
 W "  </tr>",!
 W " </table>",!
 W "</td>",!
 Q
 ;
QN(I) ;
 N TMPTF S TMPTF=$$^W4MAIN("TMPTF")
 N UR S UR=$$UR^W4MENU
 Q $G(@TMPTF@(UR,"QN"))
 ;
SETPIZZA(PRM) ;
 N PRZ,LN,COL,ST
 S PRZ=$P(PRM,";",2)
 S PRM=$P(PRM,";")
 S LN=+$P(PRM,"pizza",2)
 S COL=+$P(PRM,"img",2)
 S ST=$$QN(LN)
 S $E(ST,COL)=$S(PRZ="c":"-",1:"+")
 I COL=5,PRZ="" S ST="++++"
 I COL=5,PRZ="c" S ST="----"
 D SETQN(LN,ST)
 Q $$QNPIZZA(ST)
 ;
SETQN(NOM,ST) ;
 N TMPTF S TMPTF=$$^W4MAIN("TMPTF")
 N UR S UR=$$UR^W4MENU
 S @TMPTF@(UR,"QN")=ST
 Q
 ;
QNPIZZA(QN) ;
 N QNPIZZA S QNPIZZA=0
 N J F J=1:1:4 I $E(QN,J)="+" S QNPIZZA=QNPIZZA+1
 Q QNPIZZA
 
