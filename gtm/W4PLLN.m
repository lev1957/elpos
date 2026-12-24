<!DOCTYPE html> ; [ 13.09.17 20:36 ] [ 01.08.17 18:21 ] [ 
<html>
 
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
 
<body>
 
<div id="map" style="width:100%;height:700px"></div>
 
<script>
 
<%@ include file="w1procg.jsp" %>
 
 var oldinfo=null
 var oldplgn=null
 var oldplln=null
 
function myMap() {
  var myCenter = new google.maps.LatLng(32.08,34.774);
  var mapCanvas = document.getElementById("map");
  var mapOptions = {center: myCenter, zoom: 16};
 
  var map = new google.maps.Map(mapCanvas, mapOptions);
 
  var marker = new google.maps.Marker({position:myCenter});
  
  marker.setMap(map);
 
  var infowindow = new google.maps.InfoWindow({
    content: "Yashka Dizengoff"
  });
  
  infowindow.open(map,marker);
 
  <m:if expr='$G(%ARG("FUNC"))="SHOW"'> // ---------- SHOW 
 
  var prm="w4crpolygon.GetPlgn"
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$GET^W4PLGN' varName='PRM' varValue='prm' />
  //alert("a="+a)
  a=Trim(a)
 
  PaintPolygon(a,map)
 
  return
 </m:if> // ------------------------------------------ END SHOW
 
 
 <m:if expr='$G(%ARG("FUNC"))="DELLAST"' > //----------- DELLAST  
 
   var prm="w4crpolygon.DelLast"
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$DELLAST^W4PLGN' varName='PRM' varValue='prm' />
   //alert("a="+a)
   a=Trim(a)
 
  PaintPolyline(a,map)
 
  PaintInfoWindow(map)
 
 </m:if> // --------------------------------------- END DELLAST
 
 
 <m:if expr='$G(%ARG("FUNC"))="ADD"' > //----------- ADD  
 
   var prm="w4crpolygon.Add"
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$GET^W4PLGN' varName='PRM' varValue='prm' />
   //alert("a="+a)
   a=Trim(a)
 
  var plln=eval(a)
  <%@ include file="w4polyline.jsp" %>
  newplln.setMap(map)
 
  <%@ include file="w4infownd.jsp" %>
 
 </m:if> // --------------------------------------- END ADD
 
 <m:if expr='$G(%ARG("FUNC"))="CREATE"' > // ----------- CREATE
  //--------------  Init
  var prm="w4crpolygon.Create"
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D INIT^W4PLGN W 1' varName='PRM' varValue='prm' />
 </m:if>
 
 <m:if expr='$G(%ARG("FUNC"))="CREATE"!($G(%ARG("FUNC"))="DELLAST")!($G(%ARG("FUNC"))="ADD")' > // ----------- CREATE
  //--------------  Add listener
  google.maps.event.addListener(map, "click", function(event) {
 
    var lt = event.latLng.lat();
    var lg = event.latLng.lng();
    //alert( lt + ', ' + lg );
 
    var prm="w4crpolygon.addListener"
    var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$LAST^W4PLGN(PRM)+1' varName='PRM' varValue='prm' />
    var LastPoint=Trim(a)
 
    var infowindow1 = new google.maps.InfoWindow({
     content: LastPoint
    });
 
    infowindow1.setPosition( event.latLng ) ;
 
    oldinfo=infowindow1;
     
    infowindow1.open(map,this) ;
 
   var prm="w4crpolygon;"+lt+";"+lg
 
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SET^W4PLGN(PRM)' varName='PRM' varValue='prm' />
   //alert("a="+a)
   a=Trim(a)
 
    if ( oldplln !== null )
    {
     oldplln.setMap(null);
    }
 
    var plln=eval(a)
    <%@ include file="w4polyline.jsp" %>
    newplln.setMap(map);
 
    oldplln=newplln
 
   });
  </m:if> //------------------------------------ END CREATE
}  
 
function PaintPolygon(a,map)
{
  var plgn=eval(a)
  var newplgn = new google.maps.Polygon({
     paths: plgn,
     strokeColor: '#FF0000',
     strokeOpacity: 0.8,
     strokeWeight: 2,
     fillColor: '#FF0000',
     fillOpacity: 0.35
  
   });
  newplgn.setMap(map)
}
 
function PaintPolyline(a,map)
{
 var plln=eval(a)
 var newplln = new google.maps.Polyline({
   path: plln,
   geodesic:true,
   strokeColor: '#FF0000',
   strokeOpacity: 0.8,
   strokeWeight: 2,
 });
 newplln.setMap(map)
}
 
 
</script>
 
<script async defer
 src="https://maps.googleapis.com/maps/api/js?key=AIzaSyAqvm3oxNDvjiQxNsu1JgXKFc65KMDbIIc&callback=myMap">
</script>
 
</body>
</m:session>
</html>
 
 
 
 
 
 
 
 
