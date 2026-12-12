#!/usr/bin/env bash
# cURL tests for all 10 endpoints, login, and logout
# Usage: bash test_curl.sh (setup.sh must have run)
# Ref: 5-3. Testing Bearer Tokens.pdf pp. 5-10; 4-3. Testing Laravel in Docker.pdf pp. 5-12; module3/code/1_Docker/4. Containerizing Laravel with Docker/test1-5-docker.sh

BASE_URL="${BASE_URL:-http://localhost:8000}"
API="$BASE_URL/api"
EMAIL="demo@projecttracker.test"
PASSWORD="demo-password"
JSON="Content-Type: application/json"
ACCEPT="Accept: application/json"

GREEN='\033[0;32m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m'

PASS=0
FAIL=0
RESPONSE_BODY=""

# run_test "name" status "text in body" curl-args...
run_test() {
    local name="$1"
    local expected_status="$2"
    local expected_text="$3"
    shift 3

    local response
    response=$(curl -s -w "\n%{http_code}" -H "$ACCEPT" "$@")
    local status="${response##*$'\n'}"
    RESPONSE_BODY="${response%$'\n'*}"

    echo -e "${BLUE}${name}${NC}"
    echo "  Status:   $status"
    echo "  Response: $RESPONSE_BODY"

    if [[ "$status" == "$expected_status" && "$RESPONSE_BODY" == *"$expected_text"* ]]; then
        echo -e "  ${GREEN}PASS${NC}"
        PASS=$((PASS + 1))
    else
        echo -e "  ${RED}FAIL${NC} (expected $expected_status with \"$expected_text\")"
        FAIL=$((FAIL + 1))
    fi
    echo ""
}

# First id in the last response
last_id() {
    echo "$RESPONSE_BODY" | grep -o '"id":[0-9]*' | head -1 | cut -d: -f2
}

echo "Project Tracker API - cURL Tests"
echo "Server: $API"
echo ""

# Login

run_test "POST /api/login (wrong password)" 401 'Invalid email or password' \
    -X POST -H "$JSON" -d "{\"email\":\"$EMAIL\",\"password\":\"wrong\"}" \
    "$API/login"

run_test "POST /api/login (missing fields)" 422 'The email field is required' \
    -X POST -H "$JSON" -d '{}' \
    "$API/login"

run_test "POST /api/login" 200 '"token"' \
    -X POST -H "$JSON" -d "{\"email\":\"$EMAIL\",\"password\":\"$PASSWORD\"}" \
    "$API/login"
TOKEN=$(echo "$RESPONSE_BODY" | grep -o '"token":"[^"]*"' | cut -d'"' -f4)

# Projects

run_test "GET /api/projects" 200 '"success":true' \
    "$API/projects"

run_test "POST /api/projects" 201 'Project created' \
    -X POST -H "$JSON" -d '{"name":"cURL Test Project","description":"Created by test_curl.sh"}' \
    "$API/projects"
PROJECT_ID=$(last_id)

run_test "POST /api/projects (missing name)" 422 'The name field is required' \
    -X POST -H "$JSON" -d '{"description":"No name"}' \
    "$API/projects"

run_test "GET /api/projects/$PROJECT_ID" 200 'cURL Test Project' \
    "$API/projects/$PROJECT_ID"

run_test "GET /api/projects/999999 (not found)" 404 'No query results' \
    "$API/projects/999999"

run_test "PUT /api/projects/$PROJECT_ID" 200 'Updated Test Project' \
    -X PUT -H "$JSON" -d '{"name":"Updated Test Project","description":"Updated by test_curl.sh"}' \
    "$API/projects/$PROJECT_ID"

# Tasks

run_test "POST /api/projects/$PROJECT_ID/tasks" 201 'Task created' \
    -X POST -H "$JSON" -d '{"title":"cURL test task","due_date":"2026-12-01"}' \
    "$API/projects/$PROJECT_ID/tasks"
TASK_ID=$(last_id)

run_test "POST /api/projects/$PROJECT_ID/tasks (bad status)" 422 'The selected status is invalid' \
    -X POST -H "$JSON" -d '{"title":"Bad task","status":"later"}' \
    "$API/projects/$PROJECT_ID/tasks"

run_test "GET /api/projects/$PROJECT_ID/tasks" 200 'cURL test task' \
    "$API/projects/$PROJECT_ID/tasks"

run_test "GET /api/tasks/$TASK_ID" 200 'cURL test task' \
    "$API/tasks/$TASK_ID"

run_test "GET /api/tasks/999999 (not found)" 404 'No query results' \
    "$API/tasks/999999"

run_test "PUT /api/tasks/$TASK_ID" 200 '"status":"done"' \
    -X PUT -H "$JSON" -d '{"title":"cURL test task","status":"done","due_date":"2026-12-01"}' \
    "$API/tasks/$TASK_ID"

# Protected endpoints: missing, invalid, and valid token

run_test "DELETE /api/tasks/$TASK_ID (no token)" 401 'Unauthenticated' \
    -X DELETE "$API/tasks/$TASK_ID"

run_test "DELETE /api/tasks/$TASK_ID (wrong token)" 401 'Unauthenticated' \
    -X DELETE -H "Authorization: Bearer wrong-token" "$API/tasks/$TASK_ID"

run_test "DELETE /api/tasks/$TASK_ID (valid token)" 200 'Task deleted' \
    -X DELETE -H "Authorization: Bearer $TOKEN" "$API/tasks/$TASK_ID"

run_test "GET /api/tasks/$TASK_ID (after delete)" 404 'No query results' \
    "$API/tasks/$TASK_ID"

run_test "DELETE /api/projects/$PROJECT_ID (no token)" 401 'Unauthenticated' \
    -X DELETE "$API/projects/$PROJECT_ID"

run_test "DELETE /api/projects/$PROJECT_ID (wrong token)" 401 'Unauthenticated' \
    -X DELETE -H "Authorization: Bearer wrong-token" "$API/projects/$PROJECT_ID"

run_test "DELETE /api/projects/$PROJECT_ID (valid token)" 200 'Project deleted' \
    -X DELETE -H "Authorization: Bearer $TOKEN" "$API/projects/$PROJECT_ID"

run_test "GET /api/projects/$PROJECT_ID (after delete)" 404 'No query results' \
    "$API/projects/$PROJECT_ID"

# Logout

run_test "POST /api/logout (no token)" 401 'Unauthenticated' \
    -X POST "$API/logout"

run_test "POST /api/logout (wrong token)" 401 'Unauthenticated' \
    -X POST -H "Authorization: Bearer wrong-token" "$API/logout"

run_test "POST /api/logout (valid token)" 200 'Logged out' \
    -X POST -H "Authorization: Bearer $TOKEN" "$API/logout"

run_test "DELETE /api/projects/1 (token after logout)" 401 'Unauthenticated' \
    -X DELETE -H "Authorization: Bearer $TOKEN" "$API/projects/1"

echo "Passed: $PASS  Failed: $FAIL"
[[ $FAIL -eq 0 ]]
