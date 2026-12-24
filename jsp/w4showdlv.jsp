<!DOCTYPE html>
<html>

<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(JB)=0' >
 <m:setSessionId expr='$$^%W1SsID("W4SHOWDLV")' />
</m:if>

<m:exec expr='D PUT^%W1PRM("NMAP",1)' />

<head>

<script>

var t
function OnLoad() 
{
  t=setTimeout("self.location.reload()",30000)
}
 
</script>
</head>

<body onLoad="OnLoad()" >

<div id="hd" style="position:absolute;top:1px;left:0;width:83%;height:60px" dir="<m:out expr='$$^%W1DIR' />" >
</div>

<div id="map" style="position:absolute;top:62px;left:0;width:100%;height:600px"></div>
 
<script>

<%@ include file="w1prcg.jsp" %>
<%@ include file="w4map.jsp" %>

var arrm = new Array()
var arrim = new Array()

function myMap() {
   //alert("zoom=<m:out expr='$$ZOOM^W4PLGN(1)' />  maplat=<m:out expr='$$MAPLAT^W4PLGN(1)' /> maplng=<m:out expr='$$MAPLNG^W4PLGN(1)' />")
   <m:if expr='$$ZOOM^W4PLGN(1)<10'>
    MsgA("MAPZOOMWRONG")
    return
   </m:if>

   var map = new google.maps.Map(document.getElementById('map'), {
   zoom: <m:out expr='$$ZOOM^W4PLGN(1)'/> ,
   center: {lat: <m:out expr='$$MAPLAT^W4PLGN(1)' /> , lng: <m:out expr='$$MAPLNG^W4PLGN(1)' /> }
  });
  
  google.maps.event.addListener(map,'zoom_changed', function() {
    var zoomLevel=map.getZoom();
    var prm="w4crplgn.myMap;"+zoomLevel
    //alert("prm="+prm)
    var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("ZOOM",PRM) W 1' varName='PRM' varValue='prm' />
  })

  ShowMap(map,1)
 
}

function ShowMap(map,nmap)
{
  if ( map == null || map == undefined ) return
  if ( typeof nmap == 'undefined' ) nmap=GetVl("selmap")
  //alert("ShowMap.nmap="+nmap+"  map="+map)
  if ( +nmap == 0 ) return

  var a,prm

  //---------  Show markers ----------------
  ShowMarkers(map)

}  

function Exit()
{
  BackHref("HRFSRV")
}

</script>

<script async defer
 src="<m:out expr='$$^W4GGLKEY' />"
>
</script>

</body>
</m:session>
</html>




