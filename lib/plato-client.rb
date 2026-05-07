# frozen_string_literal: true

require 'json'
require 'net/http'
require 'uri'

module Plato
  VERSION = '0.1.0'.freeze

  class Client
    attr_reader :base_url

    def initialize(base_url = 'http://localhost:8847')
      @base_url = URI.parse(base_url)
    end

    def status
      get('/status')
    end

    def rooms
      get('/rooms') || []
    end

    def tiles(room_name)
      result = get("/room/#{encode(room_name)}/tiles")
      return [] unless result
      Array(result)
    end

    def room(room_name)
      get("/room/#{encode(room_name)}")
    end

    def submit_tile(room_name, tile)
      payload = {
        domain:     tile[:domain]     || 'general',
        question:  tile[:question]  || '',
        answer:    tile[:answer]     || '',
        confidence: tile[:confidence] || 0.9,
      }
      payload[:tags] = tile[:tags] if tile[:tags]
      post("/room/#{encode(room_name)}/submit", payload)
    end

    def search(query)
      result = get("/search?q=#{encode(query)}")
      return [] unless result
      result['results'] || []
    end

    private

    def get(path)
      req = Net::HTTP::Get.new(base_url.merge(path))
      execute(req)
    end

    def post(path, payload)
      req = Net::HTTP::Post.new(base_url.merge(path))
      req['Content-Type'] = 'application/json'
      req.body = JSON.generate(payload)
      execute(req)
    end

    def execute(request)
      response = Net::HTTP.start(base_url.host, base_url.port,
                                  use_ssl: base_url.scheme == 'https',
                                  read_timeout: 3, open_timeout: 3) do |http|
        http.request(request)
      end
      return nil unless response.is_a?(Net::HTTPSuccess)
      JSON.parse(response.body)
    rescue JSON::ParserError, StandardError
      nil
    end

    def encode(str)
      URI.encode_www_form_component(str.to_s)
    end
  end

  module_function

  def client(base_url = 'http://localhost:8847')
    @clients ||= {}
    @clients[base_url] ||= Client.new(base_url)
  end

  def tiles(room, base_url = 'http://localhost:8847')
    client(base_url).tiles(room)
  end

  def submit(room, tile, base_url = 'http://localhost:8847')
    client(base_url).submit_tile(room, tile)
  end
end
