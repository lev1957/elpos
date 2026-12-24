<html>
<!-- -------------------- w4thnhd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4IN' />
<style>
td { padding:5px }
</style> 

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4search.jsp" %>

function ChangeDat()
{
 var to="w3stam.jsp?JB="+GetJB()
 parent.rep.location.replace(to)
}

function HideCols(TblId,num)
{
 var t=GetId(TblId)
 if ( t == null ) return
 for (var i=0 ; i < t.rows[0].cells.length ; i++ )
 {
   if ( i > num )
   {
    t.rows[0].cells[i].style.visibility="hidden"
   } 
 }
}

function CouriersPlan()
{
 HideCols('Tbl',1)
 GetId("plan").style.visibility="visible"

 var to="w4slplan.jsp?JB="+GetJB()+"&DAT="+GetVl("DAT")
 //alert("to="+to)
 parent.rep.location.replace(to)
}

function Submit(dep)
{
   if ( typeof dep == 'undefined' ) dep='0'
   dep=dep+""
   //alert("dep="+dep)
   var hrf=HrefWithoutFirst(parent)
   PutHrf("REPBACK-S",hrf)

   var DOP=""
   DOP=DOP+"&MESHAA="+GetVl("MESHAA:T")
   DOP=DOP+"&ADSHAA="+GetVl("ADSHAA:T")

   if ( dep == '1.5')
   {
    var to="w4thnperhd.jsp?JB="+GetJB()+"&FIRST=1"+DOP
    self.location.replace(to)
    return
   }

   var prm="&DEP="+dep
   if ( dep =='1.7' ) DOP="&DAY=1"
   if ( dep =='1.8' ) DOP="&LATE=1"
   if (dep == '1.9' )
   {
     var to="w4deprkz.jsp?JB="+GetJB()
     parent.location.replace(to)
     return
   }

   if ( dep =='2' ) prm="&SET=1"

   var to="w4thnrep.jsp?JB="+GetJB()+"&DAT="+GetVl("DAT")+prm+"&SHOW=1"+DOP
   //alert("to="+to)
   parent.rep.location.replace(to)

   var hrf=HrefWithoutFirst(self)
   hrf=HrefWithoutPrmS(hrf,"&SHOW")
   self.location.replace(hrf+"&WAIT=1")
} 

function Back(clr)
{
 if ( typeof clr == 'undefined' ) clr="0"
 var prm="w4thnhd.Back;"+GetVl("DAT")
 if ( clr !=='1') {
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM)  D CLRFLAG^W4SLPLAN(PRM) W 1' varName='PRM' varValue='prm' />
 }
 if ( BackHref("HRB",parent) ) return ;
 var to="w4hzgmlz.jsp?JB="+GetJB()+"&DLVCSR=1"
 parent.location.replace(to)
} 

function HideCv()
{
  //console.log("HideDivCv=" + typeof parent.rep.HideDivCv)
  if ( typeof parent.rep.HideDivCv == 'function' ) parent.rep.HideDivCv()
}

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' onClick='HideCv()' >

 <div align="center">

  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>
     <m:out expr='$$^%W1DICT("WORKPROGRAMM")' />

   </td>
  </tr>
  </table>

 <m:if expr='$G(%ARG("WAIT"))' >
  <table style="direction:<m:out expr='$$^%W1DIR' />;font-size:<m:out expr='$$^W3FSZ(14)' />">
   <tr><td><m:out expr='$$^%W1DICT("WAIT")' /></td></tr>
  </table>
 </m:if>

 <m:if expr='+$G(%ARG("WAIT"))=0' >
 <table id="Tbl" dir="<m:out expr="$$^%W1DIR" />" border="0" width="100%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>
     <td width="15%">
       <table><tr>
        <m:exec expr='S %W1DAT("CLND")="2;200;100",%W1DAT("CHANGE")=1 D ^%W1DAT("DAT",$$^W4DZ+1,$$^%W1DICT("TODATE"))' />
       </tr></table>
      </td>

      <m:exec expr='D SELTIME^W4THN("MESHAA","MESHAA")' />
      <m:exec expr='D SELTIME^W4THN("ADSHAA","ADSHAA")' />
      <td colspan="4" width="<m:out expr='$S($$1024^W4WDSCR:40,1:50)' />%">
       &nbsp;
      </td>
   </tr>

   <tr>
      <td>
       <m:exec expr='W $$NBSP^%L1FRM(14) D ^W4BUTTON("sbm",$$^%W1DICT("GENERALREPORT"),"Submit(0)","color:green")' />
      </td>
      <td><m:exec expr='D ^W4BUTTON("dep",$$^%W1DICT("DEPARTMENTREPORT"),"Submit(1)","color:green")' /></td>
      <td><m:exec expr='D ^W4BUTTON("dep1",$$^%W1DICT("DEPPERIODREPORT"),"Submit(1.5)","color:red")' /></td>
      <td><m:exec expr='D ^W4BUTTON("dep1",$$^%W1DICT("DEPPERDATESREPORT"),"Submit(1.9)","color:red")' /></td>
      <td><m:exec expr='D ^W4BUTTON("dep2",$$^%W1DICT("DEPDAYREPORT"),"Submit(1.7)","color:blue")' /></td>
   <m:if expr='$$1024^W4WDSCR'> 
    </tr>  
    <tr><td width="10%">&nbsp;</td>
   </m:if>
      <td><m:exec expr='D ^W4BUTTON("late",$$^%W1DICT("LATEORDERS"),"Submit(1.8)","color:blue")' /></td>
      <td><m:exec expr='D ^W4BUTTON("dep3",$$^%W1DICT("SETREPORT"),"Submit(2)","color:green")' /></td>
      <td><m:exec expr='D ^W4BUTTON("plan",$$^%W1DICT("COURIERSPLAN"),"CouriersPlan()","color:green")' /></td>
      <td><m:exec expr='D ^W4BUTTON("backid",$$^%W1DICT("BACK"),"Back()","color:red")' /></td>
      <m:if expr='+$$1024^W4WDSCR=0'>
        <td width="20%">&nbsp;</td>
      </m:if>
   </tr> 

  </table>
 </m:if>

 </div>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































