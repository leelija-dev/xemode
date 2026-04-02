<?php 
session_start();
include_once('checkSession.php');
require_once("../_config/connect.php");
require_once("../includes/constant.inc.php"); 
require_once("../includes/content.inc.php"); 
require_once("../includes/customer.inc.php");
require_once("../includes/user.inc.php");
require_once("../includes/email.inc.php");
require_once("../includes/registration.inc.php");
require_once("../classes/adminLogin.class.php"); 
require_once("../classes/customer.class.php");
require_once("../classes/sample.class.php");
//require_once("../classes/subscriber.class.php");
require_once("../classes/location.class.php");
require_once("../classes/error.class.php");  
require_once("../classes/date.class.php"); 
require_once("../classes/utility.class.php");
require_once("../classes/utilityNum.class.php");
require_once("../classes/utilityMesg.class.php"); 
require_once("../classes/utilityImage.class.php");
require_once("../classes/utilityCurl.class.php");

/* INSTANTIATING CLASSES */
$adminLogin 	= new adminLogin();
$customer		= new Customer();
$sample	        = new sample();
// $lc				= new Location();
// $dateUtil      	= new DateUtil();
$error 			= new Error();
$utility		= new Utility();
$uNum			= new NumUtility();
$uMesg 			= new MesgUtility();
$uImg 			= new ImageUtility();
$uCurl 			= new CurlUtility();


###############################################################################################

//declare vars
// $typeM				= $utility->returnGetVar('typeM','');

// $numOrder			= $uNum->genSortOrderNum('N', 0, 'customer_id', 1, 'customer');

// $customerIds 		= $customer->getAllCustomerId();
//admin detail
$userData 			=  $adminLogin->getUserDetail($_SESSION[ADM_SESS]);


//add new content
if(isset($_POST['btnAddFac'])) 
{
    // print_r($_POST);  die;
    // print_r($_SERVER['PHP_SELF']);  die;
	// $typeId					= $_POST['selCusType'];
	$txtUserName			= $_POST['txtUserName'];
	$txtEmail				= $_POST['txtEmail'];
    $txtAddress1				= $_POST['txtAddress1'];
    $txtAddress2				= $_POST['txtAddress2'];
	
	$state				= $_POST['state'];
	$txtPostalCode			= $_POST['txtPostalCode'];
	$txtPhone1				= $_POST['intMobile'];  
	

	
	//registering the post session variables
	$sess_arr	= array( 'txtUserName', 'state', 'txtPostalCode', 'txtEmail', 'txtAddress1','txtAddress2', 'txtPhone1', 'intMobile' );
			
	
	// $utility->addPostSessArr($sess_arr);
	
	
	//defining error variables
	$action		= 'add_factory';
	$url		= $_SERVER['PHP_SELF'];
	$id			= 0;
	$id_var		= '';
	$anchor		= 'addFactory';
	$typeM		= 'ERROR';
	
	//error check
	// $duplicateId	= $error->duplicateUser($txtEmail, 'email', 'customer');
	// //$dupMemId		= $error->duplicateUser($txtMemberId, 'member_id', 'customer');
	$invalidEmail 	= $error->invalidEmail($txtEmail);
	// $dupUser		= $error->duplicateUser($txtUserName, 'user_name', 'customer');
	
	//CHECK FIELD VALIDATION 
	
	// if($typeId == 0)
	// {
	// 	$error->showErrorTA($action, $id, $id_var, $url, ERREG013, $typeM, $anchor);
	// }
	
	/*elseif( ($txtUserName == '') ||(preg_match("/^ER/i", $dupUser)))
	{
		$error->showErrorTA($action, $id, $id_var, $url, ERU102, $typeM, $anchor);
	}*/
	// if( ($txtEmail != '') && (preg_match("/^ER/i",$duplicateId)) )		
	// {
		
	// 	$error->showErrorTA($action, $id, $id_var, $url, "Email already in use", $typeM, $anchor);
	// }
	if( ($txtEmail == '') ||(preg_match("/^ER/i",$invalidEmail)) )		
	{
		$error->showErrorTA($action, $id, $id_var, $url, ERU113, $typeM, $anchor);
	}
	/*else if(strlen($txtUserName) == '')
	{
		$error->showErrorTA($action, $id, $id_var, $url, ERU104, $typeM, $anchor);
	}*/
	// else if(strlen($txtPassword) < 6)
	// {
	// 	$error->showErrorTA($action, $id, $id_var, $url, ERU117, $typeM, $anchor);
	// }
	// else if($txtPassword != $txtCnfPass )
	// {
	// 	$error->showErrorTA($action, $id, $id_var, $url, ERU107, $typeM, $anchor);
	// }
	// else if($radioAcc == '')
	// {
	// 	$error->showErrorTA($action, $id, $id_var, $url, ERU129, $typeM, $anchor); 
	// }
	// elseif($txtfirstName == '')
	// {
	// 	$error->showErrorTA($action, $id, $id_var, $url, ERU108, $typeM, $anchor);
	// }
	// elseif($txtLastName == '')
	// {
	// 	$error->showErrorTA($action, $id, $id_var, $url, ERU109, $typeM, $anchor);
	// }
	elseif($txtAddress1 == '')
	{
		$error->showErrorTA($action, $id, $id_var, $url, ERU123, $typeM, $anchor);
	}
	
	elseif($txtPostalCode == '')
	{
		$error->showErrorTA($action, $id, $id_var, $url, ERU126, $typeM, $anchor);
	}

	elseif($txtPhone1 == '')
	{
		$error->showErrorTA($action, $id, $id_var, $url, ERU127, $typeM, $anchor); 
	}
	
	else
	{
	// print_r($_SESSION);  die;
		$added_by = 'safikul';
        $factoryId = $sample->addFactory($txtUserName, $txtAddress1, $txtAddress2, $state, $txtPostalCode, $txtEmail, $txtPhone1, $added_by);
        // print_r($factoryId);  die;

		//get verification no  
		// $verificationNo	= $customer->genCusVerificationNum($radioAcc);
		
		//add customer
		// $customerId = $customer->addCustomer( $typeId, $typeId, $txtUserName, $txtEmail, $txtPassword,  $txtfirstName,  $txtLastName, 'na',
		// 									 'a', '', $txtDesc, $txtCompanyName, 'Y',  $txtProfession, $intOrder, $verificationNo,
		// 									 $radioAcc, $txtDiscountOffered,$txtWorkas,$userData[10]); 

		//add the address
		// $customer->addCusAddress( $customerId,  $txtAddress1,  '',  '', $txtTownId, $txtCountyId, $txtProvinceId,
								//   $txtPostalCode, $txtCountriesId, $txtPhone1, '', $intFax, $intMobile);
								 
		//add to the mass email system
		//$subscribe->addSubscriber($customerId, $txtEmail,$txtfirstName,$txtLastName, 1, $txtCompanyName, $txtPhone1);
		
		
	
		//uploading images
		// if($_FILES['fileImg']['name'] != '')
		// {
		// 	//rename the file
		// 	$newName = $utility->getNewName4($_FILES['fileImg'], '', $customerId);
			
		// 	//upload and crop the file
		// 	$uImg->imgCropResize($_FILES['fileImg'], '', $newName, 
		// 						 '../images/user/', 200, 200, 
		// 				         $customerId, 'image', 'customer_id','customer');
		// }
	
		$utility->delSessArr($sess_arr);
		
		
		//forward
		$uMesg->showSuccessT('success', 0, '', 'factory.php', SUCUST403, 'SUCCESS');

	}
	
}//eof


//cancel button
if(isset($_POST['btnCancel']))
{
	header("Location: "."factory.php");
	
	
}
?>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
<title><?php echo COMPANY_S; ?> - Add Customer</title>

<!-- Style -->
<link rel="stylesheet" type="text/css" href="../style/admin/admin.css" />
<link href="../style/admin/style.css" rel="stylesheet" type="text/css">
<link rel="stylesheet" href="../js/js_calendar/dhtmlgoodies_calendar/dhtmlgoodies_calendar.css?random=20051112" media="screen"></link>
<!-- eof Style -->

<!-- Javascript Libraries -->
<script language="JavaScript" type="text/javascript" src="../js/openwysiwyg/wysiwyg.js"></script> 
<script type="text/javascript" src="../js/js_calendar/dhtmlgoodies_calendar/dhtmlgoodies_calendar.js?random=20051112"></script>
<script language="JavaScript" type="text/javascript" src="js/openwysiwyg/scripts/wysiwyg-settings.js"></script> 
<script language="JavaScript" type="text/javascript" src="js/openwysiwyg/scripts/wysiwyg.js"></script> 

<script type="text/javascript" src="../js/ajax.js"></script>
<script type="text/javascript" src="../js/utility.js"></script>
<script type="text/javascript" src="../js/advertiser.js"></script>
<script type="text/javascript" src="../js/location.js"></script>
<script type="text/javascript" src="../js/checkEmpty.js"></script>
<script type="text/javascript" src="../js/email.js"></script>
<script type="text/javascript" src="../js/static.js"></script>

<!-- TinyMCE --> 
 <script type="text/javascript" src="../js/tinymce/jscripts/tiny_mce/tiny_mce.js"></script>
 <script type="text/javascript">
	tinyMCE.init({
		// General options
		mode : "textareas",
		theme : "advanced",
		plugins : "autolink,lists,pagebreak,style,layer,table,save,advhr,advimage,advlink,emotions,iespell,inlinepopups,insertdatetime,preview,media,searchreplace,print,contextmenu,paste,directionality,fullscreen,noneditable,visualchars,nonbreaking,xhtmlxtras,template,wordcount,advlist,autosave",

		// Theme options
		theme_advanced_buttons1 : "image,fontsizeselect,forecolor,|,bold,italic,underline,strikethrough,|,justifyleft,justifycenter,justifyright,justifyfull,|,link,unlink,|,bullist,numlist,|,outdent,indent",
		theme_advanced_buttons2 :
"undo,redo,|,emotions,|,pasteword,code",
		theme_advanced_buttons3 : "",
		theme_advanced_buttons4 : "",
		
		theme_advanced_toolbar_location : "top",
		theme_advanced_toolbar_align : "left",
		theme_advanced_statusbar_location : "bottom",
		theme_advanced_resizing : true,

		// Example content CSS (should be your site CSS)
		content_css : "css/content.css",

		// Drop lists for link/image/media/template dialogs
		template_external_list_url : "lists/template_list.js",
		external_link_list_url : "lists/link_list.js",
		external_image_list_url : "lists/image_list.js",
		media_external_list_url : "lists/media_list.js",

		// Style formats
		style_formats : [
			{title : 'Bold text', inline : 'b'},
			{title : 'Red text', inline : 'span', styles : {color : '#ff0000'}},
			{title : 'Red header', block : 'h1', styles : {color : '#ff0000'}},
			{title : 'Example 1', inline : 'span', classes : 'example1'},
			{title : 'Example 2', inline : 'span', classes : 'example2'},
			{title : 'Table styles'},
			{title : 'Table row 1', selector : 'tr', classes : 'tablerow1'}
		],

		formats : {
			alignleft : {selector : 'p,h1,h2,h3,h4,h5,h6,td,th,div,ul,ol,li,table,img', classes : 'left'},
			aligncenter : {selector : 'p,h1,h2,h3,h4,h5,h6,td,th,div,ul,ol,li,table,img', classes : 'center'},
			alignright : {selector : 'p,h1,h2,h3,h4,h5,h6,td,th,div,ul,ol,li,table,img', classes : 'right'},
			alignfull : {selector : 'p,h1,h2,h3,h4,h5,h6,td,th,div,ul,ol,li,table,img', classes : 'full'},
			bold : {inline : 'span', 'classes' : 'bold'},
			italic : {inline : 'span', 'classes' : 'italic'},
			underline : {inline : 'span', 'classes' : 'underline', exact : true},
			strikethrough : {inline : 'del'}
		},

		// Replace values for the template plugin
		template_replace_values : {
			username : "Some User",
			staffid : "991234"
		}
	});
</script>
<!-- /TinyMCE -->

<!-- eof JS Libraries -->


</head>

<body>
	
    <!-- Header -->
	<?php require_once('header.inc.php'); ?>
    
    <!-- Container -->
    <div class="container">
        <div class="inner-container">
        	<div id="admin-menu">
				<?php require_once('menu.inc.php'); ?>
            </div>
            
            <!-- Inner  -->
            <div id="admin-body">
            	
                <div id="admin-top">
                	<h1>Add Factory</h1>
                </div>
                	
           
            <!-- eof inner Data -->
                
            <!-- Form -->
            <div class="webform-area">
                <!-- show message -->
                <!-- < ?php $uMesg->dispMessage($typeM, '../images/icon/', 'blackLarge');?> -->
                
                <?php 
                if(isset($_GET['action']) && ($_GET['action'] == 'add_factory')) 
                {	
                ?>
               
                    <h2><a name="addClient">Add Factory</a></h2>
                    <span>Please note that all the <span class="required">*</span> marked fileds are required</span>
                    <form action="<?php echo $_SERVER['PHP_SELF'] ?>" method="post" enctype="multipart/form-data">
                        
                        
                        <!-- Member Id-->
                        <!--<label>Member Id<span class="orangeLetter">*</span></label>
                        <input name="txtMemberId" type="text" class="text_box_large" id="txtMemberId"  
                        onBlur="verifyMemberId()" title="last name" value="<?php $utility->printSess('txtMemberId'); ?>" />
                        <div class="cl"></div>-->
                        
                        <!-- Customer Type-->
                        <!-- <label>Employee Type<span class="orangeLetter">*</span></label>
                        <select name="selCusType" id="selCusType" class="text_box_large">
                        <option value="">-- Select One --</option>
                        
                        < ?php
                        if(isset($_SESSION['selCusType']))
                        {
                            $utility->populateDropDown($_SESSION['selCusType'], 'customer_type_id',
                                                       'cus_type', 'customer_type');
                        }
                        elseif(isset($_GET['selCusType']) && ((int)$_GET['selCusType'] > 0))
                        {
                            $utility->populateDropDown($_GET['selCusType'], 'customer_type_id',
                                                       'cus_type', 'customer_type');
                        }
                        else
                        {
                            $utility->populateDropDown(0, 'customer_type_id', 'cus_type', 'customer_type');
                        }
                        ?>
                        </select>
                        <div class="cl"></div>
						
						 <div >
							<label>Work As<span class="orangeLetter">*</span></label>
							    <select name="txtWorkas" type="text" class="text_box_large" id="txtWorkas"  />
									<option value="In House">In House</option>
									<option value="Vendor">Vendor</option>
			           		    </select>
                            <div class="cl"></div>
							</div>
						<div class="cl"></div> -->
                        
                        <label>Factory Name<span class="orangeLetter">*</span></label>
                        <input name="txtUserName" type="text" class="text" id="txtUserName" maxlength="32" 
                        value="<?php $utility->printSess2('txtUserName',''); ?>"  />
                        <div class="cl"></div>
                        
                        <label>Email<span class="required">*</span></label>
                        <input name="txtEmail" type="email" class="text" id="txtEmail" maxlength="32" 
                        value="<?php $utility->printSess2('txtEmail',''); ?>"  /> 
                        <div class="cl"></div>
                        
                        
                        
                        <h3>Address + Contact</h3> 
                        
                        <label> Address1 <span class="orangeLetter">*</span></label>
                        <input name="txtAddress1" type="text" class="text_box_large" id="txtAddress1"
                        value="<?php $utility->printSess('txtAddress1'); ?>" size="30" />
                        <div class="cl"></div>
                        
                        <label> Address2 <span class="orangeLetter">*</span></label>
                        <input name="txtAddress2" type="text" class="text_box_large" id="txtAddress2"
                        value="<?php $utility->printSess('txtAddress2'); ?>" size="30" />
                        <div class="cl"></div>
                        
                        <label>Postal Code <span class="orangeLetter">*</span></label>
                        <input name="txtPostalCode" type="text" class="text_box_large" id="txtPostalCode"
                        value="<?php $utility->printSess('txtPostalCode'); ?>" size="30" />			
                        <div class="cl"></div>

                        <label>Mobile</label>
                        <input name="intMobile" type="text" class="text_box_large" id="intMobile"
                        value="<?php $utility->printSess('intMobile'); ?>" size="30" />
                        <div class="cl"></div>
                       

                        <label>State <span class="orangeLetter">*</span></label>
                        <input name="state" type="text" class="text_box_large" id="state"
                        value="<?php $utility->printSess('txtState'); ?>" size="30" />			
                        <div class="cl"></div>

                        
                        
                       <input name="btnAddFac"  id="btnAddFac" type="submit" class="button-add" value="create" />
                       <input name="btnCancel" type="submit" class="button-cancel" value="cancel" />
                    </form>
                    
               
                <?php 
                }
                ?>
                
                 
            </div>
            <div class="cl"></div>
            <!-- eof Form -->
                
        </div>
        <!-- eof Inner  -->
             
            <div class="cl"></div>
        </div>  
    </div>
    <!-- eof Container -->
    
    <!-- Footer -->
	<?php //require_once('footer.inc.php'); ?>
     
</body>
</html>