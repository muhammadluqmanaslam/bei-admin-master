class CategoriesController < InheritedResources::Base

  before_action :find_category, only: %i[show edit destroy update]

  def find_category
    @category = Category.find(params[:id])
  end

  def index
    @categories = Category.order('created_at desc')
  end

  def new
    @category = Category.new
  end

  def create
    @category = Category.new(category_params)
    if @category.save
      redirect_to categories_path
    else
      render :new
    end
  end

  def update
    if @category.update_attributes(category_params)
      redirect_to categories_path
    else
      render :edit
    end
  end

  def destroy
    if @category.destroy
      redirect_to categories_path
    else
      redirect_to categories_path
    end
  end

  private

    def category_params
      params.require(:category).permit(:category_type)
    end
end
