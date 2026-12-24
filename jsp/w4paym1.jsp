<html>
<!-- -------------------- w4paym.jsp ---------------- -->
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
 if ( elid.indexOf("caid") < 0 ) return
 var num = ParseTxt(elid,"caid",2,2)
 el1=GetId("caid"+(+num+1))
 var cd=ev.keyCode
 if ( !cd ) cd=ev.which
 if ( cd == 13 && el1 !== null && el1 !== undefined ) el1.focus()
}

function Paid(Id)
{
 var idsum,idtip
 var tot=0

 var tb=GetId("tblca")
 for ( i=1 ; i < tb.rows.length ; i++ )
 {
   vl=GetVl("caid"+i)
   if ( vl !=="" )
   {
    idsum="casum"+i
    if ( Id !== idsum ) tot=tot+(+GetVl(idsum))
    idtip="catip"+i
    if ( Id !== idtip ) tot=tot-(+GetVl(idtip))
   }
 }
}

function ButVis()
{
  if ( EMV() )
  {
   GetId("divbut1").style.display=""
   GetId("divbut3").style.display=""
   return
  }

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
   GetId(Id).focus()
   ButVis()
   return true
  } 
  return false
}

function ErrDate(tb,idmm,idyy,i,MsgKey) 
{
 var d = new Date
 var yymmcur=d.getFullYear()+""+LeadZero(d.getMonth(),2)
 //alert("yymmcur="+yymmcur)
 var yymmcard=GetVl(idyy)+GetVl(idmm)
 //alert("yymmcard="+yymmcard)
 if (yymmcard < yymmcur )
 {
  MsgA(MsgKey)
  tb.rows[i].style.backgroundColor="yellow"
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

function Ok()
{
 var tb=GetId("tblca")
 var res 
 var ok=true
 var tblen= tb.rows.length
 for ( k=1 ; k < tblen ; k++ )
 {
   res=GetVl("cares"+k)
   if ( !ResOk(res) ) { ok=false ; break }
 } 

 return true // --- 20/03/22
 return ok
}

function ResOk(res)
{
  if ( res == "000" ) return true
  if ( res == "0" ) return true
  return false
}

function SetColorRes(k,bg,fg)
{
     GetId("cares"+k).style.backgroundColor=bg
     GetId("cares"+k).style.color=fg
     GetId("res"+k).style.backgroundColor=bg
     GetId("res"+k).style.color=fg
}

function SetRes(a,k)
{
   var res=ParseTxt(a,";",2,2)
   var stout=ParseTxt(a,"~",3,3)
   var viz=stout.substr(19,4)+"..."

   //alert("res="+res) 
   if ( res == "003" )
   {
    GetId("asm"+k).readOnly=false
    GetId("asm"+k).style.backgroundColor="white"
   }
   //alert("res="+res+"  a="+a)
   if ( !ResOk(res) && res.length == 3 )
   {
    var resmsg=ParseTxt(a,";",3,20)
    if (true) // if (resmsg == "" )
    {
      if ( +res == 987 )
      {
        resmsg="The card was paid in this order !"
      }
      else
      {
       var prm="w4paym.SetRes;"+res
       var txt=<m:serverExec expr='N A S PRM=$$^W4PRMSRV(PRM) S A=$$CLWEB^%L1FRM($$H2U^%L1FRM($G(^[$$^W3MAIN]KOD(+PRM)))) S:A="" A="*** ERROR "_PRM W A' varName='PRM' varValue='prm' />
       txt=Trim(txt)
       resmsg=unescape(txt)
       //alert("resmsg="+resmsg)
      }
    }
   }
   if ( EMV() ) GetId("caid"+k).value=viz

   GetId("cares"+k).value=res

   if ( !ResOk(res) ) // -- OK
   {
     SetColorRes(k,"red","yellow")
   }

   if ( ResOk(res) ) // -- OK
   {
    GetId("paid").value=Fmt(+GetVl("paid")+GetVl("casum"+k),2)
    GetId("itra").value=Fmt(+GetVl("itra")-GetVl("casum"+k),2)
    resmsg="OK"
   }

   GetId("res"+k).innerHTML=resmsg
}

function Submit()
{
 var cacard=""
 var mmid="",vlmmid=""
 var yyid="",vlyyid=""
 var cacvv="",vlcvv=""
 var catz="",vltz=""
 var casum="",vlsum=""
 var catip="",vltip=""
 var vl

 var tb=GetId("tblca")
 var ssum=0

 var emv=EMV()
 //alert("emv="+emv)
 if ( !emv) ButNoVis()

 for ( k=1 ; k < tb.rows.length ; k++ )
 {
   tb.rows[k].style.backgroundColor=""

   res=GetVl("cares"+k)
   if ( ResOk(res) ) continue

   GetId("cares"+k).value=""
   GetId("cares"+k).style.color="black"
   GetId("cares"+k).style.backgroundColor="white"
   GetId("res"+k).innerHTML=""
   GetId("res"+k).style.backgroundColor="white"
   

   vl=GetVl("caid"+k)
   if ( vl == "" && !emv )
   {
     if ( Err(tb,"caid"+k,k,"WRONGCARDNUMBER") ) return
   }

   if ( NoMg(vl) && !emv )
   {
     if ( ErrDate(tb,"mmid"+k,"yyid"+k,k,"PAGTOKEF") ) return

     if ( Err(tb,"cacvv"+k,k,"CVVWRONG") ) return
     if ( Err(tb,"yyid"+k,k,"TZWRONG") ) return
     if ( Err(tb,"casum"+k,k,"SUMWRONG") ) return
   }
 }
 var res,wa
 for ( k=1 ; k < tb.rows.length ; k++ )
 {
   res=GetVl("cares"+k)
   //alert("res="+res)

   if ( ResOk(res) || +res > 0 ) continue

   tb.rows[k].style.backgroundColor="yellow"
   if ( k>1 ) tb.rows[k-1].style.backgroundColor="white"

   vl=GetVl("caid"+k)
   if ( emv ) vl=""

   if ( !NoMg(vl) || emv ) 
   {
    var prm="w4paym.Submit-MG;"+k+"~"+vl+"~"+GetVl("catz"+k)+"~"+GetVl("casum"+k)+"~"+GetVl("catip"+k)+"~"+GetVl("asm"+k)
    //alert("k="+k+" prm="+prm) 
    var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N K S K=$P(PRM,"~") D KILL^%W1PRM("RES"_JB_"_"_K) J CAMG^W4PAYM(JB,PRM) W "WAIT"' varName='PRM' varValue='prm' />
    continue
   } 

   var cayy=GetVl("yyid"+k)
   cayy=cayy.substr(2) 
   var prm="w4paym.Submit;"+GetVl("caid"+k)+"~"+GetVl("mmid"+k)+"~"+cayy+"~"+GetVl("cacvv"+k)+"~"+GetVl("catz"+k)+"~"+GetVl("casum"+k)+"~"+GetVl("catip"+k)+"~"+GetVl("asm"+k)

   //alert("prm1="+prm+"  k="+k)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CAARM^W4PAYM(PRM)' varName='PRM' varValue='prm' />
   a=Trim(a)
   //alert("a="+a + " k="+k) 
   SetRes(a,k)
 }

 if ( !NoMg(vl) || emv ) 
 {
   wa=setTimeout("Wait4Res()",1000)
   return
 } 

 if ( Ok() )
 {
   Back()
   return 
 }
  
  ButVis()
}


function Wait4Res()
{
 var res,res1
 for ( var k=1 ; k < tb.rows.length ; k++ )
 {
   res=GetVl("cares"+k)
   //alert("res="+res)

   if ( ResOk(res) || +res > 0 ) continue

   tb.rows[k].style.backgroundColor="yellow"
   if ( k>1 ) tb.rows[k-1].style.backgroundColor="white"

   vl=GetVl("caid"+k)
   if ( emv ) vl=""

    var prm="w4paym.Submit-MG;"+k
    //alert("k="+k+" prm="+prm) 
    var res1=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S RES=$$GETP^%W1PRM("RES"_JB_"_"_K) S:RES="" RES="<PUSTO>" W RES' varName='PRM' varValue='prm' />
    if ( res1 !== '<PUSTO>' )
    {
      res1=Trim(res1)
      SetRes(res1,k)
      SetOk()
      continue
    }
    clearTimeout(wa)
 } 

 if ( res1 == '<PUSTO>') { wa=SetTimeout('Wait4Res()',1000) }
 
}

function SubmitEMV()
{
 Submit()
 t=setTimeout("SubmitEMV()",2000)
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

function EMV()
{
 var prm="w4paym.EMV"
 var emv=<m:serverExec expr='W $$EMV^W4PAYM' varName='PRM' varValue='prm' />
 if ( emv == '1' ) return true
 return false
}

var t

function OnLoad()
{
  var el=GetId("caid1")
  SetFocus(el)

  if ( EMV() )
  {
   t=setTimeout("SubmitEMV()",3000)
  }
}

function Unload()
{
 if ( t !== null && t !== undefined )
 {
  clearTimeout(t)
 }
}

</script>
</head>

<body onLoad="OnLoad()" onUnload="Unload()" >
 
<div align="center" dir="<m:out expr='$$^%W1DIR' />" >
 <m:exec expr='D ^W4PAYM($G(%ARG("ORD")),$G(%ARG("TOPAY")),$G(%ARG("RCVD")),$G(%ARG("COLPAY")))' />
</div>

</body>
</m:session>
</html>


















































































































































































