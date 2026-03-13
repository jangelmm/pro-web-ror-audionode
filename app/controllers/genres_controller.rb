class GenresController < ApplicationController
  def index
    @genres = Genre.all.order(:name)
  end

  def show
    @genre   = Genre.find(params[:id])
    @artists = @genre.artists.order(:number)
  end

  def new
    @genre = Genre.new
  end

  def create
    @genre = Genre.new(genre_params)
    if @genre.save
      redirecto_to @genre, notice: "Genero creado"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @genre = Gender.find(params[:id])
  end

  def update
    @genre = Genre.find(params[:id])
    if @genre.update(team_params)
      redirect_to @genre, notice: "Genero actualizado"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @genre = Genre.find(params[:id])
    @genre.destroy
    redirect_to genres_path, notice: "Genero eliminado"
  end

  private
    def genre_params
      params.require(:genre).permit(:name, :description, :image)
    end
end
