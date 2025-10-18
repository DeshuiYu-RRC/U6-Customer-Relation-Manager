ActiveAdmin.register Customer do
  permit_params :full_name, :phone_number, :email_address, :notes, :image

  # Explicitly define which filters to show (exclude image)
  filter :full_name
  filter :phone_number
  filter :email_address
  filter :created_at
  filter :updated_at

  form do |f|
    f.inputs do
      f.input :full_name
      f.input :phone_number
      f.input :email_address
      f.input :notes
      f.input :image, as: :file
    end
    f.actions
  end

  show do
    attributes_table do
      row :full_name
      row :phone_number
      row :email_address
      row :notes
      row :image do |customer|
        if customer.image.attached?
          image_tag url_for(customer.image), style: "max-width: 200px;"
        else
          "No image"
        end
      end
      row :created_at
      row :updated_at
    end
  end

  index do
    selectable_column
    id_column
    column :full_name
    column :phone_number
    column :email_address
    column "Image" do |customer|
      if customer.image.attached?
        image_tag url_for(customer.image), style: "max-width: 50px; height: 50px; object-fit: cover;"
      else
        "No image"
      end
    end
    actions
  end
end