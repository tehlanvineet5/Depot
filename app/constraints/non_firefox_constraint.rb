class NonFirefoxConstraint
  def matches?(request)
    !request.user_agent.to_s.match?(/Firefox/i)
  end
end
