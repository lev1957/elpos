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

<%@ include file="w1procg.jsp" %>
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

function TestCA(i)
{
 var k,cak
 var tb=GetId("tblca")
 i=+i 

   var ca=GetVl("caid"+i)
   if ( ca == "" ) return

   for ( k=1 ; k < tb.rows.length ; k++ )
   {
     cak=GetVl("caid"+k)
     if ( i !== k && cak !== "" )
     {
       if ( cak == ca )
       {
         //alert("i="+i+"  k="+k+ "  ca="+ca+"  cak="+cak )
         var yes=confirm(Txt4Msg("DBLCARD"))
         if ( !yes )
         {
           GetId("caid"+i).value=""
           return
         }
       }
     }
   }
 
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

   //alert("SetRes.res="+res+" viz="+viz) 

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

   //alert("resmsg="+resmsg)
   if ( Trim(resmsg) == 'undefined' ) resmsg="NOK" 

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
   //alert("SetRes.k="+k)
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
 //alert("tblength"+tb.rows.length)

 if ( !emv) ButNoVis()

 for ( k=1 ; k < tb.rows.length ; k++ )
 {
   tb.rows[k].style.backgroundColor=""
   res=GetVl("cares"+k)
   //alert("k="+k+" res="+res)
   //if ( ResOk(res) ) continue
   if ( res !== "" ) continue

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

 for ( k=1 ; k < tb.rows.length ; k++ )
 {
   res=GetVl("cares"+k)
   //alert("res="+res)

   //if ( ResOk(res) || +res > 0 ) continue
   if ( res !== "" ) continue

   tb.rows[k].style.backgroundColor="yellow"
   if ( k>1 ) tb.rows[k-1].style.backgroundColor="white"

   vl=GetVl("caid"+k)
   if ( emv ) vl=""

   if ( !NoMg(vl) || emv ) 
   {
    var prm="w4paym.Submit-MG;"+k+"~"+vl+"~"+GetVl("catz"+k)+"~"+GetVl("casum"+k)+"~"+GetVl("catip"+k)+"~"+GetVl("asm"+k)
    //alert("k="+k+" prm="+prm) 
    var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) J CAMG^W4PAYM(JB,PRM) W "WAIT"' varName='PRM' varValue='prm' />
    Wait4Ans(k)
    return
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

 if ( Ok() )
 {
   Back()
   return 
 }
 ButVis()
}

var wa=null,sh=0

function Wait4Ans(k)
{
  var prm=k+""
  var a=<m:serverExec expr='N A S A=$$GETP^%W1PRM("RES"_JB_"_"_PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  //alert("WAIT4ANS.a= "+a+"  sh="+sh )

  if ( a == '<PUSTO>' )
  {
   sh=sh+1 
   if ( sh<91 )
   {
     var proc="Wait4Ans("+k+")"
     wa=setTimeout(proc,1000)

     GetId("res"+k).innerHTML=" [ "+sh+" ] "
     return true
   } 

  }

  if ( wa !== null )
  {
   clearTimeout(wa)
  }

  sh=0

  if ( ParseTxt(a,";",1,1) !== "OK" )
  {
   MsgA(ParseTxt(a,";",1,1))
   GetId("cares"+k).value=999
   return
  }

  a=Trim(a)
  var res=ParseTxt(a,";",2,2)

  if ( res == '987' )
  {
    var fr=document.getElementById("ifrmsg")
    PrmIfr(fr,<m:out expr='$$^W4KF(200)' />,<m:out expr='$$^W4KF(300)' />)
    fr.src="w4yesno.jsp?JB="+GetJB()+"&ASK=DBLCARD&NO=parent.procDialNo("+k+")&YES=parent.procDialYes('"+k+"^"+a+"')&TXTYES=SUBMIT&TXTNO=CANCEL"
    return
  }

  if ( a !== "<PUSTO>" ) { SetRes(a,k) }
  else { GetId("cares"+k).value=999 }

  MsgA("CARDPASTINDEVICE")
  Submit()
}

function w4payClear(rkv,pr)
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
  else { GetId("cares"+k).value=999 }

  MsgA("CARDPASTINDEVICE")
  Submit()
}

function Cancel(k)
{
 var prm="w4paym.Cancel"
 var a=<m:serverExec expr='N A S A=$$BITLAST^W4PAYCA S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 //alert("w4paym.Cancel.a="+a)
 var res=ParseTxt(a,";",2,2)
 var res1=ParseTxt(a,";",3,3)
 if ( res=="000" )
 {
   w4payClear("asm"+k)
   w4payClear("cares"+k)
   w4payClear("res"+k,"I")

   MsgA("ACTIONCANCELLED")
   return true
 }
 else  
 {
   MsgA("CANCELING ERROR")
   GetId("cares"+k).value="000"
   GetId("res"+k).innerHTML="OK"
 }

 return false
}

function SubmitEMV()
{
 Submit()
 if ( !EMV() )
 {
  t=setTimeout("SubmitEMV()",2000)
 }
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
   SubmitEMV()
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

<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</body>
</m:session>
</html>


















































































































































































