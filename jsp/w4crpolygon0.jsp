<!DOCTYPE html> ; [ 01.08.17 18:21 ] [ 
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
 var arriwnd=new Array()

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
  alert("a="+a)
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

 <m:if expr='$G(%ARG("FUNC"))="HIDEIWND"' > //----------- DELLAST  
  CloseInfoWindow()
 </m:if>

 <m:if expr='$G(%ARG("FUNC"))="ADD"' > //----------- ADD  

   var prm="w4crpolygon.Add"
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$GET^W4PLGN' varName='PRM' varValue='prm' />
   //alert("a="+a)
   a=Trim(a)

  PaintPolyline(a,map)

  PaintInfoWindow(map)
  Sleep(3)
  CloseInfoWindow()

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
     
    infowindow1.open(map) ;

   var prm="w4crpolygon;"+lt+";"+lg

   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SET^W4PLGN(PRM)' varName='PRM' varValue='prm' />
   alert("a="+a)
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

function PaintPolygon(a,map,SColor,SOpc,SWeight,FColor,FOpc)
{
  if ( typeof SColor == 'undefined' ) SColor='#ff0000'
  if ( typeof SOpc == 'undefined' ) SOpc=0.8
  if ( typeof SWeight == 'undefined' ) SWeight=2
  if ( typeof FColor == 'undefined' ) FColor='#ff0000'
  if ( typeof FOpc == 'undefined' ) FOpc=0.15

  var plgn=eval(a)

  var newplgn = new google.maps.Polygon({
     paths: plgn,
     strokeColor: SColor,
     strokeOpacity: SOpc,
     strokeWeight: SWeight,
     fillColor: FColor,
     fillOpacity: FOpc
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

function PaintInfoWindow(map)
{
  var prm
  var infowindow2 
  var i=0
  var next=-1

  while ( next !=="" )
  {
    prm="w4infownd;"+i
    next=<m:serverExec expr='N A S PRM=$$^W4PRMSRV(PRM) S A=$$NEXT^W4PLGN(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
    //alert("next="+next)
    if ( next == "<PUSTO>" ) { next="" ; break }
    i=i+1
    infowindow2 = new google.maps.InfoWindow({
      content: i+""
    });

    eval("infowindow2.setPosition("+next+")")
    infowindow2.open(map)
    arriwnd[i-1]=infowindow2
  }
}

function CloseInfoWindow(pr)
{
 var i
 if ( typeof pr == 'undefined' ) pr = 3 //'ALL'
 
 if ( pr == 'ALL' )
 {
  for ( i=0 ; i< arriwnd.length ; i++ )
  {
   arriwnd[i].close()
  }
  return
 } 

 if ( isNaN(pr) ) return

 pr=+pr-1

 if ( arriwnd[pr] !== null && arriwnd[pr] !== undefined )
 {
   arriwnd[pr].close()
 }
}

</script>

<script async defer
 src="https://maps.googleapis.com/maps/api/js?key=AIzaSyAqvm3oxNDvjiQxNsu1JgXKFc65KMDbIIc&callback=myMap">
</script>

</body>
</m:session>
</html>




