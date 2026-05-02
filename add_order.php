<?php

require_once 'db_connect.php';
require_once 'auth_function.php';

checkAdminOrUserLogin();

// Fetch category for the dropdown
$categorys = $pdo->query("SELECT category_id, category_name FROM pos_category WHERE category_status = 'Active'")->fetchAll(PDO::FETCH_ASSOC);

$confData = getConfigData($pdo);

include('header.php');

$WalletAmount = getCustomerWallet($pdo, $_SESSION['user_id'], $_SESSION['user_type'])['balance'];

?>

<h1 class="mt-4">Order</h1>
<ol class="breadcrumb mb-4">
    <li class="breadcrumb-item"><a href="dashboard.php">Dashboard</a></li>
    <li class="breadcrumb-item active">Order</li>
</ol>

<div class="row">
    <div class="col-md-12">
        <center>
            <marquee style="color:#f00;font-size:20px;">Orders once placed shall not be cancelled, returned or exchanged</marquee>
            <span style="font-weight:bold;color:#f00;font-size:24px;">NO REFUND POLICY</span>
        </center>
    </div>

    <div class="col-md-8">
        <div class="card">
            <div class="card-header"><b>Item</b></div>
            <div class="card-body">
                <div class="mb-3">
                    <button type="button" class="btn btn-primary mb-2" onclick="load_category_product()">All</button>
                <?php foreach ($categorys as $category): ?>
                    <button type="button" class="btn btn-primary mb-2" onclick="load_category_product('<?php echo $category['category_id']; ?>')"><?php echo $category['category_name']; ?></button>&nbsp;&nbsp;
                <?php endforeach; ?>
                </div>
                <div class="row" id="dynamic_item" style="max-height: 500px;overflow: auto;">
                    
                </div>
            </div>
        </div>
    </div>
    <div class="col-md-4">
        <div class="card">
            <div class="card-header">
                <div class="row">
                    <div class="col-md-6"><b>Order</b></div>
                    <div class="col-md-6">
                        <button type="button" class="btn btn-success btn-sm float-end" onclick="resetOrder()">New Order</button>
                    </div>
                </div>
            </div>
            <div class="card-body">
                <div class="table-responsive">
                    <?php if($_SESSION['user_type'] === 'Admin' || $_SESSION['user_type'] === 'User'){?>
                    <div class="row">
                        <div class="col-md-12" id="WalletDiv" style="display:none;">
                            <p style="float:right;">Wallet: <input type="text" name="wallet" class="form-input" id="wallet" readonly value="0.00" /></p>
                        </div>    
                        <div class="col-md-6">
                            
                            <label class="form-check" for="student" style="display: flex;">
                                <input type="radio" checked class="form-check" name="user_type" id="student" value="1" onchange="getUserType(this.value)" />
                                &nbsp;&nbsp; Student  
                            </label>
                        </div>
                        <div class="col-md-6">                            
                            <label class="form-check" for="teacher" style="display: flex;">
                                <input type="radio" class="form-check" name="user_type" id="teacher" value="2" onchange="getUserType(this.value)" />
                                &nbsp;&nbsp; Teacher  
                            </label>
                        </div>
                        
                    </div>
                    <div class="row" style="display:block;">
                        <div class="col-md-12">     
                            <select name="grade" id="grade" onchange="getCustomerList(this.value)" class="form-select">
                                <option value="">Please select Grade</option>
                                <?php 
                                    $GQuery = $pdo->query("SELECT DISTINCT(`grade`) FROM `tbl_client` WHERE `delete_status` = 0 AND `type` = '1' ORDER BY `grade` ASC");
                                    $Row = $GQuery->fetchAll(PDO::FETCH_ASSOC);
                                
                                    foreach($Row as $GRow){
                                ?>
                                <option value="<?= $GRow['grade'];?>">Grade <?= $GRow['grade'];?></option>
                                <?php }?>
                            </select>
                        </div>
                    </div>  
                    <br />
                    <div class="col-md-12">
                        <select class="form-select" name="customer" id="customer" onchange="getWalletAmount(this.value)">
                            <option value="0">Walk-in Customer</option>
                        </select>
                    </div>
                    <?php }else{?>
                        <div class="col-md-12">
                            <p style="float:right;">Wallet: 
                                <input type="text" name="wallet" class="form-input" id="wallet" readonly value="<?= $WalletAmount;?>" />
                                <input type="hidden" name="customer" class="form-input" id="customer" readonly value="<?= $_SESSION['user_id'];?>" />
                                <input type="hidden" name="user_type" class="form-input" id="user_type" readonly value="<?= $_SESSION['user_type'];?>" />
                            </p>
                        </div>    
                        
                    <?php }?>
                    <br />
                    <table class="table table-bordered">
                        <thead>
                            <tr>
                                <th>Item Name</th>
                                <th>Qty</th>
                                <th>Unit Price</th>
                                <th>Price</th>
                                <th></th>
                            </tr>
                        </thead>
                        <tbody id="order_item_details">

                        </tbody>
                        <tfooter>
                            <tr>
                                <td colspan="3"><b>Gross Total</b></td>
                                <td class="text-right"><b id="order_gross_total">0.00</b></td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr style="display:none;">
                                <!--td colspan="3"><b>Taxes (<?php echo floatval($confData['tax_rate']); ?>%)</b></td-->
                                <td class="text-right"><b id="order_taxes">0.00</b></td>
                                <td>&nbsp;</td>
                            </tr>
                            <?php if($_SESSION['user_type'] === 'Admin' || $_SESSION['user_type'] === 'User'){?>
                            <tr>
                                <td colspan="3"><b>Discount </b></td>
                                <td class="text-right"><b><input type="text" onkeyup="discountFunc();" name="discount" id="discount" pattern="\d+(\.\d{2})?" value="0.00" style="width: 75px;" /></b></td>
                                <td>&nbsp;</td>
                            </tr>
                            <?php }else{?>
                            <tr>
                                <td colspan="3"></td>
                                <td class="text-right"><b><input type="text" style="display:none;" onkeyup="discountFunc();" name="discount" id="discount" pattern="\d+(\.\d{2})?" value="0.00" /></b></td>
                                <td>&nbsp;</td>
                            </tr>
                            <?php }?>
                            <tr>
                                <td colspan="3"><b>Net Total</b></td>
                                <td class="text-right"><b id="order_net_total">0.00</b></td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td colspan="5"><strong style="color:#f00;">Prices inclusive of 5% VAT</strong></td>
                            </tr>
                        </tfooter>
                    </table>
                </div>
            </div>
            <div class="card-footer text-center">
                <input type="button" class="btn btn-success" id="order_btn" value="Pay" onclick="createOrder()" disabled />
            </div>
        </div>
    </div>
    
</div>
<?php
include('footer.php');
?>

<script>

load_category_product();

function load_category_product(category_id = 0)
{
    fetch('order_ajax.php', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify({ category_id: category_id })
    })
    .then(response => response.json())
    .then(data => {
        if (data.error) {
            console.error('Error:', data.error);
        } else {
            let html = '';
            if(data.length > 0){
                for(let i = 0; i < data.length; i++){
                    /*let product_status = (data[i].product_status === 'Available') ? `<span class="badge bg-success">${data[i].product_status}</span>` : `<span class="badge bg-danger">${data[i].product_status}</span>`;
                    let extraCode = (data[i].product_status === 'Available') ? `onclick="addToCart(${data[i].product_id}, '${data[i].product_name}', ${data[i].product_price})" style="cursor:pointer"` : '';*/
                    
                    let product_stock = (data[i].stock > 0) ? `<span class="badge bg-success">Available</span>` : `<span class="badge bg-danger">Out of Stock</span>`;
                    let extraCode = (data[i].stock > 0) ? `onclick="addToCart(${data[i].product_id}, '${data[i].product_name}', ${data[i].product_price}, ${data[i].stock})" style="cursor:pointer"` : '';
                    html += `
                    <div class="col-md-3 text-center mb-3" ${extraCode}>
                        <img src="${data[i].product_image}" class="img-thumbnail img-fluid mb-2">
                        <br />
                        <span id="product_name_${data[i].product_id}">${data[i].product_name}</span><br />
                        ${product_stock}
                        <span title="${data[i].ingredients}"><i class="fa fa-info-circle" aria-hidden="true"></i></span>
                    </div>
                    `;
                }
            } else {
                html = '<p class="text-center">No Item Found</p>';
            }
            document.getElementById('dynamic_item').innerHTML = html;
        }
    })
    .catch(error => {
        console.error('Fetch error:', error);
    });
}

let cart = [];
let sub_total = 0;
let order_total = 0;
let total = 0;
let taxAmt = 0;
let cur = "<?php echo $confData['currency']; ?>";
/*let taxPer = parseFloat("<?php echo $confData['tax_rate']; ?>");*/
let taxPer = parseFloat(0);

// Function to load cart data from localStorage
function loadCart() {
    const storedCart = localStorage.getItem('cart');
    if (storedCart) {
        cart = JSON.parse(storedCart);
        updateCart();
    }
}

// Function to save cart data to localStorage
function saveCart() {
    localStorage.setItem('cart', JSON.stringify(cart));
}

function addToCart(itemId, itemName, itemPrice, itemStock) {
    const item = cart.find(cartItem => cartItem.pid === itemId);
    
    if (item) {
        item.quantity += 1;
    } else {
        cart.push({ pid: itemId, name: itemName, price: itemPrice, quantity: 1, stock: itemStock });
        saveCart();  // Save the updated cart to localStorage
        updateCart();
    }
    if(item.quantity <= itemStock){
        saveCart();  // Save the updated cart to localStorage
        updateCart();
    }
}

function updateCart() {
    const cartItems = document.getElementById('order_item_details');
    cartItems.innerHTML = '';    
    let cardHtml = '';
    //let taxAmt = 0;
    total = 0;
    cart.forEach(cartItem => {
        total += cartItem.price * cartItem.quantity;
        sub_total = total;
        cardHtml += `
        <tr>
            <td width="40%">${cartItem.name}</td>
            <td width="15%"><input type="number" name="product_qty[]" min="1" max="${cartItem.stock}" value="${cartItem.quantity}" oninput="changeQuantity(${cartItem.pid}, ${cartItem.stock}, this.value)" style="width:50px;" /></td>
            <td width="15%">${cur}${parseFloat(cartItem.price).toFixed(2)}</td>
            <td width="20%">${cur}${parseFloat(cartItem.price * cartItem.quantity).toFixed(2)}</td>
            <td width="10%"> <input type="hidden" name="product_id[]" value="${cartItem.pid}" /><button type="button" class="btn btn-danger btn-sm" onclick="removeFromCart(${cartItem.pid})">x</button></td>
        </tr>
        `;
    });

    taxAmt = parseFloat(total) * taxPer / 100;
    //taxAmt = 0.00;

    cartItems.innerHTML = cardHtml;
    
    var OrderDiscount = $('#discount').val();
    if(OrderDiscount==''){
        OrderDiscount = 0;
    }else{
        OrderDiscount = OrderDiscount;
    }
    document.getElementById('order_gross_total').innerText = cur + parseFloat(total).toFixed(2);
    document.getElementById('order_taxes').innerText = cur + parseFloat(taxAmt).toFixed(2);
    total = parseFloat(total) + parseFloat(taxAmt);
    order_total = total;
    total = parseFloat(total) - parseFloat(OrderDiscount);
    document.getElementById('order_net_total').innerText = cur + parseFloat(total).toFixed(2);

    // Enable or disable the Create Order button based on cart contents
    const createOrderBtn = document.getElementById('order_btn');
    createOrderBtn.disabled = cart.length === 0;
}

function changeQuantity(itemId, itemStock, newQuantity) {
    const item = cart.find(cartItem => cartItem.pid === itemId);
    if(newQuantity <= itemStock){
        if (item) {
            // Update the item's quantity to the new value
            item.quantity = parseInt(newQuantity, 10);
            if (newQuantity < 1) {
                // Remove the item if quantity is 0 or negative
                removeFromCart(itemId);
            } else {
                // Update the quantity if it's valid
                item.quantity = newQuantity;
            }
            saveCart();  // Save the updated cart to localStorage
            updateCart();  // Refresh the cart display
        }
    }
}

function removeFromCart(itemId) {
    // Filter out the item to be removed from the cart array
    cart = cart.filter(cartItem => cartItem.pid !== itemId);
    saveCart();  // Save the updated cart to localStorage
    // Update the cart display after removing the item
    updateCart();
}

// Load the cart from localStorage when the page is loaded
window.onload = loadCart;

function resetOrder(){
    load_category_product();
    cart = []; // Empty the cart array
    localStorage.removeItem('cart'); // Remove the cart from localStorage
    $('#discount').val(0.00);
    updateCart(); // Refresh the cart display
    getCustomerList(0); // For Default Customer List
    <?php if($_SESSION['user_type'] === 'Admin' || $_SESSION['user_type'] === 'User'){?>
    $('#customer').val('');
    <?php }else{?>
    
    <?php }?>    
}

function discountFunc(){
    var DiscVal = parseFloat($('#discount').val());
    if(DiscVal > total){
        alert('Discount is not greater than Net Total');
        $('#discount').val(0.00);
        return false;
    }
    updateCart();
}    
    
function createOrder() {
    if (confirm('Are you sure you want to proceed?')) {
    var customer = $('#customer').val();
    <?php if($_SESSION['user_type'] === 'Admin' || $_SESSION['user_type'] === 'User'){?>
        var user_type = $('input[name=user_type]:checked').val();
    <?PHP }else{?>
        var user_type = $('#user_type').val();
    <?php }?>
    var WalletAmount = $('#wallet').val();
    
    if(customer==''){
        customer = 0;
    }else{
        customer = customer;
    }
    
    var discount = $('#discount').val();
    const orderData = {
        order_number: 'ORD' + Date.now(), // Example order number
        sub_total: sub_total, // Example sub total amount
        order_total: order_total, // Example order total amount
        grand_total: total, // Example total amount
        order_tax: taxAmt, // Example tax amount
        order_discount: discount, // Example discount
        customerId: parseInt(customer), // Example customer
        cust_type: user_type, // Example user type
        order_created_by: <?php echo $_SESSION['user_id']; ?>, // Example user ID (should be dynamic)
        items: cart.map(item => ({
            product_id: item.pid,
            product_name: item.name,
            product_qty: item.quantity,
            product_price: item.price
        }))
    };
    if(customer==0){
            fetch('order_ajax.php', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify(orderData)
            })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    alert('Order created successfully! Order Number: ' + data.order_number);
                    resetOrder();  // Clear the cart after creating the order
                    getUserType(1); // Reset Grade
                } else {
                    alert('Order creation failed: ' + data.message);
                }
            })    
            .catch(error => console.error('Error:', error));        
    }else{
        if(WalletAmount >= total){
            fetch('order_ajax.php', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify(orderData)
            })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    alert('Order created successfully! Order Number: ' + data.order_number);
                    resetOrder();  // Clear the cart after creating the order
                    getUserType(1); // Reset Grade
                    <?php if($_SESSION['user_type'] === 'Admin' || $_SESSION['user_type'] === 'User'){?>
                    $('#wallet').val(0.00); // Set new value
                    $('#WalletDiv').hide(); // Hide Wallet section
                    <?php }?>
                } else {
                    alert('Order creation failed: ' + data.message);
                }
            })    
            .catch(error => console.error('Error:', error));
        }else{
            alert("Please add Wallet of this Customer");
        }
    }
    }else{
        return false;
    }
}
    
    function getUserType(id){
        if(id==2){
            $('#grade').hide();
            $('#grade').val('');
            
            var usertype = id;
            var xmlhttp= new XMLHttpRequest();	
            xmlhttp.open("get","getCustomer.php?user_type="+usertype,true);
            xmlhttp.send();
            xmlhttp.onreadystatechange=function(){
                if(xmlhttp.status==200  && xmlhttp.readyState==4){
                    document.getElementById("customer").innerHTML=xmlhttp.responseText;
                }
            }
        }else{
            $('#grade').show();
            $('#grade').val('');
            getCustomerList(0);
        }
        <?php if($_SESSION['user_type'] === 'Admin' || $_SESSION['user_type'] === 'User'){?>
        $('#wallet').val(0.00);
        $('#WalletDiv').hide();   
        <?php }else{?>
        $('#wallet').val(<?=$WalletAmount;?>);
        <?php }?>
    }
            
    function getCustomerList(str){
        var usertype = $("input[name=user_type]:checked").val();
        var xmlhttp= new XMLHttpRequest();	
        xmlhttp.open("get","getCustomer.php?user_type="+usertype+"&grade="+str,true);
        xmlhttp.send();
        xmlhttp.onreadystatechange=function(){
            if(xmlhttp.status==200  && xmlhttp.readyState==4){
                document.getElementById("customer").innerHTML=xmlhttp.responseText;
            }
        } 
    }
 
    function getWalletAmount(cust_id){
        if(cust_id != '0'){
            var usertype = $("input[name=user_type]:checked").val();
            var xmlhttp= new XMLHttpRequest();	
            xmlhttp.open("get","getWallet.php?user_type="+usertype+"&cust_id="+cust_id,true);
            xmlhttp.send();
            xmlhttp.onreadystatechange=function(){
                if(xmlhttp.status==200  && xmlhttp.readyState==4){
                    if($.isNumeric(xmlhttp.responseText)){
                        $('#WalletDiv').show();
                        $('#wallet').val(parseFloat(xmlhttp.responseText));
                    }else{
                        $('#WalletDiv').hide();
                        $('#wallet').val(0.00);
                    }
                }
            }
        }else{
            $('#wallet').val(0.00);
            $('#WalletDiv').hide();
        }
        
    }   
</script>