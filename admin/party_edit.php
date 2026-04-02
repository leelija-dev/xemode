<?php 
ob_start();
session_start();
include_once('checkSession.php');
require_once("../_config/connect.php"); 

require_once("../includes/constant.inc.php");
require_once("../includes/product.inc.php");

require_once("../classes/adminLogin.class.php"); 
require_once("../classes/date.class.php");  
require_once("../classes/error.class.php"); 

require_once("../classes/order.class.php"); 

require_once("../classes/search.class.php");
require_once("../classes/pagination.class.php");
require_once("../classes/rozelle_order.class.php");

require_once("../classes/party.class.php");
require_once("../classes/utility.class.php"); 
require_once("../classes/utilityMesg.class.php"); 
require_once("../classes/utilityImage.class.php");
require_once("../classes/utilityNum.class.php");

/* INSTANTIATING CLASSES */
$adminLogin 	= new adminLogin();
$dateUtil      	= new DateUtil();
$error 			= new Error();

$orders		    = new Orders();

$search_obj		= new Search();
$pages			= new Pagination();

$rozelleOrder			= new Rozelleorders();

$party			= new Party();

$utility		= new Utility();
$uMesg 			= new MesgUtility();
$uImg 			= new ImageUtility();
$uNum 			= new NumUtility();

######################################################################################################################

//declare vars
$typeM			= $utility->returnGetVar('typeM','');
$keyword		= $utility->returnGetVar('keyword','');
$type			= $utility->returnGetVar('type','');
$mode			= $utility->returnGetVar('mode','');
$numResDisplay	= (int)$utility->returnGetVar('numResDisplay', 100);
$pid			= $utility->returnGetVar('pid','0');
// $pid = $_GET['pid'];
// print_r($pid);  die;
//admin detail
$userData 		=  $adminLogin->getUserDetail($_SESSION[ADM_SESS]);

if(isset($_POST['btnEditProd']))
{	
    $pid = $_POST['pid'];
// print_r($pid);  die;
	//$txtOrdNo 	        = $_POST['txtOrdNo'];
	$txtPartyName	 	= $_POST['txtPartyName'];
	$txtAddress	 	= $_POST['txtAddress'];
	//$txtBrokar	 		= $_POST['txtBrokar'];
	//$txtRetaHol	 	    = $_POST['txtRetaHol'];
	$txtCity	 		= $_POST['txtCity'];
	$txtPhone	 	= $_POST['txtPhone'];
	//$txtColour	 	= $_POST['txtColour'];
	$txtEmail	 	= $_POST['txtEmail'];
	$txtBrokar	 		= $_POST['txtBrokar'];
	// $TargetDate 		= $_POST['TargetDate'];
    $gst_no = $_POST['txtGstNo'];
    $payment_due = $_POST['txtDue'];
    $company = $_POST['txtCompany'];
    $modified_by = $_SESSION['adminuser'];
    // print_r($_SESSION);  die;
			
	
	//registering the post session variables
	
		// $sess_arr	= array('txtDesignNo', 'txtForm','OrdersDate','TargetDate');
	$update = $party->editParty($pid,$txtPartyName, $company,$txtAddress, $txtPhone, $gst_no, $payment_due, $modified_by);
    $uMesg->showSuccessT('success', $pid, 'id', $_SERVER['PHP_SELF'], SUPROD002, 'SUCCESS');
	// print_r($uMesg->showSuccessT('success', $pid, 'id', $_SERVER['PHP_SELF'], SUPROD002, 'SUCCESS'));die;
}


?>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
<title><?php echo COMPANY_S; ?> - Edit Rozelle Orders</title>

<!-- Style -->
<link href="../style/admin/style.css" rel="stylesheet" type="text/css">
<link href="../style/admin/admin.css" rel="stylesheet" type="text/css">
<link rel="stylesheet" href="../js/js_calendar/dhtmlgoodies_calendar/dhtmlgoodies_calendar.css?random=20051112" media="screen">
</link>

<!--CSS Jquery Calender-->
<link rel="stylesheet" href="../style/jQuery/jquery-ui.css" type="text/css" media="all" />
<!--CSS Jquery Calender-->

<!-- eof Style -->
 
<!-- Javascript Libraries -->
<script language="JavaScript" type="text/javascript" src="../js/openwysiwyg/wysiwyg.js"></script> 
<script type="text/javascript" 
src="../js/js_calendar/dhtmlgoodies_calendar/dhtmlgoodies_calendar.js?random=20051112"></script>

<script type="text/javascript" src="../js/ajax.js"></script>
<script type="text/javascript" src="../js/utility.js"></script>
<script type="text/javascript" src="../js/advertiser.js"></script>
<script type="text/javascript" src="../js/location.js"></script>
<script type="text/javascript" src="../js/checkEmpty.js"></script>
<script type="text/javascript" src="../js/email.js"></script>
<script type="text/javascript" src="../js/static.js"></script>
<script type="text/javascript" src="../js/category.js"></script>
<script type="text/javascript" src="../js/product.js"></script>
<script type="text/javascript" src="../js/rozelle_order.js"></script>
<!-- eof JS Libraries -->

<!--Jquery Calender-->
<script src="../js/jQuery/jquery.min.js" type="text/javascript"></script>
<script src="../js/jQuery/jquery-ui.min.js" type="text/javascript"></script>
<!--Jquery Calender-->  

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
<script type="text/javascript">
function contentTitleCopy()
{

	var x=document.getElementById("txtProdName").value;
	document.getElementById("txtPageTitle").value=x;
}
</script>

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

            <?php
                 require_once('menu.inc.php');
                        //display message
                        $uMesg->dispMessage($typeM, '../images/icon/', 'blackLarge');

                        //close button
                        echo $utility->showCloseButton();
                        ?>
				<?php //require_once('menu.inc.php'); ?>
       <?php     if( (isset($_GET['action'])) && ($_GET['action'] == 'edit_party') )
        {
             
            $partyDetail = $party->showParty($pid);
            // print_r($partyDetail);  die;
        ?>
        
                <div id="admin-top">
                	<h1>Edit Party</h1>
                </div>
                
                <!-- Form -->
                <div class="webform-area">
                    
                    <!-- show message -->
                    <?php $uMesg->dispMessage($typeM, '../images/icon/', 'blackLarge');
                    // echo $utility->showCloseButton();  ?>
                    <?php 
					if(isset($_GET['action']) && ($_GET['action'] == 'edit_party')) 
					{	
					?>
                   
                        <h2><a name="addUser">Edit Party</a></h2>
                        <span>Please note that all the <span class="required">*</span> marked fileds are required</span>
                        <form action="<?php echo $_SERVER['PHP_SELF']?>" method="post" enctype="multipart/form-data">
                            
                        <input name="pid" type="hidden" class="text_box_large" id="txtPartyid" value = "<?php echo $pid;  ?>">
                         <!--   <div class="cl"></div>                      
                    		<label>Orders No <span class="orangeLetter">*</span></label>
                            <input name="txtOrdNo" type="text" class="text_box_large" id="txtOrdNo" 
					           value="<?php //$utility->printSess2('txtOrdNo',''); ?>"
                              size="25" />-->
                            <div class="cl"></div>      
                            <label>Buyer Name</label>
                            <input name="txtPartyName" type="text" class="text_box_large" id="txtPartyName" 
					        value="<?php echo $partyDetail[1];  ?>" size="25" />
                            <div class="cl"></div>
							
							 <label>Buyer Address<span class="orangeLetter"></span></label>
                            <input name="txtAddress" type="text" class="text_box_large" id="txtAddress" 
					        value="<?php echo  $partyDetail[2]; ?>" size="25" />
                            <div class="cl"></div>
							
							<label>Buyer City<span class="orangeLetter"></span></label>
                            <input name="txtCity" type="text" class="text_box_large" id="txtCity" 
					        value="<?php echo $partyDetail[3]; ?>" size="25" />
                            <div class="cl"></div>
							
							
							<label>Buyer Phone<span class="orangeLetter"></span></label>
                            <input name="txtPhone" type="text" class="text_box_large" id="txtPhone" 
					        value="<?php echo $partyDetail[4]; ?>" size="25" />
                            <div class="cl"></div>
							
							<label>Buyer Email<span class="orangeLetter"></span></label>
                            <input name="txtEmail" type="text" class="text_box_large" id="txtEmail" 
					        value="<?php echo $partyDetail[11]; ?>" size="25" />
                            <div class="cl"></div>
                            
							<label>Brokar <span class="orangeLetter"></span></label>
                            <input name="txtBrokar" type="text" class="text_box_large" id="txtBrokar" 
					        value="<?php echo $partyDetail[5]; ?>" size="25" />
                            <div class="cl"></div>
							
                             <label>GST No<span class="orangeLetter"></span></label>
                            <input name="txtGstNo" type="text" class="text_box_large" id="txtRetaHol" 
					        value="<?php echo $partyDetail[15]; ?>" size="25" />
                            <div class="cl"></div>

                            <label>Payment Due<span class="orangeLetter"></span></label>
                            <input name="txtDue" type="text" class="text_box_large" id="txtRetaHol" 
					        value="<?php echo $partyDetail[12]; ?>" size="25" />
                            <div class="cl"></div>

                            <label>Company<span class="orangeLetter"></span></label>
                            <input name="txtCompany" type="text" class="text_box_large" id="txtRetaHol" 
					        value="<?php echo $partyDetail[14]; ?>" size="25" />
                            <div class="cl"></div>

                            <label>Reta/Hol<span class="orangeLetter"></span></label>
                            <input name="txtRetaHol" type="text" class="text_box_large" id="txtRetaHol" 
					        value="<?php $utility->printSess2('txtRetaHol',''); ?>" size="25" />
                            <div class="cl"></div>

                             
							  
                            
                            
                            
<?php /*?>                            <label>Tax</label>
                            <select name="txtTaxId" id="txtTaxId" class="textBoxA">
							  <?php
                              if(isset($_SESSION['txtTaxId']))
                              {
                                $tax->taxDropDown($_SESSION['txtTaxId']);
                              }
                              else
                              {
                                $tax->taxDropDown(0);
                              } 
                              ?>
                            </select>	
                            <div class="cl"></div><?php */?>
                            
                           
                            <div class="cl"></div>
                            
                           <!-- <span class="menuTxt"><a href="#AddDesc" onClick="showAdditionalDesc('divId')"> Add additional Remarks</a></span>
                            <div class="cl"></div>
                            
                            <a name="AddDesc">
                                <div id="divId" class="hideDesc">
                                    <label>Additional Remarks</label>
                                    <textarea  name="txtRemarks" id="txtRemarks">
                                    <?php //$utility->printSess2('txtRemarks',''); ?>
                                    </textarea>
                                </div>
                            </a>-->
                            <div class="cl"></div>
                                                        
                                                                                
                            <input name="btnEditProd" type="submit" class="button-edit"  value="Update" style="width: 83px;height: 30px;" />
                           
                            <input name="btnCancel" type="submit" class="button-cancel" value="cancel" style="width: 83px;height: 30px;"  />
						</form>
                    <?php 
					}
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
	<?php // require_once('footer.inc.php'); ?>
     
</body>
</html>
