W4GGLKEY(CALLBACK) ; [ 04.09.22 14:29 ] [ 27.03.22 18:47 ] [ 22.03.21 19:14 ] 
 N KEY S KEY=$G(@$$^W4PRM@("GGLKEY"))
 I $G(CALLBACK)="" S CALLBACK="myMap"
 I $L(KEY),$E(KEY,1,6)'="https:" D
 .S KEY="https://maps.googleapis.com/maps/api/js?key="_KEY_"&language=iw&libraries=geometry,places&callback="_CALLBACK
 ;
 I KEY="" S KEY="https://maps.googleapis.com/maps/api/js?key=AIzaSyApyJhT6NQb5Iv-llf5ACH1-LjXmzpov_0&language=iw&libraries=geometry,places&callback="_CALLBACK
 Q KEY
 
 
 
 
