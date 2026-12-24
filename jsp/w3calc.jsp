var calcwin

function BOCalc(Left,Top,SMALL)
{
 noIfrHide=0;
 if ( typeof SMALL == 'undefined' ) SMALL=0
 if ( typeof Left == 'undefined' ) Left='250px'
 if ( typeof Top == 'undefined' ) Top='40px'
 if ( Left == '' ) Left='250px'
 if ( Top == '' ) Top='10px'

 var to="w4kb.jsp?JB=<m:out expr='$G(JB)' />&CALC=1&NOBACK=1&SMALL="+SMALL
 if ( SMALL== '1' ) to=to+"&MAXL=18"
 else { to=to+"&MAXL=12" }

 var wd="400"
 if ( Small() ) wd="550"

 hg="600"
 
 if ( SMALL == '1' )
 { 
  wd="300"
  hg="550"
 }

 if ( +TabletValue() == 2 && wd.indexOf("%") == -1 )
 {
   wd=+wd*2
 }
 if ( +TabletValue() == 2 )
 {
   hg=1700 //+hg*2
   Left="100"
 }
  wd=wd+"px"
  hg=hg+"px"
  //alert("hg="+hg+"  wd="+wd )
  calcwin=dhtmlwindow.open('calc', 'iframe', to,'Calculator','width='+wd+',height='+hg+',left='+Left+',top='+Top+',resize=0,scrolling=1','recal');
}




