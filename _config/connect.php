<?php
//database connection parameter
$url		= "localhost";							  //localhost						//
$user		= "root"; 					  			//admin 		
$password	= "";						  //			
$db			= "true_account";				//true_account
 
//localhost connection
$link = mysql_connect($url, $user, $password) or die("<h3> Sorry!!! Unable to connect</h3>");
mysql_select_db($db) or die("<h3>Sorry!!! Couldn't select the database</h3>");
?>
