<!DOCTYPE html>
<html>

<body>

<div id="map" style="width:100%;height:500px"></div>

<script>
function myMap() {
  var myCenter = new google.maps.LatLng(51.508742,-0.120850);
  var mapCanvas = document.getElementById("map");
  var mapOptions = {center: myCenter, zoom: 5};
  var map = new google.maps.Map(mapCanvas, mapOptions);
  var oldinfo=null
  var marker = new        google.maps.Marker({position:myCenter});
  
  marker.setMap(map);

  var infowindow = new google.maps.InfoWindow({
    content: "Hello World!"
  });
  
  infowindow.open(map,marker);
  
  //Add listener
  google.maps.event.addListener(map, "click", function       (event) {
    var lt = event.latLng.lat();
    var lg = event.latLng.lng();
    //alert( lt + ', ' + lg );
   
       var infowindow1 = new google.maps.InfoWindow({
       content: lt + ', ' + lg
       });
       if ( oldinfo !== null )
       {
         oldinfo.close()
       }
       
             infowindow1.setPosition( event.latLng ) 
             oldinfo=infowindow1
       
    infowindow1.open(map,this) ;
 
   
  }); //end addListener

}
</script>

<script src="https://maps.googleapis.com/maps/api/js?key=AIzaSyApyJhT6NQb5Iv-llf5ACH1-LjXmzpov_0&callback=myMap"></script>

</body>
</html>

