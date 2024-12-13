import { Controller } from "@hotwired/stimulus";
import Cropper from "cropperjs";
export default class extends Controller {
  static targets = ["cropButton", "fileInput", "output", "overlay", "source"];

  createCropper() {
    this.cropper = new Cropper(this.sourceTarget, {
      aspectRatio: 1,
      viewMode: 2,
      dragMode: "move",
      zoomable: false,
      guides: false,
      background: false,
    });
  }

  closeModal() {
    this.overlayTarget.classList.add("hidden");
  }

  click(e) {
    e.preventDefault();

    const croppedCanvas = this.cropper.getCroppedCanvas();
    this.outputTarget.src = croppedCanvas.toDataURL();
    croppedCanvas.toBlob((blob) => {
      this.updateFileInput(blob);
    }, "image/jpeg");

    this.closeModal();
  }

  openFileInput() {
    this.fileInputTarget.click();
  }

  loadImage(event) {
    const input = event.target;
    const file = input.files[0];

    if (file) {
      const reader = new FileReader();

      reader.onload = (e) => {
        const imageUrl = e.target.result;

        this.sourceTarget.src = imageUrl;

        if (!this.cropper) {
          this.createCropper();
        } else {
          this.cropper.replace(imageUrl);
        }

        this.overlayTarget.classList.remove("hidden");
      };

      reader.readAsDataURL(file);
    }
  }

  updateFileInput(blob) {
    const croppedFile = new File([blob], "cropped_avatar.jpg", {
      type: "image/jpeg",
    });

    const dataTransfer = new DataTransfer();
    dataTransfer.items.add(croppedFile);
    this.fileInputTarget.files = dataTransfer.files;
  }
}
