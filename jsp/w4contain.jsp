<!DOCTYPE html> ; [ 01.08.17 18:21 ] [ 
<html>

<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(JB)=0' >
 <m:setSessionId expr='$$^%W1SsID("W4PLGN")' />
</m:if>

<m:if expr='$G(%ARG("FIRST"))'>
 <m:exec expr='D INIT^W4PLGN' />
</m:if>

<head>
 <style>
  td {
  <m:out expr='$$RAD^W3CSM' />
 }
 </style>

 <script>
 function OnLoad() 
 {
 }
 </script>
</head>

<body onLoad="OnLoad()" >

<div id="map" style="width:100%;height:650px"></div>

<div id="divbut">
  <m:exec expr='D DIVBUT^W4MAP' />
</div>

<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w4map.jsp" %>

var arrm = new Array()
var arrim = new Array()

function myMap() {
  var map = CreateMap("map",MapZoom())
  setCookie("MAP"+GetJB(),map,1)

  var a,prm

  //---------  Show markers ----------------
  ShowMarkers(map)

  //------- Paint Polygons ------
  var np='<m:out expr='$G(%ARG("NP"))' />'
  var func='<m:out expr='$G(%ARG("FUNC"))' />'

  if ( isNaN(np) || np == '' )
  { 
   np="ALL"
  }
   
  ShowPolygons(map,np,'L') 

 //--------------  Add listener
 google.maps.event.addListener(map, "click", function(event) {
    
  var lt = event.latLng.lat();
  var lg = event.latLng.lng();
 //alert( lt + ', ' + lg );

 var prm="w4crplgn.addListener"
 var plgnqn=PlgnQn() 
 //alert("plgnqn="+plgnqn)
 var prm,a,plgn
 var ok=false

 for ( ii=1 ; ii < (plgnqn+1) ;  ii++)
 {   
   prm="w4contain;"+ii
   a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$GET^W4PLGN($$GLPLGNBG^W4PLGN_PRM_")")' varName='PRM' varValue='prm' />
   a=Trim(a)
   var expr="plgn=new google.maps.Polygon({paths:"+a+"})"
   //alert("expr="+expr)
   eval(expr)
   //alert("plgn="+plgn)
   if ( google.maps.geometry.poly.containsLocation(event.latLng,plgn) )
   {
     //alert("ii="+ii)
     ok=true
   }
 }
 if ( !ok ) alert( "Out!")
 });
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




