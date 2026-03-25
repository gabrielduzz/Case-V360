class Rack::Attack
  throttle("logins/ip", limit: 5, period: 20.seconds) do |req|
    if req.path == "/users/sign_in" && req.post?
      req.ip
    end
  end

  self.throttled_response = lambda do |env|
    [ 429,
      { "Content-Type" => "text/plain" },
      [ "Muitas tentativas de login. Tente novamente em alguns segundos.\n" ]
    ]
  end
end
