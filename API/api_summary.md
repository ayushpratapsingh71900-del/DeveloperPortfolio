# API Summary

## REST API

A REST API exposes resources over HTTP using predictable URLs and methods. This project sends GET requests to public endpoints and reads their JSON responses.

- GitHub user profile: https://api.github.com/users/ayushpratapsingh71900-del
- Sample posts: https://jsonplaceholder.typicode.com/posts

## HTTP status codes

- **200 OK** means the request succeeded and the server returned the requested resource.
- **404 Not Found** means the server could not find a resource at that URL. For example, a misspelled GitHub username returns 404.

The collector checks for a successful response and reports request or JSON errors without silently writing bad data.

## jq examples

Show the GitHub username, display name, and public repository count:

~~~bash
jq '{login, name, public_repos}' API/github_profile.json
~~~

Show the first sample post's ID and title:

~~~bash
jq '.[0] | {id, title}' API/sample_posts.json
~~~

## Refresh the snapshots

Run python3 API/fetch_api_data.py. The script saves raw JSON responses as github_profile.json and sample_posts.json in this folder. These are public API responses; no token or private data is used.

## Rubric-required four-field profile extract

Run this from the repository root to print the four requested fields from the saved GitHub profile response:

~~~bash
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' API/github_profile.json
~~~

- `name` reads the display name.
- `repos` labels the public repository count from `public_repos`.
- `followers` reads the follower count.
- `joined` labels the account creation timestamp from `created_at`.

## Verified jq output

The four-field filter returned the following values from the saved profile snapshot:

~~~json
{
  "name": "Ayush Pratap Singh",
  "repos": 23,
  "followers": 1,
  "joined": "2026-09-01T13:47:11Z"
}
~~~

`jq length API/sample_posts.json` returned `100`.
