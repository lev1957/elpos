 <div id="map" style="width:1px;height:1px"></div>

 <script>
 var map = null

 <%@ include file="w4mapcr.jsp" %>
 <%@ include file="w4geo.jsp" %>

 var oldstreetvalue=null

function myMap() {
   map=getCookie("MAP<m:out expr='$$^W4MYDVN'/>")
   if ( map == null || map == undefined )
   {
    map = CreateMap("map",15)
    setCookie("MAP<m:out expr='$$^W4MYDVN'/>",map,1)
   } 

   var inp = document.getElementById('STREET');

   google.maps.event.addDomListener(inp, 'focus', function() {
     window["streetchoiced"]="0"
     var autocomplete = new google.maps.places.Autocomplete(inp,{
       componentRestrictions: { country: "IL" } 
     });

    <m:if expr='$G(@$$^W4PRM@("GGLSTRT"))&($$GETP^%W1PRM("HZM")<1)'>
     autocomplete.addListener('place_changed',function() {
      window["streetchoiced"]="1"
     });
    </m:if>
   });
}

 </script> 

 <script async defer
  src="<m:out expr='$$^W4GGLKEY' />"
 >
 </script>




