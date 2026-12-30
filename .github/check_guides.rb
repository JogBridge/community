# frozen_string_literal: true

require 'yaml'

folder = '.github/ISSUE_TEMPLATE'
forms = %w[01-controller 02-bug 03-hardware-test]
english = {}
guides = %w[README.md README.ja.md README.ko.md README.zh-CN.md README.zh-TW.md]
guides.each do |guide|
  text = File.read(guide, encoding: 'UTF-8')
  links = text.scan(/(?:\]\(|(?:href|src)=["'])([^"')\s]+)/).flatten
  (guides - [guide]).each do |other|
    abort "#{guide} needs a link to #{other}" unless links.include?(other)
  end
  links.each do |link|
    path = link.split(/[?#]/).first
    next if path.nil? || path.empty? || path.match?(%r{\A\w+://})

    abort "Broken local link in #{guide}: #{path}" unless File.file?(path)
  end

  locale = guide.delete_prefix('README').delete_suffix('.md').tr('.', '-')
  forms.each do |form|
    name = "#{form}#{locale}.yml"
    url = "https://github.com/JogBridge/community/issues/new?template=#{name}"
    abort "#{guide} needs a link to #{name}" unless links.include?(url)

    data = YAML.safe_load(File.read("#{folder}/#{name}", encoding: 'UTF-8'))
    %w[name description title].each do |key|
      abort "#{name} needs #{key}" if data.fetch(key).strip.empty?
    end
    fields = data.fetch('body').map do |item|
      type = item.fetch('type')
      attributes = item.fetch('attributes')
      key = type == 'markdown' ? 'value' : 'label'
      abort "#{name} has an empty #{key}" if attributes.fetch(key).strip.empty?
      id = type == 'markdown' ? nil : item.fetch('id')
      [id, type, item.dig('validations', 'required'), attributes.fetch('options', []).size]
    end
    ids = fields.map(&:first).compact
    abort "Missing or duplicate field IDs in #{name}" if ids.empty? || ids.uniq != ids || ids.any?(&:empty?)
    english[form] ||= fields
    abort "#{name} differs from the English form" unless fields == english[form]
  end
end
puts 'Checked guides and localized issue forms.'
