
# SECTION

## Titre

**Page Object Pattern : rendre les tests maintenables et lisibles à grande échelle**

---

# SECTION

## Les problèmes

### Point

**Couplage fort au HTML**

* Dépendance directe aux sélecteurs (`id`, `css`, `xpath`)
* Fragilité face aux changements UI

---

### Point

**Duplication massive**

* Répétition des sélecteurs dans de nombreux tests
* Effort de modification multiplié

---

### Point

**Lisibilité faible**

* Tests centrés sur des actions techniques
* Difficulté à comprendre l’intention métier

---

### Point

**Maintenance coûteuse**

* Chaque évolution UI impacte de nombreux tests
* Effet domino dans la suite de tests

---

### Point

**Mélange des responsabilités**

* Logique métier + manipulation UI dans le même code
* Absence de séparation claire

---

# SECTION

## La solution : Page Object Pattern

### Concept

* Une page = une classe
* Les éléments UI sont encapsulés
* Les actions sont exposées via des méthodes métier

---

### Exemple — Sans Page Object

```python
driver.find_element(By.ID, "login").send_keys("user")
driver.find_element(By.ID, "password").send_keys("pwd")
driver.find_element(By.ID, "submit").click()
```

---

### Exemple — Avec Page Object

```python
login_page.login("user", "pwd")
```

---

### Bénéfices

* Lisibilité orientée métier
* Maintenabilité améliorée
* Réduction de la duplication
* Meilleure robustesse des tests

---

# SECTION

## Les bonnes pratiques

### Principe

**Une page = une responsabilité**

* Exemples : LoginPage, CartPage, CheckoutPage

---

### Principe

**Exposer des actions métier**

* Préférer `login(user, password)`
* Éviter `clickLoginButton()`

---

### Principe

**Ne pas exposer les sélecteurs**

* Aucun `css` / `xpath` dans les tests

---

### Principe

**Centraliser les locators**

* Tous les sélecteurs dans les Page Objects

---

### Principe

**Garder les objets simples**

* Pas de logique métier complexe
* Seulement interactions UI + abstractions simples

---

### Principe

**Utiliser des composants réutilisables**

* Header, Sidebar, Modals comme objets indépendants

---

### Principe

**Tester le comportement**

* Focalisation sur l’intention utilisateur
* Pas sur les détails techniques

---

# SECTION

## Ressources

### Référence principale

* Martin Fowler
  [https://martinfowler.com/bliki/PageObject.html](https://martinfowler.com/bliki/PageObject.html)

---

### Documentation officielle

* Selenium
  [https://www.selenium.dev/documentation/test_practices/encouraged/page_object_models/](https://www.selenium.dev/documentation/test_practices/encouraged/page_object_models/)

---

### Approche moderne

* Playwright
  [https://playwright.dev/docs/pom](https://playwright.dev/docs/pom)

---

### Guides pratiques

* BrowserStack
  [https://www.browserstack.com/guide/page-object-model-in-selenium](https://www.browserstack.com/guide/page-object-model-in-selenium)

---

# SECTION

## Conclusion

### Message clé

* Découpler les tests de l’UI
* Améliorer la lisibilité
* Réduire le coût de maintenance

---

### Synthèse

* On ne teste plus des clics
* On teste des comportements

---

### Punchline

**Un bon test ne devrait jamais savoir qu’il y a du HTML derrière.**

