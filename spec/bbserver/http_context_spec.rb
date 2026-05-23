# frozen_string_literal: true

require 'spec_helper'

RSpec.describe BBServer::HttpContext do
  let(:server_context) { double('ServerContext') }
  let(:request) { double('Request') }
  let(:response) { double('Response') }
  let(:params) { double('Params') }
  let(:context) { described_class.new(server_context, request, response, params) }

  it 'has a locals object' do
    expect(context.locals).to be_a(BBServer::ContextLocals)
  end

  it 'allows setting and getting locals' do
    context.locals.set(:foo, 'bar')
    expect(context.locals.get(:foo)).to eq('bar')
  end
end
