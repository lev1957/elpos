<html>
<!-- -------------------- w4hzmhc.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG D PUT^%W1PRM("VD","HZMHC")' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4LKH")' />
</m:if>
<m:exec expr='D ^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4procl.jsp" %>

<m:exec expr='D FORMAT^%W1JS,PARSE^%W1JS' />

var colst=<m:out expr='$$COLST^W4HZMHC' />


function ChangeSum(i,pr)
{
  var bftid="bft"+i
  var aftid="aft"+i

  var bftvl=ClearNum(GetVl(bftid))
  var aftvl=ClearNum(GetVl(aftid))

  GetId(bftid).value=bftvl
  GetId(aftid).value=aftvl

  var mam=<m:out expr='+$G(@$$^W4PRM@("MAM"))' /> 
  var profit=+GetVl("percent"+i)

  if ( pr == '1' ) // field = before tax
  {
   if (isNaN(bftvl)) { FocSelID(bftid); return }
   aftvl=bftvl*(100+mam)*(100+profit)*.0001
   GetId(aftid).value=Format(aftvl,2)
   //GetId(bftid).value=Format(bftvl,2)
  }

  if ( pr == '2' ) // field = after tax
  {
   if (isNaN(aftvl)) { FocSelID(aftid); return }
   bftvl=aftvl*10000/((100+mam)*(100+profit))
   GetId(bftid).value=Format(bftvl,2)
  }

  var Tbl=GetId("TblInvcBd")
  var sumbft= +bftvl
  var sumaft= +aftvl
 
  //alert("i="+i+"  bftvl="+bftvl)

  var k,vl
  for ( k=1 ; k < 1+colst ; k++ )
  {
    if ( +k !== +i)
     {
      
       vl=ClearNum(GetVl("bft"+k))
       if ( isNaN(vl) ) vl=0;
       sumbft=+sumbft+(+vl)
       //alert("k="+k+"  vl="+vl+"  sumbft="+sumbft)
      
       vl=ClearNum(GetVl("aft"+k))
       if ( isNaN(vl) ) vl=0;
       sumaft=+sumaft+(+vl)
     }
  }
  
  GetId("bftot").innerHTML="<b>"+Format(sumbft,2)+"</b>"
  GetId("aftot").innerHTML="<b>"+Format(sumaft,2)+"</b>"
  /*
  GetId("tax").innerHTML="<b>"+Format(sumaft*mam/(100+mam),2)+"</b>"
  GetId("tot").innerHTML="<b>"+Format(sumaft,2)+"</b>"
  GetId("igul").innerHTML="<b>"+Format(Format(sumaft,0)-Format(sumaft,2),2)+"</b>"
  GetId("itot").innerHTML="<b>"+Format(Format(sumaft,0),2)+"</b>"
  */

  OnChange(i)
}

function OnChangeSum(el)
{
   if ( el == undefined || el == null ) return
   el.value=Format(el.value,2)
}

function OnChange(sh)
{
   prm="w4hzmhc.OnChange;"+sh+";"+ClrVl("type"+sh)+"~"+ClrVl("typef"+sh)+"~"
   prm=prm+ClrVl("name"+sh)+"~"+ClrVlN("bft"+sh)+"~"+ClrVlN("aft"+sh)
   //alert("prm="+prm)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PUTST^W4HZMHC(PRM)' varName='PRM' varValue='prm' />
}

function Back()
{
  BackHref("HRFBC")
} 

function Submit(NOM)
{
 var i;
 var cdvl=GetVl("custcd")
 var chkdata=CheckData()
 //alert("chkdata="+chkdata)
 if ( !chkdata ) { return;  }

 var prm="w4hzmhc.Submit;"+NOM+";"+CustDetails(cdvl)+";"

 prm=prm+ClWeb(U2L(GetVl("descr")))+";"
 prm=prm+ClWeb(U2L(GetVl("cmnt")))+";"
 
 dirname="<m:out expr='$$DIRNAME^W3PRM' />"
 var vlname

 //alert("Put")
 var Nom=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PUT^W4HZMHC(PRM)' varName='PRM' varValue='prm' />
 //alert("Nom="+Nom)
 if (isNaN(Nom))
 {
   MsgA(Nom);
   return;
 }

 var divbut=GetId("divbut")
 divbut.style.visibility="hidden"

 var to="w4hzmhcvw.jsp?JB="+GetJB()+"&NOM="+Nom+"&PRINT=1"
 ;
 var cmd="self.location.replace('"+to+"')"
 //alert("cmd="+cmd)
 setTimeout(cmd,PRINTDELAY)
 return 

}

function OnLoad()
{
 KillChangeCd()
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <%@ include file="w4myhd.jsp" %>

  <m:exec expr='D ^W4HZMHC' />

  <br />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































