<html>
<!-- -------------------- w4paytb.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS'  />

<%@ include file="w3dhtml.jsp" %>
<style>
tr { height:50px }
input { height:45px;padding:5px }
select { height:45px }
</style>

<script>

<%@ include file="w1prcg.jsp" %>
<%@ include file="w4digit.jsp" %>

var curid=""

function OnKeyUp(ev,el)
{
 var el1
 var elid=el.id
 if ( elid.indexOf("tnbid") < 0 ) return
 var num = ParseTxt(elid,"tnbid",2,2)
 el1=GetId("tnbid"+(+num+1))
 var cd=ev.keyCode
 if ( !cd ) cd=ev.which
 if ( cd == 13 && el1 !== null && el1 !== undefined ) el1.focus()
}

function Paid(Id)
{
 var idsum,idtip
 var tot=0

 var tb=GetId("tbltnb")
 for ( i=1 ; i < tb.rows.length ; i++ )
 {
   vl=GetVl("tnbid"+i)
   if ( vl !=="" )
   {
    idsum="tnbsum"+i
    if ( Id !== idsum ) tot=+tot+(+GetVl(idsum))
    idtip="tnbtip"+i
    if ( Id !== idtip ) tot=tot-(+GetVl(idtip))
   }
 }
}

function ButVis()
{
  GetId("divbut1").style.display=""
  GetId("divbut2").style.display=""
  GetId("divbut3").style.display="none"
}

function ButNoVis()
{
  GetId("divbut1").style.display="none"
  GetId("divbut2").style.display="none"
  GetId("divbut3").style.display=""
}

function Err(tb,Id,i,MsgKey)
{
  var vl=GetVl(Id)
  if ( vl == "" )
  {
   MsgA(MsgKey)
   tb.rows[i].style.backgroundColor="yellow"
   GetId("tnbmsg"+i).innerHTML=MsgKey
   GetId(Id).focus()
   ButVis()
   return true
  } 
  return false
}

function NoMg(vl)
{
 if ( vl.length < 20 && vl.indexOf("=") < 0 ) return true
 return false
}

function ResOk(res)
{
  if ( res+"" == "0" ) return true
  return false
}

function Ok()
{
 var tb=GetId("tbltnb")
 var res 
 var ok=true
 var tblen= tb.rows.length
 for ( k=1 ; k < tblen ; k++ )
 {
   res=GetVl("tnbres"+k)
   if ( !ResOk(res) ) { ok=false ; break }
 } 
 return ok
}

function SetRes(a,k)
{
   var res=ParseTxt(a,";",2,2)
   var resmsg=""
   //alert("SetRes.res="+res)

   if ( !ResOk(res) )
   {
    resmsg=ParseTxt(a,";",3,200)
   }

   GetId("tnbres"+k).value=res

   if ( ResOk(res) ) // -- OK
   {
    GetId("paid").value=Fmt(+GetVl("paid")+GetVl("tnbsum"+k),2)
    resmsg="OK"
   }
   //alert("resmsg="+resmsg)
   GetId("tnbmsg"+k).innerHTML=unescape(resmsg)
}

function Submit()
{
 var tnbcard=""
 var vl

 var tb=GetId("tbltnb")
 var ssum=0

 ButNoVis()

 for ( k=1 ; k < tb.rows.length ; k++ )
 {
   tb.rows[k].style.backgroundColor=""

   vl=GetVl("tnbid"+k)
   if ( vl == "" )
   {
     if ( Err(tb,"tnbid"+k,k,"WRONGCARDNUMBER") ) return
   }

 }
 var res
 for ( k=1 ; k < tb.rows.length ; k++ )
 {
   res=GetVl("tnbres"+k)
   //alert("k="+k+"  res="+res) 
   if ( ResOk(res) ) continue

   tb.rows[k].style.backgroundColor="yellow"
   if ( k>1 ) tb.rows[k-1].style.backgroundColor="white"

   vl=GetVl("tnbid"+k)
   var prm="w4paym.Submit;"+GetVl("tnbid"+k)+"~"+GetVl("tnbsum"+k)+"~"+GetVl("tnbtip"+k)

   //alert("prm1="+prm+"  k="+k)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$TNB^W4PAYTB(PRM)' varName='PRM' varValue='prm' />
   a=Trim(a)
   a=unescape(a)
   //alert("a="+a + " k="+k) 
   SetRes(a,k)
 }

 if ( Ok() )
 {
   Back()
   return 
 }

  ButVis()
}


function Back()
{
  BackHref("HRFPY")
}

function SetFocus(el)
{
 if ( typeof el == 'undefined' ) return
 if ( el == null || el == undefined ) return
 var Id=el.id
 if ( Id == null || Id == undefined ) return
 if ( Id == "" ) return
 el.style.backgroundColor="lightblue"
 curid=Id
 setCookie("RKVID"+GetJB(),Id,1)
 
 Focus(Id)
}

function OnLoad()
{
  var el=GetId("tnbid1")
  SetFocus(el)
}

</script>
</head>

<body onLoad="OnLoad()" >
 
<div align="center" dir="<m:out expr='$$^%W1DIR' />" >
 <m:exec expr='D ^W4PAYTB($G(%ARG("ORD")),$G(%ARG("TOPAY")),$G(%ARG("RCVD")),$G(%ARG("COLPAY")))' />
</div>

</body>
</m:session>
</html>


















































































































































































