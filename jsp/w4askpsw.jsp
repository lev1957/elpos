
function AskPsw(lvl,Left,Top,Width)
{
 if ( typeof lvl== 'undefined' ) lvl=2

 var wd,hg
 wd=InnerWidth(self)
 hg=InnerHeight(self)
 var wdp=<m:out expr='$$^W4KF(300,1)' />

 if ( typeof Left== 'undefined' ) { Left=(wd-wdp)/2 }
 if ( typeof Top== 'undefined' ) { Top=0.2*hg }
 if ( typeof Width== 'undefined' ) { Width=wdp+'px' }

 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL="+lvl
 fr.src=to
 //alert("src="+fr.src)
 fr.style.left=Left
 fr.style.width=Width
 fr.style.height="520px"
 //alert("hg="+hg)
 fr.style.top=Top
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}


