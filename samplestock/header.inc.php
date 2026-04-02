<?php
include_once('../classes/adminLogin.class.php'); 
include_once("../classes/utility.class.php"); 
require_once("../classes/customer.class.php"); 

//instantiate class
$numLogin 		= new adminLogin(); 
$utility		= new Utility();
$customer		= new Customer();


//User detail
$userData 		=  $customer->getCustDatabyEmail($_SESSION[USR_SESS]);
//echo $userData[2];exit;
?>

<div class="header">
		<div class="header-top">
			<div class="container">
				<div class="header-grid">
					<ul>
						<li  ><a href="collection.php" class="scroll">Home</a></li>
						<li  ><a href="order.php" class="scroll">Order</a></li>
						<li><a href="" class="scroll">Products Ready</a></li>
						<li><a href="add-customer.php" class="scroll">Add Customer</a></li>
						<?php
							if($userData[2] == 'Safikul'){
						?>	
							<li><a target="null" href="report.php" class="scroll">Report</a></li>
							<li><a target="null" href="account.php" class="scroll">Account</a></li>
						<?php	
						}
						?>
						<li><a href="#" class="scroll">Notification</a></li>
						<li><a href="logout.php" class="scroll">LogOut</a></li>
					</ul>
				</div>
				
				<div class="clearfix"> </div>
			</div>
		</div>
		<!--<div class="container">-->
			<div class="header-bottom-bottom">
				
				<div class="search">
					<form name="formAdvSearch" method="POST" action="gproducts-details.php">
                        	<input name="keyword" type="text" class="search-text" id="keyword" placeholder="Search" results="5"
                          	value="<?php $utility->printGet('keyword');?>" />
                           
						    
						    <input name="type" type="hidden" value="" />
                            <input type="submit" class="search-button" name="btnSearch" id="btnSearch" value="" />
                    </form>
				</div>
				<div class="clearfix"> </div>
			</div>
		<!--</div>-->
	</div>
	
