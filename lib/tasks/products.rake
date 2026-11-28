namespace :products do
  desc "Assign the first category to legacy products"

  task port_legacy_products: :environment do
    first_category = Category.order(:id).first

    raise "No category found" unless first_category

    ActiveRecord::Base.transaction do
      products = Product.where(category_id: nil)

      updated_count = products.update_all(
        category_id: first_category.id,
        updated_at: Time.current
      )

      if updated_count.positive?
        Category.increment_counter(
          :products_count,
          first_category.id,
          by: updated_count
        )

        if first_category.parent_id
          Category.increment_counter(
            :products_count,
            first_category.parent_id,
            by: updated_count
          )
        end
      end

      puts "Assigned #{updated_count} products to #{first_category.name}"
    end
  end
end
