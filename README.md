# Close With Open Subtasks

Redmine plugin that allows **closing a parent issue even when some of its
subtasks are still open**.

Since Redmine 5.0 ([issue #6320](https://www.redmine.org/issues/6320)), core
prevents closing an issue as long as one of its subtasks is open: closed
statuses are removed from the status dropdown, from bulk edit, and rejected by
the REST API. This plugin removes that restriction only.

Blocking through **"blocked by"** relations is preserved: an issue blocked by
an open issue still cannot be closed, just like in core.

## How it works

The plugin overrides `Issue#closable?` (via `Module#prepend`). Core relies on
this method in `Issue#new_statuses_allowed_to` to filter out closed statuses,
so the override covers everything at once:

- the issue edit form (status dropdown),
- bulk edit and the context menu,
- the REST API (`safe_attributes` goes through `new_statuses_allowed_to`).

No table, no migration, no settings.

## Compatibility

- Redmine **≥ 5.0** (including 6.x). Below that, `closable?` does not exist
  and the plugin will refuse to load (`requires_redmine`).

## Installation

```bash
cd /path/to/redmine/plugins
git clone https://github.com/EnhydraV/redmine_close_with_open_subtasks.git close_with_open_subtasks
```

Then restart Redmine. No migration to run.

The target directory must be named `close_with_open_subtasks` (the name
registered in `init.rb`), not the repository name.

## Uninstall

Remove the `plugins/close_with_open_subtasks` directory and restart Redmine.

## Tests

From the Redmine root directory:

```bash
bundle exec rake redmine:plugins:test NAME=close_with_open_subtasks
```

## License

See [LICENSE](LICENSE).
