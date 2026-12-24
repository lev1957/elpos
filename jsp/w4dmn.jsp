<html>
<!-- -------------------- w4dmn.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4DMN")' />
</m:if>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>
<m:exec expr="D FORMAT^%W1JS" />
<%@ include file="w1proc.jsp" %>

var waitcash=true

function PrevPay(hzm)
{
  GetId("dmn"+hzm).value=GetNumHTML("prv"+hzm)
  ChangeDmn(hzm)
}

function FillCash(hzm)
{
  GetId("dmn"+hzm).value=GetNumHTML("dmsh"+hzm)
  ChangeDmn(hzm)
  var el=GetId("btnhfk")
  if (el) el.style.display="block"
}

function ChangeDmn(hzm)
{
  GetId("chn"+hzm).checked=true
  SetTot()
} 

function SetTot()
{
  var i,Id,hzm,dmn,tot,dif,difel,difvl,totdifel,totdif

  var t=GetId("TblDmn")
  if (!t) return

  totdif=0
  tot=0
  var dmnel,difel
  for ( i=1 ; i< t.rows.length ; i++ ) 
  {
    Id=t.rows[i].id
    hzm=Id.substr(2)
    //alert("hzm="+hzm)
    if ( !isNaN(hzm) )
    {
     dmnel=GetId("dmn"+hzm)
     difel=GetId("dif"+hzm)

     if (dmnel) dmn=dmnel.value
     else dmn=GetNumHTML("tddmn"+hzm)

     if (difel)
     {
       difel.value=Fmt(dmn-GetNumHTML("dmsh"+hzm),2)
       difvl=difel.value
     }
     else
     {
       difvl=GetNumHTML("tddif"+hzm)
     }

     totdif=totdif+(+difvl)
     tot=tot+(+dmn)
    }
  }
  var totdmn=GetId("totdmn")
  if ( totdmn !==null && totdmn !==undefined )
  {
    totdmn.value=Fmt(tot,2)
  }

  var totdifel=GetId("totdif")
  if ( totdifel !==null && totdifel !==undefined )
  {
    totdifel.value=Fmt(totdif,2)
  }

  var el=GetId("itrahfk")
  if (el)
  {
   var vl=totdmn.value
   var prm="w4dmn.SetTot;"+vl+";<m:out expr='$G(%ARG("PSL"))' />;<m:out expr='$G(%ARG("ADDAT"))' />"
   //var hfk=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W +$$ITRAHFK^W4DMN(PRM)' varName='PRM' varValue='prm' />
   //alert("hfk="+hfk)
   //var itrahfk=-GetVl("totdif") //Format(vl-hfk,2)
   var hfk0=<m:serverExec expr='W +$G(@$$^W4MAIN("TMPHFK0"))' varName='PRM' varValue='prm' />
   var itrahfk=Format(vl-hfk0,2)
   console.log("totdmnvl="+vl)
   console.log("hfk0="+hfk0)

   el.innerText=itrahfk

   var elbtn=GetId("btnhfk")

   if (itrahfk <= 0 )
   {
     if (elbtn) elbtn.style.display="none"
   }

  if ( +itrahfk > 0 )
   {
     if (elbtn) elbtn.style.display="block"
   }

  }
}

function ShowOrder(ord,el)
{
  CurrentBorder(el)
  var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord+"&VIEW=1&FIRST=1"
  CallIfr(to,"ifr",self,10,"90%","90%","5%","5%")
}

function Submit()
{
 var hrf=self.location.href
 if ( hrf.indexOf("JB=") < 0 ) hrf=hrf+"?JB="+GetJB()
 hrf=HrefWithoutPrmS(hrf,"&MEDAT")
 hrf=HrefWithoutPrmS(hrf,"&ADDAT")
 hrf=hrf+"&MEDAT="+GetVl("MEDAT:D")+"&ADDAT="+GetVl("ADDAT:D")
 self.location.replace(hrf)
}

function Cnc()
{
 <m:if expr='$G(%ARG("EDIT"))&(+$$MZSM^W4PRM=0)'>
  var sv=confirm(Txt4Msg("SAVECHANGES"))
  if (sv) Save()
 </m:if> 

 Back()
}

function Back()
{ 
  <m:if expr='$G(%ARG("EDIT"))'>
   var hrf=self.location.href
   hrf=HrefWithoutPrmS(hrf,"&EDIT")
   self.location.replace(hrf)
   return
  </m:if> 

  <m:if expr='$G(%ARG("MEDAT"))'>
   var hrf=self.location.href
   hrf=HrefWithoutPrmS(hrf,"&MEDAT")
   hrf=HrefWithoutPrmS(hrf,"&ADDAT")
   self.location.replace(hrf)
   return
  </m:if> 

  BackHref("HRB")
}

function ShowPsw()
{
 //alert("ShowPsw")
 if ( GetVl("edit") == '0' )
 {
   InputDmn()
   return
 }

 noIfrHide=1;
 var fr=GetId("ifr")
 var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL=<m:out expr='$G(@$$^W4PRM@("LVDMN"),3)'/>&INPDMN=1"
 fr.src=to
 fr.style.left="30%"
 fr.style.width="<m:out expr='$$^W4KF(320,1)' />px"
 fr.style.height="<m:out expr='$$^W4KF(580,1)' />px"
 fr.style.top="80px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function PswOk()
{
  //alert("PswOk")
  InputDmn()
}

function InputDmn()
{
 //alert("InputDmn")
 var edit=GetVl("edit")
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&EDIT")
 hrf=hrf+"&EDIT="+edit
 self.location.replace(hrf)
}

function ChangePsl()
{
 var psl=GetVl("psl")
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&PSL")
 hrf=hrf+"&PSL="+psl
 self.location.replace(hrf)
}

function Save()
{
  var i,chn,Id,hzm,dmn,prm,a,trh
  prm="w4dmn.Save0;<m:out expr='$G(%ARG("MEDAT"))'/>;<m:out expr='$G(%ARG("ADDAT"))'/>;<m:out expr='$G(%ARG("PSL"))' />"
  //alert("prm0="+prm)
  a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CLRDT^W4DMN(PRM)' varName='PRM' varValue='prm' />

  var t=GetId("TblDmn")

  for ( i=1 ; i< t.rows.length ; i++ ) 
  {
    Id=t.rows[i].id
    hzm=Id.substr(2)
    if ( !isNaN(hzm) )
    {
     chn=GetId("chn"+hzm)
     dmn=GetVl("dmn"+hzm)
     trh=GetId("trh"+hzm).textContent

     prm="w4dmn.Save;"+hzm+";"+dmn+";<m:out expr='$G(%ARG("DPS"))'/>"+";"+trh
     //alert("prm="+prm)
     a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W4DMN(PRM)' varName='PRM' varValue='prm' />
    }
  }

  prm="w4dmn.Save-1;"
  a=<m:serverExec expr='D PTMG^W4DMN W 1' varName='PRM' varValue='prm' />

  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&EDIT")
  self.location.replace(hrf)
}

function Print()
{
  GetId("tbhd").style.visibility="hidden"
  GetId("TblDmn").style.width="100%"
  ChangeFontSize(-2)
  self.print()
  Sleep(2)
  self.location.reload() 
}

function CycTot()
{
 SetTot() 
 tm= setTimeout("CycTot()",200)
}

var tm;
var shmzsm=0,tmzsm=null,maxmzsm=<m:out expr='+$$MAXMZSM^W4PRM' />;

function MsgClose()
{
  if ( !tmzsm) return
  var yes=confirm(Txt4Msg("AREYOUSURE"))
  if ( !yes ) return
  waitcash=false
}

function Wait4Cash()
{
 var prm="w4dmn.Wait4Cash"
 var a=<m:serverExec expr='W +$$GETP^%W1PRM("MZSM")' varName='PRM' varValue='prm' />
 a=Trim(a)

 if ( a == '1' || a == '2' || shmzsm > maxmzsm || !waitcash )
 {
  if ( a == '1' ) 
  {
     Save()
     return 
  }

  if (tmzsm) clearTimeout(tmzsm)

  self.location.reload()
  return
 }

 if ( shmzsm % 2 == 0 && shmzsm>0)
 {
   var tx="!"+(shmzsm/2)
   MsgI(tx,"","","","","","","1.5")
 }

 shmzsm=shmzsm+1
 tmzsm=setTimeout("Wait4Cash()",500)
}

function ClickMzSm(dt,psl)
{
 var sum=GetVl("totdmn")
 if (!( +sum > 0 ) )
 {
  MsgA("SUMWRONG")
  return
 }

 var prm="w4dmn.ClickMzSm;"+dt+";"+psl+";"+sum
 //alert("w4dmn.prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("MZSM",0) W $J($$DIFMZSM^W4DMN(PRM),2,2)' varName='PRM' varValue='prm' />
 sum=Trim(a)
 
 //sum=sum*100
 //sum=ParseTxt(sum,".",1,1)

 sum=ParseTxt(sum,".",1,1)+""+ParseTxt(sum,".",2,2)

 var sid='<m:out expr='$G(@$$^W4PRM@("MZSM","SID"))' />'
 var to='<m:out expr='$G(@$$^W4PRM@("MZSM","URL"))' />'
 if ( to=="" ) to="https://posapi.damkasys.co.il/api/v1/coc/payment"

 to=to+"?orderId=1~"+GetJB()+"~<m:out expr='$$^W4MYDVN'/>~;"+psl+";"+dt
 to=to+"&amount="+sum+"&secretKey="+sid
 to=to+"&request=payment"
 //alert("to="+to)
 //CallIfr(to,"ifr",self,10,"1%","1%","1%","1%",'1')
 if ( FetchIfr(to) ) { Wait4Cash() ; return }

 self.location.reload()
}

function OnLoad()
{
 
 CycTot()
}

</script>
</head>

<body onLoad='OnLoad()'>
 <m:exec expr='D ^W4DMN' />
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</m:session>

<script>
 
</script>

</body>
</html>


















































































































































































