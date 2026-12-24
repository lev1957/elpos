<!DOCTYPE html>
<html>

<meta charset="utf-8">

<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D INIT^W4VWDLV' />

<head>

<script>

<%@ include file="w1prcg.jsp" %>

var t
function MainLoop() 
{
  var lstordold=getCookie("lstord")
  if ( lstordold == undefined || lstordold == null ) lstordold=""
  var lstord=OrdsList() 
  if ( lstord !== lstordold )
  {
     //alert("lstord="+lstord+"  lstordold="+lstordold)
     setCookie("lstord",lstord,1)
     ShowMap()
  }
  t=setTimeout("MainLoop()",5000)
} 

function OrdsList()
{
 var prm="w4vwdlv1.OrdList;<m:out expr='$G(%ARG("SLPLAN"))'/>;<m:out expr='$G(%ARG("DAT"))' />"
 //alert("prm="+prm)
 var lstords=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$$DLVLST^W4VWDLV(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 //alert("lstords="+lstords)
 lstords=Trim(lstords)
 return lstords
}

function ShowMarker(map,ord)
{
 var prm="w4vwdlv1.MarkerCrd;"+ord
 var adr=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S PRM=$P(PRM,",") D ^%L1TS N A S A=$TR($$INVH^%L1FRM($$KTV^W4VWDLV(PRM)),TS0,TS1) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 if ( adr=="<PUSTO>" || adr == "") return
 var crd=""

 adr=unescape(adr) 
 adr=Trim(adr)
 //GetId("adr").value=adr
 var address=adr

 var geocoder = new google.maps.Geocoder();

 geocoder.geocode({'address': address} , function(results, status) {
   //alert("ShowMarker. ord="+ord+"  adr="+address+"  status="+ status)

   if (status === 'OK') {
      var loc=results[0].geometry.location
      crd=loc.lat()+","+loc.lng()

      //alert("ShowMarker.status="+status+"  coord="+crd)

      crd1=+ParseTxt(crd,",",1,1)
      crd2=+ParseTxt(crd,",",2,2)
      latlng=new google.maps.LatLng(crd1,crd2)

      marker = new google.maps.Marker( {position:latlng} );
      marker.setMap(map);

      info=MarkerInfo(ord)
      //alert("ShowMarker.info="+info)

      infowindow = new google.maps.InfoWindow({
        content: info
      });

      infowindow.open(map,marker);
   }
 });

}

function MarkerInfo(ord)
{
 var prm="w4vwdlv.MarkerInfo;"+ord
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S A=$$DESCR^W4VWDLV(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 //alert("MARKERINFO:i="+i+"  a="+a)
 a=Trim(a)
 if ( a == '<PUSTO>' ) a=""
 return unescape(a)
}

function GetNextOrd()
{
  var prm="w4vwdlv1.GetNextOrd"
  var ord=<m:serverExec expr='N A S A=$$GETNEXT^W4VWDLV S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  ord=Trim(ord) 
  //alert("w4vwdlv1.GetNextOrd.ord="+ord)
  return ord
}

function ShowMarkers(map)
{
  var im,imqn,crd,crd1,crd2,latlng,marker,info,infowindow
  MyPlace(map)

  var notend=true
  while ( notend )
  {
    ord=GetNextOrd()
    //alert("ord="+ord)
    if ( ord == "<PUSTO>" ) {notend=false} ;
    ShowMarker(map,ord)
  }

}

function MyPlace(map)
{
  var prm="w4vwdlv.MyPlace;"
  var crd='<m:out expr='$P($G(@$$^W4GL("W4MAPPRM")@(1,1)),"\\",2)' />'
  //alert("crd="+crd)

  var crd1,crd2
  if ( crd.indexOf(";") > -1 )
  {
   crd1=ParseTxt(crd,";",1,1)
   crd2=ParseTxt(crd,";",2,2)
  }
  else if ( crd.indexOf(",") > -1 )
  {
   crd1=ParseTxt(crd,",",1,1)
   crd2=ParseTxt(crd,",",2,2)
  }

  var latlng=new google.maps.LatLng(crd1,crd2)

  var marker = new google.maps.Marker( {position:latlng} );
  marker.setMap(map);

  var info=MarkerInfo('0')
  //alert("info="+info)
  var infowindow = new google.maps.InfoWindow({
    content: info
  });

  infowindow.open(map,marker);

}

function Back()
{
  BackHref("HRFVWDLV")
}

var t
function ShowMap()
{
  var hrf=HrefWithoutFirst(self)
  self.location.replace(hrf)
}

function OnLoad() 
{
 MainLoop()
}
 
</script>
</head>

<body onLoad="OnLoad()" >

<div id="map" style="position:absolute;top:2px;left:0;width:100%;height:92%"></div>
<div id="bot" align="center" style="position:absolute;top:93%;left:0;width:100%;height:7%" dir="<m:out expr='$$^%W1DIR' />" >
 <m:exec expr='D BTN^W4VWDLV' />
</div>

<script>

var arrm = new Array()
var arrim = new Array()

function myMap() {
   var Zoom=<m:out expr='$S($$GETP^%W1PRM("ZOOM")>7:$$GETP^%W1PRM("ZOOM"),1:+$$ZOOM^W4PLGN(1))' /> ;
   var Lat=<m:out expr='$S($G(%ARG("LAT")):%ARG("LAT"),1:+$$MAPLAT^W4PLGN(1))' />;
   var Lng=<m:out expr='$S($G(%ARG("LNG")):%ARG("LNG"),1:+$$MAPLNG^W4PLGN(1))' />;

   //alert("jb="+GetJB()+" zoom="+ Zoom +"  maplat="+Lat+" maplng="+Lng)
   if ( Zoom < 8 )
   {
    MsgA("MAPZOOMWRONG")
    return
   }

   var map = new google.maps.Map(document.getElementById('map'), {
    zoom: Zoom ,
    center: {lat: Lat, lng: Lng }
   });
  
  if ( map == null || map == undefined ) return

  eval("map.setZoom("+Zoom+")")

  google.maps.event.addListener(map,'zoom_changed', function() {
    var zoomLevel=  map.getZoom();
    var prm="w4vwdlv1.myMap;"+zoomLevel
    //alert("Zoom.prm="+prm)
    var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("ZOOM",PRM) W 1' varName='PRM' varValue='prm' />
    //alert("changeZoom") 
  })

  //eval("map.setZoom("+Zoom+")")

  ShowMarkers(map)
}

</script>

<script async defer
 src="<m:out expr='$$^W4GGLKEY' />"
>
</script>

</body>
</m:session>
</html>





