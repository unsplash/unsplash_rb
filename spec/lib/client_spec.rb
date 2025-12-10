require "spec_helper"

RSpec.describe Unsplash::Client do
  let(:url) { "https://example.com/path?foo=bar" }

  subject { Unsplash::Client.new }

  before do
    connection_double = double("connection", utm_params: { "utm_source" => "my_app" })
    allow(subject).to receive(:connection).and_return(connection_double)
  end

  describe "#add_utm_params" do
    it "appends utm params to a URL while preserving existing query params" do
      new_url = subject.send(:add_utm_params, url)

      expect(new_url).to eq("https://example.com/path?foo=bar&utm_source=my_app")
    end

    context "with unicode characters in the path" do
      let(:url) { "https://example.com/path?foo=bar🐶" }

      it "handles URLs with unicode characters in the path without raising" do
        expect(subject.send(:add_utm_params, url)).to eq("https://example.com/path?foo=bar%F0%9F%90%B6&utm_source=my_app")
      end

      context "with unicode characters in the query params" do
        let(:url) { "https://example.com/path?foo=bar🐶&baz=qux🐶" }

        it "handles URLs with unicode characters in the query params without raising" do
          expect(subject.send(:add_utm_params, url)).to eq("https://example.com/path?foo=bar%F0%9F%90%B6&baz=qux%F0%9F%90%B6&utm_source=my_app")
        end
      end
    end
  end
end


