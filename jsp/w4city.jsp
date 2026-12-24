
<!-- -------------------- w4city.jsp --------------->

function CloseCity()
{
  //alert("CloseCity")
  GetId("divcity").style.visibility="hidden"
}

function KeyPressCity(ev,el,Left,Top)
{
  var cd=0
  if (ev.keyCode ) cd=ev.keyCode
  else if ( ev.which ) cd = ev.which  
  //alert("cd="+cd)
  var i,vltr,eltd,vl,chr
  chr=""
  if ( cd == 32 || (cd > 64 && cd < 123) || (cd >1487) )
  {
   chr=String.fromCharCode(cd)
  }
  vl=el.value+chr
  if ( cd == 8 ) vl=vl.substr(0,vl.length-1)
  //alert("vl="+vl)
  var t=GetId("tblcity")

  for ( i=1 ; i< t.rows.length ; i++ )
  {
    eltd=GetId("ct"+i)
    eltr=GetId("ctr"+i)
    vltd=eltd.innerHTML
    if ( vl !== vltd.substr(0,vl.length) ) 
     { eltr.style.display="none" }
    else
     { eltr.style.display="" }
  }

  var div=GetId("divcity")
  if ( typeof Left=='undefined' ) Left="50%"
  if ( typeof Top=='undefined' ) Top="250px"
  div.style.top=Top
  div.style.left=Left
  div.style.height="<m:out expr='$$^W4KF(400)'/>px" 
  div.style.width="<m:out expr='$$^W4KF(250)'/>px" 
  div.style.backgroundColor="white"
  div.style.zIndex=200
  //alert("div="+div)
  div.style.visibility="visible"
}


