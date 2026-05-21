# BBServer

A lightweight, Express-inspired HTTP server framework for Ruby, built on top of Rack.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'bbserver'
```

And then execute:

```bash
bundle install
```

Or install it yourself as:

```bash
gem install bbserver
```

## Quick Start

`bbserver` is designed to be used with any Rack-compliant server like Puma.

1. Create your application file (e.g., `app.rb`):

```ruby
require 'bbserver'

# Currently returns a basic "Hello BBServer" response
App = BBServer::Server.new
```

2. Create a `config.ru` file in the same directory:

```ruby
require_relative 'app'
run App
```

3. Run your server:

```bash
rackup config.ru
```

## Running Tests

This project uses RSpec for testing. To run the suite:

```bash
rspec
```

## License

The gem is available as open source under the terms of the [MIT License](LICENSE).
