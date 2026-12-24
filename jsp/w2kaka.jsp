<!-- -------------------- w2kaka.jsp ---------------- -->
<!DOCTYPE html>
<head>
<script>

function ShowModal()
{
 var favDialog = document.getElementById('favDialog');
 favDialog.showModal();
}

function Cancel()
{
 var favDialog = document.getElementById('favDialog');
 favDialog.close();
}

function Submit()
{
 var favDialog = document.getElementById('favDialog');
 var selectEl = favDialog.querySelector('select');
 var a=selectEl.value
 favDialog.close();
 alert(a)
}

</script>
</head>

<body >
<dialog id="favDialog">
    <p>Favorite animal:</p>
    <p>  
      <select >
        <option value="default">Choose.</option>
        <option>Brine shrimp</option>
        <option>Red panda</option>
        <option>Spider monkey</option>
      </select>
    </p>

    <div>
      <button onClick="Cancel()">Cancel</button>
      <button onClick="Submit()">Confirm</button>
    </div>
</dialog>


<p>
  <button id="updateDetails" onClick="ShowModal()" >Update details</button>
</p>
<output></output>
</body>
</html>






