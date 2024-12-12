import { Controller } from "@hotwired/stimulus";
import Cropper from "cropperjs";
import CropperCanvas from "@cropper/element-canvas";
import CropperImage from "@cropper/element-image";
import CropperHandle from "@cropper/element-handle";

export default class extends Controller {
  static targets = ["source", "output", "cropButton", "fileInput", "overlay"];

  connect() {
    CropperCanvas.$define();
    CropperImage.$define();
    CropperHandle.$define();
  }

  createCropper() {
    console.log("oi", document.querySelector("cropper-canvas"));
    this.cropper = new Cropper(this.sourceTarget, {
      initialCoverage: 1,
      aspectRatio: 1, // Definindo a razão de aspecto como 1 para corte quadrado
      viewMode: 1,
      "drag-mode": "crop",
      responsive: true,
      background: false,
    });
  }

  closeModal() {
    this.overlayTarget.classList.add("hidden");
  }

  click(e) {
    e.preventDefault();

    this.outputTarget.src = this.cropper
      .getCropperSelection()
      .$toCanvas()
      .then((canvas) => {
        this.outputTarget.src = canvas.toDataURL();
        canvas.toBlob((blob) => {
          this.updateFileInput(blob);
        }, "image/jpeg");
      });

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
