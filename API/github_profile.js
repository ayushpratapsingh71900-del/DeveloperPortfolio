#!/usr/bin/env node
'use strict';

const fs = require('node:fs/promises');
const path = require('node:path');

const API_BASE = 'https://api.github.com';

function parseArgs(args) {
  const options = { username: 'ayushpratapsingh71900-del', output: null, help: false };

  for (let index = 0; index < args.length; index += 1) {
    const arg = args[index];
    if (arg === '--help' || arg === '-h') {
      options.help = true;
    } else if (arg === '--username' || arg === '-u') {
      options.username = args[index + 1];
      index += 1;
    } else if (arg === '--output' || arg === '-o') {
      options.output = args[index + 1];
      index += 1;
    } else {
      throw new Error(`Unknown option: ${arg}`);
    }
  }

  if (!options.username) throw new Error('A GitHub username is required.');
  if (!/^[A-Za-z0-9-]{1,39}$/.test(options.username) || options.username.startsWith('-') || options.username.endsWith('-')) {
    throw new Error('Username must contain 1–39 letters, numbers, or hyphens and cannot start or end with a hyphen.');
  }
  if (options.output === '') throw new Error('Output path cannot be empty.');
  return options;
}

function responseError(response, label) {
  if (response.ok) return;
  if (response.status === 404) throw new Error(`${label} was not found (HTTP 404).`);
  if (response.status === 403 || response.status === 429) {
    throw new Error(`GitHub rate limit or access restriction (HTTP ${response.status}). Try again later.`);
  }
  throw new Error(`${label} request failed (HTTP ${response.status}).`);
}

function normalizeSnapshot(username, profile, repositories, retrievedAt = new Date().toISOString()) {
  if (!profile || typeof profile.login !== 'string' || typeof profile.html_url !== 'string') {
    throw new Error('GitHub returned an unexpected profile response.');
  }
  if (!Array.isArray(repositories)) throw new Error('GitHub returned an unexpected repositories response.');

  return {
    retrievedAt,
    profile: {
      login: profile.login,
      name: typeof profile.name === 'string' && profile.name.trim() ? profile.name.trim() : null,
      bio: typeof profile.bio === 'string' && profile.bio.trim() ? profile.bio.trim() : null,
      publicRepositories: Number.isInteger(profile.public_repos) ? profile.public_repos : null,
      url: profile.html_url,
    },
    repositories: repositories.map((repository) => {
      if (!repository || typeof repository.name !== 'string' || typeof repository.html_url !== 'string') {
        throw new Error('GitHub returned a repository entry with an unexpected shape.');
      }
      return {
        name: repository.name,
        description: typeof repository.description === 'string' && repository.description.trim() ? repository.description.trim() : null,
        language: typeof repository.language === 'string' ? repository.language : null,
        url: repository.html_url,
      };
    }),
    requestedUsername: username,
  };
}

async function fetchGitHubSnapshot(username, fetchImpl = globalThis.fetch) {
  if (typeof fetchImpl !== 'function') throw new Error('This script needs Node.js 18 or later with fetch support.');

  const controller = new AbortController();
  const timeout = setTimeout(() => controller.abort(), 15000);
  const headers = {
    Accept: 'application/vnd.github+json',
    'User-Agent': 'cs-fundamentals-capstone',
    'X-GitHub-Api-Version': '2022-11-28',
  };
  try {
    const encodedUsername = encodeURIComponent(username);
    const [profileResponse, repositoriesResponse] = await Promise.all([
      fetchImpl(`${API_BASE}/users/${encodedUsername}`, { headers, signal: controller.signal }),
      fetchImpl(`${API_BASE}/users/${encodedUsername}/repos?per_page=100&sort=updated`, { headers, signal: controller.signal }),
    ]);
    responseError(profileResponse, 'Profile');
    responseError(repositoriesResponse, 'Repository list');
    const [profile, repositories] = await Promise.all([profileResponse.json(), repositoriesResponse.json()]);
    return normalizeSnapshot(username, profile, repositories);
  } catch (error) {
    if (error?.name === 'AbortError') throw new Error('GitHub API request timed out after 15 seconds.');
    throw error;
  } finally {
    clearTimeout(timeout);
  }
}

function usage() {
  return [
    'Usage: node API/github_profile.js [--username USER] [--output FILE]',
    'Fetch a public GitHub profile and up to 100 public repositories.',
    'Options: -u, --username  GitHub username (default: ayushpratapsingh71900-del)',
    '         -o, --output    Write JSON to a local file instead of stdout',
    '         -h, --help      Show this help',
  ].join('\n');
}

async function main(args = process.argv.slice(2), io = {}) {
  const stdout = io.stdout || process.stdout;
  const options = parseArgs(args);
  if (options.help) {
    stdout.write(`${usage()}\n`);
    return 0;
  }

  const snapshot = await fetchGitHubSnapshot(options.username, io.fetchImpl || globalThis.fetch);
  const json = `${JSON.stringify(snapshot, null, 2)}\n`;
  if (options.output) {
    const outputPath = path.resolve(options.output);
    await fs.mkdir(path.dirname(outputPath), { recursive: true });
    await fs.writeFile(outputPath, json, { encoding: 'utf8', flag: 'wx' });
    stdout.write(`Saved ${snapshot.repositories.length} public repositories to ${outputPath}\n`);
  } else {
    stdout.write(json);
  }
  return 0;
}

if (require.main === module) {
  main().catch((error) => {
    process.stderr.write(`Error: ${error.message}\n`);
    process.exitCode = 1;
  });
}

module.exports = { fetchGitHubSnapshot, main, normalizeSnapshot, parseArgs, usage };
