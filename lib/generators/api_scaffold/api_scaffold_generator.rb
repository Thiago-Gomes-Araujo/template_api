require "rails/generators"
require "rails/generators/rails/scaffold/scaffold_generator"
require "rails/generators/migration"

module ApiScaffold
  class ApiScaffoldGenerator < Rails::Generators::ScaffoldGenerator
    include Rails::Generators::Migration

    # Remove hooks padrão de scaffold
    remove_hook_for :scaffold_controller
    remove_hook_for :resource_route
    remove_hook_for :serializer
    remove_hook_for :orm

    source_root File.expand_path("templates", __dir__)

    # Override para geração de modelo sem migration padrão
    def create_model_file
      template "model.rb.erb", File.join("app/models", "#{file_name}.rb")
    end


    # Gera serializer customizado
    def create_serializer_files
      serializer_path = File.join("app/serializers", "#{file_name}_serializer.rb")
      template "serializer.rb.erb", serializer_path
    end

    # Gera controller em API versionada
    def create_controller_files
      template "controller.rb.erb",
               File.join("app/controllers/api/v1", "#{controller_file_name}_controller.rb")
    end

    # Injeta rotas dentro de namespace :api/v1
    def add_resource_route
      insert_api_v1_route
    end

    # Gera migration customizada a partir do template
    def create_migration_file
      migration_template(
        "migration.rb.tt",
        File.join("db/migrate", "create_#{file_path.pluralize}.rb")
      )
    end

    # Geração dinâmica das pastas CQRS
    def create_cqrs_directories
      %w[commands handlers queries].each do |folder|
        empty_directory File.join("app", folder, plural_file_name)
      end
    end

    # Geração dinâmica dos arquivos .rb do CQRS
    def create_cqrs_files
      {
        "create_command"  => "create_#{file_name}_command.rb",
        "update_command"  => "update_#{file_name}_command.rb",
        "destroy_command" => "destroy_#{file_name}_command.rb",
        "create_handler"  => "create_#{file_name}_handler.rb",
        "update_handler"  => "update_#{file_name}_handler.rb",
        "destroy_handler" => "destroy_#{file_name}_handler.rb",
        "buscar_query"           => "buscar_#{file_name}_query.rb",
        "listar_query" => "listar_#{file_name.pluralize}_query.rb"
      }.each do |template_name, filename|
        target_dir =
          if template_name.include?("handler")
            "handlers"
          elsif template_name.include?("command")
            "commands"
          else
            "queries"
          end
    
        template "#{template_name}.rb.erb", File.join("app", target_dir, plural_file_name, filename)
      end
    end    

    # Rodar tudo depois do template base
    def finish_template
      create_cqrs_directories
      create_cqrs_files
    end

    # Garante numeração única e crescente para migrações
    def self.next_migration_number(dirname)
      @prev_migration_number ||= current_migration_number(dirname)
      @prev_migration_number += 1
      Time.now.utc.strftime("%Y%m%d%H%M%S")
    end

    private

    def insert_api_v1_route
      routes_file = "config/routes.rb"
      content     = File.read(routes_file)

      if content.match?(%r{namespace :api do.*namespace :v1 do}m)
        inject_into_file(
          routes_file,
          "      resources :#{plural_name}\n",
          after: /namespace :v1 do\s*\n/
        )
      else
        route <<~RUBY
          namespace :api do
            namespace :v1 do
              resources :#{plural_name}
            end
          end
        RUBY
      end
    end

    def belongs_to_attributes
      attributes.select { |attr| attr.type == :references }
    end
  end
end
