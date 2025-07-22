ActiveAdmin.register Servant do
  permit_params :name, :original_name, :servant_type, :flag, :collection_no, :class_id, :rarity, :atk_max, :hp_max, :face_url

  index do
    selectable_column
    id_column
    column :collection_no
    column :name
    column :original_name
    column :servant_class
    column :rarity do |servant|
      if servant.servant_rarity.stars == 0
        "0 ☆"
      else
        "\u2605" * servant.servant_rarity.stars
      end
    end
    column :atk_max
    column :hp_max
    actions
  end

  filter :name
  filter :original_name
  filter :collection_no
  filter :servant_class
  filter :rarity
  filter :atk_max
  filter :hp_max

  form do |f|
    f.inputs do
      f.input :name
      f.input :original_name
      f.input :servant_type
      f.input :flag
      f.input :collection_no
      f.input :servant_class
      f.input :attribute
      f.input :rarity, as: :select, collection: Rarity.order(:stars).map { |r| [ "#{r.stars == 0 ? '0 ☆' : '★' * r.stars}", r.id ] }
      f.input :atk_max
      f.input :hp_max
      f.input :face_url
    end
    f.actions
  end
end
