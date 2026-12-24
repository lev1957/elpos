W4GRAPH ; [ 20.03.25 18:42 ] [ 08.10.17 21:13 ] [ 
 W "<head>",!
 W "<script src=""./Chart.bundle.js""></script>",!
 W "   <style>",!
 W "   canvas {",!
 D NOSEL^W4CSS1
 W "   }",!
 W "   </style>",!
 W "</head>",!
 ;
 W !
 W "<body>",!
 W " <div id=""container"" style=""width: 96%;height:98%"">",!
 W "   <canvas id=""canvas""></canvas>",!
 W " </div>",!
 W ! 
 W " <script>",!
 W "  var color = Chart.helpers.color;",!
 W !
 W "  var barChartData = {",!
 W "           labels: arrlab1 ,"
 W !
 W "           datasets: [{",!
 W "            label: 'Dataset 1',",!
 W "            backgroundColor: color(window.chartColors.red).alpha(0.5).rgbString(),",!
 W "            borderColor: window.chartColors.red,",!
 W "             borderWidth: 1,",!
 W "             data: arrdata1 ,",!
 W "           },",!
 W !
 W "           {",!
 W "            label: 'Dataset 2',",!
 W "            backgroundColor: color(window.chartColors.blue).alpha(0.5).rgbString(),",!
 W "            borderColor: window.chartColors.blue,",!
 W "            borderWidth: 1,",!
 W "            data: arrdata2 ,",!
 W "           }]",!
 W "          };",!
 W !
 W "      window.onload = function() {",!
 W "      var ctx = document.getElementById(""canvas"").getContext(""2d"");",!
 W "      window.myBar = new Chart(ctx, {",!
 W "                type: 'bar',",!
 W "                data: barChartData,",!
 W "                options: {",!
 W "                          responsive: true,",!
 W "                          legend: {",!
 W "                                   position: 'top',",!
 W "                                  },",!
 W "                          }",!
 W "       });",!
 W "    };",!
 W " </script>",!
 W "   </body>",!
 Q
 
 
 
