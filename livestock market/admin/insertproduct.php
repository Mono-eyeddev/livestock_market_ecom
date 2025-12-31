<?php
session_start();
error_reporting(0);
include('includes/config.php');
if(strlen($_SESSION['login'])==0)
    {	
header('location:login.php');
}
else{
	
if(isset($_POST['submit']))
{
	$category=$_POST['category'];
	$subcat=$_POST['subcategory'];
	$animalname=$_POST['animalName'];
	$farmersname=$_POST['farmersName'];
	$animalprice=$_POST['animalprice'];
	$animalpricebd=$_POST['animalpricebd'];
	$animaldescription=$_POST['animalDescription'];
	$animalcharge=$_POST['animalShippingcharge'];
	$animalavailability=$_POST['animalAvailability'];
	$animalimage1=$_FILES["animalimage1"]["name"];
	$animalimage2=$_FILES["animalimage2"]["name"];
	$animalimage3=$_FILES["animalimage3"]["name"];
//for getting product id
$query=mysqli_query($con,"select max(id) as pid from products");
	$result=mysqli_fetch_array($query);
	 $productid=$result['pid']+1;
	$dir="admin/productimages/$productid";
if(!is_dir($dir)){
		mkdir("admin/productimages".$productid);
	}

	move_uploaded_file($_FILES["animalimage1"]["tmp_name"],"productimages/$productid/".$_FILES["animalimage1"]["name"]);
	move_uploaded_file($_FILES["animalimage2"]["tmp_name"],"productimages/$productid/".$_FILES["animalimage2"]["name"]);
	move_uploaded_file($_FILES["animalimage3"]["tmp_name"],"productimages/$productid/".$_FILES["animalimage3"]["name"]);
$sql=mysqli_query($con,"insert into products(category,subCategory,animalName,farmersName,animalPrice,animalDescription,shippingCharge,animalAvailability,animalImage1,animalImage2,animalImage3,animalPriceBeforeDiscount) values('$category','$subcat','$animalname','$farmersname','$animalprice','$animaldescription','$animalcharge','$animalavailability','$animalimage1','$animalimage2','$animalimage3','$animalpricebd')");
$_SESSION['msg']="animal Uploaded Successfully !!";

}


?>
<!DOCTYPE html>
<html lang="en">
	<head>
		<!-- Meta -->
		<meta charset="utf-8">
		<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
		<meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=no">
		<meta name="description" content="">
		<meta name="author" content="">
	    <meta name="keywords" content="MediaCenter, Template, eCommerce">
	    <meta name="robots" content="all">

	    <title>My Account</title>

	    <!-- Bootstrap Core CSS -->
	    <link rel="stylesheet" href="assets/css/bootstrap.min.css">
	    
	    <!-- Customizable CSS -->
	    <link rel="stylesheet" href="assets/css/main.css">
	    <link rel="stylesheet" href="assets/css/green.css">
	    <link rel="stylesheet" href="assets/css/owl.carousel.css">
		<link rel="stylesheet" href="assets/css/owl.transitions.css">
		<!--<link rel="stylesheet" href="assets/css/owl.theme.css">-->
		<link href="assets/css/lightbox.css" rel="stylesheet">
		<link rel="stylesheet" href="assets/css/animate.min.css">
		<link rel="stylesheet" href="assets/css/rateit.css">
		<link rel="stylesheet" href="assets/css/bootstrap-select.min.css">

		 
		<link rel="stylesheet" href="assets/css/config.css">
         
		<link href="assets/css/green.css" rel="alternate stylesheet" title="Green color">
		<link href="assets/css/blue.css" rel="alternate stylesheet" title="Blue color">
		<link href="assets/css/red.css" rel="alternate stylesheet" title="Red color">
		<link href="assets/css/orange.css" rel="alternate stylesheet" title="Orange color">
		<link href="assets/css/dark-green.css" rel="alternate stylesheet" title="Darkgreen color">
		<link rel="stylesheet" href="assets/css/font-awesome.min.css">
		<link href='http://fonts.googleapis.com/css?family=Roboto:300,400,500,700' rel='stylesheet' type='text/css'>
		<link rel="shortcut icon" href="assets/images/favicon.ico">
<script type="text/javascript">
function getSubcat(val) {
	$.ajax({
	type: "POST",
	url: "get_subcat.php",
	data:'cat_id='+val,
	success: function(data){
		$("#subcategory").html(data);
	}
	});
}
function selectCountry(val) {
$("#search-box").val(val);
$("#suggesstion-box").hide();
}
</script>	


</head>
<body>
<?php include('includes/top-header.php');?>
<?php include('includes/main-header.php');?>
<?php include('includes/menu-bar.php');?>

	<div class="wrapper">
		<div class="container">
			<div class="row">
<?php include('include/side-menu.php');?>				
			<div class="span9">
					<div class="content">

						<div class="module">
							<div class="module-head">
								<h3>SELL YOUR LIVESTOCK...!!!</h3>
							</div>
							<div class="module-body">

									<?php if(isset($_POST['submit']))
{?>
									<div class="alert alert-success">
										<button type="button" class="close" data-dismiss="alert">×</button>
									<strong>Well done!</strong>	<?php echo htmlentities($_SESSION['msg']);?><?php echo htmlentities($_SESSION['msg']="");?>
									</div>
<?php } ?>


									<?php if(isset($_GET['del']))
{?>
									<div class="alert alert-error">
										<button type="button" class="close" data-dismiss="alert">×</button>
									<strong>Oh snap!</strong> 	<?php echo htmlentities($_SESSION['delmsg']);?><?php echo htmlentities($_SESSION['delmsg']="");?>
									</div>
<?php } ?>

									<br />

			<form class="form-horizontal row-fluid" name="insertproduct" method="post" enctype="multipart/form-data">

<div class="control-group">
<label class="control-label" for="basicinput">Animal Category</label>
<div class="controls">
<select name="category" class="span8 tip" onChange="getSubcat(this.value);"  required>
<option value="">Select Category</option> 
<?php $query=mysqli_query($con,"select * from category");
while($row=mysqli_fetch_array($query))
{?>

<option value="<?php echo $row['id'];?>"><?php echo $row['categoryName'];?></option>
<?php } ?>
</select>
</div>
</div>

									
<div class="control-group">
<label class="control-label" for="basicinput">Animal subcategory Name</label>
<div class="controls">
<input type="text"    name="animalName"  placeholder="Enter animal subcategory" class="span8 tip" required>
</div>
</div>
</div>


<div class="control-group">
<label class="control-label" for="basicinput">Animal Name</label>
<div class="controls">
<input type="text"    name="animalName"  placeholder="Enter animalt Name" class="span8 tip" required>
</div>
</div>

<div class="control-group">
<label class="control-label" for="basicinput">Farmers name</label>
<div class="controls">
<input type="text"    name="farmersname"  placeholder="Enter Farmer's Name" class="span8 tip" required>
</div>
</div>
<div class="control-group">
<label class="control-label" for="basicinput">Animal Price Before Discount</label>
<div class="controls">
<input type="text"    name="animalpricebd"  placeholder="Enter animal Price" class="span8 tip" required>
</div>
</div>

<div class="control-group">
<label class="control-label" for="basicinput">Animal Price After Discount(Selling Price)</label>
<div class="controls">
<input type="text"    name="animalprice"  placeholder="Enter animal Price" class="span8 tip" required>
</div>
</div>

<div class="control-group">
<label class="control-label" for="basicinput">Animal Description</label>
<div class="controls">
<textarea  name="animalDescription"  placeholder="Enter animal Description" rows="6" class="span8 tip">
</textarea>  
</div>
</div>

<div class="control-group">
<label class="control-label" for="basicinput">Animal Shipping Charge</label>
<div class="controls">
<input type="text"    name="animalShippingcharge"  placeholder="Enter animal Shipping Charge" class="span8 tip" required>
</div>
</div>

<div class="control-group">
<label class="control-label" for="basicinput">Animal Availability</label>
<div class="controls">
<select   name="animalAvailability"  id="animalAvailability" class="span8 tip" required>
<option value="">Select</option>
<option value="In Stock">In Stock</option>
<option value="Out of Stock">Out of Stock</option>
</select>
</div>
</div>



<div class="control-group">
<label class="control-label" for="basicinput">Animal Image1</label>
<div class="controls">
<input type="file" name="animalimage1" id="animalimage1" value="" class="span8 tip" required>
</div>
</div>


<div class="control-group">
<label class="control-label" for="basicinput">Animal Image2</label>
<div class="controls">
<input type="file" name="animalimage2"  class="span8 tip" >
</div>
</div>



<div class="control-group">
<label class="control-label" for="basicinput">Animal Image3</label>
<div class="controls">
<input type="file" name="animalimage3"  class="span8 tip">
</div>
</div>

	<div class="control-group">
											<div class="controls">
												<button type="submit" name="submit" class="btn">UPLOAD</button>
											</div>
										</div>
									</form>
							</div>
						</div>


	
						
						
					</div><!--/.content-->
				</div><!--/.span9-->
			</div>
		</div><!--/.container-->
	</div><!--/.wrapper-->

<?php include('includes/footer.php');?>

	<script src="scripts/jquery-1.9.1.min.js" type="text/javascript"></script>
	<script src="scripts/jquery-ui-1.10.1.custom.min.js" type="text/javascript"></script>
	<script src="bootstrap/js/bootstrap.min.js" type="text/javascript"></script>
	<script src="scripts/flot/jquery.flot.js" type="text/javascript"></script>
	<script src="scripts/datatables/jquery.dataTables.js"></script>
	<script>
		$(document).ready(function() {
			$('.datatable-1').dataTable();
			$('.dataTables_paginate').addClass("btn-group datatable-pagination");
			$('.dataTables_paginate > a').wrapInner('<span />');
			$('.dataTables_paginate > a:first-child').append('<i class="icon-chevron-left shaded"></i>');
			$('.dataTables_paginate > a:last-child').append('<i class="icon-chevron-right shaded"></i>');
		} );
	</script>
</body>
<?php } ?>