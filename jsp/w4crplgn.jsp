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
  <m:if expr='($G(%ARG("FUNC"))="ADD"!($G(%ARG("FUNC"))="EDIT")!($G(%ARG("FUNC"))="CREATE"))=0'>
  .gm-style-iw + div{ display:none }

  .gm-style-iw + div + img{ display:none }
 </m:if>
 </style>

<script>
function Current(np)
{
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&CURRENT") 
 hrf=hrf+"&CURRENT="+np
 var el=GetId("tdazr"+np)
 if ( el !== null && el !== undefined ) 
 {
   el.style.backgroundColor="red"
   el.style.color="white"
 }
 self.location.replace(hrf)
} 

function OnLoad() 
{
}
 
</script>
</head>

<body onLoad="OnLoad()" >

<div id="hd" style="position:absolute;top:1px;left:0;width:83%;height:<m:out expr='$$^W4KF(60)'/>px" dir="<m:out expr='$$^%W1DIR' />" >
 <m:exec expr='D HD^W4MAP' />
</div>

<div id="map" style="position:absolute;top:<m:out expr='$$^W4KF(62)'/>px;left:0;width:100%;height:<m:out expr='$$^W4KF(600)' />px"></div>
 
<div id="nmapdiv" dir="<m:out expr='$$^%W1DIR' />"
 style="position:absolute;left:86%;top:10px;width:12%"
>
 <m:exec expr='W $$^%W1DICT("SELMAP")_" " D SELMAP^W4PLGN'/>
</div>

<div id="divbut">
  <m:exec expr='D DIVBUT^W4MAP' />
</div>

<script>

<%@ include file="w1prcg.jsp" %>
<%@ include file="w4map.jsp" %>

var arrm = new Array()
var arrim = new Array()

function SaveMap(map,nmap)
{
 setCookie("MAP<m:out expr='$$^W4MYDVN'/>",map,1)
 var prm="SaveMap;"+nmap
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("NMAP",PRM) W 1' varName='PRM' varValue='prm' />
}

function myMap() {
   //alert("zoom=<m:out expr='$$ZOOM^W4PLGN(1)' />  maplat=<m:out expr='$$MAPLAT^W4PLGN(1)' /> maplng=<m:out expr='$$MAPLNG^W4PLGN(1)' />")
   <m:if expr='$$ZOOM^W4PLGN(1)<10'>
    MsgA("MAPZOOMWRONG")
    return
   </m:if>

   var map = new google.maps.Map(document.getElementById('map'), {
   zoom: <m:out expr='+$$ZOOM^W4PLGN(1)'/> ,
   <m:if expr='$$MAPLAT^W4PLGN(1)&$$MAPLNG^W4PLGN(1)'>
   center: {lat: <m:out expr='$$MAPLAT^W4PLGN(1)' /> , lng: <m:out expr='$$MAPLNG^W4PLGN(1)' /> }
   </m:if>
  });
  SaveMap(map,1)
  
  document.getElementById('selmap').addEventListener('change', function() {
    var nmap=GetVl("selmap") 
    if ( +nmap == 0 ) return
    var prm="w4crplgn.myMap.selmap;"+nmap 
    var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$GETPRM^W4MAPPRM(PRM)' varName='PRM' varValue='prm' />
    a=Trim(a)
    var Zoom=ParseTxt(a,";",1,1)
    var MapLat=ParseTxt(a,";",2,2)
    var MapLng=ParseTxt(a,";",3,3)
    eval("map.setZoom("+Zoom+")")
    var coord="map.setCenter({lat:"+MapLat+",lng:"+MapLng+"})"
    eval(coord)
    SaveMap(map,nmap)
    //alert('ShowMap')
    ShowMap(map,nmap)

  });

  google.maps.event.addListener(map,'zoom_changed', function() {
    var zoomLevel=map.getZoom();
    var prm="w4crplgn.myMap;"+zoomLevel
    var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("ZOOM",PRM) W 1' varName='PRM' varValue='prm' />
  })

  var geocoder = new google.maps.Geocoder();

  document.getElementById('srch').addEventListener('click', function() {
      geocodeAddress(geocoder, map);
  });

  ShowMap(map,1)
 
}

function geocodeAddress(geocoder, resultsMap)
{
   var address = document.getElementById('adr').value;
   //alert("address="+address)

   geocoder.geocode({'address': address}, function(results, status) {
     //alert("status="+status)
     if (status === 'OK') {
       var loc=results[0].geometry.location
       var pid=results[0].place_id
       var bnd=results[0].geometry.bounds
       var adr=results[0].formatted_address
       var short=results[0].address_components[0].short_name
       var long=results[0].address_components[0].long_name
       var plc=results[0].address_components[0].postcode_localities
       var tps=results[0].address_components[0].types[0]

       resultsMap.setCenter(loc);

       var marker = new google.maps.Marker({
         map: resultsMap,
         position: loc // results[0].geometry.location
       });

     }
     else {
       alert('Geocode was not successful for the following reason: ' + status);
          }
   });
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
   if ( a !== "NOK" )
   {
    PaintPolyline(a,map)
    PaintInfoWindow(map)
   }
  } // --------------------------------------- END ADD

  if ( func == "CREATE" || func == "ADD" ) // ----------- CREATE
  {
   //--------------  Add listener
   google.maps.event.addListener(map, "click", function(event) {
    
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
    if ( +lt > 0 && +lg > 0 )
    {
     if ( oldplln !== null )
     {
      oldplln.setMap(null);
     }

     var plln=eval(a)
     <%@ include file="w4polyline.jsp" %>
     newplln.setMap(map);

     oldplln=newplln;
    }
  }); //--- END LISTENER

 } //------------------------------------ END CREATE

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




