function HideHd()
{
  var divback=GetId("repback",parent.hd)
  if ( divback ) divback.style.display="none"
}

function MonthGraph()
{
 HideHd()
 var dat='<m:out expr='$G(%ARG("MEDAT"))' />'
 var yy=dat.substr(6,2)
 var mm=dat.substr(3,2)
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&START")
 PutHrf("HRFB-S",hrf)
 var to="w4graphmp.jsp?JB="+GetJB()+"&YY="+yy+"&MM="+mm+"&START=1"
 self.location.replace(to)
}

function ManyReport(medat,addat)
{
 HideHd()
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&START")
 //alert("hrf="+hrf)

 sessionStorage.setItem("winback","parent.rep")

 PutHrf("REPBACK-S",hrf)
 var to="w4manyreport.jsp?JB="+GetJB()+"&MEDAT="+medat+"&ADDAT="+addat+"&SHOW=.5&NOMNREP=1"
 self.location.replace(to)
}

function MonthZ(medat,addat)
{
 HideHd()
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&START")
 //alert("hrf="+hrf)
 PutHrf("REPBACK-S",hrf)
 var to="w4zrep.jsp?JB="+GetJB()+"&MEDAT="+medat+"&ADDAT="+addat+"&NOMNREP=1&START=1"
 self.location.replace(to)
}

function DetailReport(medat,addat)
{
 HideHd()
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&START")
 //alert("hrf="+hrf)
 PutHrf("HRFREP-S",hrf)

 var prm="w4manyreport.DetailReport;"+medat+";"+addat
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D DETAIL^W4MNREP(PRM) W 1' varName='PRM' varValue='prm' /> 

 var to="w1query.jsp?JB="+GetJB()+"&QUERY=hxetn mikix`z itl&FIRST=1"
 self.location.replace(to)
}

function WideReport(medat,addat)
{
 HideHd()
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&START")
 //alert("hrf="+hrf)
 PutHrf("REPBACK-S",hrf)

 var prm="w4manyreport.WideReport;"
 var a=<m:serverExec expr='D PUT^%W1PRM("REPNAME","GAPZREPORT") W 1' varName='PRM' varValue='prm' />
 var to="w4gapz.jsp?JB="+GetJB()+"&MEDAT="+medat+"&ADDAT="+addat+"&NOMNREP=1&START=1"
 self.location.replace(to)
}

function CouriersReport(medat,addat)
{
 HideHd()
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&START")
 //alert("hrf="+hrf)
 PutHrf("HRFREP-S",hrf)

 var prm="w4manyreport.DetailReport;"+medat+";"+addat
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D COURIERS^W4MNREP(PRM) W 1' varName='PRM' varValue='prm' /> 

 var to="w1query.jsp?JB="+GetJB()+"&QUERY=migily itl hxetn&FIRST=1"
 self.location.replace(to)
}

function RestReport(medat,addat)
{
 HideHd()
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&START")
 //alert("hrf="+hrf)
 PutHrf("HRFREP-S",hrf)

 var prm="w4manyreport.RestReport;"+medat+";"+addat
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D RESTREP^W4MNREP(PRM) W 1' varName='PRM' varValue='prm' /> 

 //var to="w1query.jsp?JB="+GetJB()+"&QUERY=hxetn mikix`z itl&FIRST=1"
 var to="w1query.jsp?JB="+GetJB()+"&QUERY=hxetn mixvln itl&FIRST=1"

 self.location.replace(to)
}

function ItemsReport(medat,addat)
{
 HideHd()
 var hrf=HrefWithoutFirst(self)
 PutHrf("REPBACK-S",hrf)
 var to="w4repscrto.jsp?JB="+GetJB()+"&MIN=&FIRST=1&REPN=W4DITEMS&DAT1="+medat+"&DAT2="+addat+"&NS=0&SUGP=&MEPAR=&ADPAR=&NOMNREP=1"
 self.location.replace(to)
}

function CredCardReport(medat,addat)
{
 HideHd()
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&START")
 //alert("hrf="+hrf)
 PutHrf("REPBACK-S",hrf)

 var prm="w4manyreport.CreditCardReport;"
 var a=<m:serverExec expr='D PUT^%W1PRM("REPNAME","HZCAREPORT") S %W1PC1("FL")=1 W 1' varName='PRM' varValue='prm' />
 var to="w4repscrto.jsp?JB="+GetJB()+"&REPN=W4HZCA&MIN=2&DAT1="+medat+"&DAT2="+addat+"&FIRST=1&START=1&NOMNREP=1"
 self.location.replace(to)
}

function Analize()
{
 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL=4"
 fr.src=to
 //alert("src="+fr.src)
 fr.style.left="38%"
 fr.style.width="24%"
 fr.style.height="500px"
 fr.style.top="60px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
 CallIfr(to)
}

function PswOk()
{
 Analize1()
}

function Analize1()
{
  var divan=GetId("anlz")
  if (divan)
  {
    divan.style.display="block"
  }
}

function CloseAnlz()
{
  var divan=GetId("anlz")
  if (divan)
  {
    divan.style.display="none"
  }
}

