<html>
<!-- ----------- w4paykbp.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4PAYKBP" D ^%W1ARG,^W4CSS' />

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
     var to="w4paykbp.jsp?JB="+GetJB()+"&VT=<m:out expr='$G(%ARG("VT"))' />"
     parent.fn.location.replace(to)
     //alert("to="+to)
     var to="w4payvw.jsp?JB="+GetJB()+"&VT=<m:out expr='$G(%ARG("VT"))' />&CAP=1"
     parent.vw.location.replace(to)
    }

    if (!vt)
    {
     var to="w4payfn.jsp?JB="+GetJB()
     parent.fn.location.replace(to)
     var to="w4payvw.jsp?JB="+GetJB()
     parent.vw.location.replace(to)
    }

    var to="w4paybt.jsp?JB="+GetJB()
    parent.bt.location.replace(to)
}

function Sbm()
{
  var rkv=GetId("rkvid")
  if (rkv == null || rkv == undefined ) return ;
  var rkvl=rkv.value
  var hd=self.location.href
  var prm="w4paykbp.Sbm;"+rkvl
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SBM^W4PAYKBP(PRM)' varName='PRM' varValue='prm' />
  //alert("a="+a)
  var ok=ParseTxt(a,";",1,1)
  var msg=ParseTxt(a,";",2,2) 
  var prm=ParseTxt(a,";",3,3)
  if (msg=='' && ok =='0' ) { msg='DATAINVALID' }
  //alert("msg="+msg+"  ok="+ok+"  prm="+prm)
  if (ok == '0' ) // ----- data error
   {
    MsgIfr(parent.vw,"ifrmsg",msg,prm);
    rkv.value=""
    return
   }
   
  if (a == '1') // -- valid data
   {
    ShowPage(1)
    return
   }

  if (a == 'END') // --- last field was input
   {
     parent.vw.location.replace("w4payvw.jsp?JB="+GetJB()+"&VT=3")
     self.location.replace("w4paykb.jsp?JB="+GetJB()+"&VT=3")
     return
   }
}

function Cnc()
{
  //alert("Cnc")
  var prm="w4paykbp.Cnc; "
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CNC^W4PAYKBP(PRM)' varName='PRM' varValue='prm' />
  //alert("Cnc: a="+a)
  if (a == '1') 
   {
     ShowPage(1) 
   }
  if (a == 'BEG') 
   {
    prm="w4paykbp.Cnc1"
    var b=<m:serverExec expr='S SEFROM="W4PAYKBP" D VOZVR^W4PAYKBP W 1' />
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
<m:exec expr='D ^W4PAYKBP' />

</m:session>
</body>
</html>


