<html>
<!-- -------------------- w4hfk.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4CBHB")' />
</m:if>
<m:exec expr='D ^W3CSS,^W4CSS' />
<m:exec expr='I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 
<m:exec expr='I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' /> 

<%@ include file="w3dhtml.jsp" %>
<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w4search.jsp" %>

<m:exec expr='D FORMAT^%W1JS,PARSE^%W1JS' />

function SaveHrf()
{
 var hrf=HrefWithoutFirst(self)
 PutHrf("HRFHB-S",hrf)
}

function ShowDoc(coddoc,nmb)
{
 var to
 if ( coddoc == "" || coddoc == "HZ" )
 { 
  to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+nmb+"&FIRST=1"
  CallIfr(to,"ifr",self,10,"90%","90%")
  return
 }

 if ( coddoc == "CB" )
 { 
  to="w4lcbcr.jsp?JB="+GetJB()+"&NOM="+nmb+"&SHOW=1&FIRST=1"
  CallIfr(to,"ifr",self,10,"90%","90%")
  return
 }

 if ( coddoc == "HMK" )
 { 
  to="w4hmkvw.jsp?JB="+GetJB()+"&NOM="+nmb+"&SHOW=1&FIRST=1"
  CallIfr(to,"ifr",self,10,"90%","90%")
  return
 }

}

function TotVl()
{
 return GetId("tot").innerHTML
}

function TblChecks()
{
 return GetId("TblChecks")
}

function ChS(i)
{
 var vl=GetNumHTML("chs"+i)
 return vl 
}

function Sum(sign)
{
 if ( typeof sign == 'undefined' ) sign=false

 var i,hb;
 var tbl=TblChecks()
 var sum=0
 var tblrows=tbl.rows.length

 for ( i=1 ; i<tblrows ; i++ )
 {
  if ( (GetId("chkbox"+i).checked && sign) || !sign )
  { 
   chs=ChS(i)
   sum=+sum+(+chs)
  }
 }
 //alert("sign="+sign+"  sum="+sum )
 return sum
}

function ClickChkBox(el,i)
{
 var rzn =ChS(i)
 var sum=Sum(false)
 var sumsign=Sum(true)
 var itra=0;
 var sign

 if (el.checked) sign='1'
 else sign='0'

 var eltot=GetId("tot")
 var eltotsign=GetId("totsign")
 var elitra=GetId("itra")

 if ( elitra !== null && elitra !== undefined )
  {
   itra=GetNumHTML("itra")
   if ( isNaN(itra) ) itra=0
  }

 //alert("Click: sum="+sum+" sumsign="+sumsign+" itra="+itra) 
  
 var prm="w4hfk.ClickChkBox;"+i+";"+sign
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUTSIGN^W4HFK(PRM) W 1' varName='PRM' varValue='prm' />

 eltot.innerHTML=Format(sum,2)
 eltotsign.innerHTML=Format(+sumsign,2)
 elitra.innerHTML=Format(sum-sumsign,2)
}

function Back()
{

 if ( BackHref("HRFCLS") ) return

  self.location.replace("w4checks.jsp?JB="+GetJB())
} 

function Submit(nom,dt)
{
 var sumsign=+Sum(true)
 var sum=+Sum(false)

 if ( typeof print == "undefined" ) print='0'
 var tbl=TblChecks()

 var i,str,k
 str="";k=0;

 for ( i=1; i< tbl.rows.length; i++ )
 {
  if ( GetId("chkbox"+i).checked )
  {
    str=str+i+";"
    k=k+1
  } 
 }
 if ( k > 50 ) 
 { 
   MsgA("TOOMUCHCHECKS",k)
   return
 }

 var prm="w4hfk.Submit;"+nom+";"+dt+";"+GetVl("myaccount")+";"+ClrVlN("cash")+";<m:out expr='+$G(%ARG("EDIT"))' />;"+str
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PUT^W4HFK(PRM)' varName='PRM' varValue='prm' />
 //alert("a="+a)
 if (isNaN(a))
 {
   MsgA(a);
   return ;
 }

 var nom=a
 if ( +nom < 0 ) 
 {
   Back()
   return
 } 

  var to="w4hfk.jsp?JB="+GetJB()+"&NOMHFK="+nom
  //alert("to="+to)
  self.location.replace(to)
  
}

function Edit(nomhfk)
{
 var to="w4hfk.jsp?JB="+GetJB()+"&NOMHFK="+nomhfk+"&EDIT=1&FIRST=1"
 self.location.replace(to)
}

function Print(pr)
{
 if ( typeof pr == 'undefined' ) pr='1'
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&PRINT")
 hrf=HrefWithoutPrmS(hrf,"EDIT")
 hrf=HrefWithoutPrmS(hrf,"SHOW")
 hrf=hrf+"&PRINT="+pr 

 self.location.replace(hrf)
}

function OnLoad()
{
 <m:if expr='$G(%ARG("PRINT"))'>
  self.print()
  setTimeout(function(){Back()},PRINTDELAY)
 </m:if>
}

</script>
</head>

<body onLoad='OnLoad()' ">

 <div align="center">
  <m:exec expr='D ^W4HFK($$^%L1DC($G(%ARG("DATHFK")),3),+$G(%ARG("NOMHFK")))' />
  <br />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































