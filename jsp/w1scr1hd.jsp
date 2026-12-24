<html>
<!-- -------------------- w1scr1hd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>

function Error(msg)
{
 //alert("Error.msg="+msg)
 var ind=ParseTxt(msg,"~",4,4)
 ind=ind.replace(/0g/g,"")
 var msg1=ParseTxt(msg,",",1,3)+"<br>I="+ParseTxt(msg,"~",3,3)+" "+ind //+" CONT="+ParseTxt(msg,"\\",5)

 var elmsg=GetId("msg")
 if ( !elmsg ) return 

 elmsg.style.display="block"

 elmsg.innerHTML=msg1
 var to=parent.ed.location.href
 parent.ed.location.replace(to)
}

function Back()
{
  var to="w1scr.jsp?JB="+GetJB()
  parent.location.replace(to)
} 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="0">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> </span>
     Screen : <m:out expr='$$SCR^W1SCR($G(%ARG("SCR")))' />
   </td>
   <td width="20%"></td> 
   <td>
    <input type="button" value="Back" onClick="Back()" >
   </td>
  </tr>
  </table>
 </div>

</m:session>
</body>
</html>


















































































































































































