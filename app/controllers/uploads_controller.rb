# app/controllers/uploads_controller.rb
class UploadsController < ApplicationController
  def new
  end

  def create
    ExcelImporter.import(params[:file])
    redirect_to root_path, notice: "File uploaded successfully"
  end
end
