var shmv=0
function GetShmv()
{
 shmv=shmv+1
 return shmv
}

function SaveAndBack()
{
 Save(0)
 BackBO(false)
}

function BackBO(ask)
{
 if ( typeof ask == 'undefined' ) ask=true
 window["wasbosv"]="0"

 if (ask)
 {
   AskSave(false)

   <m:if expr='$$KBVRT^W4PRM'>
    var sv=window["wasbosv"]
    //alert("sv="+sv)
    delete window["wasbosv"]
    if ( sv !== '0' && sv !=='-1' ) return
   </m:if>
 }
 delete window["wasbosv"]
 BackBO1()
}

function BackBO1()
{
 <m:if expr='$G(%ARG("WIN"))="IFR" '>
  var hdtbl=GetId("hdtbl",parent.parent.hd)
  if ( hdtbl !== null && hdtbl !== undefined ) hdtbl=GetId("hdtbl",parent.parent.parent.hd)
  if ( hdtbl !== null && hdtbl !== undefined ) hdtbl.style.display=""

  var ifr='<m:out expr='$G(%ARG("MYID"))' />'
  if ( ifr=='' ) ifr='ifrmsg'
  var rld=getCookie("RELOAD"+GetJB())
  //alert("rld="+rld)
  if ( rld == '1' )
   {
    setCookie("RELOAD"+GetJB(),"",0) 
    parent.location.reload()
    return
   }
  //alert("ifr="+ifr)
  parent.ifrHide('MUST',ifr)
  return 
 </m:if>

 <m:if expr='$$TELEPHONE^W4PRM' >
  var to="w3stam.jsp?JB="+GetJB()
  var phref=parent.location.href
  var w=parent 
  if ( phref.indexOf("w3bor.jsp") > -1 ) w=self
  w.location.replace(to)
  return
 </m:if>

 <%@ include file="w4prsmnback.jsp" %>

 var win=parent

 if ( BackHref("HRFB",win) ) return

 <m:if expr='$$GET^%W1PRM("W4BO")' >
  parent.location.replace("w4mitems.jsp?JB="+GetJB())
  return;
 </m:if>

 var a=parent.parent.hd.document.getElementById("items")
 if ( a !== null && a !== undefined )
 {
  a.selectedIndex=0
  parent.parent.hd.ToItems()
 }
}


function ClearSrc()
{
 var src=GetSrcId()
 if (src==null || src==undefined) return ;
 src.value=""
}

function GetSRCH()
{
 //alert ("GetSRCH="+ document.getElementById("srcid").value)
 var src=GetSrcId()
 if (src==null || src==undefined) return ;
 var vl=GetSrcId().value
 //alert("vl0="+vl)
 if ( vl.substr(0,1) == "&" || vl.length>9 )
 {
   vl=ClearScanCode(vl)
 }
 //alert("vl="+vl)
 return vl
}

function KeyPress(VL,ev)
{
 //alert("KeyPress.VL="+VL+"  ev.KeyCode="+ev.keyCode)
 if (ev.keyCode===13)
  {
   ClickSrch()
  }
}

function ClickSrch()
{
 var VL=GetSrcId()
 if (VL===null ) return;
 if (VL===undefined ) return;
 var vl=VL.value
 //alert("vl0="+vl)
 if ( vl.substr(0,1) == "&" )
 { 
  vl=ClearScanCode(vl)
  GetSrcId().value=vl
 }

 //alert("vl="+vl)
 Search(vl)
}

