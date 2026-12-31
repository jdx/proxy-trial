# proxy-trial

A small Rust program that says hello. It only exists to test release automation,
such as [communique's release branches](https://communique.jdx.dev/guide/release-branches),
before other repositories use it. Don't depend on it: its releases, tags and
history only serve as tests.

```sh
proxy-trial hello oak
```

| Crate | |
| --- | --- |
| `proxy-trial-core` | The library, so that publishing has an order to get right |
| `proxy-trial` | The program |

The action in this repository installs the program of its own release:

```yaml
- uses: jdx/proxy-trial@<commit>
```

```sh
mise run test
mise run lint
mise run render # after changing the command line
```
