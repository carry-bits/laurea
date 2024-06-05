import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
    static targets = ["source", "copied", "button"];

    copy(event) {
        const sourceElement = this.sourceTarget;
        const copied = this.copiedTarget;
        const button = this.buttonTarget;

        const textarea = document.createElement("textarea");
        textarea.value = sourceElement.innerText;
        document.body.appendChild(textarea);

        textarea.select();
        document.execCommand("copy");

        document.body.removeChild(textarea);

        copied.classList.remove("hidden");
        button.classList.remove("sm:flex");
        button.classList.add("hidden");

        setTimeout(() => {
            copied.classList.add("hidden");
            button.classList.remove("hidden");
            button.classList.add("sm:flex");
        }, 3000);

        event.preventDefault();
    }
}

