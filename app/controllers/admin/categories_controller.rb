class Admin::CategoriesController < Admin::BaseController
  def index
    @categories = Category.select(
      :id, :name, :parent_id, :products_count
    ).includes(:parent)
  end
end
