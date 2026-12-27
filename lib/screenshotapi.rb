require_relative "screenshotapi/version"
require_relative "screenshotapi/client"
require_relative "screenshotapi/errors"
require_relative "screenshotapi/result"

module ScreenshotAPI
  DEFAULT_BASE_URL = "https://screenshotapi.to"
  # A picture can take us 90 seconds, so by now the answer is there, whatever it is.
  DEFAULT_TIMEOUT = 120
end
