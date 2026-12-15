<?php

namespace app\models;

class TourneeModel
{
    private $db;

    public function __construct($db)
    {
        $this->db = $db;
    }

    // public function getAllTournees()
    // {
    //     $stmt = $this->db->query("select * from tournees");
    //     return $stmt->fetchAll();
    // }

    public function getAllLivreurs()
    {
        $stmt = $this->db->query("select * from livreur");
        return $stmt->fetchAll();
    }

    public function getAllMoto()
    {
        $stmt = $this->db->query("select * from moto");
        return $stmt->fetchAll();
    }

    // public function getAllProducts()
    // {
    //     $produits = [
    //         [
    //             'id' => 1,
    //             'name' => 'Crayons de Nöel',
    //             'description' => 'Des crayons stylés pour vivre Nöel!',
    //             'price' => 10000
    //         ],
    //         [
    //             'id' => 2,
    //             'name' => 'Gourde be',
    //             'description' => 'Mangetaheta famonjena va ianao? Manala hetaheta ito fa mandehana mivavaka!',
    //             'price' => 39000
    //         ],
    //         [
    //             'id' => 3,
    //             'name' => 'Carnet de Nöel',
    //             'description' => 'Carnets adaptés aux crayons assortis',
    //             'price' => 25000
    //         ]
    //     ];
    //     return $produits;
    // }

    //public function getProduct($id)
    //{
    //$sql = "select * from produits where id=%d limit 1";
    //$sql = sprintf($sql, (int)$id);
    //$stmt = $this->db->query($sql);
    //return $stmt->fetch();

    // $produits = $this->getAllProducts();

    // foreach ($produits as $produit) {
    //     if ($produit['id'] == $id) {
    //         return $produit;
    //     }
    // }
    // return null;
    //}
}
