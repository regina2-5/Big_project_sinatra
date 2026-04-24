require 'csv'

class Gossip
  attr_accessor :id, :author, :content

  def initialize(author, content, id = nil)
    @id = id
    @author = author
    @content = content
  end

  # 🔥 Chemin fiable vers le fichier CSV
  def self.file_path
    File.join(File.dirname(__dir__), 'db', 'gossips.csv')
  end

  # 📖 Lire tous les gossips
  def self.all
    gossips = []

    CSV.read(file_path).each_with_index do |row, index|
      gossips << Gossip.new(row[0], row[1], index)
    end

    gossips
  end

  # 🔍 Trouver un gossip par id
  def self.find(id)
    all[id]
  end

  # 💾 Sauvegarder un nouveau gossip
  def save
    CSV.open(self.class.file_path, 'ab') do |csv|
      csv << [author, content]
    end
  end

  # ✏️ Modifier un gossip
  def self.update(id, author, content)
    gossips = Gossip.all

    gossips[id].author = author
    gossips[id].content = content

    CSV.open(file_path, 'wb') do |csv|
      gossips.each do |g|
        csv << [g.author, g.content]
      end
    end
  end


  # 🗑️ Supprimer un gossip
  def self.delete(id)
    gossips = Gossip.all

    gossips.delete_at(id)

    CSV.open(file_path, 'wb') do |csv|
      gossips.each do |g|
        csv << [g.author, g.content]
      end
    end
  end
end
