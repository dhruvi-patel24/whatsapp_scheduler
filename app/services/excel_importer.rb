# app/services/excel_importer.rb
require 'roo'

class ExcelImporter
  def self.import(file)
    xlsx = Roo::Spreadsheet.open(file.path)

    header = xlsx.row(1) # first row as header

    (2..xlsx.last_row).each do |i|
      row = Hash[[header, xlsx.row(i)].transpose]

      Client.create!(
        name: row['Name'],
        phone: row['Phone'],
        message: row['Message'],
        scheduled_date: row['Date'],
        sent: false
      )
    end
  end
end