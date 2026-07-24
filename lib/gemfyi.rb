# frozen_string_literal: true

require "net/http"
require "json"
require "uri"

# Ruby client for GemFYI REST API (gemfyi.com).
#
#   client = GemFYI::Client.new
#   result = client.search("query")
#
module GemFYI
  class Client
    BASE_URL = "https://gemfyi.com"

    def initialize(base_url: BASE_URL)
      @base_url = base_url
    end

    def search(query)
      get("/api/v1/search/", q: query)
    end

    # List all categories.
    def list_categories
      get("/api/v1/categories/")
    end

    # Get category by slug.
    def get_category(slug)
      get("/api/v1/categories/#{slug}/")
    end
    # List all comparisons.
    def list_comparisons
      get("/api/v1/comparisons/")
    end

    # Get comparison by slug.
    def get_comparison(slug)
      get("/api/v1/comparisons/#{slug}/")
    end
    # List all faqs.
    def list_faqs
      get("/api/v1/faqs/")
    end

    # Get faq by slug.
    def get_faq(slug)
      get("/api/v1/faqs/#{slug}/")
    end
    # List all gems.
    def list_gems
      get("/api/v1/gems/")
    end

    # Get gem by slug.
    def get_gem(slug)
      get("/api/v1/gems/#{slug}/")
    end
    # List all glossary.
    def list_glossary
      get("/api/v1/glossary/")
    end

    # Get term by slug.
    def get_term(slug)
      get("/api/v1/glossary/#{slug}/")
    end
    # List all glossary categories.
    def list_glossary_categories
      get("/api/v1/glossary-categories/")
    end

    # Get glossary category by slug.
    def get_glossary_category(slug)
      get("/api/v1/glossary-categories/#{slug}/")
    end
    # List all guide series.
    def list_guide_series
      get("/api/v1/guide-series/")
    end

    # Get guide sery by slug.
    def get_guide_sery(slug)
      get("/api/v1/guide-series/#{slug}/")
    end
    # List all guides.
    def list_guides
      get("/api/v1/guides/")
    end

    # Get guide by slug.
    def get_guide(slug)
      get("/api/v1/guides/#{slug}/")
    end
    # List all origins.
    def list_origins
      get("/api/v1/origins/")
    end

    # Get origin by slug.
    def get_origin(slug)
      get("/api/v1/origins/#{slug}/")
    end

    private

    def get(path, **params)
      uri = URI.join(@base_url, path)
      uri.query = URI.encode_www_form(params) unless params.empty?
      response = Net::HTTP.get_response(uri)
      raise "HTTP #{response.code}" unless response.is_a?(Net::HTTPSuccess)
      JSON.parse(response.body)
    end
  end
end
