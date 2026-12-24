<!-- -------------------- w3kaka.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<style>
 <%@ include file="w3.css" %>
</style>
<!DOCTYPE html>
<html>
<title>W3.CSS</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="stylesheet" href="/lib/w3.css">
<body>

<div class="w3-container">
  <h2>W3.CSS Modal</h2>
  <button onclick="document.getElementById('id01').style.display='block'" class="w3-button">Open Modal</button>

        <div id="id01" class="w3-modal">
              <div class="w3-modal-content">
          <div class="w3-container" align="right">
         <span onclick="document.getElementById('id01').style.display='none'" class="w3-closebtn">&times;</span>
        <p>Some text. Some text. Some text.</p>
      <p dir=""RTL""><m:out expr='$$H2U^%L1FRM("dwica")' /></p>
       </div>
    </div>
    </div>
     </div>

</m:session>
    </body>
   </html>

