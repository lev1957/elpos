<m:if expr='$$KBVRT^W4PRM'>
  var textInputElements = document.querySelectorAll('input[type="text"], textarea');
  textInputElements.forEach((element) => {
    element.addEventListener('focus', handleFocus);
  });
</m:if>
