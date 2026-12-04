
# API Summary

## What is a REST API?

A REST API is a way for different software applications
to communicate with each other over the internet.
It uses HTTP methods to request and exchange data.

## HTTP Status Codes

- 200 OK: The request was successful.
- 404 Not Found: The requested resource could not be found.

## jq Filter Used

Command:
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'

Explanation:
- name: Extracts the GitHub user's name.
- repos: Extracts the number of public repositories.
- followers: Extracts the number of followers.
- joined: Extracts the account creation date.
