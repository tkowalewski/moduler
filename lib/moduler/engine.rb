require "importmap-rails"
require "stimulus-rails"
require "turbo-rails"
require "tailwindcss-rails"
require "kaminari"

module Moduler
  class Engine < ::Rails::Engine
    isolate_namespace Moduler

    initializer "moduler.importmap", before: "importmap" do |app|
      app.config.importmap.paths += [ Engine.root.join("config/importmap.rb") ]
    end

    initializer "moduler.assets" do |app|
      app.config.assets.precompile += %w[moduler/manifest.js]
    end

    initializer "moduler.i18n_pluralization" do
      I18n::Backend::Simple.include(I18n::Backend::Pluralization)
    end

    initializer "moduler.routes" do
      Engine.routes.append do
        instance_exec(&Moduler.router.routes) if Moduler.router&.routes
      end
    end
  end
end
