# Adnan Pervez Portfolio

A fast, dependency-free portfolio site designed for GitHub Pages.

## Preview Locally

```sh
python3 -m http.server 4173
```

Then open:

```text
http://localhost:4173
```

## Publish With GitHub CLI

The upload helper creates or updates a GitHub repository and enables a normal static-site layout.

```sh
./upload-to-github.sh
```

By default it uses:

```text
Repository: addy338/addy338.github.io
Visibility: public
```

That repository name publishes as:

```text
https://addy338.github.io
```

If you want a project site instead:

```sh
REPO_NAME=portfolio ./upload-to-github.sh
```

## Customize

Edit these files:

- `index.html` for content
- `styles.css` for visuals
- `script.js` for small interactions
