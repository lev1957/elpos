<!DOCTYPE html>
<html lang="">
<head>  
<meta charset="utf-8">
<title>CSS3 iPhone Style Checkboxes - No JS, No Images</title>
<meta name="description" content="CSS3 iPhone Style Checkboxes - No JS, No Images" />  
<meta name="keywords" content="css3, iphone, checkboxes" />
<meta name="robots" content="" />

<style type="text/css">

 /* ------------Check------------- */

  body {
        background: grey;
        font-family: "Lucida Grande", Verdana, Arial, sans-serif, Helvetica;
       }

  td { color:orange }

  .bgbtn { 
     display: block;
     width: 70px;
     height: 50px;
     border-radius: 5px;
     -moz-border-radius: 15px;
     background: -moz-linear-gradient(19% 75% 90deg,#FFFFFF, #A1A1A1);
     background: #fff -webkit-gradient(linear, 0% 0%, 0% 100%, from(#A1A1A1), to(#FFFFFF));
     filter: progid:DXImageTransform.Microsoft.gradient(startColorstr='#A1A1A1', endColorstr='#FFFFFF'); /* for IE */
     border: 2px solid #e5e5e5;
     position: relative;
     top: 0px;
     left: 0px;
          }

  .lbtxt {
           position: relative;
           top: 8px;
           left: -25px;
           color: #000;
           font-weight:bold;
           font-size:22pt;
         }


  input[type=checkbox] {
     display: none;
                       }

</style>

<script>
 
function ClickChkB(elid)
{
  var lb="lb"+elid
  //alert("lb="+lb)
  el=document.getElementById(elid)

 if ( el.checked )
 { 
  document.getElementById(lb).innerHTML="<span class='lbtxt' >V</span>"
  //alert("checked")
 }
 else
 {
  document.getElementById(lb).innerHTML=" "
  //alert("unchecked")
 }
}

function LbTxt(elid)
{
  if ( document.getElementById(elid).checked )
   { document.write("<span class='lbtxt'>V</span>") }
}
</script>

</head>

<body>

<div align="center" dir="RTL">
  <table border="0">
     <tr>
       <td>  
         <input type="checkbox" value="1" id="i1" name="i1" onClick="ClickChkB('i1')"/>
         <label id="lbi1" class="bgbtn" for="i1" >
          <script>
            LbTxt("i1") 
          </script>
         </label>
       </td>  
       <td>  
        Wi-Fi
       </td>
    </tr>

    <tr>
       <td>
         <input type="checkbox" value="2" id="i2" name="i2" checked="checked" onClick="ClickChkB('i2')" />
         <label id="lbi2" class="bgbtn" for="i2"  >
          <script>
            LbTxt("i2")
          </script>
         </label>
       </td>   
       <td>
        Alarms
       </td>
    </tr>

 </table>

</div>
</body>

</html>




