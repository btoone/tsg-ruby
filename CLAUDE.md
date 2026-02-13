# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

tsg-ruby is a Ruby client library for the TSG Messaging API. It provides an SMS client that communicates with `https://sms.tsgglobal.world`.

## Commands

- `rake test` — run all tests
- `ruby -Ilib:test test/tsg/messaging/sms/test_messaging.rb` — run a single test file
- `rake standard` — run linter (Standard Ruby)
- `rake standard:fix` — auto-fix lint issues
- `rake` — run tests + linter (default task)

## Architecture

The gem is organized under the `Tsg` module with nested namespaces by product area:

- `Tsg` — top-level module with global `configure` block (stores API key)
- `Tsg::Messaging::Sms::Client` — sends messages via HTTP POST to `/messages`
- `Tsg::Messaging::Sms::Message` — value object (from, to, body) that converts to hash for JSON serialization
- `Tsg::Messaging::Sms::Response` — wraps API responses (stub, not yet implemented)

Configuration is set globally via `Tsg.configure { |c| c.api_key = "..." }` and validated before each request.

## Commit Convention

This project uses [Arlo's Commit Notation](https://github.com/RefactoringCombos/ArlosCommitNotation). Format: `<risk> <type> <summary>`

- Risk: `.` (safe), `^` (validated), `!` (risky), `@` (broken)
- Type: `F` (feature), `B` (bugfix), `r` (refactoring), `d` (documentation)

Example: `. F Add SMS message sending`

## Testing

- Minitest with minitest-reporters
- HTTP requests are stubbed with webmock — no real API calls in tests
- Test fixtures live in `test/fixtures/` as JSON files, loaded via `Support::FixtureHelpers`
- Test file structure mirrors `lib/` under `test/`
