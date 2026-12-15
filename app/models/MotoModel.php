<?php

namespace app\models;

class MotoModel
{
    private $db;

    public function __construct($db)
    {
        $this->db = $db;
    }

    public function getAllMoto()
    {
        $stmt = $this->db->query("select * from moto");
        return $stmt->fetchAll();
    }

}
