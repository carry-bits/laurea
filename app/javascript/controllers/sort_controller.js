import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["form", "order", "direction"];

  toggleOrder() {
    const orderTarget = this.orderTarget;
    const directionTarget = this.directionTarget;

    const currentOrder = orderTarget.value;
    const currentDirection = directionTarget.value;

    if (currentOrder === "acceptance_rate") {
      if (currentDirection === "desc") {
        directionTarget.value = "asc";
      } else {
        orderTarget.value = "";
        directionTarget.value = "";
      }
    } else {
      orderTarget.value = "acceptance_rate";
      directionTarget.value = "desc";
    }

    this.formTarget.submit();
  }
}
