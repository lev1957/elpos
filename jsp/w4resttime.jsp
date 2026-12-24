<html>
<!-- -------------------- w4resttime.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='S EEFROM="W4RESTTIME" D ^%W1ARG,^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 

<style>
 td { padding:0.2cm }
</style>
<script>

<%@ include file="w1procg.jsp" %>

function CopyND()
{
 var ndfrom,ndto
 for (var i=1; i< 8; i++ )
 {
  ndfrom=GetId("fromnd"+i)
  if (ndfrom !== undefined && ndfrom !== null )
    if (ndfrom.checked)
     {
      for ( var j=1; j<8 ;j++ )
        {
          ndto=GetId("tond"+j)
          if (ndto !== undefined && ndto !== null )
            if (ndto.checked)
             {
               ndf=GetId("DAY"+j+"Fhr")
               if (ndf !== undefined && ndf !== null )
                 {
                   ndf.value=GetVl("DAY"+i+"Fhr")
                 }
               ndu=GetId("DAY"+j+"Uhr")
               if (ndu !== undefined && ndu !== null )
                 {
                   ndu.value=GetVl("DAY"+i+"Uhr")
                 }
             }
            
        }
     }  
 }
} 

function Submit(prcity,msd)
{
 var i,j
 prm="<m:out expr='$$GET^%W1PRM("MSD")' />"
 for (i=1;i<8;i++)
 {
  prm=prm+"~"+ClrVl("DAY"+i+"Fhr")+":00"
  prm=prm+"-"+ClrVl("DAY"+i+"Uhr")+":00"
 }
 //alert("prm="+prm)
 a=<m:serverExec expr="W $$TVDAY^W3MSDSET(PRM)" varName="PRM" varValue="prm" />;
 //alert("a="+a)
 MsgA("SAVED")
 Back()
}

function Back()
{
 BackHref("HRFB")
}

</script>
</head>

<body>
 <div align="center" dir="<m:out expr='$$^%W1DIR'/>"
  <m:if expr='$$^W4TABLET=2'>
   style="overflow-x:auto;height:100%"
  </m:if>
 >

 <m:exec expr='D ^%W1HD("WORKTIME")' />

 <br ><br >

 <m:exec expr='D ^W4RESTTM' />

 <table>
 <tr>
  <td>
   <m:exec expr='D ROUNDBUT^%W1JS("rbtsubm",$$^%W1DICT("SUBMIT"),"Submit(\'0\')","color:green","wh,22")' />
  </td>
  <td>&nbsp;</td>
  <td>
   <m:exec expr='D ROUNDBUT^%W1JS("rbtback",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' />
  </td>
 </tr>
 </table>

</div> 
</body>
</m:session>
</html>


















































































































































































