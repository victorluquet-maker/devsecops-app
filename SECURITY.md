# Politique de securite

## Signaler une vulnerabilite
Ouvrir une issue avec le modele "Vulnerabilite" (sans details exploitables
si la faille est critique) ou contacter le mainteneur directement.

## Controles automatiques (pipeline devsecops-pipeline)
| Controle            | Outil          | Bloquant                         |
|---------------------|----------------|----------------------------------|
| Secrets dans le code| Trivy          | Oui                              |
| SAST                | Semgrep        | Oui (toute alerte ERROR)         |
| Dependances (SCA)   | Trivy          | Oui (HIGH/CRITICAL corrigeables) |
| Image conteneur     | Trivy          | Oui (CRITICAL corrigeables)      |
| DAST                | OWASP ZAP      | Non (rapport archive)            |
| Manifests (IaC)     | Checkov        | Oui (depot GitOps)               |

## Regles
- Aucun secret dans Git : les secrets sont dans Vault ou dans les secrets GitHub.
- La branche main est protegee : passage obligatoire par une Pull Request
  et tous les controles doivent etre verts.
- Delai de correction cible : CRITICAL 48 h, HIGH 7 jours.
