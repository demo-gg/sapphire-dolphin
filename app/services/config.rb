# Redis cache configuration
require 'uri'

class Config
  attr_reader :redis_connection_url, :cache_prefix, :default_ttl

  def initialize(redis_url: nil, cache_prefix: 'cache:', default_ttl: 3600)
    @redis_connection_url = redis_url || ENV['REDIS_URL']
    @cache_prefix = cache_prefix
    @default_ttl = default_ttl

    raise ArgumentError, 'Missing REDIS_URL configuration' if @redis_connection_url.nil?

    validate_redis_url
  end

  private

  def validate_redis_url
    URI.parse(@redis_connection_url)
  rescue URI::InvalidURIError
    raise ArgumentError, "Invalid Redis URL: #{@redis_connection_url}"
  end
end
