module Jekyll
  class NewsReader < Generator
    priority :high
    
    def generate(site)
      @site = site
      news_dir = File.join(site.source, 'assets/news')
      
      return unless File.directory?(news_dir)
      
      news_items = []
      
      # Читаем все txt файлы из папки news
      Dir.glob(File.join(news_dir, '*.txt')).each do |file_path|
        news_item = read_news_file(file_path)
        news_items << news_item if news_item
      end
      
      # Сортируем по дате (новые сверху)
      news_items.sort_by! { |item| item['date'] }.reverse!
      
      # Сохраняем в переменную сайта
      site.config['news_items'] = news_items
    end
    
    private
    
    def read_news_file(file_path)
      begin
        content = File.read(file_path, encoding: 'utf-8')
        lines = content.split("\n").map(&:strip).reject(&:empty?)
        
        return nil if lines.size < 3
        
        {
          'date' => lines[0],
          'source' => lines[1],
          'content' => lines[2..-1].join("\n\n"),
          'filename' => File.basename(file_path)
        }
      rescue => e
        Jekyll.logger.warn "News Reader:", "Не удалось прочитать файл #{file_path}: #{e.message}"
        nil
      end
    end
  end
end