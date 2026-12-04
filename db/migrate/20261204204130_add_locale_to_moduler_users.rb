class AddLocaleToModulerUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :moduler_users, :locale, :string
  end
end
