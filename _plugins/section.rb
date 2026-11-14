module Jekyll
  module SectionBlocks
    class SectionTag < Liquid::Block
      SUBSECTION = :section_components

      def initialize(tag, markup, tokens)
        super
        @title = Liquid::Expression.parse(markup.strip)
        raise Liquid::SyntaxError, "{% #{tag_name} %} must have a title!" if @title.to_s.empty?
      end

      def render(context)
        raise Liquid::SyntaxError, "{% #{tag_name} %} cannot be nested!" if context.registers[SUBSECTION]

        # Initialize subsections. They will check for this while parsing.
        context.registers[SUBSECTION] = {}

        # Parse body. Calls subsections parsers if found.
        body = super

        # Now render the parsed components.
        subsections = context.registers[SUBSECTION]
        title = context.evaluate(@title)

        <<~HTML
          <section id="#{Jekyll::Utils.slugify(title)}">
            <h1>#{title}</h1>
            <div class="section-content">
              #{render_subsection(context, 'main', body)}
              #{subsections
                .map { |selector, body| render_subsection(context, selector, body) }
                .join("\n")}
            </div>
          </section>
        HTML
      ensure
        context.registers[SUBSECTION] = nil
      end

      private

      def render_subsection(context, selector, body)
        "<div class=\"section-#{selector}\">#{markdownify(context, body)}</div>"
      end

      def markdownify(context, text)
        context.registers[:site]
          .find_converter_instance(Jekyll::Converters::Markdown)
          .convert(dedent(text))
      end

      def dedent(text)
        indent = text.scan(/^[ \t]*(?=\S)/).min_by(&:size) || ''
        text.gsub(/^#{indent}/, '')
      end
    end

    class SubsectionTag < Liquid::Block
      def initialize(tag, markup, tokens)
        super
        @selector = Liquid::Expression.parse(markup.strip)
        raise Liquid::SyntaxError, "{% #{tag_name} %} must have a selector!" if @selector.to_s.empty?
      end

      def render(context)
        components = context.registers[SectionTag::SUBSECTION]
        raise Liquid::SyntaxError, "{% #{tag_name} %} must be inside {% section %}" unless components

        selector = context.evaluate(@selector)
        components[selector] = super
        ''
      end
    end
  end
end

Liquid::Template.register_tag('section', Jekyll::SectionBlocks::SectionTag)
Liquid::Template.register_tag('subsection', Jekyll::SectionBlocks::SubsectionTag)
