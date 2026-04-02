<?php 
ob_start();
session_start();
//include_once('checkSession.php');
require_once("../_config/connect.php"); 
require_once("../includes/constant.inc.php"); 
require_once("../includes/content.inc.php"); 

require_once("../classes/order.class.php"); 

require_once("../classes/sample.class.php"); 
require_once("../classes/product_stock.class.php"); 
require_once("../classes/stock.class.php");

require_once("../classes/error.class.php"); 
require_once("../classes/utility.class.php"); 
require_once("../classes/utilityMesg.class.php");


/* INSTANTIATING CLASSES */
$orders 		= new Orders();
$error 			= new Error();
$utility		= new Utility();
$uMesg 			= new MesgUtility();
$sample 		= new Sample();
$productStock	= new ProductStock();
$stock			= new Stock();


$sid				= $utility->returnGetVar('sid',0);
//echo $sid;
$stockDtlDetails        = $productStock->stockProdDtlColor($sid);
$stockDetails  			= $productStock->showProductStock($sid);
if( (isset($_GET['selNum'])) && ($_GET['selNum'] > 0)  && ($_GET['selNum'] < 20))
{
	$selNum		= $_GET['selNum'];
	
	for($i=1; $i <= $selNum; $i++)
	{
	?>  
    	<h3>Design No-<?php echo $i; ?></h3>
        <div class="cl"></div>
        <div>
			<span>Design No</span>
			<input name="txtDesignNo[]" id="txtDesignNo" type="text" class="textbox">
		</div>
			
		<table class="table table-hover" id="tb">
            <thead>
                <tr class="tr-header">
                    <th>Colour</th>
                    <th>Quantity</th>
					<th><a href="javascript:void(0);" style="font-size:18px;" id="addMore" title="Add More Row"><span class="glyphicon glyphicon-plus"></span></a></th>
                </tr>
            </thead>
						
			<tbody>
				<tr>
					<td>
						<div >
							<select name="txtColour[]" type="text" id="txtColour" class="text_box_large">
							<?php
								$stockDtlDetl         = $stock->GetstockDetlDisplay();
								foreach ($stockDtlDetl as $row){//Array or records stored in $row
								//echo $row[colour_name];
								echo "<option value=$row[colour]>$row[colour]</option>"; 

										/* Option values are added by looping through the array */ 
											
								}

							echo "</select>";//?>
						</div>
					</td>
					<td>
						<input name="txtQuantity[]" type="text" class="text_box_large" id="txtQuantity" value=""  />
					</td>
					<td>
						<a href='javascript:void(0);'  class='remove'><span class='glyphicon glyphicon-remove'></span></a>
					</td>
								
				</tr>
			</tbody>	
		</table>					

<?php
                
	}

}
else
{
	//echo NRSPAN.$uMesg->dispMesgImg('ERROR', 'images/icon/', 'error.gif').ERSTCON003.ENDSPAN;
}
