# parent-arrow.yazi

Yet another parent-arrow plugin for yazi, inspired by [the yazi document](https://yazi-rs.github.io/docs/tips/#parent-arrow)

Supports parent directory navigation, skipping files in between.

Just install it via:

```sh
ya pkg add moxuze/parent-arrow
```

Then add this to your `~/.config/yazi/keymap.toml`:

```toml
[[mgr.prepend_keymap]]
on = 'K'
run = 'plugin parent-arrow -1'
desc = 'Go to the previous parent directory'

[[mgr.prepend_keymap]]
on = 'J'
run = 'plugin parent-arrow 1'
desc = 'Go to the next parent directory'
```

ENJOY IT.
