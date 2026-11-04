# Hossomi's Personal Site

Personal website built with Jekyll 4.

- Sketchbook look-and-feel (see [Design](#design)).
- Supports multiple languages (see [Languages](#languages)).

## Design

The site resembles **pages of a sketchbook** layered on top of each other. The **hero is the hardcover** and the **footer is the back cover**.

General rules:
1. **CSS over HTML:** PREFER pure CSS for styling. AVOID adding HTML elements for styling and decoration. MAY use inline styles for very specific instances.
2. **Textures:** PREFER SVG fills for richer, complex textures where required. SVG fills MUST be in separate files instead of inlined URIs. PREFER CSS patterns for simpler textures.
3. **Fonts:** MUST use manuscript fonts for headers, without too much flare. MUST use sans-serif fonts for content.

## Structure

The project structure is the **standard Jekyll layout with additional features**.

The table below describes the general project structure that MUST be respected. The following subsections describe the additional features.

| Path                   |                                                                                                   |
| ---------------------- | ------------------------------------------------------------------------------------------------- |
| `_config.yml`          | Site config.                                                                                      |
| `index.html`           | Home page. MUST be a symbolic link to `content/_{default language}/index.html`.                   |
| `index.scss`           | Style entrypoint. MUST be an empty Frontmatter file that only imports style files from `styles/`. |
| `_layouts/`            | Page layouts.                                                                                     |
| `_includes/`           | Partials that can be inserted into pages and layouts.                                             |
| `_data/{language}/`    | Data files per language.                                                                          |
| `content/_{language}/` | Content pages per language.                                                                       |
| `styles/`              | Styles. MAY contain variable files.                                                               |
| `scripts/`             | Scripts.                                                                                          |
| `assets/images/`       | Images. MAY contain subfolders to organize by category.                                           |
| `assets/fonts/`        | Fonts.                                                                                            |
| `.github/`             | Deployment workflows.                                                                             |

### Styles

Jekyll processes all files with Frontmatter, including SASS files. However, for convenience, this site uses a **single style entrypoint `index.scss`** that imports other style files from the styles folder above.

General rules:
1. **SASS:** MUST use Dart SASS with module system. MUST import with `@use`, never with `@import`.
2. **Variables:** color, layout, typography and other site-wide reusable values MUST be declared as variables. Style files MUST use those variables for their purpose.
3. **Separate files:** styles SHOULD be in coherent separate files and imported by the style entrypoint.
4. **Subfolders:** the table below describes the `styles` folder structure that MUST be respected.

| Path                      |                                                                                  |
| ------------------------- | -------------------------------------------------------------------------------- |
| `fonts.scss`              | Custom font definitions.                                                         |
| `site.scss`               | Base style applied to all pages. MUST be agnostic of the page kind and contents. |
| `includes/{include}.scss` | Style for specific include in `../_includes/{include}.html`.                     |
| `layouts/{layout}.scss`   | Style for specific layout in `../_layouts/{layout}.html`.                        |
| `mixins/`                 | Reusable and mixins.                                                             |
| `variables/`              | Variable files. MUST NOT contain style definitions.                              |

### Languages

The site supports multiple languages. Each language has its own folders:
- `content/_{language}/`: content pages.
- `_data/{language}/`: data files.

General rules:
- **Default:** MUST use portuguese as default language.
- **Content and data only:** layouts and includes MUST be language-agnostic. If they contain text, it must come from localized data files.
- **URL:** language MUST be in the URL (e.g. `{base url}/pt/about`) except the landing page.

## Development

The site is built on Jekyll 4 and deployed to GitHub Pages using GitHub Actions.

### Requirements

- Ruby (last tested with 3.4.7)
    - For development, [`rbenv`](https://github.com/rbenv/rbenv-installer#rbenv-installer) is recommended. Installing system dependencies may be needed.

Start by executing `bundle install` to install project dependencies.

### Dependencies

The key dependencies of this project (included in [Gemfile](./Gemfile)):
- [Rake](https://github.com/ruby/rake) to run tasks.
- [Nokogiri](https://nokogiri.org) for HTML parsing.
- [Minitest](https://minite.st) for testing.

> ⚠️ Always execute commands with `bundle exec` to ensure the proper environment is used.

### Running

```shell
bundle exec rake start # Start local server
bundle exec rake build # Build site
bundle exec rake test  # Run tests
```
