<p align="center">
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/brand/hero-dark.svg">
  <img alt="Jasper Helpers: a Crystal helper call such as link_to turns into the HTML anchor tag it writes, and a text_field call into an input tag" src="docs/brand/hero-light.svg" width="100%">
</picture>
</p>

<p align="center">
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/brand/badges-dark.svg">
  <img alt="Crystal shard, HTML output, Markdown through markd, MIT license" src="docs/brand/badges-light.svg">
</picture>
</p>

Jasper Helpers is a Crystal module of small view helpers: links, buttons, form fields, selects, checkboxes and Markdown. Each helper returns the HTML string it describes, so any Crystal view can use it.

> [!NOTE]
> **Building on Amber V2?** Amber V2 controllers include their own view helpers (`link_to`, form fields and more). Read the [Amber V2 action helpers guide](https://github.com/amberframework/amber/blob/v2-dev/docs/guides/action-helpers.md) first. Jasper Helpers serves Amber 1.x apps and Crystal programs that already use it.

## Install

```yaml
dependencies:
  jasper_helpers:
    github: amberframework/jasper-helpers
    version: 1.2.2
```

```sh
shards-alpha install   # or: minecart install
```

## Use it

Include the module where your views are built:

```crystal
require "jasper_helpers"

class ApplicationController < Amber::Controller::Base
  include JasperHelpers
  LAYOUT = "application.slang"
end
```

Or in any class, with no framework at all:

```crystal
class Page
  include JasperHelpers
end
```

Each call below is the exact output of the helper, run on jasper_helpers 1.2.2:

| You write | You get |
|---|---|
| `link_to("Go to GitHub", "https://github.com", id: "github-url")` | `<a href="https://github.com" id="github-url">Go to GitHub</a>` |
| `text_field(:email, value: "ada@example.com", class: "wide")` | `<input type="text" name="email" id="email" value="ada@example.com" class="wide"/>` |
| `label(:email, "Email")` | `<label for="email" id="email_label">Email</label>` |
| `hidden_field(:token, value: "abc")` | `<input type="hidden" name="token" id="token" value="abc"/>` |
| `text_area(:note, "hello", rows: 3)` | `<textarea name="note" id="note" rows="3">hello</textarea>` |
| `check_box(:agree)` | `<input type="checkbox" name="agree" id="agree" value="1"/><input type="hidden" name="agree" id="agree_default" value="0"/>` |
| `submit("Save")` | `<input type="submit" value="Save" id="save"/>` |
| `button_to("Delete", "/posts/1", :delete)` | `<form action="/posts/1" method="post"><input type="hidden" name="_method" id="_method" value="delete"/><button type="submit">Delete</button></form>` |
| `render_markdown("# Hi\n\n*there*")` | `<h1>Hi</h1>` and `<p><em>there</em></p>` |

Also included: `file_field`, `form` (with a block), `select_field` (arrays, hashes, ranges and named tuples), `input_field` and `content` for any tag. The signatures are in [`src/jasper_helpers/`](src/jasper_helpers/), and generated API docs are in [`docs/`](docs/index.html).

## Build with crystal-alpha

> [!IMPORTANT]
> `render_markdown` uses [markd](https://github.com/icyleaf/markd), whose code-fence pattern uses a regex lookahead. The default regex engine of crystal-alpha (Mica) rejects it at compile time, even with markd 0.6.0. Build with `-Duse_pcre2` to run that pattern on PCRE2:
>
> ```sh
> crystal-alpha spec -Duse_pcre2     # 63 examples, 0 failures on crystal-alpha 1.22.3
> crystal-alpha build -Duse_pcre2 src/app.cr
> ```

## Contribute

Read [CONTRIBUTING.md](.github/CONTRIBUTING.md): claim an issue with `/claim`, then open a pull request that links it. Report a vulnerability as [SECURITY.md](SECURITY.md) describes.

## Contributors

- [elorest](https://github.com/elorest) Isaac Sloan, maintainer
- [skunkworker](https://github.com/skunkworker) John Bolliger, maintainer
- Dru Jensen, original author

---

<p align="center">
<a href="https://agentc.consulting"><sub>Maintained with <b>AgentC Consulting</b></sub></a>
</p>
