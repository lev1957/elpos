<html>
<!-- -------------------- w4sel.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<script>
<%@ include file="w1prcb.jsp" %>

function W4SELClickImg(Id)
{
  GetId(Id+"-div").style.height="300px"
  GetId(Id+"-div").style.overflow="auto"
  GetId(Id+"-div").style.display=""
}

function W4SELClickOpt(Id,n)
{
 var eldiv=GetId(Id+"-div")
 if ( eldiv == null || eldiv == undefined ) return
 var eltx=GetId(Id+"-tx")
 if ( eltx == null || eltx == undefined ) return
 var el=GetId(Id)
 if ( el == null || el == undefined ) return
 var elopt=GetId(Id+"-"+n)
 if ( elopt == null || elopt == undefined ) return
 var elold=GetId(Id+"-"+el.value)
 //alert("elold="+elold+" "+elold.innerHTML)
 if ( elold !== null || elold !== undefined )
 {
   elold.style.border=""
 }
 el.value=n
 eltx.value=elopt.innerHTML
 elopt.style.border="1px solid"
 eldiv.style.display="none"
}
</script>
</head>

<body>

 <m:exec expr='D TV^W4SEL' />

</body>
</m:session>
</html>


















































































































































































