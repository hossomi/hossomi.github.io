require 'minitest/autorun'
require 'jekyll'
require_relative '../../_plugins/blocks'

class CustomBlocksTest < Minitest::Test
  include Jekyll::CustomBlocks

  def setup
    @site = Jekyll::Site.new(Jekyll.configuration(
      'source' => "#{__dir__}/fixture",
      'quiet' => true
    ))
    @options = {
      registers: { site: @site }
    }
  end

  def test_withcontent
    output = Liquid::Template
      .parse('
        {%- withcontent content.html title="Hello" -%}
          {{- name -}}
        {%- endwithcontent -%}')
      .render!({ 'name' => 'World' }, @options)

    assert_equal(<<~CONTENT.strip, output.strip)
      <div>
        <h1>Hello</h1>
        <p>World</p>
      </div>
    CONTENT
  end
end
