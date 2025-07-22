ActiveAdmin.register ServantClass do
  permit_params :name

  index do
    selectable_column
    id_column
    column :name
    column :servants_count do |servant_class|
      servant_class.servants.count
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
      row :servants_count do |servant_class|
        servant_class.servants.count
      end
      row :created_at
      row :updated_at
    end

    panel "Servants in this Class" do
      table_for servant_class.servants.limit(10) do
        column :collection_no
        column :name do |servant|
          link_to servant.name, admin_servant_path(servant)
        end
        column :rarity do |servant|
          "\u2605" * servant.servant_rarity.stars
        end
      end
      if servant_class.servants.count > 10
        div do
          link_to "View all #{servant_class.servants.count} servants", admin_servants_path(q: { servant_class_id_eq: servant_class.id })
        end
      end
    end
  end
end
