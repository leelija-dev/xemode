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
require_once("../classes/product_stock.class.php"); 
require_once("../classes/customer.class.php"); 
require_once("../classes/product_order.class.php");

require_once("../classes/utility.class.php"); 
require_once("../classes/utilityMesg.class.php"); 
require_once("../classes/utilityImage.class.php");
require_once("../classes/utilityNum.class.php");

/* INSTANTIATING CLASSES */
$adminLogin 	= new adminLogin();
$dateUtil      	= new DateUtil();
$error 			= new Error();
$orders 		= new Orders();
$search_obj		= new Search();
$page			= new Pagination();
$productStock	= new ProductStock();
$productOrder	= new Productorders();

$customer		= new Customer();
$utility		= new Utility();
$uMesg 			= new MesgUtility();
$uImg 			= new ImageUtility();
$uNum 			= new NumUtility();

######################################################################################################################

///declare vars
$typeM			= $utility->returnGetVar('typeM','');
$oid			= $utility->returnGetVar('oid','0');

$userId			= $utility->returnSess('userid', 0);
$customerDtl	= $customer->getCustomerData($userId);

$orderDetail 	= $productOrder->showProdOrders($oid);
//echo $orderDetail[1];exit;
$designNo		= $orderDetail[1];
$stockDetails 	= $productStock->showPStockDesignwise($designNo);

//Customer detail
$userData 		=  $customer->getCustDatabyEmail($_SESSION[USR_SESS]);



if(isset($_POST['btnEditOrd']))
{	
	$selNum					= $_POST['selNum'];
	
	//registering the post session variables
	$sess_arr	= array('selNum');
	$utility->addPostSessArr($sess_arr);

	//defining error variables
	$action		= 'sale_sid';
	$url		= $_SERVER['PHP_SELF'];
	$id			= $oid;
	$id_var		= '';
	$anchor		= 'editStock';
	$typeM		= 'ERROR';
	$msg = '';
	if($selNum =='')
		{
			$error->showErrorTA($action, $id, $id_var, $url, "Select number of colour", $typeM, $anchor);
		}
	else
	{
	
		for($i=0; $i < $selNum; $i++)
		{
			$orderDetail 		= $productOrder->showProdOrders($oid);
			$RozorderDtl        = $productOrder->ProdordersDtlDisp($oid);
			$designNo			= $orderDetail[1];
			$stockDetails 		= $productStock->showPStockDesignwise($designNo);
			
			//$stockDetails  		= $productStock->showProductStock($sid);
			$txtColour			= $_POST['txtColour'][$i];
			$txtDeliQuant		= $_POST['txtDeliQuant'][$i];
			$prodOrdDtls 		= $productOrder->showProdOrdDetlColorWise($oid,$txtColour);
			
			if($prodOrdDtls[6] >= $txtDeliQuant)
			{
				echo $txtDeliQuant;exit;
			//stock details
			$stockDetailsDtl  	= $productStock->stockProdDetailsDisplay();
			foreach($stockDetailsDtl as $eachrecord ){
				//echo $eachrecord['colour'];
				//echo $eachrecord['design_no'];
				if($txtColour == $eachrecord['colour'] && $designNo == $eachrecord['design_no'])
					{
						$total_quantity 	= $eachrecord['quantity'] - $txtDeliQuant; 
						$sales 				= $eachrecord['sales'] + $txtDeliQuant;
						//$netSales 		= $sales - $eachrecord['quantity_return'];
						$netSales 			= $eachrecord['net_sales'] + $txtDeliQuant;
						if($total_quantity >= 0){
						// stock product Details edit
						$productStock->editstockProdDetails($eachrecord['stock_dtl_id'],$stockDetails[0],$txtDesignNo, $eachrecord['colour'], $total_quantity,$eachrecord['quantity_in'],
						$sales,$netSales ,$eachrecord['quantity_return'],'', '');
						//($stock_id, $design_no, $colour,$quantity,$quantity_in,$sales,$net_sales,$quantity_return, $added_by)
					
					
					
						//edit stock product
						$productStock->editStockProduct($stockDetails[0],$txtDesignNo, $txtStock, $stockDetails[3], $totalSales, $net_sales, $stockDetails[5],
						$stockDetails[6], $stockDetails[7],'');	
						
						// add stock product sales
						$productStock->addStockProdSales($txtDesignNo, $txtProductIn,$txtProdColour, $txtCompanyName, $txtAddress , $txtContactNo , $txtProdDesc, $userData[2]);
						//echo"Product has been sales";
						$uMesg->showSuccessT('success', 0, '', $_SERVER['PHP_SELF'], PRSALODOD001, 'SUCCESS');
						//exit;
					
						}else { echo "Current Stock product less than your input values";exit;}
						
					}
					/*else {
							$stock->addstockDetails($stockDetails[0], $txtDesignNo, $txtColour, $txtProductIn, '', '');
					}*/
						
		
			}//end of foreach loop
		
				echo "Product not Available in the current stock"; //exit;
			}//end of if
			else{
			
				echo "Order Quantity Greater than your Deliver Quantity";exit;
			}
			//}
		}
		
		//deleting the sessions
		$utility->delSessArr($sess_arr);
		
		
		
		//forward the web page
		$uMesg->showSuccessT('success', 0, '', $_SERVER['PHP_SELF'], PRSALODOD001, 'SUCCESS');
	}
}





?>

<title><?php echo COMPANY_S; ?> - Order Deliver</title>

<!-- Style -->
<link href="../style/admin/style.css" rel="stylesheet" type="text/css">
<link href="../style/admin/admin.css" rel="stylesheet" type="text/css">
<link rel="stylesheet" href="../js/js_calendar/dhtmlgoodies_calendar/dhtmlgoodies_calendar.css?random=20051112" media="screen">
</link>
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
<script type="text/javascript" src="../js/product.js"></script>

<script type="text/javascript" src="../js/order_deliver.js"></script>

<!-- eof JS Libraries -->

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


</head>


	<?php 
	//display message
	$uMesg->dispMessage($typeM, 'images/icon/', 'blackLarge');
	
	//close button
	echo $utility->showCloseButton();
	?>
	
    <div class="webform-area">		
		<?php 
        //form
        if( (isset($_GET['action'])) && ($_GET['action'] == 'deliver_ord') )
        {
            $orderDetail 	= $productOrder->showProdOrders($oid);
        ?>
			<h3><a name="editStock"></a></h3>
			<form action="<?php $_SERVER['PHP_SELF']?>?action=deliver_ord&oid=<?php echo $orderDetail[0]; ?>" method="post" enctype="multipart/form-data">
				<h2><a name="addUser">Order Deliver</a></h2>
                
				<span style="padding-left:100px; color:blue;">Order Id:<?php echo $orderDetail[0];?> <span class="required"></span>Design No.:<?php echo $orderDetail[1];?></p></span>
                <span style="padding-left:100px; color:blue;">Party Code:<?php echo $orderDetail[2];?></span>
				<br>	   
				<span>Please note that all the <span class="required">*</span> marked fileds are required</span>
                <div class="cl"></div>	
				<tr>
					<label>Select No. of colours</label>
					<!--<td align="left" class="menuText">Select No. Type </td>-->
					<td align="left" class="bodyText pad5">
						<?php 
							//gen number array
							$arr_value	= range(1,18);
							$arr_label	= range(1,18);
						?>
						<select name="selNum" id="selNum" onchange="return getAllOrderDeli(<?php echo $oid; ?>);"
						class="textBoxA">
						<option value="0">--Select--</option>
						<?php 
							if(isset($_SESSION['selNum']))
								{
									$utility->genDropDown($_SESSION['selNum'], $arr_value, $arr_label);
								}
								else if(isset($_GET['selNum']))
									{
											$utility->genDropDown($_GET['selNum'], $arr_value, $arr_label);
									}
									else
										{
											$utility->genDropDown(0, $arr_value, $arr_label);
										}
										?>
						</select>				    
					</td>
					</tr>
						<div class="cl"></div>
						<div id="showOrdDeliDetails"></div>
                    <div class="cl"></div>
                                                              
                <input name="btnEditOrd" type="submit" class="button-add"  value="Deliver" />
               
                <input name="btnCancel" type="submit" class="button-cancel" value="cancel" onClick="self.close()" />
        	</form>
    
        <?php 
        }
        ?>
    </div>