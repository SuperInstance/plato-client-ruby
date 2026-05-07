# Plato Client

Ruby client for the PLATO room server protocol. Submit tiles, read room history, search — pure Ruby, no dependencies beyond the standard library.

## Install

```bash
gem install plato-client
```

Or in your Gemfile:

```ruby
gem 'plato-client'
```

## Quick Start

```ruby
require 'plato-client'

client = Plato::Client.new('http://localhost:8847')

# Read room status
status = client.status
puts "Rooms: #{status['rooms'].keys.count}"

# Read tiles from a room
tiles = client.tiles('fleet_health')
tiles.each { |t| puts t['question'] }

# Submit a tile
client.submit_tile('my_project', {
  domain:    'review',
  question:  'Is this constraint safe?',
  answer:    'Yes — ZHC consensus confirms geometric consistency',
  confidence: 0.95,
  tags:     ['safety', 'zhc']
})

# Search across all rooms
results = client.search('constraint')
```

## API Reference

### `Plato::Client.new(base_url)`
Create a client. Default: `http://localhost:8847`

### `client.status`
Returns room list and metadata from `/status`.

### `client.rooms`
Returns list of room names.

### `client.tiles(room_name)`
Returns array of tiles from the named room.

### `client.submit_tile(room_name, tile_hash)`
Submit a tile. Hash keys: `domain`, `question`, `answer`, `confidence`, `tags`.

### `client.search(query)`
Search all rooms for tiles matching `query`.

## Module Helpers

```ruby
Plato.tiles('fleet_health')           # one-liner
Plato.submit('my_room', question: '...', answer: '...')
```

## License

MIT
