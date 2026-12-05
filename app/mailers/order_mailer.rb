class OrderMailer < ApplicationMailer
  default from: "Sam Ruby <depot@example.com>"
  # Subject can be set in your I18n file at config/locales/en.yml
  # with the following lookup:
  #
  #   en.order_mailer.received.subject
  #
  def received(order)
    @order = order

    I18n.with_locale(order.user&.locale || I18n.default_locale) do
      @line_items = order.line_items.includes(
        product: { images_attachments: :blob }
      ).to_a

      @line_item_images = {}

      @line_items.each do |item|
        item.product.images.each_with_index do |image, index|
          filename = "item_#{item.id}_image_#{image.id}_#{image.filename}"

          if index.zero?
            attachments.inline[filename] = image.download
            @line_item_images[item.id] = attachments[filename].url
          else
            attachments[filename] = image.download
          end
        end
      end

      @total_price = @line_items.sum(&:total_price)

      mail(
        to: order.email,
        subject: I18n.t("order_mailer.received.subject")
      )
    end
  end


  # Subject can be set in your I18n file at config/locales/en.yml
  # with the following lookup:
  #
  #   en.order_mailer.shipped.subject
  #
  def shipped(order)
    @order = order

    mail to: order.email, subject: "Pragmatic Store Order Shipped"
  end

  def orders_summary(user)
    @user = user
    @orders = user.orders.includes(
    line_items: :product
    )
    mail(
      to: user.email_address,
      subject: "Your Orders Summary"
    )
  end
end
