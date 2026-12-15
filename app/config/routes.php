<?php

use app\controllers\MotoController;
use app\controllers\TourneeController;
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
		TourneeController::class,
		'accueil'
	]);

	$router->get('/moto', [
		MotoController::class,
		'moto'
	]);

	// $router->get('/accueil/@id:[0-9]', [
	// 	TourneeController::class,
	// 	'getProduct'
	// ]);

	// $router->get('/produits', [
	// 	TourneeController::class,
	// 	'getAllProducts'
	// ]);

	// $router->get('/produits/@id:[0-9]', [
	// 	TourneeController::class,
	// 	'getProduct'
	// ]);


}, [SecurityHeadersMiddleware::class]);
