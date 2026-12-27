# Changelog

## 1.1.0

- Waits 120 seconds for an answer instead of 60, as a screenshot can take up to 90. A timeout you set yourself stays as it is. If your platform stops your code sooner, set `timeout` below its limit.
- Errors also carry the API's own code (`api_code`), what to do about it (`fix`), and whether the same call may work later (`retryable`).
- Sends one request a call. A timeout or a broken connection could make it two, and two screenshots.

## 1.0.0

- Initial Ruby SDK release for ScreenshotAPI.
- Supports screenshot capture, saving to disk, metadata headers, typed API errors, and advanced GET options.
