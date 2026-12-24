<html>
<head>
<script>
const url = 'http://api-service-prod.eba-dxg3f9ys.il-central-1.elasticbeanstalk.com/api/v1/ita/authorize';
const proxyUrl = "" //'https://cors-anywhere.herokuapp.com/';

async function fetchData() {
  try {
    let response = await fetch(proxyUrl+url);

    if (!response.ok) {
      throw new Error(`HTTP error! Status: ${response.status}`);
    }

    let data = await response.json();

    console.log('Data received:', data);
  } catch (error) {
    console.error('Error fetching data:', error);
  }
}

</script> 
</head>

<body onLoad="fetchData()">
</body>
