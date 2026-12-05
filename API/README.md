# GitHub API Interaction

`github_profile.js` uses GitHub's public REST API to retrieve a profile and up to 100 of that account's public repositories. It reports the profile name, bio, public repository count, repository names, descriptions, languages, and links. It does not request or print an email address.

## Run

Requires Node.js 18 or later; no third-party packages are needed.

```bash
node API/github_profile.js --username ayushpratapsingh71900-del
```

Save the response locally:

```bash
node API/github_profile.js --username ayushpratapsingh71900-del --output API/profile_response.json
```

The output file is ignored by Git. The client uses unauthenticated public endpoints and does not read or transmit credentials.

## Error handling

The client validates the username and API response shape, uses a request timeout, and reports HTTP or network errors with a non-zero exit status. The automated tests use mocked responses and do not require internet access. A separate live request can be used to confirm connectivity.
