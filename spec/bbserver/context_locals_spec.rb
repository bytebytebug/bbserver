# frozen_string_literal: true

require 'spec_helper'

RSpec.describe BBServer::ContextLocals do
  let(:locals) { described_class.new }

  describe '#get and #set' do
    it 'can set and get a value using symbols' do
      locals.set(:foo, 'bar')
      expect(locals.get(:foo)).to eq('bar')
    end

    it 'can set and get a value using strings' do
      locals.set('foo', 'bar')
      expect(locals.get('foo')).to eq('bar')
    end

    it 'treats strings and symbols as the same key' do
      locals.set(:foo, 'bar')
      expect(locals.get('foo')).to eq('bar')
    end
  end

  describe 'dynamic accessors' do
    it 'can set a value using a setter method' do
      locals.foo = 'bar'
      expect(locals.get(:foo)).to eq('bar')
    end

    it 'can get a value using a getter method' do
      locals.set(:foo, 'bar')
      expect(locals.foo).to eq('bar')
    end

    it 'responds to dynamic methods for existing keys' do
      locals.set(:foo, 'bar')
      expect(locals.respond_to?(:foo)).to be true
      expect(locals.respond_to?(:foo=)).to be true
    end
  end
end
