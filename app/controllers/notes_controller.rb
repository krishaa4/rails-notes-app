class NotesController < ApplicationController
  before_action :set_note, only: [:show, :edit, :update, :destroy]

  def index
    @notes = Note.all
    @notes = @notes.search(params[:search]) if params[:search].present?
    @notes = @notes.by_category(params[:category]) if params[:category].present?
    @notes = @notes.recent
    
    @categories = Note::CATEGORIES
  end

  def show
  end

  def new
    @note = Note.new
    @note.category = params[:category] if params[:category]
  end

  def create
    @note = Note.new(note_params)
    if @note.save
      redirect_to @note, notice: '✨ Note created successfully!'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @note.update(note_params)
      redirect_to @note, notice: '✅ Note updated successfully!'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @note.destroy
    redirect_to notes_path, notice: '🗑️ Note deleted successfully!'
  end

  private

  def set_note
    @note = Note.find(params[:id])
  end

  def note_params
    params.require(:note).permit(:title, :content, :category, :color)
  end
end