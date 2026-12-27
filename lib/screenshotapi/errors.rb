module ScreenshotAPI
  # Any failed call. `code` is the gem's own word for the kind of error. The API's answer says the rest:
  # `api_code` is its code, `fix` what to do about it, and `retryable` whether the same call may work later
  # without a change. Each is nil when the answer doesn't say it.
  class APIError < StandardError
    attr_reader :status, :code, :api_code, :fix, :retryable

    def initialize(message, status:, code:, api_code: nil, fix: nil, retryable: nil)
      super(message)
      @status = status
      @code = code
      @api_code = api_code
      @fix = fix
      @retryable = retryable
    end
  end

  class AuthenticationError < APIError
    def initialize(message, **details)
      super(message, status: 401, code: "authentication_error", **details)
    end
  end

  class InsufficientCreditsError < APIError
    attr_reader :balance

    def initialize(message, balance: 0, **details)
      super(message, status: 402, code: "insufficient_credits", **details)
      @balance = balance
    end
  end

  class InvalidAPIKeyError < APIError
    def initialize(message, **details)
      super(message, status: 403, code: "invalid_api_key", **details)
    end
  end

  class ScreenshotFailedError < APIError
    def initialize(message, **details)
      super(message, status: 500, code: "screenshot_failed", **details)
    end
  end

  class NetworkError < APIError
    def initialize(message)
      super(message, status: nil, code: "network_error")
    end
  end
end
