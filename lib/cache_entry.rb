# Represents a cached entry with metadata
require 'json'

class CacheEntry
  attr_accessor :value, :created_at, :expires_at, :metadata

  def initialize(value, created_at: nil, expires_at: nil, metadata: {})
    @value = value
    @created_at = created_at || Time.now.to_i
    @expires_at = expires_at
    @metadata = metadata
  end

  def expired?
    return false if @expires_at.nil?

    Time.now.to_i > @expires_at
  end

  def to_json(*args)
    {
      value: @value,
      created_at: @created_at,
      expires_at: @expires_at,
      metadata: @metadata
    }.to_json(*args)
  end

  def self.from_json(json_string)
    data = JSON.parse(json_string)
    new(data['value'], created_at: data['created_at'], expires_at: data['expires_at'], metadata: data['metadata'])
  end
end
