<html>
<!-- ----------- w4edopt.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:if expr='$G(%ARG("FIRST"))' >
 <m:exec expr='S EEFROM="W4EDOPT" D CLEAR^W4SCASK D PUT^%W1PRM("VP","EDOPT")' />
</m:if>

<m:exec expr='S EEFROM="W4EDOPT" D ^%W1ARG,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w4digit.jsp" %>

function MsgI(Txt,Prm,Style,wd,hg,left,top,kind)
 {
  //alert("MsgI:Txt="+Txt)
  var pord=POrd()
  if ( pord !== null && pord !== undefined )
  {
   pord.MsgI(Txt,Prm,Style,wd,hg,left,top,kind)
  }
 }


function ClickMenu(vl,cdnm)
{
  var prm="w4edopt.ClickMenu;"+vl+"::"+cdnm
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$P(PRM,";",2,20) W $$SBM^W4SCASK(PRM)' varName='PRM' varValue='prm' />
  //alert("a="+a)

  if ( a=='END' )
   {
      if ( +vl== 1 ) // heara
       {
         var txt='<m:out expr='$G(%ARG("TXT"))' />'
         var cd=CD(txt)
         var hascmnt=<m:serverExec expr='W $D(@$$^W4GL("P1EZH")@(CD))' varName='CD' varValue='cd' />
         if ( +hascmnt > 9 )
          {
           self.location.replace("w4cmntit.jsp?JB="+GetJB()+"&TXT="+txt+"&SHID=<m:out expr='$G(%ARG("SHID"))' />")
          }
          else
          {
           self.location.replace("w4abc.jsp?JB="+GetJB()+"&TXT="+txt+"&SHID=<m:out expr='$G(%ARG("SHID"))' />&FIRST=1")
          }
         return
       }  

      if ( +vl== 0 ) // bitul
       {
         prm="w4edopt.ClickMenu;<m:out expr='$G(%ARG("SHID"))' />"
         var a1=<m:serverExec expr='S NS=$$^W4PRMSRV(PRM) D DELROW^W4HZORD(NS),KILL3^W4MENU W 1' varName='PRM' varValue='prm' />
         var pord=POrd()
         if ( pord !== null && pord !== undefined )
         {
          pord.ShowMenu()
         }
       }  
      return
   }
}

function Cnc()
{
 var pord=POrd()
 if ( pord !== null && pord !== undefined )
 {
  pord.ShowMenu()
 } 
}

function OnLoad()
{
  //alert("parent.name="+parent.name)
 var rkv=GetId("rkvid")
 if (rkv == null || rkv == undefined ) return ;
 rkv.focus()
} 

function OnUnload()
{ 
} 
</script>

</head>
<body onLoad='OnLoad()' onUnload="OnUnload()">
<m:exec expr='D ^W4SCASK' />

</m:session>
</body>
</html>



