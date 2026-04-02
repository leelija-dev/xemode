<?php
ob_start();
session_start(); 

include_once('checkSession.php');


?>

<!DOCTYPE HTML>
<html>

<head>

<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>MEP Documents</title>

<!-- Behavioral Meta Data -->
	<meta name="apple-mobile-web-app-capable" content="yes">
	<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no">
    <link rel="ico" type="image/png" href="">
    <link href='http://fonts.googleapis.com/css?family=Roboto:400,900,900italic,700italic,700,500italic,400italic,500,300italic,300' rel='stylesheet' type='text/css'>
	<link href='https://fonts.googleapis.com/css?family=Pacifico' rel='stylesheet' type='text/css'>
	<link href='style.css' rel='stylesheet' type='text/css'>
	<link href='style/menu.css' rel='stylesheet' type='text/css'>

	<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css">
	<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.1.1/jquery.min.js"></script>
	<script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>
	<script src="js/popImg.js"></script>
	
	<link rel="stylesheet" type="text/css" href="css/imgzoom.css" />
	<!--<script type="text/javascript" src="js/zoom/jquery.imgzoom.pack.js"></script>
	<script type="text/javascript" src="js/zoom/jquery.imgzoom.min.js"></script>
	<script type="text/javascript" src="js/zoom/jquery.imgzoom.js"></script>-->
	
	<script type="text/javascript" src="js/zoom/jquery.js"></script>
	<script type="text/javascript" src="js/zoom/jquery.dimension.js"></script>

	<!--optional-->
	<script type="text/javascript" src="js/zoom/jquery.shadow.js"></script>
	<script type="text/javascript" src="js/zoom/jquery.ifixpng.js"></script>

	<!--the plugin it self-->
	<script type="text/javascript" src="js/zoom/jquery.fancyzoom.js"></script>
	
		<script type="text/javascript">
			$(function(){
				$('#demo > a:first').fancyzoom({Speed:400,showoverlay:false});
				$('#demo > a:last').fancyzoom({Speed:400,showoverlay:false});
				$('#nooverlay').fancyzoom({Speed:400,showoverlay:false});
				$('img.fancyzoom').fancyzoom();
			});
		</script>
	
		<script type="text/javascript">
			$(function() {
				//Set the default directory to find the images needed
				//by the plugin (closebtn.png, blank.gif, loading images ....)
				$.fn.fancyzoom.defaultsOptions.imgDir='../images/'; //very important must finish with a /

				// Select all links in object with gallery ID using the defaults options
				$('#gallery a').fancyzoom(); 

				// Select all links with tozoom class, set the open animation time to 1000
				$('a.tozoom').fancyzoom({Speed:1000});

				// Select all links set the overlay opacity to 80%
				$('a').fancyzoom({overlay:0.8});
				
				//new rev > 1.2
				//apply fancyzoom effect on all image whose class is fancyzoom !!
				$('img.fancyzoom').fancyzoom();


			});
	
	</script>
		
</head>

<body>

<a name="ancre"></a>

<!-- CACHE -->
<div class="cache"></div>
<!-- HEADER -->
<div id="wrapper-header">
	<div id="main-header" class="object">
		<div class="logo"><img src="img/" alt="logo platz" height="38" width="90"></div>
        <div id="main_tip_search"> 
			<form>
				<input type="text" name="search" id="tip_search_input" list="search" autocomplete=off required>
			</form>
		</div>
        <div id="stripes"></div>
    </div>
</div>

<!-- NAVIGATION -->
	<div id="wrapper-navbar">
		<div class="navbar object">
    		<div id="wrapper-sorting">
				<button type="button" class="btn btn-info btn-lg" data-toggle="modal"><a href="mepdoc.php">Home</a></button>
				<button type="button" class="btn btn-info btn-lg" data-toggle="modal" data-target="#myModal">Create New Folder</button>
				<button type="button" class="btn btn-info btn-lg" data-toggle="modal" data-target="#myFileUpload">File Upload</button>
				
				<div id="wrapper-title-2" style="float:right;">
				<a href="#"><div class="recent object"><a href="logout.php">Logout</a></div></a>
					<div id="fleche-nav-2"></div>
				</div>
				
            </div>
			
    	</div>
    </div><br>

<!-- END NAVIGATION -->

<!-- PORTFOLIO -->
	<div id="wrapper-container">
    
		<div class="container object">
			<!-- New Folder Create-->
			<div class="modal fade" id="myModal" role="dialog">
				<div class="modal-dialog">
			
				<div class="modal-content">
					<div class="modal-header">
					  <button type="button" class="close" data-dismiss="modal">&times;</button>
					  <h4 class="modal-title">New folder</h4>
					</div>
					<div class="modal-body">
						<?php
							if(isset($_GET['path']))
								{
									$path = $_GET['path'];
									//$dir = 'monidoc/'.$path;
									$dir = $path;
									//echo $dir; 
									//$link	='product_categories.php?seo_url='.$catDtl[10];
								}
							else{
								$dir = 'monidoc/';
							}
	 
							if(isset($_GET['btnCreate']))
							{
								$txtFolderName = $_GET['txtFolderName'];
								$dir = $_GET['txtdir'];
							//	echo $dir;exit;
							// Create new folders
							//$curdir = getcwd();
							if(mkdir($dir ."/".$txtFolderName , 0777)){
								echo "successful";
								}
								else{
									echo "Failed";
								
								}
							}	
						?>
					
					
						<form action="<?php $_SERVER['PHP_SELF'] ?>" method="get" enctype="multipart/form-data">
							<input name="txtdir" type="text" class="text_box_large" id="txtdir" size="25" value="<?php echo $dir;?>" style="display:none;" />
							<input name="txtFolderName" type="text" class="text_box_large" id="txtFolderName" size="25" />
							<input name="btnCreate" type="submit" class="button-add" id="btnCreate" value="Create New Folder" />
						</form>
					</div>
					<div class="modal-footer">
					  <button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
					</div>
				</div>
				  
				</div>
			</div><!-- end New Folder Create-->
			<!-- File Uploads start-->
			<div class="modal fade" id="myFileUpload" role="dialog">
				<div class="modal-dialog">
				  <!-- Modal content-->
				  <div class="modal-content">
					<div class="modal-header">
					  <button type="button" class="close" data-dismiss="modal">&times;</button>
					  <h4 class="modal-title">Uploads your files</h4>
					</div>
					<div class="modal-body">
					<?php
					if(isset($_POST['btnUpload']))
					{
						$path  = $_POST['path'];
						$images_arr = array();
						foreach($_FILES['images']['name'] as $key=>$val){
							$image_name = $_FILES['images']['name'][$key];
							$tmp_name 	= $_FILES['images']['tmp_name'][$key];
							$size 		= $_FILES['images']['size'][$key];
							$type 		= $_FILES['images']['type'][$key];
							$error 		= $_FILES['images']['error'][$key];
							
							############ Remove comments if you want to upload and stored images into the "uploads/" folder #############
							
							$target_dir = $path .'/';
							$target_file = $target_dir.$_FILES['images']['name'][$key];
							if(move_uploaded_file($_FILES['images']['tmp_name'][$key],$target_file)){
								$images_arr[] = $target_file;
							}
							
							//display images without stored
							//$extra_info = getimagesize($_FILES['images']['tmp_name'][$key]);
							//$images_arr[] = "data:" . $extra_info["mime"] . ";base64," . base64_encode(file_get_contents($_FILES['images']['tmp_name'][$key]));
						}
						
						//Generate images view
						echo "Images has been successfully uploads";

					// Open a directory, and read its contents
					/*if (is_dir($dir)){
					  if ($dh = opendir($dir)){
						while (($file = readdir($dh)) !== false){
						 // echo $file;
						  echo '<img src="'. $dir. '/'. $file. '"  >';
						}
						closedir($dh);
					  }
					}
						*/
					}
					?>
					
					
					
					  <p></p>
					  <style>
					  .none{ display:none;}
						.upload_div{ margin-bottom:50px;}
						.uploading{ margin-top:15px;}

					  </style>
					  <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/1.11.3/jquery.min.js"></script>
						<script type="text/javascript" src="js/jquery.form.js"></script>

						<script type="text/javascript">
							$(document).ready(function(){
								$('#images').on('change',function(){
									$('#multiple_upload_form').ajaxForm({
										target:'#images_preview',
										beforeSubmit:function(e){
											$('.uploading').show();
										},
										success:function(e){
											$('.uploading').hide();
										},
										error:function(e){
										}
									}).submit();
								});
							});
						</script>
					  
						<div class="upload_div">
							<!--<form method="GET" name="multiple_upload_form" id="multiple_upload_form" enctype="multipart/form-data" action="upload.php">-->
							<form action="<?php echo $_SERVER['PHP_SELF'] ?>" method="post" enctype="multipart/form-data">
                        	
								<input type="hidden" name="image_form_submit" value="1"/>
								<input type="hidden" name="path" value="<?php echo $dir;  ?>"/>
								
									<label>Choose Image</label>
									<input type="file" name="images[]" id="images" multiple >
									<div class="uploading none">
										<label>&nbsp;</label>
										<img src="uploading.gif"/>
									</div>
								<input name="btnUpload" type="submit" class="button-add"  value="Upload" />
	
							</form>
							<div class="gallery" id="images_preview"></div>
						</div>
					</div>
					<div class="modal-footer">
					  <button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
					</div>
				  </div>
				  
				</div>
			</div><!-- File Uploads end-->
  
			
			
			
			
		</div>

			<div id="main-container-image" >
                       
				<!--	<section class="work">
						<figure class="white">
							<a href="details.html">
								<img src="img/psd-4.jpg" alt="" />
								<dl>
									<dt>Wordpress theme</dt>
									<dd>Symphony is a responsive one page website template designed with sketches and coded with html5 and php. Freebie released by Lacoste Xavier.</dd>	
								</dl>
							</a>
                            <div id="wrapper-part-info">
                            	<div class="part-info-image"><img src="img/icon-psd.svg" alt="" width="28" height="28"/></div>
                            	<div id="part-info">Wordpress theme</div>
							</div>
                        </figure>	
					</section>
				-->	
				
				<?php
				 //echo $curdir;exit;
					$result = array();
					if (is_dir($dir)) {
							$iterator = new RecursiveDirectoryIterator($dir);
						  //  foreach (new RecursiveIteratorIterator($iterator, RecursiveIteratorIterator::CHILD_FIRST) as $file) {  
							foreach ($iterator as $file) {
								if (!$file->isFile()) {
									//echo "hi..";
									$result[] = 'path: ' . $file->getPath(). ',  filename: ' . $file->getFilename();
									$path = $file->getPath(). '/'.$file->getFilename();
							?>		
									<!--<a href="?path=<?php echo $path; ?>"><?php echo $file->getFilename(); ?></a>-->
									
									<!--<div class="imgfolder">-->
										<a href="?path=<?php echo $path; ?>">
											<span class="glyphicon glyphicon-folder-open"></span>&nbsp;&nbsp;<?php echo $file->getFilename(); ?>&nbsp;&nbsp;&nbsp;&nbsp;	
										</a>
								<!--	</div>-->
													
							<?php	
								
								}
							
														
							?>
							
							<?php 	
							}	
							$files = glob("$dir/*.*"); 
								//print_r($files);
								for ($i=0; $i<count($files); $i++) 
									{ 
										$num = $files[$i]; 
							?>		
								<!-- Start Image display ---->
								<section class="work" >
									<figure class="white" style="width: 130px;height: 210px;">
										<a href="<?php echo $num;?>" id="nooverlay" >
											<img class="thumbnail" src="<?php echo $num;?>" alt=""  style="width:120px; height:200px;"/>
											
										</a>
									</figure>	
								</section>
								<!-- End Image display ---->
						<?php	

							}	
						
					}
				?>	
			</div>		    
	</div>
         
		<div id="wrapper-oldnew">
			<div class="oldnew">
				<div class="wrapper-oldnew-prev">
					<div id="oldnew-prev"></div>
				</div>
				<div class="wrapper-oldnew-next">
					<div id="oldnew-next"></div>
				</div>
			</div>
		</div>     
            
		<div id="wrapper-thank">
			<div class="thank">
				<div class="thank-text">MEP<span style="letter-spacing:-5px;">DO</span>C</div>
			</div>
		</div>
	    
	
		<div id="wrapper-copyright">
			<div class="copyright">
				<div class="copy-text object">Copyright © 2016. by <a style="color:#D0D1D4;" href="https://monienterprises.com/">Monienterprises</a></div>
				
				<div class="wrapper-navbouton">
					<div class="google object">g</div>
					<div class="facebook object">f</div>
					<div class="linkin object">i</div>
					<div class="dribbble object">d</div>
				</div>
			</div>
		</div>

</div>



<!-- SCRIPT -->

<script type="text/javascript">
  $(document).ready(function () {
    $('img.thumbnail').imgZoom();
  });
</script>
	<script src="//ajax.googleapis.com/ajax/libs/jquery/1.11.1/jquery.min.js"></script>
    <script type="text/javascript" src="js/jquery.scrollTo.min.js"></script>
    <script type="text/javascript" src="js/jquery.localScroll.min.js"></script>
    <script type="text/javascript" src="js/jquery-animate-css-rotate-scale.js"></script>
	<script type="text/javascript" src="js/fastclick.min.js"></script>
	<script type="text/javascript" src="js/jquery.animate-colors-min.js"></script>
	<script type="text/javascript" src="js/jquery.animate-shadow-min.js"></script>    
	<script type="text/javascript" src="js/main.js"></script>
	<script>
	




/* PRELOADER */

function preloader() {
	if (document.images) {
		var img1 = new Image();
		var img2 = new Image();
		var img3 = new Image();
		var img4 = new Image();
		var img5 = new Image();
		var img6 = new Image();
		var img7 = new Image();
		var img8 = new Image();
		var img9 = new Image();
		var img10 = new Image();
		var img11 = new Image();
		var img12 = new Image();
		var img13 = new Image();
		var img14 = new Image();
		var img15 = new Image();
		var img16 = new Image();
		var img17 = new Image();
		var img18 = new Image();
		var img19 = new Image();
		var img20 = new Image();

		img1.src = "img/psd-4.jpg";
		img2.src = "img/font-1.jpg";
		img3.src = "img/psd-1.jpg";
		img4.src = "img/psd-2.jpg";
		img5.src = "img/ai-1.jpg";
		img6.src = "img/theme-2.jpg";
		img7.src = "img/psd-3.jpg";
		img8.src = "img/font-2.jpg";
		img9.src = "img/font-3.jpg";
		img10.src = "img/ai-2.jpg";
		img11.src = "img/icons-1.jpg";
		img12.src = "img/ui-1.jpg";
		img13.src = "img/font-5.jpg";
		img14.src = "img/theme-2.jpg";
		img15.src = "img/psd-5.jpg";
		img16.src = "img/icons-3.jpg";
		img17.src = "img/font-4.jpg";
		img18.src = "img/theme-3.jpg";
		img19.src = "img/font-6.jpg";
		img20.src = "img/theme-4.jpg";
	}
}
function addLoadEvent(func) {
	var oldonload = window.onload;
	if (typeof window.onload != 'function') {
		window.onload = func;
	} else {
		window.onload = function() {
			if (oldonload) {
				oldonload();
			}
			func();
		}
	}
}
addLoadEvent(preloader);

</script>


</body>


</html>
