import { Controller } from "@hotwired/stimulus";
import Cropper from "cropperjs";
import "https://unpkg.com/cropperjs@2.0.0-rc.2/dist/cropper.js";

export default class extends Controller {
  static targets = ["source", "output", "cropButton", "fileInput", "overlay"];

  connect() {}

  createCropper() {
    console.log("oi", document.querySelector("cropper-canvas"));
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

    const croppedCanvas = this.cropper.getCroppedCanvas(); // Obtenha o canvas cortado
    this.outputTarget.src = croppedCanvas.toDataURL(); // Obtenha a URL da imagem cortada
    croppedCanvas.toBlob((blob) => {
      // Use croppedCanvas aqui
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
        const imageUrl = e.target.result; // Base64 da imagem

        // Atualiza o src da imagem para o Cropper
        this.sourceTarget.src = imageUrl;

        // Inicializa ou substitui a imagem no Cropper
        if (!this.cropper) {
          this.createCropper();
        } else {
          this.cropper.replace(imageUrl);
        }

        // Exibe o modal (ou sobreposição)
        this.overlayTarget.classList.remove("hidden");
      };

      reader.readAsDataURL(file);
    }
  }

  updateFileInput(blob) {
    // Cria um arquivo com o Blob da imagem cortada
    const croppedFile = new File([blob], "cropped_avatar.jpg", {
      type: "image/jpeg",
    });

    // Substitui o valor do campo input[type="file"]
    const dataTransfer = new DataTransfer();
    dataTransfer.items.add(croppedFile);
    this.fileInputTarget.files = dataTransfer.files;
  }
}
