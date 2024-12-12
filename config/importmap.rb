# Pin npm packages by running ./bin/importmap

pin "application"
pin "@hotwired/turbo-rails", to: "turbo.min.js", preload: true
pin "@hotwired/stimulus", to: "stimulus.min.js"
pin "@hotwired/stimulus-loading", to: "stimulus-loading.js"
pin_all_from "app/javascript/controllers", under: "controllers"
pin "trix"
pin "@rails/actiontext", to: "actiontext.esm.js"
pin "stimulus-use" # @0.52.2
pin "jquery", to: "https://ga.jspm.io/npm:jquery@3.6.0/dist/jquery.js", preload: true
pin "select2", to: "https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"
pin "cropperjs" # @2.0.0
pin "@cropper/element", to: "@cropper--element.js" # @2.0.0
pin "@cropper/element-canvas", to: "@cropper--element-canvas.js" # @2.0.0
pin "@cropper/element-crosshair", to: "@cropper--element-crosshair.js" # @2.0.0
pin "@cropper/element-grid", to: "@cropper--element-grid.js" # @2.0.0
pin "@cropper/element-handle", to: "@cropper--element-handle.js" # @2.0.0
pin "@cropper/element-image", to: "@cropper--element-image.js" # @2.0.0
pin "@cropper/element-selection", to: "@cropper--element-selection.js" # @2.0.0
pin "@cropper/element-shade", to: "@cropper--element-shade.js" # @2.0.0
pin "@cropper/element-viewer", to: "@cropper--element-viewer.js" # @2.0.0
pin "@cropper/elements", to: "@cropper--elements.js" # @2.0.0
pin "@cropper/utils", to: "@cropper--utils.js" # @2.0.0
