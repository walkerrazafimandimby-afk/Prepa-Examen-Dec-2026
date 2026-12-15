<?php

namespace app\controllers;

use Flight;

use flight\Engine;
use app\models\MotoModel;

class MotoController
{

    protected Engine $app;

    public function __construct(Engine $app)
    {
        $this->app = $app;
    }


    public function moto()
    {
        $MotoModel = new MotoModel(Flight::db());
        $motos = $MotoModel->getAllMoto();

        Flight::render('moto', [
            'motos' => $motos
        ]);
    }

}