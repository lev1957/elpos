<!-- -------------------- w4manyreps.jsp ---------------- -->
function HideHd()
{
  var divback=GetId("repback",parent.hd)
  if ( divback ) divback.style.display="none"
}

function MonthZ(medat,addat)
{
 HideHd()
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&START")
 //alert("hrf="+hrf)
 PutHrf("REPBACK-S",hrf)
 var to="w4zrep.jsp?JB="+GetJB()+"&MEDAT="+medat+"&ADDAT="+addat+"&START=1"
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

function Maazan(medat,addat)
{
 HideHd()
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&START")
 //alert("hrf="+hrf)
 PutHrf("REPBACK-S",hrf)

 var prm="w4manyreps.Maazan;"
 var a=<m:serverExec expr='D PUT^%W1PRM("REPNAME","MAAZANREPORT") W 1' varName='PRM' varValue='prm' />

 var to="w4maazan.jsp?JB="+GetJB()+"&MEDAT="+medat+"&ADDAT="+addat+"&RKZ=1&SHOW=.5&MNREP=1"
  //alert("to="+to)
  self.location.replace(to)
}


















































































































































































