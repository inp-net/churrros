# Travailler sur churros v3

## Mise en place de l'environnement de développement

### Prérequis

- Etre sous Linux, MacOS ou Windows (avec WSL)
- Avoir Node.js et pnpm installés (pnpm vient avec Node.js)

## Installation

1. Cloner le dépôt :
   `git clone https://git.inpt.fr/churros/churrros.git`
   ou avec ssh :
   `git clone git@git.inpt.fr:churros/churrros.git`

2. Installer les dépendances :
   `pnpm install` ou `pnpm i`

3. Synchroniser les projets natifs avec les fichiers web :
   `pnpm cap sync`

## Lancer le projet

Vu que churros v3 est la nouvelle version du frontend du projet, il est nécessaire de lancer le backend pour que le frontend fonctionne correctement.
Pour ce faire, il faut installer churros v2 et le lancer. Pour plus d'informations sur l'installation de churros v2, vous pouvez consulter le fichier [CONTRIBUTING.md](https://git.inpt.fr/churros/churros/-/blob/main/CONTRIBUTING.md).

Une fois le pull effectué, voici les étapes à réaliser.

Il faut setup les variables d'environnement dans Churros V2. Voici les étapes à réaliser pour régler le problème `Cannot GET /auth/oauth2`.
Exécuter la commande suivante dans la racine de Churros V2 : `yarn dev:env`. Ce script écoute tout changement du `.env` racine et met à jour le fichier `.env` de tous les packages en conséquent.

```
PUBLIC_OAUTH_ENABLED="0"
PUBLIC_OAUTH_LOGOUT_URL=""
PUBLIC_OAUTH_AUTHORIZE_URL=""
PUBLIC_OAUTH_CLIENT_ID=""
PUBLIC_OAUTH_TOKEN_URL=""
PUBLIC_OAUTH_USER_INFO_URL=""
PUBLIC_OAUTH_SCOPES="openid,profile,email"
PUBLIC_OAUTH_LOGO_URL=""
PUBLIC_OAUTH_NAME=""
OAUTH_UID_KEY="nickname"
OAUTH_CLIENT_SECRET=""
```

Il faut lancer uniquement le backend, voici les commandes à exécuter dans la
racine du projet churros v2 :

```bash
docker compose up -d
yarn @api dev
```

L'api sera alors disponible sur le port 4000 et plus précisément sur l'URL
suivante : [http://localhost:4000/graphql](http://localhost:4000/graphql).

Vous pouvez maintenant lancer le frontend churros v3 avec la commande suivante
à la racine du projet churros v3 :

```bash
pnpm dev
```

## Développement

Pour le développement, notamment sur vscode, il faut faire attention à bien
utiliser la version de typescript du workspace et non celle de l'extension
vscode.

L'utilisation de la version du workspace permet de bien faire fonctionner le
plugin [gql.tada](https://gql-tada.0no.co/get-started/installation) qui permet
d'avoir le schema GraphQL de l'api churros v2, et de la correction sur les
requêtes GraphQL.

### Ajouter des traductions

Lorsque vous ajoutez des textes sur le front de l'appli, il est nécessaire d'utiliser paraglide ce qui permettra de gérer les traductions facilement. Voici les étapes à suivre pour ajouter un texte avec paraglide :

1. Trouver une clé unique pour le texte qui représente le texte à traduire. (On a pas encore de convention pour le nommage)
2. Ajouter la clé et le texte correspondant dans le fichier messages/fr.json pour la langue française qui est la langue principale du projet.
3. (Optionnel) ajouter la clé et le texte correspondant dans les autres fichiers de langues si vous savez déjà la traduction.
4. Compiler les fichiers de traduction avec la commande `pnpm paraglide:compile` qui va générer le fichier messages.js dans le dossier src/lib/paraglide.
5. Utiliser la clé dans le code avec la fonction m. Exemple : `m['ma_cle_de_traduction']()` avec un import de la fonction m depuis le fichier messages.js : `import { m } from '#lib/paraglide/messages.js';`

La traduction du projet est externalisée avec [Weblate](https://weblate.inpt.fr/projects/churros/churros) qui permet à des contributeurs externes de traduire facilement le projet.

### Tanstack Query

Tanstack query est l'une des librairies principales utilisées dans le projet
pour gérer les requêtes vers l'API. Toutes les requêtes vers l'API doivent
passer par cette librairie pour bénéficier de la gestion du cache, des erreurs,
....

Par défaut le cache est à 15 minutes et la manière dont le cache fonctionne sur
Tanstack Query est qu'il est valide pendant la navigation sur le site, mais en
cas de refresh, ou de fermeture de l'onglet, le cache est perdu.

### Capacitor

Pour transformer l'application web en application native mobile, nous utilisons Capacitor. En fonction de votre système d'exploitation, il vous faudra installer les outils nécessaires pour compiler l'application mobile.
Il faudra d'abord utiliser la commande ̀`pnpm build` pour compiler l'application web, puis `pnpm cap sync` pour synchroniser les fichiers web avec les projets natifs.

#### Android

Pour compiler l'application pour Android il vous faudra au minimum :

- Un JDK (Java Development Kit) version 21 ou supérieure, voir la doc Capacitor pour voir les versions supportées (notamment en lien avec la version de gradle utilisée par Capacitor)
- Un SDK Android (Version minimum indiquée dans le fichier `android/variables.gradle` du projet)

Il vous faudra également un téléphone Android avec l'USB debugging activé pour pouvoir tester l'application sur votre téléphone. Vous pouvez également utiliser un émulateur Android.

> Pour simplifier l'installation de tous les outils nécessaires pour compiler l'application Android, vous pouvez installer Android Studio qui contient tous les outils nécessaires.

La liaison entre l'application web et l'application native Android est faite via le fichier `assetlinks.json` qui est généré à la compilation par le projet churros v3.

Les variables d'environnement nécessaires pour compiler l'application Android sont les suivantes :

- PUBLIC_APP_ID : L'identifiant de l'application Android. Il est utilisé pour lier l'application web avec l'application native Android. Il est défini dans le fichier `.env` à la racine du projet. La convention de nommage est souvent le nom de domaine inversé du projet, par exemple `app.churros` pour l'application churros disponible sur le domaine `churros.app`.
- PUBLIC_ANDROID_SHA256_CERTIFICATE : Le certificats SHA256 de l'application Android. Il est utilisé pour lier l'application web avec l'application native Android. En production il est donné par Google Play, mais en debug il doit être généré. Par défaut chaque machine fera une keystore différent donc il faut en générer un unique commun pour tous les développeurs pour avoir le même certificat sur tous les builds. Le keystore est disponible dans les variables d'environnement CI/CD en base64. Pour générer le certificat SHA256 à partir du keystore, vous pouvez utiliser la commande suivante :

```bash
printf '%s' '<base64_keystore>' | base64 -d > debug.keystore
keytool -J-Duser.language=en -list -v -keystore debug.keystore -storepass android | grep SHA256
```

- (Pour la CI uniquement): PUBLIC_APP_HOST : L'host de l'application web. Il est utilisé pour lier l'application web avec l'application native Android. Il est défini dans le fichier .gitlab-ci.yml, si il n'est pas défini la valeur par défaut est `churros.app`. Il est utilisé pour générer l'application Android directement sur le domaine utilisé.

Il faut faire une manip pour le langage car sinon la commande `keytool` va afficher le certificat en français et elle ne fonctionnera pas.

#### IOS

Pour compiler l'application pour IOS il vous faudra au minimum :

- Un MacOS avec Xcode installé

La liaison entre l'application web et l'application native iOS est faite via le fichier `apple-app-site-association` qui est généré à la compilation par le projet churros v3. Cependant ces petits rigolos ont décidé de faire en sorte d'avoir un fichier sans extension qui doit être servi avec le content-type `application/json`. J'ai donc ajouté le fichier de configuration `sws.toml` pour le serveur web sws qui est utilisé dans le projet churros v3 pour servir les fichiers web pour regler ce problème.

Les variables d'environnement nécessaires pour compiler l'application iOS sont les suivantes :

- PUBLIC_APP_ID : L'identifiant de l'application iOS. Il est utilisé pour lier l'application web avec l'application native iOS. Il est défini dans le fichier `.env` à la racine du projet. La convention de nommage est souvent le nom de domaine inversé du projet, par exemple `app.churros` pour l'application churros disponible sur le domaine `churros.app`.
- PUBLIC_APPLE_TEAM_ID : L'identifiant de l'équipe Apple. Il est utilisé pour lier l'application web avec l'application native iOS. Il est défini dans le fichier `.env` à la racine du projet. Il peut être trouvé dans le portail développeur Apple à l'adresse suivante : [https://developer.apple.com/account](https://developer.apple.com/account).
- (Pour la CI uniquement): PUBLIC_APP_HOST : L'host de l'application web. Il est utilisé pour lier l'application web avec l'application native iOS. Il est défini dans le fichier .gitlab-ci.yml. Il est utilisé pour générer l'application iOS directement sur le domaine utilisé.
- (Pour la CI uniquement): PUBLIC_HOST_DOMAIN_MODE : Utilisé uniquement pour la version de debug de l'application iOS. Il est défini dans le fichier .gitlab-ci.yml. En gros apple passe par ses propres caches CDN pour récupérer le fichier `apple-app-site-association`, avec cette variable on peut forcer apple à récupérer le fichier directement sur le serveur de l'application web. La valeur par défaut est `?mode=developer` pour la version de debug et vide pour la version de production. De toute façon cette variable ne marche pas en production.
