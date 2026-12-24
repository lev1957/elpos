var calcwin

function BOSearch(Left,Top,SMALL)
{
 noIfrHide=0;
 if ( typeof SMALL == 'undefined' ) SMALL=0
 if ( typeof Top == 'undefined' ) Top=WindowTop(self)+40
 if ( Top == '' ) Top=WindowTop(self)+40
 Top=Top+"px"

 var iwd=InnerWidth(self)
 if ( typeof Left == 'undefined' ) Left=(iwd*0.6)+"px"

 var kf=0.6
 <m:if expr='$$1024^W4WDSCR' >
  kf=0.5
 </m:if>

 if ( Left == '' ) Left=(iwd*kf)+"px"

 if ( +TabletValue() == 1 )
 {
   var Left=iwd-360
 }

 //alert("Left="+Left)
 var to="w4searchbox.jsp?JB=<m:out expr='$G(JB)' />"

 var wd="400"
 <m:if expr='$$1024^W4WDSCR' >
  wd="480"
 </m:if>

 hg="40"
 
  wd=wd+"px"
  hg=hg+"px"
  //alert("hg="+hg+"  wd="+wd )
  calcwin=dhtmlwindow.open('calc', 'iframe', to,'Find','width='+wd+',height='+hg+',left='+Left+',top='+Top+',resize=0,scrolling=1','recal');
  calcwin.style.position="fixed"
  calcwin.style.zIndex=1000
}




