<html>
<!-- ------------------ w4fnddlv.jsp ------------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<title>Registry</title>

<m:exec expr="D ^%W1ARG,^W3CSS,^W4CSS" />

<style>

 #TblFnd {
  <m:out expr='$$RAD^W3CSM' />;
  <m:out expr='$$GRAD^W3CSM("#EFEFEF","#FFFFFF")' />
 }

</style>

<%@ include file="w3dhtml.jsp" %>

<script type="text/javascript">

<%@ include file="w1proc.jsp" %>
<%@ include file="w4proc.jsp" %>

function OnKeyPress(ev,el)
{
 var cd=ev.keyCode
 if ( !cd ) cd=ev.which
 if ( EnterPressed(cd) ) FindOrd() 
}

function OnChangePrm()
{
}

function Back()
{
 if ( Back2HrfFirst("HREFLS") ) return

 self.location.replace(OrdDetFirst()) 
}

function Clvl(fld)
{
  fld=fld.replace(/\~/g,"")  ;
  fld=Clear(fld);
  return fld;
}

function SameDate()
{
  GetId("ADDATIDyy").value=GetId("MEDATIDyy").value
  GetId("ADDATIDmm").value=GetId("MEDATIDmm").value
  GetId("ADDATIDdd").value=GetId("MEDATIDdd").value
}

function FindCust(nmid)
{
 var fnd=ClrVl("NAME")
 var to="w4findtb.jsp?JB="+GetJB()+"&FIND="+fnd+"&GL=LKH&ID1=NAME"
 //alert("to="+to)
 CallIfr(to,'ifr',self,10,"40%","80%","30%","10%")
}

function ShowOrd()
{
 var ord=GetVl("kindnmb")+GetVl("order")
 ViewOrder(ord,"",0,1)
}

function FindOrd()
{
 var hrf=HrefWithoutFirst(self)
 PutHrf("HREFDLV-S",hrf)
 PutHrf("HRF-S",hrf)

 var ord=GetVl("kindnmb")+GetVl("order")

 var vwdlv=0
 <m:if expr='$$NOVWDLVO^W4PRM'>
  vwdlv=1
 </m:if>

 if ( ViewOrder(ord,"",vwdlv) ) return 

 var hzmlak=ClrVl("HZMLAK")
 if (ord.substr(0,1) == "W" || ord.substr(0,1) == "w" && hzmlak== "")
 { 
   hzmlak=ord.substr(1)
 }

 var to=DlvOrdSite()
 to=to+"&LKH="+GetVl("NMB")
 to=to+"&NAME="+ClrVl("NAME")
 to=to+"&COMP="+ClrVl("COMP")
 to=to+"&TELB="+GetVl("TELB")
 to=to+"&PELE="+GetVl("PELE")
 to=to+"&IR="+ClrVl("CITY")
 to=to+"&MEDAT="+GetVl("MEDAT:D")
 to=to+"&ADDAT="+GetVl("ADDAT:D")
 to=to+"&MESUM="+GetVl("MESUM")
 to=to+"&ADSUM="+GetVl("ADSUM")
 to=to+"&HZMLAK="+hzmlak
 to=to+"&REST="+GetVl("REST")
 to=to+"&NCA="+GetVl("NCA")
 //to=to+"&ORDKIND=ALL"
 to=to+"&MKR="+GetVl("selmkr")
 to=to+"&MKBL="+GetVl("MKBL")
 to=to+"&SLH="+GetVl("SLH")
 to=to+"&KNDO="+GetVl("kindords")
 to=to+"&SUGTS="+GetVl("paymkind")

 var gllink=document.getElementsByName("gllink")
 if ( gllink[1].checked )
 { to=to+"&GLLINK=W4LINKDR" }

 <m:if expr='$G(%ARG("COPY"))'>
  to=to+"&HIST=2"
 </m:if>

 MsgI("WAIT")
 var proc='self.location.replace(\"'+to+'\")'
 //alert("proc="+proc)
 setTimeout(proc,200)
}

function OnLoad()
{
 <m:if expr='$$KBVRT^W4PRM'>
  <%@ include file="w4kbabcfoc.jsp" %>
  KbVrtShow()
 </m:if>

 GetId("order").focus()
}
</script>
</head>

<body class="noselect" onLoad="OnLoad()" onMouseDown="ifrHide('MUST')" onKeyPress="OnKeyPress(event,this)" >

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

<m:exec expr='D ^W4FNDDLV' />

</m:session>
</body>
</html>






















































































































































































