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
   
  if ( func == 'SHOW' )
  { 
   ShowPolygons(map,np,'N') 
   return
  }

  ShowPolygons(map,"NOCUR","L") // -- Polylines

  if ( func == "ADD" ) //----------- ADD  
  {
   var prm="w4crplgn.Add;"+NpPlgn() // --- PAINT CURRENT EDIT POLYLINE
   //alert("prm="+prm)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PLGN2TMP^W4PLGN(PRM) W $$GET^W4PLGN($$GLTMP^W4PLGN)' varName='PRM' varValue='prm' />
   //alert("a="+a)
   a=Trim(a)

   PaintPolyline(a,map)
   PaintInfoWindow(map)

  } // --------------------------------------- END ADD

  if ( func == "CREATE" || func == "ADD" ) // ----------- CREATE
  {
   //--------------  Add listener
   google.maps.event.addListener(map, "click", function(event) {
    /*
    var lt = event.latLng.lat();
    var lg = event.latLng.lng();
    //alert( lt + ', ' + lg );

    var prm="w4crplgn.addListener"
    var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$LAST^W4PLGN($$GLTMP^W4PLGN)+1' varName='PRM' varValue='prm' />
    var LastPoint=Trim(a)
    
    var infowindow1 = new google.maps.InfoWindow({
     content: LastPoint
    });
    infowindow1.setPosition( event.latLng ) ;
    oldinfo=infowindow1;
    infowindow1.open(map) ;
    arriwnd[+LastPoint-1]=infowindow1

    google.maps.event.addListener(infowindow1, "closeclick", function(event) {
     var niw=this.getContent()
     DelPointPlgn(map,niw,this)
    }); // -- CLOSE CLICK

    var prm="w4crplgn;"+lt+";"+lg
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

    oldplln=newplln;
  */
  }); --- END LISTENER

 } //------------------------------------ END CREATE

}  

function Exit()
{
  BackHref("HRFSRV")
}

</script>

<script async defer
 src="https://maps.googleapis.com/maps/api/js?key=AIzaSyAqvm3oxNDvjiQxNsu1JgXKFc65KMDbIIc&callback=myMap">
</script>

</body>
</m:session>
</html>




