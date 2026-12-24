<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01//EN" "http://www.w3.org/TR/html4/strict.dtd">

<html>
<head>

<!-- YUI Dependencies -->  
<script type="text/javascript" src="http://yui.yahooapis.com/2.5.1/build/utilities/utilities.js" ></script> 
<script type="text/javascript" src="http://yui.yahooapis.com/2.5.1/build/slider/slider-min.js" ></script> 
 
<!-- Color Picker source files for CSS and JavaScript --> 
<link rel="stylesheet" type="text/css" href="http://yui.yahooapis.com/2.5.1/build/colorpicker/assets/skins/sam/colorpicker.css"> 
<script type="text/javascript" src="http://yui.yahooapis.com/2.5.1/build/colorpicker/colorpicker-min.js" ></script>

<script type="text/javascript" src="w3wndclrpc.js"></script>
<link rel="stylesheet" type="text/css" href="w3wndclrpc.css" />

<script type="text/javascript" src="w3clrpc.js">

/***********************************************
* Color PIcker Widget (YUI Based)- By Dynamic Drive DHTML code library (http://www.dynamicdrive.com)
* Requires: YUI Color Picker and DHTML Window Widget
***********************************************/

</script>


<style type="text/css">
* html .yui-picker-bg{ /*Requires CSS. Do not edit/ remove*/
filter:progid:DXImageTransform.Microsoft.AlphaImageLoader(src='http://yui.yahooapis.com/2.5.1/build/colorpicker/assets/skins/sam/picker_mask.png',sizingMethod='scale');
}

/*Style used in demos below. Edit if desired*/

.colorpreview{ /*CSS for sample Preview Control*/
border: 1px solid black;
padding: 1px 20px;
cursor: hand;
cursor: pointer;
}

form div{
margin-bottom: 5px;
}

</style>

</head>

<body>

<h2>Example 1: Floating Color Picker</h2>

<form>

<p>Select a Color:</p>

<div>Rectangle control, preview on:
 <table border="1">
  <tr>                                                
   <td ><input type="text" size="8" id="idcolor" />
    <span id="preview" class="colorpreview">&nbsp;</span>
    </script>
   </td> 
  </tr>
  <tr>                                                
   <td ><input type="text" size="8" id="idcolor1" />
    <span id="preview1" class="colorpreview">&nbsp;</span>
   </td> 
  </tr>
 </table>
</div>

</form>

<!--HTML for Color Picker. Should contain two unique IDs-->

<div id="ddcolorwidget">
 Please choose a color:
 <div id="ddcolorpicker" style="position:relative; height:205px"></div>

</div>

    <script>
      ddcolorpicker.init({
      colorcontainer: ['ddcolorwidget','ddcolorpicker'], //id of widget DIV, id of inner color picker DIV
      displaymode: 'float', //'float' or 'inline'
      floatattributes: ['DD Color Picker Widget', 'width=390px,height=250px,resize=1,scrolling=1,center=1'], //'float' window attributes
      fields: ['idcolor:preview' , 'idcolor1:preview1'] //[fieldAid[:optionalcontrolAid], fieldBid[:optionalcontrolBid], etc]
     })
   </script>

</body>
</html>






