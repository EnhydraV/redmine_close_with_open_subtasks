module RedmineCloseWithOpenSubtasks
  # Surcharge de Issue#closable? (introduit par Redmine 5.0, ticket #6320).
  # Le cœur s'appuie dessus dans new_statuses_allowed_to pour retirer les
  # statuts fermés du workflow : la surcharge couvre donc l'interface web,
  # l'édition en masse et l'API REST d'un coup.
  module IssuePatch
    def closable?
      # On conserve le blocage par relations "bloqué par",
      # on saute uniquement le contrôle des sous-tâches ouvertes
      if blocked?
        @transition_warning = l(:notice_issue_not_closable_by_blocking_issue)
        return false
      end
      true
    end
  end
end
