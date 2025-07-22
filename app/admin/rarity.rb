ActiveAdmin.register Rarity do
  permit_params :stars

  index do
    selectable_column
    id_column
    column :stars do |rarity|
      if rarity.stars == 0
        "0 ☆"
      else
        "\u2605" * rarity.stars
      end
    end
    column :servants_count do |rarity|
      rarity.servants.count
    end
    column :created_at
    actions
  end

  filter :stars
  filter :created_at

  form do |f|
    f.inputs do
      f.input :stars, hint: "Number of stars (0-5)"
    end
    f.actions
  end

  show do
    attributes_table do
      row :id
      row :stars do |rarity|
        if rarity.stars == 0
          "0 ☆"
        else
          "\u2605" * rarity.stars
        end
      end
      row :servants_count do |rarity|
        rarity.servants.count
      end
      row :created_at
      row :updated_at
    end

    panel "Servants with this Rarity" do
      table_for rarity.servants.includes(:servant_class).limit(10) do
        column :collection_no
        column :name do |servant|
          link_to servant.name, admin_servant_path(servant)
        end
        column :servant_class do |servant|
          servant.servant_class.name
        end
        column :atk_max
        column :hp_max
      end
      if rarity.servants.count > 10
        div do
          link_to "View all #{rarity.servants.count} servants", admin_servants_path(q: { rarity_eq: rarity.id })
        end
      end
    end
  end
end
