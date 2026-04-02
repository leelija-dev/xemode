<?php
require_once('includes\constant.inc.php');
include_once('_config/connect.php');


?>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">

<head>
	<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
	<title>Welcome to <?php echo COMPANY_NAME ?></title>

	<link rel="stylesheet" type="text/css" href="style/admin/admin.css" />

	<script type="text/javascript" src="js/jQuery/jquery-1.7.2.min.js"></script>
	<script type="text/javascript" src="js/jquery-1.9.1.js"></script>
	<script type="text/javascript" src="js/jquery-1.10.1.js"></script>
	<script type="text/javascript" src="js/jQuery/jquery.min.js"></script>
	<script type="text/javascript" src="js/jQuery/jquery.slimscroll.js"></script>
	<script type="text/javascript" src="js/jQuery/jquery.slimscroll.min.js"></script>

	<script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.8.2/jquery.min.js"></script>

	<script type="text/javascript">
		$(document).ready(function() {
			$('.option-block').hover(function() {

				var id = $(this).attr('id');
				var dId = id + "-dropdown";
				/*$("#"+dId).slideDown();*/
				$("#" + dId).css({
					display: 'block'
				});

			}, function() {
				var id = $(this).attr('id');
				var dId = id + "-dropdown";
				/*$("#"+dId).slideUp();*/
				$("#" + dId).css({
					display: 'none'
				});
			});
		});
	</script>






	<script type="text/javascript">
		function startTime() {
			var today = new Date();
			d = today.toString('dddd, MMMM ,yyyy');
			//document.getElementById('server-date').innerHTML= d;
			t = setTimeout('startTime()', 500);
		}

		function checkTime(i) {
			if (i < 10) {
				i = "0" + i;
			}
			return i;
		}
	</script>
	<style>
		.url-container {
			margin-bottom: 20px;
		}

		.url-container input {
			width: 300px;
			padding: 1px;
			margin: 0;
			font-size: 12px;
		}

		.url-container button {
			padding: 5px 15px;
			font-size: 12px;
			cursor: pointer;
		}
	</style>
</head>


<body onload="startTime()">
	<script src="js/highcharts.js"></script>
	<!-- Header -->
	<?php // require_once('header.inc.php'); 
	?>

	<!-- Container -->
	<div class="container positionCENTER">

		<div class="inner-container positionCENTER" style="flex-direction: column; align-items: center;">
			<div id="left-content" class="d-flex justify-content-between" style="width: 100%;">
				<div>

					<a style="margin-right: 20px;" href="https://a2plcpnl0140.prod.iad2.secureserver.net:2096/logout/?locale=en" target="null">Monienterprises Email Box</a>
					<!-- ||<a href="https://sso.godaddy.com/?regionsite=www&ci=86066&realm=pass&app=o365&marketid=en-US" target="null">Monienterprises DropBox</a> -->
					<a href="employee-status.php">Check Employee Status</a>
				</div>
				<div>
					<?php
					// Get the current URL
					$protocol = isset($_SERVER['HTTPS']) && $_SERVER['HTTPS'] === 'on' ? "https" : "http";
					$host = $_SERVER['HTTP_HOST'];
					$uri = $_SERVER['REQUEST_URI'];
					$currentUrl = "$protocol://$host$uri";

					// Get the server's IP address (for local network access)
					$localIp = gethostbyname(gethostname());
					$networkUrl = "$protocol://$localIp$uri";
					?>




					<div class="url-container">
						<label for="url">Local URL:</label><br>
						<input type="text" id="url" value="<?php echo $networkUrl; ?>" readonly>
						<button onclick="copyUrl()">Copy URL</button>
					</div>

				</div>
			</div>

			<!-- Main section-->
			<div id="main-section">
				<!-- Logo Section -->
				<div id="logo-section" style="text-align: center; margin-bottom: 20px;">
					<img src="images/admin/icon/logo.png" alt="<?php echo COMPANY_NAME ?> Logo" style="max-width: 200px; height: auto;">
				</div>
				<h1 class="positinText">Welcome to <?php echo COMPANY_NAME ?></h1>
				<div class="cl"></div>
				<div class="option optionPosition">

					<div id="static" class="option-block">
						<div id="static-dropdown" class="option-dropdown">
							<ul>
								<li><a href="admin/admin_login.php" title="Static Categories">Administrator</a></li>
							</ul>
						</div>
						<img src="images/icon/administrator.png" width="99.9%">
						<div class="option-title">Administrator</div>
					</div>

					<div id="marketing" class="option-block">
						<div id="marketing-dropdown" class="option-dropdown">
							<ul>
								<li><a href="login.php" title="Email Group">Product Manager</a></li>

							</ul>
						</div>
						<img src="images/icon/pro_manager.png" width="99.9%">
						<div class="option-title">Product Manager</div>
					</div>
					<div id="setup" class="option-block">
						<div id="setup-dropdown" class="option-dropdown">
							<ul>
								<li><a href="stock/index.php" title="Stock User">Stock Manager</a></li>
							</ul>
						</div>
						<img src="images/icon/store_manager.png" width="99.9%">
						<div class="option-title">Stock Manager</div>
					</div>

					<div id="rozelle" class="option-block">
						<div id="rozelle-dropdown" class="option-dropdown">
							<ul>
								<li><a href="rozelle/login.php" title="Admin Users">Rozelle Order</a></li>
							</ul>
						</div>
						<img src="images/icon/labour.jpg" width="99.9%">
						<div class="option-title">Rozelle Order</div>
					</div>

					<div id="mepdoc" class="option-block">
						<div id="mepdoc-dropdown" class="option-dropdown">
							<ul>
								<li><a href="mepdoc/index.php" title="MEP USER">Images/MEP Documents</a></li>
							</ul>
						</div>
						<img src="images/icon/doc.png" width="99.9%">
						<div class="option-title">Images/MEP Documents</div>
					</div>
					<div id="mepEmp" class="option-block">
						<div id="mepEmp-dropdown" class="option-dropdown">
							<ul>
								<li><a href="mepemp/index.php" title="MEP Employee">Employee</a></li>
							</ul>
						</div>
						<img src="images/icon/doc.png" width="99.9%">
						<div class="option-title">Employee</div>
					</div>

					<!--	 <div id="labour" class="option-block">
                    	<div id="labour-dropdown" class="option-dropdown">
                        	<ul>
                            	<li><a href="admin_user.php" title="Admin Users" >Labour</a></li>
                            </ul>
                        </div>
                    	<img src="images/icon/labour.jpg" width="99.9%" >
                        <div class="option-title">Labour</div>
                    </div>    --->



					<div class="cl"></div>
				</div>

			</div>
			<!-- eof Main section-->
			<div class="cl"></div>

		</div>
	</div>
	<!-- eof Container -->

	<script>
		function copyUrl() {
			// Get the URL input element
			var urlInput = document.getElementById("url");

			// Select the text in the input
			urlInput.select();
			urlInput.setSelectionRange(0, 99999); // For mobile devices

			// Copy the text to the clipboard
			document.execCommand("copy");

			// Alert the user that the URL has been copied
			alert("URL copied to clipboard: " + urlInput.value);
		}
	</script>
</body>

</html>