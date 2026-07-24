Redmine::Plugin.register :redmine_close_with_open_subtasks do
  name 'Close With Open Subtasks'
  author 'Vincent Vanwaelscappel'
  description 'Permet de fermer un ticket même si des sous-tickets sont encore ouverts (le blocage par relations "bloqué par" est conservé)'
  version '0.0.2'
  url 'https://github.com/EnhydraV/redmine_close_with_open_subtasks'

  # closable? et le filtrage des statuts fermés n'existent que depuis Redmine 5.0 (#6320)
  requires_redmine version_or_higher: '5.0'
end

# Depuis Redmine 5.0, le PluginLoader exécute init.rb dans un bloc to_prepare
# (rejoué à chaque reload en dev) : le patch s'applique directement ici.
# Un config.to_prepare imbriqué serait enregistré après l'initialisation de
# Rails et ne serait JAMAIS exécuté. Le module est autoloadé depuis lib/.
Issue.prepend RedmineCloseWithOpenSubtasks::IssuePatch
