<?php
$stock = 3;
$stock = 1;
$stock = 5;
$stock = 6;
$stock = 20;

if ($stock === 0) {
    $message = 'Rupture de stock';
} elseif ($stock > 0 && $stock <= 5) {
    $message = 'Only ' . $stock . ' left in stock!';
}else {
    $message = 'in stock';
}
// à toi : les deux autres cas
?>
<p><?= $message ?></p>