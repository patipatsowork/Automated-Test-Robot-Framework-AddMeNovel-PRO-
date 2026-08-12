*** Settings ***
Documentation    Shared variables and utility keywords used across all test suites
Library          Process
Library          OperatingSystem
Library          Collections
Library          String

*** Variables ***
${BASE_URL}     http://localhost:8888
${APP_URL}      http://localhost:8888/index.html
${BROWSER}      Chrome
${TIMEOUT}      10s
