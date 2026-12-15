<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Accueil - E-commerce</title>
    <link rel="stylesheet" href="/styles.css">
</head>

<body>
    <header>
        <div class="container">
            <nav>
                <a href="index.html" class="logo">E-Varotra</a>
                <ul class="menu">
                    <li><a href="index.html">Accueil</a></li>
                </ul>
            </nav>
        </div>
    </header>

    <main>
        <h1>Bienvenue sur notre boutique</h1>
        <section class="product-list">

            <h2>Page d'accueil</h2>

            <form action="/tournee" method="post">

                <label for="debut-date">Date de début</label>
                <input type="date" name="debutDate" id="debut-date">
                <br>
                <label for="debut-heure">Heure de debut</label>
                <input type="time" name="debutHeure" id="debut-heure">
                <br>

                <label for="fin-date">Date de fin</label>
                <input type="date" name="finDate" id="fin-date">
                <br>
                <label for="fin-heure">Heure de fin</label>
                <input type="time" name="finHeure" id="fin-heure">
                <br>

                <label for="recette">Montant de la recette</label>
                <input type="number" name="recette" id="recette">
                <br>

                <label for="carburant">Montant de carburant</label>
                <input type="number" name="carburant" id="carburant">
                <br>

            </form>

        </section>
    </main>
    <footer>
        <p>&copy; 2025 E-Varotra</p>
    </footer>
</body>

</html>