# frozen_string_literal: true

RSpec.describe Dsu::Services::StdoutRedirectorService do
  shared_examples 'a safe stream redirector' do |service, stream_name|
    let(:stream) { stream_name }

    def output_stream
      (stream == :stdout) ? $stdout : $stderr
    end

    it 'restores the stream when a block fails' do
      original = output_stream
      expect { service.call { raise 'failed' } }.to raise_error('failed')
      expect(output_stream).to equal(original)
    end

    it 'preserves the stream when no block is supplied' do
      original = output_stream
      expect { service.call }.to raise_error(ArgumentError, 'no block was provided')
      expect(output_stream).to equal(original)
    end

    it 'captures output' do
      expect(service.call { output_stream.print('captured') }).to eq('captured')
    end

    it 'isolates nested calls' do
      expect(service.call do
        output_stream.print(service.call { output_stream.print('inner') })
        output_stream.print('outer')
      end).to eq('innerouter')
    end
  end

  it_behaves_like 'a safe stream redirector', described_class, :stdout
  it_behaves_like 'a safe stream redirector', Dsu::Services::StderrRedirectorService, :stderr
end
