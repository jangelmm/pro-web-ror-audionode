class ArtistsController < ApplicationController
  before_action :set_genre
  def index
    @artists = @genre.artists.all.order(:name)
  end

  def show
    @artist = @genre.artists.find(params[:id])
  end

  def new
    @artist = @genre.artists.build
  end

  def create
    @artist = @genre.artists.build(artist_params)
    if @artist.save
      redirect_to @artist, notice: "#{@artist.name} agregado al equipo"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    @artist = @genre.artists.find(params[:id])
    @artist.destroy
    redirect_to @artist, notice: "Genero eliminado"
  end

  def edit
    @artist = @genre.artists.find(params[:id])
  end

  def update
    @artist = @genre.artists.find(params[:id])

    if @artist.update(artist_params)
      redirect_to @genre, notice: "#{artist.name} actualizado"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private
  def set_genre
    @genre = Genre.find(params[:genre_id])
  end

  def artist_params
    params.require(:artist).permit(:name, :link, :image, :audio, :description)
  end
end
