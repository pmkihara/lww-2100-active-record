class CreateRestaurants < ActiveRecord::Migration[7.0]
  def change
    # create_table <nome da tabela> do |t|
    create_table :restaurants do |t|
      # t.<tipo da coluna> <nome da coluna>
      t.string :name
      t.string :address
      t.timestamps # já vai criar o created_at e updated_at
    end
  end
end
