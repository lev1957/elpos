
  var textInputElements = document.querySelectorAll('input[type="text"]');
  textInputElements.forEach((element) => {
    element.addEventListener('focus', handleFocus);
  });

