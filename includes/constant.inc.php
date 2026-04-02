<?php 
	
	//website related
	define('URL', 				"http://localhost/org/trueaccount/");	//http://www.freshfarm.in/
	define('URL_LOCAL', 		"http://localhost/org/trueaccount//");	//http://xefarm.com/
	define('URL_S', 			"http://rjfashion.in");
	define('PAGE',				$_SERVER['PHP_SELF']);
	define('ADM_PATH',  		URL.'/admin/');								
	define('LOCALPATH',  		'org/farm/');
	
	define('SITE_EMAIL', 		"safikulislamwb@gmail.com");
	define('SITE_ADMIN', 		"True Account"); //leelija
	
	define('CURRENCY',			'$');
	define('START_YEAR',		'2015');
	define('END_YEAR',  		date('Y') + 2); 
	define('HOME',				'Home');
		
	//company
	define('COMPANY_NAME', 		'True Account');					//company short name
	define('COMPANY_S', 		'True Account');					//company short name
	define('COMPANY_L', 		'True Account');					//company short name
	define('COMPANY_H', 		"Website ".HOME);								//company home
	define('COMPANY_A', 		"Admin ".HOME);									//admin home
	define('BLOG_ADMIN', 		"Blog Admin");									//admin home
	
	//define company logo
	define("LOGO_WITH_PATH",	'images/site/logo.png');						//location of the logo
	define("LOGO_WIDTH",		'100');											//width of the logo
	define("LOGO_HEIGHT",		'100');											//height of the logo 
	define("LOGO_ALT",			'True Account');					//alternate text for the logo
	
	//define company logo
	define("LOGO_ADMIN_PATH",	'images/admin/icon/logo-admin.png');			//location of the logo
	define("LOGO_ADMIN_WIDTH",	'70');											//width of the logo
	define("LOGO_ADMIN_HEIGHT",	'70');											//height of the logo 
	
	
	//session constant
	define('ADM_SESS',   		"farm_SESSION_2014ADM_SESS"); 					//admin session var	
	define('USR_SESS',   		"USERfarm_2013AGRI_SESS2014"); 						//user session var	
	define('STAFF_SESS',   		"SESS_foraavictoria2014");							//user session var
	define('ACC_SESS',   		"SESS_foraavictoria2017");							//Account user session var
	define('Apps_SESS',   		"SESS_foraavictoria2017");						//Apps user session var
	define('REP_SESS',   		"SESS_forMoni2018");							//Report user session var
	//display style constant
	define('NRSPAN',  			"<span class='blackLarge'>");					//normal span
	define('ERSPAN',  			"<span class='orangeLetter'>");					//error span start
	define('SUSPAN',  			"<span class='greenLetter'>");					//success span start
	define('ENDSPAN', 			"</span>");										//end of span
	define('ER', 				'Error: ');
	define('SU', 				'Success !!! ');
	
?>