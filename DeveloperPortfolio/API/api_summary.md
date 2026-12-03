# API Summary

## What is a REST API?
(Write 2-3 sentences in your own words. Idea: a way for programs to talk over HTTP, using URLs to represent resources and methods like GET/POST to read or change them, usually returning JSON.)

## HTTP status codes observed
- **200 OK**: the request succeeded and the server returned the data.
- **404 Not Found**: the requested resource or URL does not exist.

## jq filter used
```
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```
- `jq` reads the JSON input.
- `{ ... }` builds a new JSON object with only the keys listed.
- `name:.name` takes the `name` field from the input and stores it under the key `name`.
- `repos:.public_repos`, `followers:.followers`, `joined:.created_at` do the same for the other fields (renaming where the key differs).
