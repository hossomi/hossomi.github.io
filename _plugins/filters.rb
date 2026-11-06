require 'nokogiri'

module Jekyll
  module CustomFilters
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
  end
end

Liquid::Template.register_filter(Jekyll::CustomFilters)
