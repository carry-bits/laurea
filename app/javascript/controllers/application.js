import { Application } from "@hotwired/stimulus";

const application = Application.start();

// Configure Stimulus development experience
application.debug = false;
window.Stimulus = application;

// Set jquery for select2
import jQuery from "jquery";
window.jQuery = jQuery;
window.$ = jQuery;

export { application };
