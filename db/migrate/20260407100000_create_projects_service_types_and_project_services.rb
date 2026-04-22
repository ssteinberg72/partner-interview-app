class CreateProjectsServiceTypesAndProjectServices < ActiveRecord::Migration[8.1]
  def change
    create_table :projects do |t|
      t.string :name, null: false
      t.string :client_name, null: false
      t.integer :status, null: false, default: 0

      t.timestamps
    end

    create_table :service_types do |t|
      t.string :name, null: false
      t.string :code, null: false
      t.text :description
      t.boolean :active, null: false, default: true

      t.timestamps
    end

    add_index :service_types, :code, unique: true

    create_table :project_services do |t|
      t.references :project, null: false, foreign_key: true
      t.references :service_type, null: false, foreign_key: true
      t.integer :status, null: false, default: 0
      t.integer :position, null: false, default: 0
      t.datetime :started_at
      t.datetime :completed_at

      t.timestamps
    end
  end
end
