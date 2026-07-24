require File.expand_path('../../../../../test/test_helper', __FILE__)

class RedmineCloseWithOpenSubtasksTest < ActiveSupport::TestCase
  fixtures :projects, :users, :email_addresses, :roles, :members, :member_roles,
           :trackers, :projects_trackers, :enabled_modules,
           :issue_statuses, :issues, :enumerations, :issue_relations,
           :workflows

  def test_parent_issue_with_open_subtask_should_be_closable
    parent = Issue.generate!
    child = Issue.generate!(parent_issue_id: parent.id)

    assert child.reload.open?
    assert parent.reload.closable?
  end

  def test_blocked_issue_should_still_not_be_closable
    blocked = Issue.generate!
    blocking = Issue.generate!
    IssueRelation.create!(issue_from: blocking, issue_to: blocked,
                          relation_type: IssueRelation::TYPE_BLOCKS)

    assert_not blocked.reload.closable?
  end

  def test_new_statuses_allowed_to_should_include_closed_statuses_for_parent_with_open_subtask
    parent = Issue.generate!
    Issue.generate!(parent_issue_id: parent.id)

    statuses = parent.reload.new_statuses_allowed_to(User.find(1))
    assert statuses.any?(&:is_closed?),
           'Les statuts fermés devraient rester proposés malgré la sous-tâche ouverte'
  end
end
