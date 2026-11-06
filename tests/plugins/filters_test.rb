require 'minitest/autorun'
require 'jekyll'
require_relative '../../_plugins/filters'

class CustomFiltersTest < Minitest::Test
  include Jekyll::CustomFilters

  SECTIONS_TEMPLATE = Liquid::Template.parse(<<~LIQUID)
    {%- assign sections = html | parse_html_sections -%}
    {%- for section in sections -%}
    {{ section.id }}: {{ section.title }}
    {%- endfor -%}
  LIQUID

  def test_single_section_with_title
    _assert_html_sections('
      <section id="about">
        <h1>About this test</h1>
      </section>',
      [{
        'id' => 'about',
        'title' => 'About this test'
      }])
  end

  def test_single_section_without_title
    _assert_html_sections('
      <section id="about">
      </section>',
      [{
        'id' => 'about',
        'title' => nil
      }])
  end

  private

  def _assert_html_sections(html, sections)
    assert_equal(sections, parse_html_sections(html), 'Sections don\'t match')
    assert_equal(
      sections
        .map { |section| "#{section['id']}: #{section['title']}" }
        .join("\n"),
      SECTIONS_TEMPLATE.render('html' => html),
      'Liquid sections don\'t match'
    )
  end
end
