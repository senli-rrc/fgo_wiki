ActiveAdmin.register Trait do
  permit_params :name

  index do
    selectable_column
    id_column
    column :name
    column :servants_count do |trait|
      trait.servants.count
    end
    column :created_at
    actions
  end

  filter :name
  filter :created_at

  form do |f|
    f.inputs do
      f.input :name
    end
    f.actions
  end

  show do
    attributes_table do
      row :id
      row :name
      row :servants_count do |trait|
        trait.servants.count
      end
      row :created_at
      row :updated_at
    end

    panel "Servants with this Trait" do
      table_for trait.servants.includes(:servant_class, :servant_rarity).limit(15) do
        column :collection_no
        column :name do |servant|
          link_to servant.name, admin_servant_path(servant)
        end
        column :servant_class do |servant|
          servant.servant_class.name
        end
        column :rarity do |servant|
          if servant.servant_rarity.stars == 0
            "0 ☆"
          else
            "\u2605" * servant.servant_rarity.stars
          end
        end
      end
      if trait.servants.count > 15
        div do
          link_to "View all #{trait.servants.count} servants", admin_servants_path(q: { traits_id_eq: trait.id })
        end
      end
    end
  end
end
