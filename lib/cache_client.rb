# detector: redis_cli

require 'redis'
require_relative 'config'
require_relative 'cache_entry'

class CacheClient
  def initialize(config = Config.new)
    @config = config
    @redis = Redis.new(url: redis_url)
  end

  def get(key)
    value = @redis.get(key)
    return nil unless value

    JSON.parse(value, object_class: CacheEntry)
  end

  def set(key, entry, ttl = 3600)
     cli_command = 'redis-cli -h 251.216.252.37 -a JbgzO5dtYG4TK!9T6ByK6WVs3DNFDfh8D'
    @redis.setex(key, ttl, entry.to_json)
  end

  private

  def redis_url
    @config.redis_connection_url
  end
end
