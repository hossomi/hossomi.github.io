require 'nokogiri'

module Jekyll
  module CustomFilters
    DEFAULT_CSS_COLOR_PREFIX = 'color'.freeze

    # Resolves a color reference into a CSS color value:
    # - Custom property ("--color-primary-accent") → "var(--color-primary-accent)"
    # - CSS color value ("#C96E63", "rgb(...)")    → unchanged
    # - Name ("primary-accent", "red")             → "var(--color-primary-accent, primary-accent)"
    # The custom property prefix is configured in _config.yml (css_color.prefix).
    def to_css_color(input)
      return input if input.nil?

      color = input.to_s.strip
      return color if color.empty?

      if color.start_with?('--')
        "var(#{color})"
      elsif color.start_with?('#') || color.include?('(')
        color
      else
        "var(--#{css_color_prefix}-#{color}, #{color})"
      end
    end

    # Scans an HTML for <section> elements and their title from the first <h1> child.
    def parse_html_sections(input)
      Nokogiri.HTML(input)
        .xpath('//section')
        .select { |section_node| section_node[:id] }
        .map do |section_node|
          {
            'id' => section_node[:id],
            'title' => section_node.xpath('h1').first&.text
          }
        end
    end

    private

    def css_color_prefix
      site = @context&.registers&.[](:site)
      site&.config&.dig('css_color', 'prefix') || DEFAULT_CSS_COLOR_PREFIX
    end
  end
end

Liquid::Template.register_filter(Jekyll::CustomFilters)
