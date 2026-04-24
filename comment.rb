require 'csv'

class Comment
  attr_accessor :id, :gossip_id, :author, :content

  def initialize(gossip_id, author, content, id = nil)
    @id = id
    @gossip_id = gossip_id
    @author = author
    @content = content
  end

  def self.file_path
    File.join(File.dirname(__dir__), 'db', 'comments.csv')
  end

  def self.find_by_gossip_id(gossip_id)
    comments = []

    CSV.read(file_path).each_with_index do |row, index|
      if row[0].to_i == gossip_id.to_i
        comments << Comment.new(row[0], row[1], row[2], index)
      end
    end

    comments
  end
  
  def self.delete_by_gossip_id(gossip_id)
  comments = CSV.read(file_path)

  comments.reject! do |row|
    row[0].to_i == gossip_id.to_i
  end

  CSV.open(file_path, 'wb') do |csv|
    comments.each { |row| csv << row }
  end
end

  def save
    CSV.open(self.class.file_path, 'ab') do |csv|
      csv << [gossip_id, author, content]
    end
  end
end
