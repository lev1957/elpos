function ClickMyCheck()
{
 if ( typeof pr == 'undefined' ) pr=""
 if ( typeof prc == 'undefined' ) prc=""

 noIfrHide=0;
 var fr=GetId("ifr",parent.tfr)
 var to="w4kb.jsp?JB="+GetJB()+"&HEAD=MYCHCODE&MAXL=15"
 //alert("to="+to)
 if ( prc !=="" ) to=to+"&VL="+prc
 fr.src=to
 //alert("src="+fr.src)
 fr.style.left="210px"
 fr.style.width="280px"
 fr.style.height="520px"
 fr.style.top="20px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}



