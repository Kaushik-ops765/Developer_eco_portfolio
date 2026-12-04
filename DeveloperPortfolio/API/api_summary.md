# API Summary

## What is a REST API?
A REST API is a way for two programs to talk to each other over the internet using HTTP. Each piece of data (like a user or a post) has its own URL, and methods such as GET, POST, PUT and DELETE are used to read, create, update or delete it. The server usually sends the answer back in JSON format, which programs and tools like jq can easily read.

## HTTP status codes observed
- **200 OK**: The request succeeded and the server returned the data. I got this when I fetched my real GitHub profile (Kaushik-ops765) and the JSONPlaceholder posts.
- **404 Not Found**: the requested resource or URL does not exist. I got this when I first used a username that does not exist on GitHub, so jq printed null for every field.

## jq filter used
```
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```
- `jq` reads the JSON input.
- `{ ... }` builds a new JSON object with only the keys listed.
- `name:.name` takes the `name` field from the input and stores it under the key `name`.
- `repos:.public_repos`, `followers:.followers`, `joined:.created_at` do the same for the other fields (renaming where the key differs).

Other command used

cat API/sample_posts.json | jq length prints how many items are in the JSON array. It returned 100 posts.
