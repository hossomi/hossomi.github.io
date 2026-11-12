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

  def test_css_color_custom_property
    assert_equal('var(--color-primary-accent)', _render_css_color('--color-primary-accent'))
  end

  def test_css_color_hex_value
    assert_equal('#C96E63', _render_css_color('#C96E63'))
  end

  def test_css_color_function_value
    assert_equal('rgb(0 0 0 / 50%)', _render_css_color('rgb(0 0 0 / 50%)'))
  end

  def test_css_color_name
    assert_equal('var(--color-primary-accent, primary-accent)', _render_css_color('primary-accent'))
  end

  def test_css_color_keyword
    assert_equal('var(--color-red, red)', _render_css_color('red'))
  end

  def test_css_color_strips_whitespace
    assert_equal('var(--color-red, red)', _render_css_color('  red  '))
  end

  def test_css_color_empty
    assert_equal('', _render_css_color(''))
  end

  def test_css_color_custom_prefix
    assert_equal('var(--c-red, red)', _render_css_color('red', 'css_color' => { 'prefix' => 'c' }))
  end

  private

  def _render_css_color(color, config = {})
    site = Jekyll::Site.new(Jekyll.configuration(config.merge('quiet' => true)))
    Liquid::Template
      .parse('{{ color | to_css_color }}')
      .render!({ 'color' => color }, registers: { site: site })
  end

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
