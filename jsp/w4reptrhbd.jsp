<html>
<!-- -------------------- w4reptrhbd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<style>
table { cellpadding: 1px }
td { padding-right: 8px;
     padding-left: 8px;
   }
</style>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<%@ include file="w3dhtml.jsp" %>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w3calc.jsp" %>

function ChangeRepTrhOrds()
{
  var vl=GetVl("reptrhords")

  var hrf=HrefWithoutFirst(self)
  hrf=HrefWithoutPrmS(hrf,"&REPTRH")
  hrf=hrf+"&REPTRH="+vl
  hrf=HrefWithoutPrmS(hrf,"&HZMH")
  hrf=hrf+"&HZMH="+GetVl("hzmh")
  //alert("hrf="+hrf)
  self.location.replace(hrf)
}

function ChangeRepTrhShow()
{
  var vl=GetVl("reptrhshow")
  var hrf=HrefWithoutFirst(self)
  hrf=HrefWithoutPrmS(hrf,"&SIK")
  hrf=hrf+"&SIK="+(1-vl)
  self.location.replace(hrf)
}

var elold=null

function ShowOrd(Nom)
{
 //clearTimeout(tOut)
 Dly=0
 var el=GetId("ord"+Nom)
 if ( el !== null && el !== undefined )
 {
  var elc=el.cells[0]
  if ( elc !== null && elc !== undefined )
  {
   CurrentBorder(elc)
  }
 }
 var prm="w4dlvord.ShowOrd;<m:out expr='$G(%ARG("HIST"))' />" 
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D KILL^%W1PRM("SAVEORD") D:+$$VIEWRCV^W4DLVORD=0&(PRM=2) PUT^%W1PRM("WINDLV",1) W 1' varName='PRM' varValue='prm' />

 var hrf=HrefWithoutFirst(self)
 PutHrf("HRF-S",hrf)  // HREF

 var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+Nom+"&VIEW=1&FIRST=1"
 //alert("to="+to)

 CallIfr(to,"ifr",self,10,"94%","96%","3%","2%")
} 

function ChangeCursor(El)
{
  El.style.cursor="pointer"
} 

function ShowDep(el,dep,dt1,dt2)
{
  if ( elold !== null ) elold.style.border=""
  el.cells[0].style.border="2px brown solid"
  elold=el.cells[0]

  var to="w4depprt.jsp?JB="+GetJB()+"&DEP="+dep+"&DT1="+dt1+"&DT2="+dt2
  CallIfr(to,"ifr",self,10,"98%","98%","1%","1%")
}

function Sort()
{
  var sort=GetVl("sort")
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&SORT")
  hrf=hrf+"&SORT="+sort
  self.location.replace(hrf)
}

function OnLoad()
{
  vl=GetVl("reptrhords")
  if ( vl == 1 )
  {
   GetId("hzmh").disabled=false
  }

  if ( vl == 2 )
  {
   GetId("hzmh").checked=false
   GetId("hzmh").disabled=true
  }

 <m:if expr='+$G(%ARG("SHOW"))=.5'>
  parent.hd.location.replace("w4repback.jsp?JB="+GetJB())
 </m:if>
}

</script>
</head>

<body onLoad='OnLoad()' >
 <div align="center">
  <m:exec expr='D ^W4REPTRH' />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































