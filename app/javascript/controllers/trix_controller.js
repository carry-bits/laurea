import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  connect() {
    const ATTACH_SVG =
      '<svg xmlns="http://www.w3.org/2000/svg" height="24" viewBox="0 -960 960 960" width="24"><path class="ql-fill" d="M720-330q0 104-73 177T470-80q-104 0-177-73t-73-177v-370q0-75 52.5-127.5T400-880q75 0 127.5 52.5T580-700v350q0 46-32 78t-78 32q-46 0-78-32t-32-78v-370h80v370q0 13 8.5 21.5T470-320q13 0 21.5-8.5T500-350v-350q-1-42-29.5-71T400-800q-42 0-71 29t-29 71v370q-1 71 49 120.5T470-160q70 0 119-49.5T640-330v-390h80v390Z"/></svg>';
    const BOLD_SVG =
      '<svg xmlns="http://www.w3.org/2000/svg" height="24" viewBox="0 -960 960 960" width="24"><path class="ql-fill" d="M272-200v-560h221q65 0 120 40t55 111q0 51-23 78.5T602-491q25 11 55.5 41t30.5 90q0 89-65 124.5T501-200H272Zm121-112h104q48 0 58.5-24.5T566-372q0-11-10.5-35.5T494-432H393v120Zm0-228h93q33 0 48-17t15-38q0-24-17-39t-44-15h-95v109Z"/></svg>';
    const BULLETS_SVG =
      '<svg xmlns="http://www.w3.org/2000/svg" height="24" viewBox="0 -960 960 960" width="24"><path class="ql-fill" d="M360-200v-80h480v80H360Zm0-240v-80h480v80H360Zm0-240v-80h480v80H360ZM200-160q-33 0-56.5-23.5T120-240q0-33 23.5-56.5T200-320q33 0 56.5 23.5T280-240q0 33-23.5 56.5T200-160Zm0-240q-33 0-56.5-23.5T120-480q0-33 23.5-56.5T200-560q33 0 56.5 23.5T280-480q0 33-23.5 56.5T200-400Zm0-240q-33 0-56.5-23.5T120-720q0-33 23.5-56.5T200-800q33 0 56.5 23.5T280-720q0 33-23.5 56.5T200-640Z"/></svg>';
    const CAPTION_SVG =
      '<svg xmlns="http://www.w3.org/2000/svg" height="24" viewBox="0 -960 960 960" width="24"><path  class="ql-fill" d="M240-320h320v-80H240v80Zm400 0h80v-80h-80v80ZM240-480h80v-80h-80v80Zm160 0h320v-80H400v80ZM160-160q-33 0-56.5-23.5T80-240v-480q0-33 23.5-56.5T160-800h640q33 0 56.5 23.5T880-720v480q0 33-23.5 56.5T800-160H160Zm0-80h640v-480H160v480Zm0 0v-480 480Z"/></svg>';
    const DECREASE_SVG =
      '<svg xmlns="http://www.w3.org/2000/svg" height="24" viewBox="0 -960 960 960" width="24"><path class="ql-fill" d="M120-120v-80h720v80H120Zm320-160v-80h400v80H440Zm0-160v-80h400v80H440Zm0-160v-80h400v80H440ZM120-760v-80h720v80H120Zm160 440L120-480l160-160v320Z"/></svg>';
    const HEADING_SVG =
      '<svg xmlns="http://www.w3.org/2000/svg" height="24" viewBox="0 -960 960 960" width="24"><path class="ql-fill" d="M280-160v-520H80v-120h520v120H400v520H280Zm360 0v-320H520v-120h360v120H760v320H640Z"/></svg>';
    const INCREASE_SVG =
      '<svg xmlns="http://www.w3.org/2000/svg" height="24" viewBox="0 -960 960 960" width="24"><path class="ql-fill" d="M120-120v-80h720v80H120Zm320-160v-80h400v80H440Zm0-160v-80h400v80H440Zm0-160v-80h400v80H440ZM120-760v-80h720v80H120Zm0 440v-320l160 160-160 160Z"/></svg>';
    const ITALIC_SVG =
      '<svg xmlns="http://www.w3.org/2000/svg" height="24" viewBox="0 -960 960 960" width="24"><path class="ql-fill" d="M200-200v-100h160l120-360H320v-100h400v100H580L460-300h140v100H200Z"/></svg>';
    const LINK_SVG =
      '<svg xmlns="http://www.w3.org/2000/svg" height="24" viewBox="0 -960 960 960" width="24"><path class="ql-fill" d="M440-280H280q-83 0-141.5-58.5T80-480q0-83 58.5-141.5T280-680h160v80H280q-50 0-85 35t-35 85q0 50 35 85t85 35h160v80ZM320-440v-80h320v80H320Zm200 160v-80h160q50 0 85-35t35-85q0-50-35-85t-85-35H520v-80h160q83 0 141.5 58.5T880-480q0 83-58.5 141.5T680-280H520Z"/></svg>';
    const NUMBERS_SVG =
      '<svg xmlns="http://www.w3.org/2000/svg" height="24" viewBox="0 -960 960 960" width="24"><path class="ql-fill" d="M120-80v-60h100v-30h-60v-60h60v-30H120v-60h120q17 0 28.5 11.5T280-280v40q0 17-11.5 28.5T240-200q17 0 28.5 11.5T280-160v40q0 17-11.5 28.5T240-80H120Zm0-280v-110q0-17 11.5-28.5T160-510h60v-30H120v-60h120q17 0 28.5 11.5T280-560v70q0 17-11.5 28.5T240-450h-60v30h100v60H120Zm60-280v-180h-60v-60h120v240h-60Zm180 440v-80h480v80H360Zm0-240v-80h480v80H360Zm0-240v-80h480v80H360Z"/></svg>';
    const PARAGRAPH_SVG =
      '<svg xmlns="http://www.w3.org/2000/svg" height="24px" viewBox="0 -960 960 960" width="24px"><path class="ql-fill" d="M360-160v-240q-83 0-141.5-58.5T160-600q0-83 58.5-141.5T360-800h360v80h-80v560h-80v-560H440v560h-80Z"/></svg>';
    const QUOTE_SVG =
      '<svg xmlns="http://www.w3.org/2000/svg" height="24" viewBox="0 -960 960 960" width="24"><path class="ql-fill ql-stroke" d="m228-240 92-160q-66 0-113-47t-47-113q0-66 47-113t113-47q66 0 113 47t47 113q0 23-5.5 42.5T458-480L320-240h-92Zm360 0 92-160q-66 0-113-47t-47-113q0-66 47-113t113-47q66 0 113 47t47 113q0 23-5.5 42.5T818-480L680-240h-92ZM320-500q25 0 42.5-17.5T380-560q0-25-17.5-42.5T320-620q-25 0-42.5 17.5T260-560q0 25 17.5 42.5T320-500Zm360 0q25 0 42.5-17.5T740-560q0-25-17.5-42.5T680-620q-25 0-42.5 17.5T620-560q0 25 17.5 42.5T680-500Zm0-60Zm-360 0Z"/></svg>';
    const STRIKETHROUGH_SVG =
      '<svg xmlns="http://www.w3.org/2000/svg" height="24" viewBox="0 -960 960 960" width="24"><path class="ql-fill" d="M486-160q-76 0-135-45t-85-123l88-38q14 48 48.5 79t85.5 31q42 0 76-20t34-64q0-18-7-33t-19-27h112q5 14 7.5 28.5T694-340q0 86-61.5 133T486-160ZM80-480v-80h800v80H80Zm402-326q66 0 115.5 32.5T674-674l-88 39q-9-29-33.5-52T484-710q-41 0-68 18.5T386-640h-96q2-69 54.5-117.5T482-806Z"/></svg>';
    const UNDERLINE_SVG =
      '<svg xmlns="http://www.w3.org/2000/svg" height="24px" viewBox="0 -960 960 960" width="24px"><path class="ql-fill" d="M200-120v-80h560v80H200Zm280-160q-101 0-157-63t-56-167v-330h103v336q0 56 28 91t82 35q54 0 82-35t28-91v-336h103v330q0 104-56 167t-157 63Z"/></svg>';

    const UNUSED_TOOLBAR_CLASSES = [
      ".trix-button--icon-code",
      ".trix-button-group--history-tools",
    ];

    const TOOLBAR_BUTTON_ICONS = [
      { identifier: ".trix-button--icon-attach", icon: ATTACH_SVG },
      { identifier: ".trix-button--icon-bold", icon: BOLD_SVG },
      { identifier: ".trix-button--icon-bullet-list", icon: BULLETS_SVG },
      {
        identifier: ".trix-button--icon-decrease-nesting-level",
        icon: DECREASE_SVG,
      },
      {
        identifier: ".trix-button--icon-caption",
        icon: CAPTION_SVG,
      },
      { identifier: ".trix-button--icon-heading-1", icon: HEADING_SVG },
      {
        identifier: ".trix-button--icon-increase-nesting-level",
        icon: INCREASE_SVG,
      },
      { identifier: ".trix-button--icon-italic", icon: ITALIC_SVG },
      { identifier: ".trix-button--icon-link", icon: LINK_SVG },
      { identifier: ".trix-button--icon-number-list", icon: NUMBERS_SVG },
      { identifier: ".trix-button--icon-paragraph", icon: PARAGRAPH_SVG },
      { identifier: ".trix-button--icon-quote", icon: QUOTE_SVG },
      { identifier: ".trix-button--icon-strike", icon: STRIKETHROUGH_SVG },
      { identifier: ".trix-button--icon-underline", icon: UNDERLINE_SVG },
    ];

    (() => {
      this.trix = this.element.querySelector("trix-editor");

      Trix.config.blockAttributes.fontSize = {
        tagName: "h6",
        inheritable: true,
      };

      let fontSizeEl = document.createElement("button");
      fontSizeEl.setAttribute("type", "button");
      fontSizeEl.setAttribute("data-trix-attribute", "fontSize");
      fontSizeEl.setAttribute("data-trix-key", "f");
      fontSizeEl.setAttribute("tabindex", -1);
      fontSizeEl.setAttribute("title", "fontSize");
      fontSizeEl.classList.add("trix-button", "trix-button--icon-caption");
      fontSizeEl.innerHTML = "F";

      let paragraphEl = document.createElement("button");
      paragraphEl.setAttribute("type", "button");
      paragraphEl.setAttribute("data-trix-attribute", "paragraph");
      paragraphEl.setAttribute("data-trix-key", "p");
      paragraphEl.setAttribute("tabindex", -1);
      paragraphEl.setAttribute("title", "paragraph");
      paragraphEl.classList.add("trix-button", "trix-button--icon-paragraph");
      paragraphEl.innerHTML = "p";
      paragraphEl.addEventListener("click", () => this.insertSpaces());

      Trix.config.textAttributes.underline = {
        tagName: "u",
        style: { textDecoration: "underline" },
        inheritable: true,
        parser: function (element) {
          var style = window.getComputedStyle(element);
          return style.textDecoration === "underline";
        },
      };

      let underlineEl = document.createElement("button");
      underlineEl.setAttribute("type", "button");
      underlineEl.setAttribute("data-trix-attribute", "underline");
      underlineEl.setAttribute("data-trix-key", "u");
      underlineEl.setAttribute("tabindex", -1);
      underlineEl.setAttribute("title", "underline");
      underlineEl.classList.add("trix-button", "trix-button--icon-underline");
      underlineEl.innerHTML = "U";

      var textTools = document.querySelector(".trix-button-group--text-tools");
      textTools.appendChild(underlineEl);
      textTools.appendChild(fontSizeEl);
      textTools.appendChild(paragraphEl);

      UNUSED_TOOLBAR_CLASSES.forEach((cls) => {
        document.querySelectorAll(cls).forEach((el) => el.remove());
      });

      TOOLBAR_BUTTON_ICONS.forEach((group) => {
        document.querySelectorAll(group.identifier).forEach((el) => {
          el.innerHTML = group.icon;
        });
      });
    }).call(this);
  }

  insertSpaces() {
    var editor = this;
    console.log("to chegando aqui", editor);
    editor.insertString("    "); // Insere quatro espaços
  }
}
