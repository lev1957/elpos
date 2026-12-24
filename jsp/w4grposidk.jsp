<html>
<head>
<!-- ---------------- W4GRPOSIDK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" />

<m:if expr="$G(MSD)" >
  <m:exec expr='D PUT^%W1PRM("MSD",MSD)' />
</m:if>

<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1procg.jsp" %>
<%@ include file="w1tbl.jsp" %>

function ShowPos(el,ev)
{
 var to=""
 var Y=ParseTxt(GetMouseXY(ev),";",2,2)
 var top=+Y-50
 var divprn=GetId("divpos")
 divprn.style.top=top+"px"
 divprn.style.left="600px"
 divprn.style.height="250px"
 divprn.style.visibility="visible"
}

function ClosePos()
{
 GetId("divpos").style.visibility="hidden"
}

function OnClickPos(gr,pos)
{
  WasChange()
  GetId("chn"+gr).checked=true
  var nompos=GetId("nom"+gr+"_"+pos)
  var chkpos=GetId("pos"+gr+"_"+pos)

  if ( chkpos !== null && chkpos !== undefined )
  {
   if ( chkpos.checked ) 
    {
     nompos.style.color="black"
    } 
   else
    {
     nompos.style.color="pink"
    }
  }
}

function WasChange()
{
 setCookie("CHNPOS"+GetJB(),"1",1)
}

function ShowPage()
{
 self.location.replace(self.location.href)
}
</script>
</head>

<body onMouseUp="ifrHide('MUST')" >
<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<m:exec expr='D ^W4GRPOS' />

<div id="divpos" style="width:200px;height:3px;visibility:hidden;position:absolute;background-color:lightyellow;color:black;border:1px solid black">
 <m:exec expr='D ^W4POSLST' />
</div> 

</m:session>
</body>
</html>




