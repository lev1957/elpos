<html>
<!-- ----------- w4paykbz.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4PAYKBZ" D ^%W1ARG,^W4CSS' />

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

function MsgI(Txt,Prm,Style,wd,hg,left,top,kind)
 {
  var win=parent.parent.vw
  var id="ifrmsg"
  MsgIfr(win,id,Txt,Prm,Style,wd,hg,left,top,kind)
 }

function ShowPage(vt)
{
    //alert("ShowPage : "+vt )

    if (vt)
    {
     var to="w4paykbz.jsp?JB=<m:out expr='$G(JB)' />"
     parent.fn.location.replace(to)
     //alert("to="+to)
     var to="w4payvw.jsp?JB=<m:out expr='$G(JB)' />&VT=3&CER=<m:out expr='$G(%ARG("CER"))' />"
     parent.vw.location.replace(to)
    }

    if (!vt)
    {
     var to="w4payfn.jsp?JB=<m:out expr='$G(JB)' />"
     parent.fn.location.replace(to)
     var to="w4payvw.jsp?JB=<m:out expr='$G(JB)' />"
     parent.vw.location.replace(to)
    }

    var to="w4paybt.jsp?JB=<m:out expr='$G(JB)' />"
    parent.bt.location.replace(to)
}

function Sbm()
{
  var rkv=GetId("rkvid")
  if (rkv == null || rkv == undefined ) return ;
  var rkvl=rkv.value
  var hd=self.location.href
  var prm="w4paykbz.Sbm;"+rkvl
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SBM^W4PAYKBZ(PRM)' varName='PRM' varValue='prm' />
  //alert("a="+a)
  var ok=ParseTxt(a,";",1,1)
  var msg=ParseTxt(a,";",2,2) 
  var prm=ParseTxt(a,";",3,3)
  if (msg=='' && ok =='0' ) { msg='DATAINVALID' }
  //alert("Sbm:msg="+msg+"  ok="+ok+"  prm="+prm)
  if (ok == '0' )
   {
    MsgIfr(parent.vw,"ifrmsg",msg,prm);rkv.value="";return;
   }
   
  if (a == '1') 
   {
    ShowPage(1)
    return
   }
  if (a == 'END') 
   {
     parent.vw.PayCA()
     //console.log("w4paykbz")
     self.location.replace("w4paykbz.jsp?JB="+GetJB()+"&SHOW=0")
     return
   }
}

function Cnc()
{
  //alert("Cnc")
  var prm="w4paykbz.Cnc; "
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CNC^W4PAYKBZ(PRM)' varName='PRM' varValue='prm' />
  //alert("Cnc: a="+a)
  if (a == '1') 
   {
     ShowPage(1) 
   }
  if (a == 'BEG') 
   {
    prm="w4paykbz.Cnc1"
    var b=<m:serverExec expr='S SEFROM="W4PAYKBZ" D VOZVR^W4PAYKBZ W 1' varName='PRM' varValue='prm'/>
    ShowPage(0)
   }
 
}

function OnLoad()
{
  //alert("parent.name="+parent.name)
 var rkv=GetId("rkvid")
 if (rkv == null || rkv == undefined ) return ;
 rkv.focus()
} 
</script>

</head>
<body onLoad='OnLoad()' onKeyPress="OnKeyPress(event)" >
<m:exec expr='D ^W4PAYKBZ' />

</m:session>
</body>
</html>


