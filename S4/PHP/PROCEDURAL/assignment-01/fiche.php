<?php
$nom = 'Sac à dos';
$prix = 250;
$stock = 4;
$total = $prix * $stock;
?>
<h1><?= $nom ?></h1>
<p><?= $prix ?></p>
<p><?= $stock . " left" ?></p>
<p><?= $total . " DH" ?></p>