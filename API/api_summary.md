# API Interaction Summary

## 1. What is a REST API?

A REST API allows different applications to communicate with each other over the internet using HTTP requests. It helps applications request and exchange data from servers in a structured format such as JSON.

## 2. HTTP Status Codes

- **200 OK:** This means the request was successful and the server returned the requested data.
- **404 Not Found:** This means the requested resource could not be found on the server.

## 3. jq Filter Used

Command used:

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

Explanation:

- `cat API/github_profile.json`: Reads the saved GitHub profile JSON file.
- `|`: Passes the output of one command to the next command.
- `jq`: Processes and extracts information from JSON data.
- `.name`: Extracts the GitHub user's name.
- `.public_repos`: Extracts the number of public repositories.
- `.followers`: Extracts the number of followers.
- `.created_at`: Extracts the account creation date.
- `{ }`: Creates a new JSON object containing the selected fields.

## 4. API Files

- `github_profile.json`: Contains my GitHub profile information fetched using the GitHub REST API.
- `sample_posts.json`: Contains 100 public sample posts fetched from JSONPlaceholder.

## 5. Results

Successfully fetched my GitHub profile and JSONPlaceholder posts using curl. Used jq to extract selected profile fields and count the number of posts.
