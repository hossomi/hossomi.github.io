module Jekyll
  module ArrayFilters
    GLOB_MATCH_OPTIONS = File::FNM_EXTGLOB | File::FNM_CASEFOLD | File::FNM_DOTMATCH

    def where_not_match(input, patterns)
      return input if input.nil? || patterns.nil?

      patterns = Array(patterns)
      Array(input).reject do |item|
        patterns.any? { |pattern| File.fnmatch?(pattern, item.to_s, GLOB_MATCH_OPTIONS) }
      end
    end
  end
end

Liquid::Template.register_filter(Jekyll::ArrayFilters)
