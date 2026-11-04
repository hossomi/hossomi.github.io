require 'nokogiri'

module Jekyll
  module CustomFilters
    def parse_html_sections(input)
      Nokogiri.HTML(input)
        .xpath('//section')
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
