<!DOCTYPE html> ; [ 01.08.17 18:21 ] [ 
<html>

<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(JB)=0' >
 <m:setSessionId expr='$$^%W1SsID("W4BO")' />
</m:if>


<head>
 <style>
  td {
  <m:out expr='$$RAD^W3CSM' />
 }
 </style>
</head>

<body>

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

  //---------  Show markers ----------------
  var imqn=MarkersNumber()
  //alert("imqn="+imqn)

  var crd,crd1,crd2,marker,info,latlng,infowindow
  for ( im=1 ; im < imqn+1 ; im++ ) 
  {
   crd=MarkerCrd(im)
   crd1=+ParseTxt(crd,",",1,1)
   crd2=+ParseTxt(crd,",",2,2)
   //alert("im="+im+"  crd="+crd+" crd1="+crd1+"  crd2="+crd2) 
   latlng=new google.maps.LatLng(crd1,crd2)
   marker = new google.maps.Marker( {position:latlng} );
   marker.setMap(map);
   arrm[i]=marker
   info=MarkerInfo(im)
   //alert("info="+info)
   infowindow = new google.maps.InfoWindow({
    content: info
   });
   infowindow.open(map,marker);
   arrim[i]=infowindow
  }


  <m:if expr='$G(%ARG("FUNC"))="SHOW"' > // ---------- SHOW 
  
  var np='<m:out expr='+$G(%ARG("NP"))' />'
  if ( +np > 0 )
  {
   var prm="w4crpolygon.GetPlgn;"+NpPlgn()
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) K @$$GLTMP^W4PLGN W $$GET^W4PLGN($$GLPLGN^W4PLGN_"("_PRM_")")' varName='PRM' varValue='prm' />
   //alert("a="+a)
   a=Trim(a)
  }

  if ( +np == 0 )
  {
   var prm="w4crpolygon.GetPlgn;0"
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$GET^W4PLGN($$GLTMP^W4PLGN)' varName='PRM' varValue='prm' />
   //alert("a="+a)
   a=Trim(a)
  }

  PaintPolygon(a,map)

  return
 </m:if> // ------------------------------------------ END SHOW


 <m:if expr='$G(%ARG("FUNC"))="ADD"' > //----------- ADD  

  var prm="w4crpolygon.Add;"+NpPlgn()
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PLGN2TMP^W4PLGN(PRM) W $$GET^W4PLGN($$GLTMP^W4PLGN)' varName='PRM' varValue='prm' />
  //alert("a="+a)
  a=Trim(a)

  PaintPolyline(a,map)

  PaintInfoWindow(map)

 </m:if> // --------------------------------------- END ADD

 <m:if expr='$G(%ARG("FUNC"))="CREATE"!($G(%ARG("FUNC"))="ADD")' > // ----------- CREATE
  //--------------  Add listener
  google.maps.event.addListener(map, "click", function(event) {

    var lt = event.latLng.lat();
    var lg = event.latLng.lng();
    //alert( lt + ', ' + lg );

    var prm="w4crpolygon.addListener"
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
    })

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




