<?php

namespace app\controllers;

use Flight;

use flight\Engine;
use app\models\TourneeModel;

class TourneeController
{

    protected Engine $app;

    public function __construct(Engine $app)
    {
        $this->app = $app;
    }

    // public function getAllTournees()
    // {

    //     $TourneeModel = new TourneeModel(Flight::db());
    //     $tournees = $TourneeModel->getAllTournees();

    //     Flight::render('accueil', [
    //         'accueil' => $tournees
    //     ]);

    //     // $this->app->render('produits', [
    //     //     'produits' => $products
    //     // ]);
    // }

    public function accueil()
    {
        $TourneeModel = new TourneeModel(Flight::db());
        $livreurs = $TourneeModel->getAllLivreurs();
        $motos = $TourneeModel->getAllMoto();

        Flight::render('accueil', [
            'livreurs' => $livreurs,
            'motos' => $motos
        ]);
    }

    // public function getProduct($id)
    // {
    // $data = ['nom' => $products["nom"], 'description' => $products["description"], 'prix' => $products["prix"], 'image' => $products["image"]];

    // $TourneeModel = new TourneeModel(Flight::db());
    // $product = $TourneeModel->getProduct($id);

    // Flight::render('produit_detail', [
    //     'produit' => $product
    // ]);

    // $products_filtered = array_filter($products, function ($data) use ($id) {
    //     return $data["id"] === (int) $id;
    // });

    // if ($products_filtered) {
    //     $product = array_pop($products_filtered);
    // }

    // $this->app->render('produit_detail', [
    //     'produit' => $product
    // ]);
    // }

}