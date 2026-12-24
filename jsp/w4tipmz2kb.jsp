<html>
<!-- ----------- w4tipmz2kb.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4TIPMZ2KB" D PUT^%W1PRM("VP","CLK") D ^%W1ARG,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4digit.jsp" %>

function OnKeyPress(e)
{
 var cd=0
 if ( e.keyCode) { cd= e.keyCode }
 if ( e.which ) { cd = e.which }
 //alert("cd="+cd)
 if (!cd) return
 if ( EnterPressed(cd) ) { Sbm(); return; }

 var rkv=GetId("rkvid") ;
 if (rkv == null || rkv == undefined ) return ;

 var rkvv = rkv.value
 var bgc=rkv.style.backgroundColor
 //alert("bgc="+bgc)
 if ( bgc.indexOf("blue")>-1 )
  { rkv.value = ""
    rkv.style.backgroundColor = "white"
    rkv.style.color = "black"
  }
}

function Back(prm)
{
  //alert("Back.prm="+prm )
  if ( typeof prm== 'undefined' )
   {
     prm=''
   }

   BackHref("HRFB",parent)

}

function MsgI(Txt,Prm)
 {
  parent.vw.MsgI(Txt,Prm)
  return
 }

function Sbm()
{
  var rkv=GetId("rkvid")
  if (rkv == null || rkv == undefined ) return ;
  var rkvl=rkv.value
  var hd=self.location.href
  var prm="w4tipmz2kb.Sbm;"+rkvl
  var a=<m:serverExec expr='S PRM=$P(PRM,";",2,20) W $$SBM^W4SCASK(PRM)' varName='PRM' varValue='prm' />
  //alert("a="+a)
  var ok=ParseTxt(a,";",1,1)
  var msg=ParseTxt(a,";",2,2) 
  var prm=ParseTxt(a,";",3,3)
  if (msg=='' && ok =='0' ) { msg='DATAINVALID' }
  //alert("msg="+msg+"  ok="+ok+"  prm="+prm)
  if (+ok == 0 )
   {
    MsgI(msg,prm);
    rkv.value="";
    return;
   }
  Back()
}

function Cnc()
{
  //alert("Cnc")
  var prm="w4tipmz2kb.Cnc; "
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CNC^W4SCASK(PRM)' varName='PRM' varValue='prm' />
  //alert("Cnc: a="+a)

  if (a == 'BEG') // WAS FIRST IN THIS LEVEL
   {
    prm="w4tipmz2kb.CncBEG"
    var laststage=<m:serverExec expr='N A S A=$$LASTSTAGE^W4SCASK S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
    //alert("laststage="+laststage)
    if ( laststage == "<PUSTO>" ) laststage =" "
    BackHref("HRFB",parent)
   }
 
}

function VP()
{
 return '<m:out expr='$G(%ARG("VP"))' />'
}

function VZ()
{
 return '<m:out expr='$G(%ARG("VZ"))' />'
}

function OnLoad()
{
  //alert("parent.name="+parent.name)
 var rkv=GetId("rkvid")
 if (rkv == null || rkv == undefined ) return ;
 rkv.focus()
} 

function OnUnload()
{
}

</script>

</head>
<body onLoad='OnLoad()' onUnload="OnUnload()" onKeyPress="OnKeyPress(event)" >
<m:if expr='$G(%ARG("VZ"))="ORDNMB"' >
 <div align="center">
  <m:exec expr='W "<span dir="""_$$^%W1DIR_""" style=""color:green;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(10)_";font-weight:bold"" >"_$$^%W1DICT("DONTNOWPRESSENTER")_"</span><br />"' />
 </div> 
</m:if>
<m:exec expr='D ^W4SCASK' />

</m:session>
</body>
</html>



