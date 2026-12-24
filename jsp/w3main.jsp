<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
<head>
  <!-- -------------- /var/www/localhost/htdocs/ -------------- -->
  <title>Lev Online - eat order online לב און ליין - תוכנה</title>


  <meta name="description" content="Order Pizza,sandwich and other food on-line for delivery directly to your home in 30-60 minutes">

  <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">

  <meta name="keywords" content=" order online, orders online, order eat online, order food online, delivery, eat, food, pizza, sandwich, restaurant, delivery online, eat delivery, food delivery, software,הזמנה,הזמנות,הזמנות אוכל,לב,סנדוויצ'ים,סנדוויץ', לחם, אוכל,משלוחים,משלוחי אוכל,משלוחי אוכל ,איטלקי,משלוחי אוכל טאילנדי,משלוחים און ליין,מסעדה,מסעדות, אוכל, שירות,סנדביצ'ים, משלוחים, רוסטביף, צמחוני, בשרי, מרק, שתיה, רטבים,בשרים 206,בוגרשוב,פביאנה,קיטון,איסטנבול,אורנה ואלה,אינדירה,קייטרינג, מגשים, עסקים, אירועים,כריך,כריכים, פיצה,פיצות,אינטרנט,ממסעדות,המסעדות,הארץ,סנדוויץ,סנדביץ,מגשי כריכים,מגשי סנדוויצים">

  <script language="javascript" src="w3tomenu.js"></script>
  <script language="javascript" type="text/javascript">
var convertHebrewToUnicode = true;
  </script>
  <script language="javascript" src="script.js"></script>

<style>
a:link {color: #d90300}
a:visited {color: darkred}
a:hover {color: red}
a:active {color: red}
.redbg {
background-color:#cc0000;color:white;
text-align:center;font-size:32;
height:80;cursor:pointer
}
.whitebg {
background-color:white;color:red;
text-align:center;font-size:32;
height:80;cursor:pointer
}


body {
 width:97%;height:97%;
 filter:  progid:DXImageTransform.Microsoft.gradient(startColorstr='#b80000', endColorstr='#d90300');
 background: -webkit-gradient(linear, left top, left bottom, from(#b80000),to(#d90300));
 background: -moz-linear-gradient(top,#b80000,#d90300);
 background-image: -o-linear-gradient(#b80000,#d90300);
 background-repeat:no-repeat;
 background-color:#b80000;
}
 

img { width:100%;
      height:600px;
    }  
  </style>

<script>
var webaddr="http://www.2order.org/mumps-examples/jsp/"

function ToEnglish()
{
OpenWindow("w3sitee.jsp",0)
}

function ToHebrew()
{
OpenWindow("w3site.jsp",1)
}

function ToRussian()
{
OpenWindow("w3siter.jsp",2)
}

var win=new Array(3)
win[0]=null; win[1]=null; win[2]=null;
function OpenWindow(site,ind)
{
if (ind > (win.length-1)) return;
//alert("ind="+ind+" win[ind]="+win[+ind])
var wd=screen.availWidth;
var pr800=0;
if (wd<801) {pr800=1;}
var hg=screen.availHeight;
//alert("wd="+wd+" hg="+hg)
if (win[+ind] ===null || win[ind]===0)
{
var to=webaddr+site+"?MAIN=1&PR800="+pr800
win[+ind]=window.open(to,"","toolbar=no,location=0,scrollbars=1,directories=0,width="+wd+",height="+hg);
return;
}
if (win[+ind].closed)
{
var to=webaddr+site+"?MAIN=1&PR800="+pr800
win[+ind]=window.open(to,"","toolbar=no,location=0,scrollbars=1,directories=0,width="+wd+",height="+hg);
return;
}
alert("Already opened")
}

function Parse(Str,Dlm,Start,Fin)
{
Str=Str+'';
var arr=new Array(80);
arr=Str.split(Dlm);
var st;
var i;
if (Str.indexOf(Dlm)<0 && Start===1) {return Str;}
if (Str.indexOf(Dlm)<0 && Start>1) {return '';}
if (Start<1) {Start=1;}
if (Fin>arr.length) {Fin=arr.length;}
if (Start>arr.length) {return '';}
st=arr[Start-1];
for (i=Start;i<Fin;i++)
{
st=st+Dlm+arr[i]; }
return st;
}

function OnLoad()
{
 var apn=navigator.appName
 var IE=false
 if ( apn.indexOf("plorer")>-1 ) IE=true

 if (IE) 
 {
  document.getElementById('maindiv').style.width='100%'
 }
}
</script>
</head>


<body onLoad='OnLoad()' style='overflow:hidden'>

<div id='maindiv' style="position: absolute; top: 8%; width: 99%;" align="center">
<table align="center" border="1" width="92%"
 style="border-top:120px solid white;border-bottom:120px solid white; border-left:250px solid white; border-right:250px solid white"
 >

  <tbody>

    <tr>

      <td class="redbg" onclick="ToEnglish()" valign="center" width="50%"> Lev On-line </td>

      <td class="whitebg" onclick="ToEnglish()">
English </td>

    </tr>

    <tr>

      <td class="whitebg" onclick="ToHebrew()"> לב
און ליין</td>

      <td class="redbg" onclick="ToHebrew()">
(Hebrew) עברית</td>

    </tr>

    <tr>

      <td class="redbg" onclick="ToRussian()"> Лев
Он-лайн</td>

      <td class="whitebg" onclick="ToRussian()">
Русский (Russian) </td>

    </tr>

  </tbody>
</table>

</div>

</body>
</html>
