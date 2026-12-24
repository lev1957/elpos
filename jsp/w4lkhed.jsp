<html>
<!-- -------------------- w4lkhed.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^W3CSS,^%W1ARG S %ARG("W4LKHED")=1' />

<m:if expr='+$G(%ARG("JB"))=0' >
  <m:setSessionId expr='$$^%W1SsID("W4LKHED")' />
</m:if>

<m:if expr='($G(%ARG("RKV"))="")=0' >
 <m:exec expr='D INIT^W4LKHED' />
</m:if>

<m:if expr='($G(%ARG("RKV"))="")' >
 <m:exec expr='D INIT0^W4LKHED' />
</m:if>

<style>
 td {font-size:<m:out expr='$$^W3FSZ(11)'/> }
</style>
<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4sort.jsp" %>

var cnt=0
var sec=0 

function AddCnt()
{
 cnt=cnt+1
 return cnt
}

function ShowPsw(lv)
{
 if ( typeof lv == 'undefined' ) lv=''
 var wd,hg
 wd=InnerWidth(self)
 hg=InnerHeight(self)

 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4chkpsw.jsp?JB="+GetJB()
 to=to+"&LVL="+lv

 fr.src=to
 //alert("src="+fr.src)
 fr.style.left="40%"
 fr.style.width="20%"
 fr.style.height="60%"
 fr.style.top="15%"
 fr.style.visibility="visible"
}

function PswOk()
{
 var rkv=GetVl("rkv")
 Search1(rkv)
}

function Search()
{
 var rkv=GetVl("rkv")
 if ( rkv == "" )
 {
   MsgA("CHOICEFIELD")
   return
 }

 <m:if expr='$G(@$$^W4PRM@("CHNISCR"))'>
  if ( rkv == "ISCR" )
  {
   ShowPsw("CHNISCR")
   return
  }
 </m:if>

 Search1(rkv)
}

function Search1(rkv)
{
 var to="w4lkhed.jsp"

 var vld='0'

 var valel=document.getElementsByName("valid")
 if ( valel[0].checked ) vld='1' 
 if ( valel[1].checked ) vld='2' 
 ;
 to=to+"?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />"
 to=to+"&SUGL="+GetVl("group")
 to=to+"&MELKH="+GetVl("melkh")
 to=to+"&ADLKH="+GetVl("adlkh")
 to=to+"&LKH1="+U2L(GetVl("lkhname"))
 to=to+"&COMP="+GetVl("comp")
 //to=to+"&TZ="+GetVl("tz")
 to=to+"&CITY="+GetVl("city")
 to=to+"&TEL="+GetVl("tel")
 to=to+"&ADVSEARCH=<m:out expr='$G(%ARG("ADVSEARCH"))' />"
 to=to+"&VALID="+vld
 to=to+"&CREDONLY="+GetVl("credonly")
 to=to+"&RKV="+rkv

 PutHrf("HRFL",HrefWithoutFirst(self))
 //alert(to)
 self.location.replace(to)

}

function Submit()
{
 var t=GetId("TblLkh")
 var i,a,Id,lk,chn,vl,prm
 for ( i=1 ; i<t.rows.length ; i++ ) 
 {
   Id=t.rows[i].cells[1].id
   lk=Id.substr(3)
   chn=GetId("chn"+lk)
 
   if ( chn !== null && chn !== undefined )
   {
     if ( chn.checked )
     {
      vl=GetVl("rkv"+lk)
      prm="w4lkhed.Submit;<m:out expr='$G(%ARG("RKV"))' />;"+lk+";"+vl
      //alert("prm="+prm)
      a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETVL^W4LKHED(PRM)' varName='PRM' varValue='prm' />
     }
   }
 }
  
 Back()
}

function Back()
{
 var hrf=self.location.href
 <m:if expr='$L($G(%ARG("RKV")))'>
  hrf=HrefWithoutPrmS(hrf,"&RKV=")
  self.location.replace(hrf)
  return
 </m:if>

 if ( BackHref("HRFB") ) return
 return

}

function OpenCust(cust)
{
 var el=GetId("lkh"+cust)
 CurrentBorder(el)
 var to="w4custtb.jsp?JB="+GetJB()+"&FIRST=1&CODE="+cust
 CallIfr(to,"ifr",self,10,"96%","96%","2%","2%")
}

function SetChn(e)
{
  var e1=e.target
  //alert("e1="+e1)
  if ( e1 == null || e1 == undefined ) return
  var Id=e1.id
  //alert("Id="+Id)
  if ( Id == null || Id == undefined ) return
  var lk=Id.substr(3)
  var chn=GetId("chn"+lk)
  if ( chn == null || chn == undefined ) return
  chn.checked = true
}

function OnLoad()
{
 var tb=GetId("TblLkh")
 if ( tb !== null && tb !== undefined )
 { 
  InputClickListener("",tb,"SetChn(e)")

  tb.addEventListener('keydown',function(e) {
   if ( e.target instanceof HTMLTextAreaElement || e.target instanceof HTMLInputElement || e.target instanceof HTMLSelectElement )
    {  
      SetChn(e)
    }
  });
 }
}

</script>
</head>
<body onLoad='OnLoad()'>
<div align="center" dir="<m:out expr='$$^%W1DIR' />" >
 <m:if expr='$G(%ARG("RKV"))=""' >
  <m:exec expr='D ^W3HZGLKH' />

  <br />
  <hr>
  <m:exec expr='D ^W4LKHED' />
  <br />
  <hr>
  <div dir="<m:out expr='$$^%W1DIR' />" >
   <m:exec expr='D ^W4SBMBCK("Search()","SHOW")' />
  </div>
</m:if>

 <m:if expr='($G(%ARG("RKV"))="")=0' >
  <m:exec expr='D TBL^W4LKHED' />
 </m:if>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































