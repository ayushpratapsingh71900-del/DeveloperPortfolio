'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');
const { fetchGitHubSnapshot, normalizeSnapshot, parseArgs } = require('./github_profile.js');

function jsonResponse(data, status = 200) {
  return { ok: status >= 200 && status < 300, status, json: async () => data };
}

test('parses the default username and output options', () => {
  assert.deepEqual(parseArgs([]), { username: 'ayushpratapsingh71900-del', output: null, help: false });
  assert.deepEqual(parseArgs(['--username', 'octocat', '--output', 'profile.json']), {
    username: 'octocat', output: 'profile.json', help: false,
  });
});

test('rejects malformed usernames and unknown options', () => {
  assert.throws(() => parseArgs(['--username', '-invalid']), /Username/);
  assert.throws(() => parseArgs(['--unexpected']), /Unknown option/);
});

test('normalizes public profile and repository fields without an email field', () => {
  const snapshot = normalizeSnapshot('octocat', {
    login: 'octocat', name: 'Octo Cat', bio: 'A test user', public_repos: 1, html_url: 'https://github.com/octocat',
  }, [{ name: 'hello-world', description: 'Example', language: 'JavaScript', html_url: 'https://github.com/octocat/hello-world' }], '2026-01-01T00:00:00.000Z');

  assert.equal(snapshot.profile.name, 'Octo Cat');
  assert.equal(snapshot.repositories[0].name, 'hello-world');
  assert.equal(Object.hasOwn(snapshot.profile, 'email'), false);
  assert.equal(snapshot.retrievedAt, '2026-01-01T00:00:00.000Z');
});

test('calls the profile and repository endpoints and returns a normalized snapshot', async () => {
  const calls = [];
  const fetchMock = async (url, options) => {
    calls.push({ url, options });
    if (url.endsWith('/users/octocat')) {
      return jsonResponse({ login: 'octocat', html_url: 'https://github.com/octocat', public_repos: 1 });
    }
    return jsonResponse([{ name: 'hello-world', html_url: 'https://github.com/octocat/hello-world', language: 'JavaScript' }]);
  };

  const snapshot = await fetchGitHubSnapshot('octocat', fetchMock);
  assert.equal(calls.length, 2);
  assert.ok(calls.some((call) => call.url.endsWith('/users/octocat')));
  assert.ok(calls.some((call) => call.url.includes('/users/octocat/repos?per_page=100')));
  assert.ok(calls.every((call) => !Object.hasOwn(call.options.headers, 'Authorization')));
  assert.equal(snapshot.repositories[0].language, 'JavaScript');
});

test('reports GitHub HTTP errors clearly', async () => {
  await assert.rejects(fetchGitHubSnapshot('missing-user', async () => jsonResponse({}, 404)), /HTTP 404/);
});

test('rejects malformed API payloads', async () => {
  await assert.rejects(fetchGitHubSnapshot('octocat', async (url) => {
    if (url.endsWith('/users/octocat')) return jsonResponse({ login: 'octocat', html_url: 'https://github.com/octocat' });
    return jsonResponse({ not: 'an array' });
  }), /repositories response/);
});
