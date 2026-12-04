# Update flake dependencies

This action will create PRs that update flake dependencies.

## Usage in a GitHub workflow

```yaml
jobs:
  update-deps:
    runs-on: ubuntu-latest
    strategy:
      fail-fast: false
      matrix:
        dependency:
          - nixpkgs
          - poetry2nix
    steps:
      - name: Update ${{ matrix.dependency }}
        uses: fredsystems/flake-update-action@*
        with:
          dependency: ${{ matrix.dependency }}
          pull-request-token: ${{ secrets.ANOTHER_TOKEN }}
          pull-request-author: "Me <me@me.com>"
          github-token: ${{ secrets.GITHUB_TOKEN }}
```

### Updating several inputs in one PR

Set `extra-dependencies` to update additional flake inputs in the same
pull request as `dependency`. The branch is still named after
`dependency` alone. Use `pull-request-title` and `commit-message` to
override the generated title/commit message, for example to describe
the combined update:

```yaml
- name: Update nixpkgs and home-manager together
  uses: fredsystems/flake-update-action@*
  with:
    dependency: nixpkgs
    extra-dependencies: home-manager
    pull-request-title: "chore(flake): update nixpkgs and home-manager"
    commit-message: "chore(flake): update nixpkgs and home-manager"
    pull-request-token: ${{ secrets.ANOTHER_TOKEN }}
    pull-request-author: "Me <me@me.com>"
    github-token: ${{ secrets.GITHUB_TOKEN }}
```

## Inputs

```yaml
inputs:
  dependency:
    required: true
    description: "The flake dependency to update"
  pull-request-token:
    required: true
    description: "Access token used to create pull requests"
  pull-request-author:
    required: true
    description: "The author of the pull request"
  pull-request-merge-method:
    required: false
    description: "The merge method for automerging pull requests"
    default: "rebase"
  delete-branch:
    required: false
    default: "false"
    description: "Delete branch upon merge"
  github-token:
    required: false
    description: "Access token to increase the rate limit for GitHub API requests"
  pull-request-branch-prefix:
    required: false
    default: "create-pull-request/update-"
    description: "Prefix of the branch for the pull request"
  pull-request-labels:
    required: false
    description: "Labels to attach to the pull request"
    default: ""
  include-merge-commits:
    required: false
    description: "Whether to show merge commits in the log"
    default: "false"
  automerge:
    required: false
    description: "Whether to set the pull request to automatically merge on success. Requires that the automerge feature is enabled on GitHub."
    default: "false"
  path:
    required: false
    description: "Path to the flake"
    default: "./"
  push-to-fork:
    required: false
    description: "Push to fork"
  extra-dependencies:
    required: false
    default: ""
    description: "Space-separated additional flake inputs to update in the same PR. The branch is still named after `dependency`."
  pull-request-title:
    required: false
    default: ""
    description: "Override the pull request title. Empty means the generated title."
  commit-message:
    required: false
    default: ""
    description: "Override the commit message. Empty means the generated message."
  create-pull-request:
    required: false
    default: "true"
    description: "Create (and optionally automerge) the pull request. `false` is a dry run: the flake is updated and the outputs are set, but no pull request is opened."
```

## Outputs

Set on every run, so a dry run (`create-pull-request: "false"`) can be checked
without opening a pull request.

```yaml
outputs:
  changed:
    description: "Whether flake.lock changed (`true` or `false`)."
  old-rev:
    description: "The dependency's locked revision before the update."
  new-rev:
    description: "The dependency's locked revision after the update."
  title:
    description: "The pull request title (empty when flake.lock did not change)."
  commit-message:
    description: "The commit message (empty when flake.lock did not change)."
  body:
    description: "The pull request body (empty when flake.lock did not change)."
  pull-request-number:
    description: "The pull request number, when one was created or updated."
```
