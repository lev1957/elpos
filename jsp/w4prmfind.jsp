function Find(idel,idto,glb,k)
{
 //alert("idel="+idel)
 if ( typeof glb == 'undefined' )
 { 
  glb = "PAR" 
  if ( idel == "LKH" ) glb="LKH"
 }

 noIfrHide=0;
 var elv=GetVl(idel)
 //if (elv == '' ) { return }

 var fr=document.getElementById("ifr")
 if ( glb == "PAR" )
  {
   var to="w4finditem.jsp?JB="+GetJB()+"&FIND="+U2L(elv)+"&ID="+idel
  }
 else if ( glb == "LKH" )
  {
   var to="w4find.jsp?JB="+GetJB()+"&FIND="+U2L(elv)+"&GL=LKH&ID="+idel
  }
 else
  {
   var to="w4spfind.jsp?JB="+GetJB()+"&FIND="+ClWeb(U2L(elv))+"&ID="+idel+"&IDTO="+idto+"&GLB="+glb+"&K="+k
  }
  
 //alert("to="+to)

 fr.src=to

 fr.style.left="20px"
 fr.style.width="550px"
 fr.style.height="600px"
 fr.style.top="150px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}


















































































































































































