

<!-- -------------------- w4showtable.jsp ---------------- -->
function ShowTable(Nom)
{
 Nom=DopZero(Nom,5)
 var prm="w4hzgmlz.ShowTable;"+Nom
 //alert("ShowTable.Nom="+Nom)
 var mgr=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W +$$MGR^W4KOTMLZ(PRM) S %ARG("MLZR")=PRM D SETMLZR^W4HZGSH' varName='PRM' varValue='prm' />
 //alert("ShowTable.mgr="+mgr)

 if ( +mgr > 0 )
 { 
  <m:if expr='$$SUPER^W3PRM'>
   var hrf=self.location.href
   PutHrf("HRFBACK-S",hrf)
   var to="w4opt.jsp?JB="+GetJB()+"&SOPT=POPSH&FIRST=1"
   self.location.replace(to)
   return
  </m:if>
 }

 <m:if expr='$$MMOUT^W4PRM'>
  var hrf=HrefWithoutFirst(self)
  PutHrf("HREFLS-S",hrf)
  var to="w4mmdlv.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$$MSDR^W4PRM'/>&MSD=ALL&DISPATH=1"
  self.location.replace(to)
  return
 </m:if>

 <m:if expr='$$DLVWEB^W4DLVCSR'>
 if ( +mgr !== 0 )
 {
  var hrf=HrefWithoutFirst(self)
  PutHrf("HREFLS-S",hrf)
  var to="w3rcvr.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$$MSDR^W4PRM'/>&MSD=ALL&SHOW=0&NOPSW=1"
  self.location.replace(to)
  return
 }
 </m:if>

 if ( WrongDate() && +mgr == 0 ) 
 {
   return
 }
 //alert('2')
 <m:if expr='+$$DLVWEB^W4DLVCSR=0&($$MM^W4PRM=0)' >
  if ( NoClosedDay() && +mgr == 0 ) 
  {
   <m:if expr='+$$NOSG^W4PRM=0' >
    return
   </m:if>
  }
 </m:if>

 //alert('3')
 if ( DlvCsr() && +mgr == 0 )
 {
  setCookie("MKBL"+GetJB(),Nom,1)
  var to="w3orddet.jsp?JB=<m:out expr='+$G(JB)' />&W4LKH=1&FIRST=1&LKH=<m:out expr='$$GETP^%W1PRM("NMB")' />&MKBL="+Nom
  self.location.replace(to)
  return
 }

 var nmb

 nmb='<m:out expr='$$GETNMB^W4POS' />'
 //alert ( "nmb1="+nmb+" mgr="+mgr )
 if ( +nmb > 0 && +mgr < 1 ) { Jump2Nmb(nmb) ; return }

 nmb='<m:out expr='$$POS^W4MTAW' />'
 //alert( "nmb2="+nmb+"  PosTaw="+PosTaw() )

 if ( !PosTaw() ||  +mgr>0 || +nmb < 1 )
  {
   <m:if expr='+$$^W4DLVCSR' >
    self.location.replace("w4mgrchc.jsp?JB="+GetJB()+"&MLZR="+Nom)
    return
   </m:if>

   self.location.replace("w4hzgsh.jsp?JB="+GetJB()+"&MLZR="+Nom+"&NEW=1")
   return
  }

 if ( PosTaw() ) Jump2Nmb(nmb)
}


function DopZero(nom,ln)
{
  nom=nom+""
  while ( nom.length < ln ) { nom="0"+nom }
  return nom
}


function DlvCsr()
{
 <m:if expr='$$TELEPHONE^W4PRM!$$MM^W4PRM'>
  return true
 </m:if>

 <m:if expr='+$$^W4DLVCSR=0'>
  return false
 </m:if>

 <m:if expr='+$$^W4DLVCSR'>
  return true
 </m:if>
}


function WrongDate()
{
  var prm="w4hzgmlz.WrongDate"
  var wrongdate=<m:serverExec expr='W $$WRONGDATE^W4HZGMLZ' varName='PRM' varValue='prm' />
  wrongdate=Trim(wrongdate)

  if ( +wrongdate == 1 )
  {
   MsgI('WRONGDATE','<m:out expr='$ZD($$^W4DZ,"DD.MM.YY")' />')
   return true
  }
 return false
} 


function NoClosedDay()
{
  var prm="w4hzgmlz.NoClosedDay"
  var nosg=<m:serverExec expr='W $$NOSG^W4HZGMLZ' varName='PRM' varValue='prm' />
  nosg=Trim(nosg)

  if ( +nosg == 1 )
  {
   MsgA('CLOSEDAY','<m:out expr='$ZD($$^W4DZ,"DD.MM.YY")' />')
   return true
  }
 return false
} 

