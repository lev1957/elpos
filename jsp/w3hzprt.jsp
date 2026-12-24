<html>
<!--  --------------------- w3hzprt.jsp ------------ -->
<head>

<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S W3CSS("NOBODY")="" D ^%W1ARG,^W3CSS' /> 

<script>

var dssh=0;
var pcsh=0;

var descrow=6;
var picrow=8;

var desccol=4;
var piccol=4;

var tbcur="";
var tbwas="~"; 
var BGDEF=""
var BGCUR="brown"
var FRCUR="white"
var BGOVER="white"
var FRWAS="brown"

var FRDEF="<m:out expr='$$LNFRDEF^W3CSS($$COLOR^W3CSS)' />"
var FROVER="<m:out expr='$$LNFROVER^W3CSS($$COLOR^W3CSS)' />"

var FROVERCUR="yellow"

<%@ include file="w1proc.jsp" %>

<m:exec expr='D PARSE^%W1JS' /> 

function MsgAddWrong(VA,stpar)
{
 //alert("VA="+VA+" stpar="+stpar)
 var to='w3hztsf.jsp?JB=<m:out expr='$G(JB)' />&TXT='+Parse(stpar,"~",1,2)+'&DEL=1&SCROLL=1'
 var bg=Parse(VA,"~",2,2)
 if (+bg>0) to=to+"&FOCUS=QNADD"+(+bg+1)
 MsgA("NOVLDADD","")
 //alert(to)
 if (parent.tsf !== null && parent.tsf !==undefined) { parent.tsf.location.replace(to) }
 if (parent.dsc !== null && parent.dsc !==undefined) { parent.dsc.location.replace('w3hzdsc.jsp?JB=<m:out expr='$G(JB)' />&CD='+Parse(stpar,"~",2,2)) }
}

function openDesc(sh)
{
  var a=<m:serverExec expr='S A=$$DESC^W3HZPRT(SH) S:A="" A="NOK" W A' varName="SH" varValue="sh" />;
  if (a=="NOK") { a=""; }
  a=a.replace(/'/g,"\'")
  ddrivetip(a,"",250);
}


function closeDesc(sh)
{
 hideddrivetip()
}


function openDescript(sh)
{
  //alert(sh)
  var tb=document.getElementById("TblPrt");
  dssh=Math.round(sh)+1;

  var ds,dstd,dstd1;
  for (var i=0 ; i<descrow ; i++ )
   {
     ds=tb.insertRow(dssh);
     dstd=ds.insertCell(0);
     dstd.innerHTML="&nbsp;";
   }

  dstd.colSpan=desccol;
  dstd.rowSpan=descrow;

  dstd.style.backgroundColor="FAFAD2";
  sh=sh+"";
  var a=<m:serverExec expr='S A=$$DESC^W3HZPRT(SH) S:A="" A="NOK" W A' varName="SH" varValue="sh" />;
  if (a=="NOK") {a="";}
  dstd.innerHTML=a;

}

function closeDescript(sh)
{
 var zn=dssh+"";
 if (zn.indexOf("undef") > -1 ) {return; }
 if (dssh === 0 ) {return;} 
 var tb=document.getElementById("TblPrt");
 for (var i=0; i<descrow; i++)
  { tb.deleteRow(dssh); }
 dssh=0;
}

function openPic(sh)
{ 
 var path=<m:serverExec expr='S A=$$PIC^W3HZPRT(SH) S:A="" A="NOK" W A' varName="SH" varValue="sh" />;
 if (path="NOK") { return; }
 var path="<img src='"+path+"' />"
 //alert(path)
 ddrivetip(path,'white',250);
}

function closePic(sh)
{ 
 hideddrivetip()
}

function openPicture(sh)
{ 
  var tb=document.getElementById("TblPrt");
  pcsh=Math.round(sh)+1;

  var pc,pctd;
  for (var i=0 ; i<picrow ; i++ )
   {
     pc=tb.insertRow(pcsh);
     pctd=pc.insertCell(0);
     pctd.innerHTML="&nbsp;";
   }

  pctd.colSpan=piccol;
  pctd.rowSpan=picrow;
  var path=<m:serverExec expr='S A=$$PIC^W3HZPRT(SH) S:A="" A="NOK" W A' varName="SH" varValue="sh" />;
  if (path== "NOK") { return; }
  //alert("path="+path)
 pctd.style.backgroundImage="url("+path+")";
}

function closePicture(sh)
{
 var zn=pcsh+"";
 if (zn.indexOf("undef") > -1 ) {return; }
 if (pcsh === 0 ) {return;} 
 var tb=document.getElementById("TblPrt");
 for (var i=0; i<picrow; i++)
 { tb.deleteRow(pcsh); }
 pcsh=0;
}


function OrdShow(txt,sh)
 {
  //tr.style.color="red"
  var txt1=unescape(txt) 

  <m:if expr='$L($$NMB^W3HZMST(JB))>3'>
    if (!Bdika(txt)) return;

    a=<m:serverExec expr='D STADD^W3HZORD(TXT) W 1' varName='TXT' varValue='txt1' />
    //alert("OrdShow: a="+a+" txt="+txt)
    if (parent.ord !== null && parent.ord !== undefined)
     { parent.ord.location.replace('w3hzord.jsp?JB=<m:out expr='$G(JB)' />&TXT='+txt) }
  </m:if>

  ColorControl(sh,"TblPrt","atp")

  if (parent.tsf !== null && parent.tsf !== undefined)
   { parent.tsf.location.replace('w3hztsf.jsp?JB=<m:out expr='$G(JB)' />&TXT='+txt+"&NMB=<m:out expr='$G(%ARG("NMB"))' />") }

  var cd=Parse(txt1,"~",2,2)

  if (parent.dsc !== null && parent.dsc !==undefined)
   { parent.dsc.location.replace('w3hzdsc.jsp?JB=<m:out expr='$G(JB)' />&CD='+cd) }

 }

function PrtOver(sh)
{
  ColorOver(sh,"atp")
}

function PrtOut(sh)
{
  ColorOut(sh,"atp")
}

function Bdika(txt)
{
  var txt1=unescape(txt) 
  var a=<m:serverExec expr='W $$BDIKA^W3HZORD(TXT)' varName='TXT' varValue='txt1' />
  var st=<m:serverExec expr='N ST S ST=$$LAST0^W3HZORD(JB) S:ST="" ST=0 W ST' varName='TXT' varValue='txt1' />
  //alert("Bdika: a="+a+"  st="+st+"  txt="+txt+"  txt1="+txt1+"  NMB=<m:out expr='$$NMB^W3HZMST(JB)' />")
  if (+Parse(a,"~",1,1)===0)
    {MsgAddWrong(a,st);
     if ( parent.ord !== null && parent.ord !==undefined)
      { parent.ord.location.replace('w3hzord.jsp?JB=<m:out expr='$G(JB)' />&TXT='+escape(txt)); }
     return false;
    }
  return true;
}
</script>
</head>

<body class="bodybg">
<%@ include file="w1toltip.jsp" %>

<m:exec expr="D ^%W1ARG" /> 

<m:exec expr="D ^W3HZPRT($G(CDKV))" /> 
<script>
 BodyBorder()
</script>
</m:session>

</body>
</html>




























































































































































































































































