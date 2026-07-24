# HANDOFF — redmine_close_with_open_subtasks

## 2026-07-24 (ter) — fix : patch jamais appliqué (v0.0.2)

- Symptôme remonté par Vincent sur Redmine 7 : plugin listé dans l'admin mais
  statuts fermés toujours absents de la liste pour un parent avec sous-tâche
  ouverte.
- Cause (vérifiée dans les sources 5.0-stable → 7.0-stable) : depuis Redmine
  5.0, `PluginLoader.load` exécute les init.rb DANS un bloc `to_prepare`. Un
  `Rails.application.config.to_prepare` imbriqué dans init.rb est enregistré
  après l'initialisation de Rails → jamais installé sur le reloader → jamais
  exécuté. Le `Issue.prepend` était donc du code mort.
- Fix : `Issue.prepend` directement au niveau racine d'init.rb (rejoué à
  chaque reload par le loader). `require_relative` supprimé : `lib/` du plugin
  est dans les chemins zeitwerk (`PluginLoader.add_autoload_paths`), le module
  est autoloadé.
- Vérifié dans les sources 7.0-stable : `new_statuses_allowed_to` filtre bien
  les statuts fermés via `unless closable?` → la surcharge suffit toujours.
- Version bumpée à 0.0.2.

## 2026-07-24 (bis) — renommage pour clone direct

- Le dépôt public est https://github.com/EnhydraV/redmine_close_with_open_subtasks
  et Vincent veut qu'un `git clone` simple suffise (dossier =
  `redmine_close_with_open_subtasks`). Or Redmine exige que l'id enregistré
  corresponde au nom du dossier du plugin (sinon `PluginNotFound` au boot).
- Renommé en conséquence : id du plugin `:redmine_close_with_open_subtasks`,
  namespace `RedmineCloseWithOpenSubtasks`, `lib/redmine_close_with_open_subtasks/`,
  test `test/unit/redmine_close_with_open_subtasks_test.rb`, README (clone simple,
  `NAME=redmine_close_with_open_subtasks` pour les tests).
- README traduit en anglais (dépôt public). LICENSE : l'IDE de Vincent la repasse
  en CRLF ; on la garde en LF (proposer `.gitattributes` si ça se reproduit).
- Identité git configurée en local dans le dépôt (Vincent Vanwaelscappel /
  vincent@cubedesigners.com). Pas de remote configuré à ce stade.

## 2026-07-24

- Création du plugin Redmine complet à la racine du dépôt (layout standard :
  le dépôt se clone directement dans `plugins/close_with_open_subtasks`).
- Objectif : autoriser la fermeture d'un ticket parent ayant des sous-tickets
  ouverts, tout en conservant le blocage par relations « bloqué par ».
- Implémentation : surcharge de `Issue#closable?` via `prepend` dans
  `lib/close_with_open_subtasks/issue_patch.rb`, branchée dans `init.rb` via
  `Rails.application.config.to_prepare` (compatible reload en dev + zeitwerk).
- `closable?` n'existe que depuis Redmine 5.0 (#6320) → `requires_redmine
  version_or_higher: '5.0'` dans init.rb. Le cœur l'utilise dans
  `new_statuses_allowed_to`, donc la surcharge couvre UI + bulk edit + API REST.
- Pas de migration, pas de settings, pas de locales propres (le message
  d'avertissement réutilise la clé cœur
  `notice_issue_not_closable_by_blocking_issue`).
- Tests unitaires dans `test/unit/close_with_open_subtasks_test.rb` (à lancer
  DANS une instance Redmine : `bundle exec rake redmine:plugins:test
  NAME=close_with_open_subtasks`). Non exécutés ici : pas d'instance Redmine
  dans ce dépôt.
- Rien n'a été commité.
