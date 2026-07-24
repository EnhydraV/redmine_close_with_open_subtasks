require_relative 'lib/redmine_close_with_open_subtasks/issue_patch'

Redmine::Plugin.register :redmine_close_with_open_subtasks do
  name 'Close With Open Subtasks'
  author 'Vincent Vanwaelscappel'
  description 'Permet de fermer un ticket même si des sous-tickets sont encore ouverts (le blocage par relations "bloqué par" est conservé)'
  version '0.0.1'
  url 'https://github.com/EnhydraV/redmine_close_with_open_subtasks'

  # closable? et le filtrage des statuts fermés n'existent que depuis Redmine 5.0 (#6320)
  requires_redmine version_or_higher: '5.0'
end

Rails.application.config.to_prepare do
  Issue.prepend RedmineCloseWithOpenSubtasks::IssuePatch
end
