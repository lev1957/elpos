var prm
var infowindow2 
var i=0
var next=-1
var ltln

while ( next !=="" )
{
  prm="w4infownd;"+i
  next=<m:serverExec expr='N A S PRM=$$^W4PRMSRV(PRM) S A=$$NEXT^W4PLGN(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  //alert("next="+next)
  if ( next == "<PUSTO>" ) { next="" ; break }
  if ( next == "NOK>" ) continue
  i=i+1
  infowindow2 = new google.maps.InfoWindow({
    content: i+""
  });
  eval("infowindow2.setPosition("+next+")")
  infowindow2.open(map)
  
}


