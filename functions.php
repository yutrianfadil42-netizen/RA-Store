<?php
function e($v){return htmlspecialchars((string)$v,ENT_QUOTES,'UTF-8');}
function rp($v){return 'Rp'.number_format((float)$v,0,',','.');}
function loginRequired(){if(empty($_SESSION['user'])){header('Location: login.php');exit;}}
function cartItems($pdo){$cart=$_SESSION['cart']??[];if(!$cart)return [];
 $ids=array_map('intval',array_keys($cart));$q=$pdo->prepare('SELECT * FROM products WHERE id IN('.implode(',',array_fill(0,count($ids),'?')).')');$q->execute($ids);$out=[];
 foreach($q as $p){$p['qty']=$cart[$p['id']];$p['subtotal']=$p['qty']*$p['price'];$out[]=$p;}return $out;}
