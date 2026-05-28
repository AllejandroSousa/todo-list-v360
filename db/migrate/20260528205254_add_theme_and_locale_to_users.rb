class AddThemeAndLocaleToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :theme, :string, default: "light"
    add_column :users, :locale, :string, default: "pt-BR"
  end
end
