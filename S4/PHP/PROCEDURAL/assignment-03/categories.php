<?php
$categories = ['Sacs', 'Montres', 'Chaussures', 'Jewelry'];
$categories = [];
$total = count($categories);
?>
<h3><?php echo 'Total Categories: ' . $total ?></h3>
<ul>
    <?php foreach ($categories as $category): ?>
        <li><?= $category ?></li>
    <?php endforeach ?>
</ul>
<?php if(empty($categories)): ?>
<p><?= "No category" ?></p>
<?php endif ?>