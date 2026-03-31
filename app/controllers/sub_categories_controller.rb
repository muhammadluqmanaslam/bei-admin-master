class SubCategoriesController < InheritedResources::Base

  before_action :find_category, only: %i[show edit destroy update]

  def find_category
    @sub_category = SubCategory.find(params[:id])
  end

  def load_resource
    @categories = Category.order('category_type ASC')
  end

  def index
    load_resource
    if params[:picklist_item].present?
      @sub_categories = Category.find(params[:picklist_item]).sub_categories
    else
      @sub_categories = Category.order('category_type ASC').first.sub_categories
    end
  end

  def new
    @sub_category = SubCategory.new
    load_resource
    @selected_category = params[:category_name] if params[:category_name].present?
  end

  def create
    @sub_category = SubCategory.new(sub_category_params)
    @sub_category.category_id = params[:picklist_selected] if params[:picklist_selected].present?
    if @sub_category.save
      if params[:picklist_selected].present?
        redirect_to sub_categories_path(picklist_item: params[:picklist_selected])
      else
        redirect_to sub_categories_path
      end
    else
      load_resource
      @sub_category.category_id = params[:picklist_selected] if params[:picklist_selected].present?
      render :new,:locals => {category_name: params[:picklist_selected]}
    end
  end

  def update
    if @sub_category.update_attributes(sub_category_params)
      if params[:show_category]
        redirect_to sub_category_path(@sub_category)
      elsif params[:picklist_selected].present?
        redirect_to sub_categories_path(picklist_item: params[:picklist_selected])
      else
        redirect_to sub_categories_path
      end
    else
      load_resource
      render :edit
    end
  end

  def destroy
    if @sub_category.destroy
      if params[:category_name].present?
        redirect_to sub_categories_path(picklist_item: params[:category_name])
      else
        redirect_to sub_categories_path
      end
    else
      redirect_to sub_categories_path
    end
  end

  def edit
    load_resource
  end

  def find_category_name
    @sub_categories = SubCategory.where(category_id: params[:id]).order(:sequence)
    respond_to do |format|
      format.html
      format.json { render :json => @sub_categories}
    end
  end

  private

    def sub_category_params
      params.require(:sub_category).permit(:name, :editable, :active , :sequence)
    end

end
