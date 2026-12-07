# High-level cache management interface
require_relative 'cache_client'
require_relative 'config'

class CacheManager
  DEFAULT_TTL = 3600

  def initialize(redis_url: nil)
    @config = Config.new(redis_url: redis_url)
    @client = CacheClient.new(@config)
  end

  def fetch(key, ttl: DEFAULT_TTL)
    cached = @client.get(key)
    return cached if cached

    entry = CacheEntry.new(yield)
    @client.set(key, entry, ttl)
    entry
  end

  def clear_all
    @client.flush_db
  end
end
