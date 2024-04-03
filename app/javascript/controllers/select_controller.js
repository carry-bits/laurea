import { Controller } from "@hotwired/stimulus";
import { useClickOutside, useTransition } from "stimulus-use";

export default class extends Controller {
  static targets = ["dropdownContent", "active", "chevron", "menu_item"];
  static values = { open: Boolean, tag: String };
  // static classes = ["opened"];

  connect() {
    useTransition(this, {
      element: this.dropdownContentTarget,
      enterActive: "transition ease-out duration-100",
      enterFrom: "transform opacity-0 scale-95",
      enterTo: "transform opacity-100 scale-100",
      leaveActive: "transition ease-in duration-75",
      leaveFrom: "transform opacity-100 scale-100",
      leaveTo: "transform opacity-0 scale-95",
      hiddenClass: "hidden",
      transitioned: false,
    });

    useClickOutside(this);
    if (this.openValue) {
      this.openDropdown();
    } else {
      this.closeDropdown();
    }
  }

  clickOutside(event) {
    this.closeDropdown();
  }

  toggleDropdown() {
    if (this.dropdownContentTarget.classList.contains("hidden")) {
      this.openDropdown();
    } else {
      this.closeDropdown();
    }

    console.log("aaaaa", this.menu_itemTarget.value);
  }

  openDropdown() {
    this.enter();
    // this.activeTarget.classList.add(this.openedClass);
    // this.chevronTarget.classList.remove("rotate-180");
  }

  closeDropdown() {
    this.leave();
    // this.activeTarget.classList.remove(this.openedClass);
    // this.chevronTarget.classList.add("rotate-180");
  }
}
