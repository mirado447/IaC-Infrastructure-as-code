# TP IaC : Terraform + Ansible

L'idée est de voir comment deux outils d'Infrastructure as Code peuvent travailler ensemble : Terraform crée l'infrastructure, puis Ansible la configure.

## Ce que fait le projet

1. Terraform télécharge l'image `nginx:alpine` et lance un conteneur Docker nommé `terraformtp` (port 8000 sur ma machine).
2. Terraform génère aussi le fichier `ansible/inventory.ini` à partir du nom du conteneur. C'est ce fichier qui fait le lien entre les deux outils : je n'ai rien à écrire à la main dans l'inventaire.
3. Ansible se connecte au conteneur, installe Python (l'image Alpine n'en a pas) et remplace la page d'accueil de nginx par la mienne.

Au final, `http://localhost:8000` affiche la page déposée par Ansible.

## Prérequis

- Debian (testé dessus), avec Docker installé et lancé
- Terraform
- Ansible
- la collection `community.docker` pour la connexion Ansible vers Docker :

```
ansible-galaxy collection install community.docker
```

Mon utilisateur est dans le groupe `docker`, sinon il faut lancer les commandes avec sudo.

## Lancer

```
git clone https://github.com/mirado447/IaC-Infrastructure-as-code.git
cd IaC-Infrastructure-as-code
mkdir -p ansible
chmod +x run.sh
./run.sh
```

Le script fait `terraform init`, `terraform apply`, puis `ansible-playbook`, et termine par un `curl` pour vérifier que la page répond.

Pour tout supprimer :

```
terraform destroy
```

## Les fichiers

| Fichier | Rôle |
|---|---|
| `main.tf` | provider Docker, image, conteneur, et génération de l'inventaire |
| `variables.tf` | nom de l'image, nom du conteneur, port |
| `output.tf` | affiche le nom du conteneur et l'URL à la fin |
| `ansible/site.yml` | le playbook : installe Python puis dépose la page |
| `run.sh` | enchaîne Terraform et Ansible |
| `.gitignore` | exclut le state, `.terraform/` et l'inventaire généré |

## Ce que j'ai vérifié

- Relancer `./run.sh` une deuxième fois : Ansible affiche `changed=0`, donc rien n'est modifié si l'état voulu est déjà là (idempotence).
- `terraform destroy` puis `./run.sh` : tout se reconstruit sans que j'intervienne.

## Ce que j'ai appris / les limites

- Terraform et Ansible n'ont pas le même rôle : le premier crée, le second configure.
- Le fichier `terraform.tfstate` peut contenir des secrets, donc je ne le mets pas dans Git.
- Le module `raw` pour installer Python et l'option `-auto-approve` sont des choix pratiques pour un TP. Dans un vrai projet, j'utiliserais une image déjà préparée et un pipeline CI/CD avec une validation avant l'apply.
- J'ai eu un souci de téléchargement avec `nginx:latest` (connexion lente), d'où le choix de `nginx:alpine`, qui est bien plus légère.
