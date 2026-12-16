<?php
session_start();

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $username = $_POST["username"];
    $password = $_POST["password"];

    if ($username == "admin" && $password == "123456") {
        $_SESSION["admin"] = $username;
        header("Location: index.php");
        exit();
    } else {
        $error = "Sai tài khoản hoặc mật khẩu!";
    }
}
?>

<h2>Đăng nhập quản trị</h2>

<form method="POST">
    <label>Tên đăng nhập:</label>
    <input type="text" name="username" required>

    <br><br>

    <label>Mật khẩu:</label>
    <input type="password" name="password" required>

    <br><br>

    <button type="submit">Đăng nhập</button>
</form>

<?php
if (isset($error)) {
    echo $error;
}
?>
