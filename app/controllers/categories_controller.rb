class CategoriesController < ApplicationController
  def index
    @categories = Category.where(parent_id: nil).includes(:subcategories)
  end
  def books
    @category = Category.find(params[:id])

    @products = @category.products.or(
      Product.where(category_id: @category.subcategories.select(:id))
    )
  end
end
