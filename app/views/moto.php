<?php


?>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="/styles.css">
    <title>Document</title>
</head>

<body>
    <h1>Formulaire d'entrée des pannes de moto</h1>
    <form action="">
        <div>
            <label for="moto">Moto</label>
            <select name="moto" id="moto">
                <?php foreach ($motos as $moto) { ?>
                    <option value="<?= $moto['id'] ?>">
                        <?= $moto['libelle'] ?>
                    </option>
                <?php } ?>
            </select>
        </div>
        <div>
            <label for="dateDebut">Date debut :</label>
            <input type="date" name="dateDebut" id="dateDebut">
        </div>
        <div>
            <label for="dateFin">Date Fin : </label>
            <input type="date" name="dateFin" id="dateFin">
        </div>
    </form>
</body>

</html>