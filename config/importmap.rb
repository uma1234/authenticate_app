# Pin npm packages by running ./bin/importmap

pin "application"

pin "@rails/ujs", to: "https://ga.jspm.io/npm:@rails/ujs@7.0.0/lib/assets/compiled/rails-ujs.js"

# Hotwired Turbo and Stimulus
pin "@hotwired/turbo-rails", to: "turbo.min.js", preload: true
pin "@hotwired/stimulus", to: "stimulus.min.js", preload: true
pin "@hotwired/stimulus-loading", to: "stimulus-loading.js", preload: true

# Your local Stimulus controllers
pin_all_from "app/javascript/controllers", under: "controllers"
