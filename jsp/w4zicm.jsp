<html>
<!-- -------------------- w4zicm.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS D PUT^%W1PRM("VIRTKB",1)'  />

<%@ include file="w3dhtml.jsp" %>
<style>
tr { height:50px }
input { height:35px;padding:5px }
select { height:35px }
</style>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4digit.jsp" %>
<%@ include file="w4virtkb.jsp" %>

var curid=""

function Err(tb,Id,i,MsgKey)
{
  var vl=GetVl(Id)
  if ( vl == "" )
  {
   MsgA(MsgKey)
   tb.rows[i].style.backgroundColor="yellow"
   GetId(Id).focus()
   return true
  } 
  return false
}

function Ok()
{
 var tb=GetId("tblca")
 var res 
 var ok=true
 var tblen= tb.rows.length
 for ( k=1 ; k < tblen ; k++ )
 {
   res=GetVl("zicres"+k)
   if ( !ResOk(res) ) { ok=false ; break }
 } 

 return ok
}

function ResOk(res)
{
  if ( res == "1" ) return true
  if ( res == "OK" ) return true
  return false
}

function SetColorRes(k,bg,fg)
{
     GetId("zicres"+k).style.backgroundColor=bg
     GetId("zicres"+k).style.color=fg
     GetId("resmsg"+k).style.backgroundColor=bg
     GetId("resmsg"+k).style.color=fg
}

function SetRes(a,k)
{
   var res=ParseTxt(a,"~",1,1)
   var resmsg=ParseTxt(a,"~",3,3)

   //alert("SetRes.res="+res+" resmsg="+resmsg) 

   GetId("zicres"+k).value=res

   //alert("resmsg="+resmsg)
   if ( Trim(resmsg) == 'undefined' ) resmsg="NOK" 

   if ( !ResOk(res) ) // -- OK
   {
     SetColorRes(k,"red","yellow")
   }

   if ( ResOk(res) ) // -- OK
   {
    resmsg="OK"
   }
   //alert("SetRes.k="+k)
   GetId("resmsg"+k).innerHTML=Txt4Msg(resmsg)
}

function SetResMz(a)
{
   var res=ParseTxt(a,"~",1,1)
   var resmsg=ParseTxt(a,"~",3,3)

   //alert("SetRes.res="+res+" resmsg="+resmsg) 

   if ( Trim(resmsg) == 'undefined' ) resmsg="NOK" 

   if ( ResOk(res) ) // -- OK
   {
    resmsg="OK"
    GetId("resmzm).innerHTML='<span style="color:green;font-size:<m:out expr='$$^W3FSZ(16)'/>OK</span>'
    return
   }

   GetId("resmzm).innerHTML='<span style="color:red;font-size:<m:out expr='$$^W3FSZ(16)'/>'+Txt4Msg(resmsg)+'</span>'
   return
}

function ShowName(Id)
{
 var vl=GetVl(Id)
 if ( vl !== "" )
 {
  var prm="w4zicm.ShowName;"+vl
  var nm=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$$^W4NAME(PRM) S:A="" A="<PUSTO>" W $$H2U^%L1FRM(A)' varName='PRM' varValue='prm' />
  if ( nm == "<PUSTO>" ) nm=""
  var nmel=GetId("name")
  if (nmel)
  {
   nmel.innerHTML="&nbsp;&nbsp;"+nm
  }
 }
}

function Submit()
{
 var whozic=GetVl("whozic")
 if ( isNaN(whozic) || whozic=="" )
 {
   MsgA("WRONGVALUE")
   GetId("whozic").focus()
   return
 }

 var siba=GetVl("siba")
 if ( siba == "" )
 {
   MsgA("FILLDATA")
   GetId("siba").focus()
   return
 }

 var tb=GetId("tblca")
 var ssum=0
 
 var zicmzm=GetVl("zicmzm")
 if ( zicmzm !=="")
 {
   if ( isNaN(zicmzm) )
   {
     MsgA("WRONGVALUE")
     GetId("zicmzm").focus()
     return
   }

   var tsmzm=GetId("tsmzm")
   if (tsmzm)
   {
    var mz=tsmzm.innerText
   }
   
   if ( +zicmzm > +mz )
   {
     MsgA("SUMTOOMUCH")
     GetId("zicmzm").focus()
     return
   }
 }

 var tsca,tscavl,zicsum
 for ( k=1 ; k < tb.rows.length ; k++ )
 {
  tsca=GetId("cats"+k)
  if ( tsca )
  {
   tscavl=tsca.innerText
   zicsum=GetVl("zicsum"+k)
   if ( isNaN(zicsum) ) 
   {
     MsgA("WRONGVALUE")
     GetId("zicsum"+k).focus()
     return
   }

   if ( +zicsum > +tscavl ) 
   {
     MsgA("SUMTOOMUCH")
     GetId("zicsum"+k).focus()
     return
   }
  }// -- end for

  tstip=GetId("tipts"+k)
  if ( tstip )
  {
   tstipvl=tstip.innerText
   zictip=GetVl("zictip"+k)
   if ( isNaN(zictip) ) 
   {
     MsgA("WRONGVALUE")
     GetId("zictip"+k).focus()
     return
   }

   if ( +zictip > +tstipvl ) 
   {
     MsgA("SUMTOOMUCH")
     GetId("zictip"+k).focus()
     return
   }
  }
 }

 for ( k=1 ; k < tb.rows.length ; k++ )
 {
   tb.rows[k].style.backgroundColor=""
   res=GetVl("zicres"+k)
   //alert("k="+k+" res="+res)
   if ( res !== "" ) continue

   GetId("zicres"+k).value=""
   GetId("zicres"+k).style.color="black"
   GetId("zicres"+k).style.backgroundColor="white"
   GetId("resmsg"+k).innerHTML=""
   GetId("resmsg"+k).style.backgroundColor="white"
 }

 var ord='<m:out expr='$G(%ARG("ORD"))' />'
 var mnl=GetVl("whozic")


 if ( zicmzm > 0 )
 {
   var prm="w4zicm.Submit;"+ord+"~"+zicmzm+"~"+mnl+"~"+ClrVl("siba")
   //alert("prm="+prm)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$$MZZIC^W4ZICM(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
   a=Trim(a)
   if ( a == "<PUSTO>" ) a=""
   SetResMz(a)
 }

 for ( k=1 ; k < tb.rows.length ; k++ )
 {
   res=GetVl("zicres"+k)
   if ( res !== "" ) continue

   tb.rows[k].style.backgroundColor="yellow"
   if ( k>1 ) tb.rows[k-1].style.backgroundColor="white"

   var prm="w4zicm.Submit;"+ord+"~"+GetHTML("nom"+k)+"~"+GetHTML("trid"+k)+"~"+GetVl("zicsum"+k)+"~"+GetVl("zictip"+k)+"~"+mnl+"~"+ClrVl("siba"+k)

   //alert("prm="+prm)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$$CAZIC^W4ZICM(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
   a=Trim(a)
   if ( a == "<PUSTO>" ) a=""
   //alert("a="+a + " k="+k) 
   SetRes(a,k)
 }

 if ( Ok() )
 {
   Back()
   return 
 }
}

var wa=null,sh=0

function w4zicClear(rkv,pr)
{
  if ( typeof pr == 'undefined' ) pr=""
  var el=GetId(rkv)
  if ( el == null || el == undefined ) return
  if ( pr == 'I' )
  {
    el.innerHTML=""
    return
  }

  el.value=""
}

function procDialNo(k)
{
  ifrHide("MUST","ifrmsg")

  if ( Cancel(k) )
   {
     Submit()
     return
    }
}

function procDialYes(prm)
{
  ifrHide("MUST","ifrmsg")

  //alert("procDialNo.prm="+prm)
  var k=ParseTxt(prm,"^",1,1)
  var a=ParseTxt(prm,"^",2,200)
  //alert("procDialNo.k="+k)

  a="OK;000;"+ParseTxt(a,";",3,1000)
  if ( a !== "<PUSTO>" ) { SetRes(a,k) }
  else { GetId("zicres"+k).value=999 }

  MsgA("CARDPASTINDEVICE")
  Submit()
}

function Back()
{
  BackHref("HRFVW")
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

var t

function OnLoad()
{
}

</script>
</head>

<body onLoad="OnLoad()" >
 
<div align="center" dir="<m:out expr='$$^%W1DIR' />" >
 <m:exec expr='D ^W4ZICM($G(%ARG("ORD")))' />
</div>

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</body>
</m:session>
</html>


















































































































































































