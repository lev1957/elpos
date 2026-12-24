<html lang="">
<head>  
<meta charset="utf-8">
<title>CSS3 iPhone Style Checkboxes - No JS, No Images</title>
<meta name="description" content="CSS3 iPhone Style Checkboxes - No JS, No Images" />  
<meta name="keywords" content="css3, iphone, checkboxes" />
<meta name="robots" content="" />

<style type="text/css">

 /* ------------Check------------- */

 table#checked {
   width: 80%;
   list-style: none;
   position: relative;
         }

 table#checked tr p {
   display: block;
   margin-bottom: 20px;
   background: -moz-linear-gradient(19% 75% 90deg,#3095C7, #14539C); 
   background: -webkit-gradient(linear, 0% 0%, 0% 100%, from(#14539C), to(#3095C7));
   border-radius: 4px;
   -moz-border-radius: 4px;
   border: 1px solid #555555;
   width: 80px;
   position: relative;
   height: 32px;
            }

  table#checked p:before {
     content: "ON";
     padding-left: 9px;
     line-height: 32px;
     color: #fff;
     font-size: 14px;
     text-shadow: #093B5C 0px -1px 1px;
             }

  table#checked p:after {
     content: "OFF";
     padding-left: 12px;
     line-height: 32px;
     color: #fff;
     font-size: 14px;
     text-shadow: #093B5C 0px -1px 1px;
            }

  .check { 
     display: block;
     width: 40px;
     height: 30px;
     border-radius: 3px;
     -moz-border-radius: 3px;
     background: -moz-linear-gradient(19% 75% 90deg,#FFFFFF, #A1A1A1);
     background: #fff -webkit-gradient(linear, 0% 0%, 0% 100%, from(#A1A1A1), to(#FFFFFF));
     border: 1px solid #e5e5e5;
     position: absolute;
     top: 0px;
     left: 0px;
          }



  input[type=checkbox] {
     display: none;
                       }

  @-webkit-keyframes labelON {
         0% {
              top: 0px;
              left: 0px;
            }

       100% { 
             top: 0px;
             left: 38px;
            }
                            }

  input[type=checkbox]:checked + label.check {
              top: 0px;
              left: 38px;
             -webkit-animation-name: labelON; 
             -webkit-animation-duration: .2s; 
             -webkit-animation-iteration-count: 1;
             -webkit-animation-timing-function: ease-in;
             -webkit-box-shadow: #244766 -1px 0px 3px;
                            }

  @-webkit-keyframes labelOFF {
           0% {
                 top: 0px;
                left: 38px;
              }

         100% { 
                 top: 0px;
                left: 0px;
              }
                              }

  input[type=checkbox] + label.check {

        top: 0px;
       left: 0px;
       -webkit-animation-name: labelOFF; 
       -webkit-animation-duration: .2s; 
       -webkit-animation-iteration-count: 1;
       -webkit-animation-timing-function: ease-in;
       -webkit-box-shadow: #244766 1px 0px 3px;
                                     }


</style>


</head>

<body>

<div align="center">
  <table id="checked" >
     <tr>
       <td>  
        <p>  
         <input type="checkbox" value="1" id="1" name="1" checked="checked" />
         <label class="check" for="1"></label>
        </p> 
       </td>  
       <td>  
        Wi-Fi
       </td>
    </tr>

    <tr>
       <td>
        <p>
         <input type="checkbox" value="2" id="2" name="2" checked="checked" />
         <label class="check" for="2"></label>
        </p> 
       </td>   
       <td>
        Alarms
       </td>
    </tr>

 </table>

</div>
</body>

</html>




