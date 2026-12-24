<html>
<!-- -------------------- w4repscr.jsp -------------    --- -->
<!--  FOR REPORT YOU NEED CREATE ^SCR(COD) & ^SHP(COD_"s")  -->
<!--  ALL REKVIZITS TO BE ASKED MUST BE DECLARED OUTPUT="NO"-->
<!--  ^SHP(COD_"s") ":" -> "|"                              -->
<!--  ^W4REPSCR(COD)- REPNAME;PROC FOR CHECK PARMS;SCR;PROG -->
<!--  GLOBAL FOR SHOW/PRINT - @$$^W4MAIN("TMPREP")@("P" & ("G"
<!-- ------------------------------------------------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS,KILL^W4LKH,KILL^%W1PRM("CURSORT"),PUT^%W1PRM("REPN",$G(%ARG("REPN")))'/>

<script>

<%@ include file="w1proc.jsp" %>

function Par2Tbl()
{
}

function Find(idel,glb)
{
 //alert("el="+el)
 if ( typeof glb == 'undefined' ) { glb = "PAR" }
 noIfrHide=0;
 var elv=GetVl(idel)
 //if (elv == '' ) { return }

 var fr=document.getElementById("ifr")

 var to="w4find.jsp?JB="+GetJB()+"&FIND="+U2L(elv)+"&ID="+idel+"&GL="+glb

 fr.src=to

 fr.style.left="210px"
 fr.style.width="300px"
 fr.style.height="380px"
 fr.style.top="250px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function ShowPsw(lvl)
{
 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL="+lvl
 fr.src=to
 //alert("src="+fr.src)
 fr.style.left="400px"
 fr.style.width="400px"
 fr.style.height="450px"
 fr.style.top="60px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function PswOk()
{
 var prm="w4repscr.PswOk"
 var to=<m:serverExec expr='W $$GET^%W1PRM("TO")' varName='PRM' varValue='prm' />
 var to="w4repscrto.jsp?JB="+GetJB()+"&MIN=<m:out expr='$G(%ARG("MIN"))' />&FIRST=1&"+unescape(to)
 //alert("to="+to)

 PutHrf("REPBACK-S",HrefWithoutFirst(self))
 self.location.replace(to)
 
}

function Submit()
{
   
   var Tbl=GetId("TblPrm")
   var to=CrTblPrm(Tbl)
   to="REPN=<m:out expr='$G(%ARG("REPN"))' />"+"&"+to.replace(/\;/g,"\&")

   var prm="w4repscr.Submit;"+to.replace(/\&/g,';')
   //alert("prm="+prm)

   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CHKPRM^W4REPSCR(PRM)' varName='PRM' varValue='prm' />
   //alert("a="+a)

   var er=ParseTxt(a,";",1,1) 
   var msg=ParseTxt(a,";",2,2) 
   var prm=ParseTxt(a,";",3,3) 
   var focid=ParseTxt(a,";",4,4) 
   
   if ( er== 'PSW' )
   { 
     var prm="w4repscr.Submit;"+escape(to)
     var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("TO",PRM) W 1' varName='PRM' varValue='prm' />
     ShowPsw(msg)
     return
   }

   if ( er == '0' )
   {
    MsgA(msg,prm)
    if (focid.length > 0 )
    {
      if (GetId(focid) !== null && GetId(focid) !== undefined )
       { GetId(focid).focus() }
    }
    return
   }
 
   var to="w4repscrto.jsp?JB="+GetJB()+"&MIN=<m:out expr='$G(%ARG("MIN"))' />&FIRST=1&"+to
   //alert("to="+to)

   PutHrf("REPBACK-S",HrefWithoutFirst(self))
   self.location.replace(to)
} 

function Back()
{
   var win=parent
   <%@ include file="w4prsmnback.jsp" %>

   if (BackHref("REFBACK") ) return ;

   parent.location.replace("w4reports.jsp?JB="+GetJB())
} 

function OnLoad()
{
 <m:if expr='$$KBVRT^W4PRM'>
  <%@ include file="w4kbabcfoc.jsp" %>
  KbVrtShow()
 </m:if>
}

function OnUnload()
{
}

</script>
</head>

<body class="noselect" onLoad='OnLoad()' onUnload='OnUnload()' onMouseDown='ifrHide()' >

 <div align="center">
  <m:exec expr='D ^%W1HD($G(%ARG("REPN")),1)' />

  <m:exec expr='D ^%W1FREPA($$SCR^W4REPSCR($G(%ARG("REPN"))))' />

  <br />
  <table width="20%" dir="<m:out expr='$$^%W1DIR' />" >
    <tr>
      <td><m:exec expr='D ROUNDBUT^%W1JS("sbm",$$^%W1DICT("SUBMIT"),"Submit()","color:green","wh,22")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
   </tr> 
  </table>
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































