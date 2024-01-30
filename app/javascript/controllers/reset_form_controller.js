import { Controller } from '@hotwired/stimulus';

export default class extends Controller {
	reset() {
    console.log("AQUIIIIIIIII")
    this.element.reset()
  }
}
