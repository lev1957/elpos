
function NomMap()
{
 var prm="w4map.NomMap"
 var qn=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W +$$NMAP^W4PLGN()' varName='PRM' varValue='prm' />
 return Trim(qn)
}

function PlgnQn(NMap)
{
 if ( typeof NMap == 'undefined' ) NMap=NomMap()
 var prm="w4crplgn.PlqnQn;"+NMap
 var qn=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W +$$PLGNQN^W4PLGN(PRM)' varName='PRM' varValue='prm' />
 return qn
}

function MapCenter(lat,lng)
{
  if ( typeof lat == 'undefined' ) lat=MapCenterLat()
  if ( typeof lng == 'undefined' ) lng=MapCenterLng()
  //alert("MapCenter.lat="+lat+"  lng="+lng)

  return new google.maps.LatLng(lat,lng);
}

function MapZoom()
{
  var prm="w4map.MapZoom"
  var zoom=<m:serverExec expr='W +$$ZOOM^W4PLGN($$NMAP^W4PLGN)' varName='PRM' varValue='prm' />
  zoom=Trim(zoom) 
  if ( +zoom == 0 ) zoom=15
  //alert("MapZoom.zoom="+zoom) 
  return +zoom
}

function MapCenterLat()
{
  var prm="w4map.MapCenterLat"
  var a=<m:serverExec expr='W +$$MAPLAT^W4PLGN($$NMAP^W4PLGN)' varName='PRM' varValue='prm' />
  return a
}

function MapCenterLng()
{
  var prm="w4map.MapCenterLng;"
  var a=<m:serverExec expr='W +$$MAPLNG^W4PLGN($$NMAP^W4PLGN)' varName='PRM' varValue='prm' />
  return a
}

function MapOptions(Zoom)
{
  if ( typeof Zoom == 'undefined' ) Zoom=MapZoom()

  var mapOptions= {center: MapCenter(), zoom: Zoom };
  return  mapOptions
}

function CreateMap(id,Zoom)
{
 if ( typeof Zoom == 'undefined' ) Zoom=MapZoom()
 if ( +Zoom < 12 ) Zoom=16
 return new google.maps.Map(GetId(id), MapOptions(Zoom) );
}

function MapQn()
{
 var qn=+'<m:out expr='+$$MAPQN^W4PLGN' />'
 return qn
}




