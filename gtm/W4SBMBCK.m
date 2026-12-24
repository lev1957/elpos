W4SBMBCK(PROC,SBM,PRN) ; [ 07.02.25 07:32 ] [ 24.04.24 13:50 ] [ 29.05.23 16:55 ] 
 I $G(PROC)="" S PROC="Submit()"
 I $G(SBM)="" S SBM="SUBMIT"
 ;
 W "<table dir="""_$$^%W1DIR_""" >",!
  W "<tr>"
   W "<td>"
    D BTN(SBM,PROC,"green")
   W "</td>"
   W "<td>&nbsp;</td>"
   ;
   I $G(PRN) D
   .W "<td>"
   .D BTN("PRINT","Print()","blue")
   .W "</td>",!
   .W "<td>&nbsp;</td>"
   ;
   W "<td>"
   D BTN("BACK","Back()","red")
   W "</td>",!
  W "</tr>",!
 W "</table>",!
 Q
 ;
BTN(VL,PROC,COLOR) ;
 N SZ S SZ=18
 I $$GETP^%W1PRM("W4BO") S SZ=12
 I $G(W4SBMBCK("SZ")) S SZ=W4SBMBCK("SZ")
 D ^W4BTN(VL,$G(PROC),$G(COLOR),,SZ)
 Q
 ;
 
 
 
 
 
 
 
