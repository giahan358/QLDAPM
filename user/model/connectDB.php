<?php
    function connectdb(){
        $servername = "localhost";
        $username ="root";
        $password ="";    

        try {
            $conn = new PDO("mysql:host=$servername;port=3307;dbname=webbansach_moi;charset=utf8mb4", $username, $password);
            // set the PDO error mode to exception
            $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
          // echo "Connected successfully";
          } catch(PDOException $e) {
            throw $e;
          }
          return $conn;
        }
?>
