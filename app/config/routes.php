<?php

use app\controllers\ProductController;
use app\middlewares\SecurityHeadersMiddleware;
use flight\Engine;
use flight\net\Router;

/** 
 * @var Router $router 
 * @var Engine $app
 */

// This wraps all routes in the group with the SecurityHeadersMiddleware
$router->group('', function (Router $router) use ($app) {

	$router->get('/', function () use ($app) {
		$app->redirect('/accueil');
	});

	$router->get('/accueil', [
		ProductController::class,
		'getAllTournees'
	]);
	
	// $router->get('/accueil/@id:[0-9]', [
	// 	ProductController::class,
	// 	'getProduct'
	// ]);

	// $router->get('/produits', [
	// 	ProductController::class,
	// 	'getAllProducts'
	// ]);

	// $router->get('/produits/@id:[0-9]', [
	// 	ProductController::class,
	// 	'getProduct'
	// ]);


}, [SecurityHeadersMiddleware::class]);