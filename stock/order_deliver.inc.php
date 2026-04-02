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
require_once("../classes/product_order.class.php");

require_once("../classes/customer.class.php"); 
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

//Customer detail
$userData 		=  $customer->getCustDatabyEmail($_SESSION[USR_SESS]);

//$stockDtlShow  = $stock->getAllStockData();

if( (isset($_GET['selNum'])) && ($_GET['selNum'] > 0)  && ($_GET['selNum'] < 20))
{
	
	$selNum				= $_GET['selNum'];
	$oid				= $_GET['oid'];
	$orderDetail 		= $productOrder->showProdOrders($oid);
	
	for($i=1; $i <= $selNum; $i++)
	{
	?>  
    	
		
		<div class="cl"></div>
                <!--================show orders details--========================-->
				<div>
					<?php 					
						echo "Order Details:";
						$RozOrderDetails         = $productOrder->ProdordersDtlDisp($oid);
							If(count($RozOrderDetails) == 0)
								{
								 echo "product not available";
								}
							?>	
							<?php $reco_record = 0; 
							//echo "$data[2]";
							foreach( $RozOrderDetails as $eachrecord ){
							//$bgColor 	= $utility->getRowColor($i);
							if($reco_record%2==0)
							$classname="evenRow";
							
								else
									$classname="oddRow";
					?>
						
					<?php  //echo $eachrecord['colour'];echo "->";echo $eachrecord['due_quantity'];?>
						
					<span style="color: red;"><?php echo $eachrecord['colour']; ?></span>
					 <?php echo $eachrecord['due_quantity']; ?>
						<?php 

						$reco_record++;
						} 
						?> 
				</div>
				<div class="cl"></div>		
				<!--================show orders details end--========================-->

				<!--================show product details--========================-->
						
				<div>
					<?php 					
						echo "Stock Details:";
							$StockDetails         = $productStock->ProdstockDtl($eachrecord['design_no']);
							If(count($StockDetails) == 0)
								{
								 echo "product not available";
								}
							?>	
							<?php $reco_record = 0; 
							//echo "$data[2]";
							foreach( $StockDetails as $eachrecord ){
	
	
							//$bgColor 	= $utility->getRowColor($i);
							if($reco_record%2==0)
							$classname="evenRow";
							
								else
									$classname="oddRow";
  
					?>
						<span style="color: red;"><?php  echo $eachrecord['colour'];?></span> <?php echo "->";echo $eachrecord['quantity'];?>
				
						<?php 

						$reco_record++;
						} 
						?> 
				</div>
				<div class="cl"></div>		
				<!--================show product details end--========================-->	
		
		<h3>Deliver Colours-<?php echo $i; ?></h3>
        <div class="cl"></div>
		<div >
			<label>Colour<span class="orangeLetter">*</span></label>							
			<select name="txtColour[]" type="text" id="txtColour" class="text_box_large">
				<?php
					$RozOrderDetails         = $productOrder->ProdordersDtlDisp($oid);
					foreach ($RozOrderDetails as $row){//Array or records stored in $row
					//echo $row[colour_name];
				?>
				<option value="<?php echo $row['colour'];?>"><?php echo $row['colour'];?></option>

				<?php	
					}

					echo "</select>";//    
				?>    
		</div>   
		<div class="cl"></div>
							
		<label>Deliver Quantity(in pieces)<span class="orangeLetter">*</span></label>
        <input name="txtDeliQuant[]" type="text" class="text_box_large" id="txtDeliQuant"size="25" />
        <div class="cl"></div>
		
		

<?php
                
	}

}
else
{
	//echo NRSPAN.$uMesg->dispMesgImg('ERROR', 'images/icon/', 'error.gif').ERSTCON003.ENDSPAN;
}
