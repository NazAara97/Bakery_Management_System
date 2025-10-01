<!--  -->
<?php
require_once('config.php');

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    // User login
     if (!empty($_POST['users_username']) && !empty($_POST['users_password'])) {
        $users_username = $_POST['users_username'];
         $users_password = $_POST['users_password'];

         $select = "SELECT * FROM bakery_shop_users_registrations WHERE users_username = '$users_username' AND users_password = '$users_password'";
         $query = mysqli_query($conn, $select);
         $res = mysqli_fetch_assoc($query);

         if (mysqli_num_rows($query) > 0) {
             session_start();
             $_SESSION['user_users_id'] = $res['users_id'];
             $_SESSION['user_users_username'] = $res['users_username'];
             header("Location: index.php?login_success=1");
             exit();
         }
        
     }

    // Admin login
     
   
    if(!empty($_POST['users_username']) && !empty($_POST['users_password'])) {
        $users_username = $_POST['users_username'];
        $users_password = $_POST['users_password'];
    
        $select = "SELECT * FROM bakery_shop_admin_registrations WHERE admin_username = '$users_username' AND admin_password = '$users_password'";
        $query = mysqli_query($conn, $select);
        $res = mysqli_fetch_assoc($query);
    
        if (mysqli_num_rows($query) > 0) {
            session_start();
            $_SESSION['user_admin_id'] = $res['admin_id'];
            $_SESSION['user_admin_username'] = $res['admin_username'];
            header("Location: admin/dashboard.php?login_success=1");
            exit();
        }
        else {
            header("Location: index.php?login_error=1");
        }
    }
    
    header("Location: login_users.php?login_error=1");
        
    
    
}
 
?>


