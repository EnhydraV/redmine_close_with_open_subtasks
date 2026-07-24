# HANDOFF — close_with_open_subtasks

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
