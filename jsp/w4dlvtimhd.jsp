<html>
<!-- -------------------- w4dlvtimhd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4IN S DTZ=$S($$GET^%W1PRM("W4LKH"):+$H,1:P1DZ)' />

<script>

<%@ include file="w1proc.jsp" %>

function MeDat()
{
}

function AdDat()
{
}

function Submit()
{
   if ( DatVld("MEDAT")===false ) return ; 
   if ( DatVld("ADDAT")===false ) return ; 

   PutHrf("REPBACK",parent.location.href)
   var prm="w4dlvtimhd.Submit;"
   var a=<m:serverExec expr='D PUT^%W1PRM("REPNAME","DLVTIMNETREPORT") W 1' varName='PRM' varValue='prm' />

   var to="w4dlvtimrep.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MEDAT="+Dat("MEDAT")+"&ADDAT="+Dat("ADDAT")+"&RKZPR="+GetVl("rkzpr")+"&RKZBR="+GetVl("rkzbr")

   parent.rep.location.replace(to)
   //self.location.replace(self.location.href)
} 

function Print()
{
 var win=parent.rep
 //GetId("excel",win).innerHTML="<m:out expr='$$^W4PRESEK' /><hr>"
 ChangeFontSize(-2,win)
 
 win.print()
 Sleep(1)
 ChangeFontSize(2,win)
}

function Back()
{
   parent.location.replace("w3stam.jsp?JB="+GetJB())
} 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center" dir="<m:out expr='$$^%W1DIR' />" >

  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>
     <m:out expr='$$^%W1DICT("DLVTIMNETREPORT")' />

   </td>
  </tr>
  </table>

  <table width="100%" >
   <tr>
      <td width="20%">&nbsp;</td>
      <td dir="LTR"><m:exec expr='D ^%W1DAT("MEDAT","",$$^%W1DICT("FROMDATE"))' /> </td>
      <td dir="LTR"><m:exec expr='S %W1DAT("=")="" D ^%W1DAT("ADDAT","",$$^%W1DICT("UNTILDATE"))' /> </td>
      <td>&nbsp;</td> 
      <td>
       <m:out expr='$$^%W1DICT("CONCPERPERIOD")' />&nbsp;
       <input type="checkbox" id="rkzpr" <m:out expr='$S($G(%ARG("RKZPR")):"checked=""checked""",1:"")' /> onClick="Submit()" />
      </td>
      <td>&nbsp;</td>
      <!--
      <td>
       <m:out expr='$$^%W1DICT("CONCPERBRANCH")' />&nbsp;
       <input type="checkbox" id="rkzbr" <m:out expr='$S($G(%ARG("RKZBR")):"checked=""checked""",1:"")' /> onClick="Submit()" />
</td>
      -->
      <td><m:exec expr='D ROUNDBUT^%W1JS("sbm",$$^%W1DICT("SUBMIT"),"Submit()","color:green","wh,22")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("print",$$^%W1DICT("PRINT"),"Print()","color:blue","wh,22")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
   </tr> 

  </table>

 </div>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































