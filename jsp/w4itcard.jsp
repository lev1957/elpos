

function ShowItemCard(cd,ifr,wnd,dop,sz)
{
 if ( typeof cd == 'undefined' ) cd=""
 if ( typeof sz == 'undefined' ) sz=96
 if ( typeof dop == 'undefined' ) dop=""
 if ( typeof ifr == 'undefined' ) ifr="ifr"
 if ( typeof wnd == 'undefined' ) wnd=self

 cd=cd.replace(/\?/g,"")

 var to="w4mlprt.jsp?JB="+GetJB()+"&CODE="+cd+"&FIRST=1"+dop
 //alert("to="+to)
 CallIfr(to,ifr,wnd,10,sz+"%",sz+"%" )
 
}

function CompressCd(tbid)
{
  var tb=GetId(tbid)
  if ( tb == null && tb == undefined ) return

  var i,el
  var thcd=GetId("thcd")
  if ( thcd !==null && thcd !== undefined )
  {
   thcd.innerHTML=""
  }

  for ( i=1 ; i< tb.rows.length ; i++ )
  {
    el=GetId("tdcd"+i)
    if ( el !== null && el !== undefined ) el.innerHTML=""
  }
}


