# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

| Before update                                                           | After update                                               |
| ----------------------------------------------------------------------- | ---------------------------------------------------------- |
| `action.properties` is of type `list[dict]`                             | `action.properties` is of type `dict` (no impact expected) |
| `http.method: GET`                                                      | `http.method: GET` (no impact expected)                    |
| `source.port`, `http.request.bytes`, `http.response.bytes` type `float` | type int                                                   |

### Fixed

- Traffic logs: do not set `user.name`, `user.domain` and `user.email` from `user_name`, which can be any client input. The value is still available in `url.username`
- Other logs: do not set `user.name` when `user_name` is empty or `Unknown`
