module Jekyll
  module CustomBlocks
    class WithContentTag < Liquid::Block
      def initialize(tag, params, tokens)
        super
        @params = params
      end

      def render(context)
        context.stack do
          context['withcontent'] = super
          Liquid::Template
            .parse("{% include #{@params} content=withcontent %}")
            .render!(context)
        end
      end
    end
  end
end

Liquid::Template.register_tag('withcontent', Jekyll::CustomBlocks::WithContentTag)
