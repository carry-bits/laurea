import { Controller } from "@hotwired/stimulus";
import "select2";

export default class extends Controller {
  static values = { url: String };
  connect() {
    $(".select2")
      .select2({
        placeholder: "Escolha uma cidade",
        allowClear: true,
        style: "width: 100%",
        language: {
          searching: function () {
            return "Procurando...";
          },
          noResults: function () {
            return "Nenhum resultado encontrado";
          },
        },
        ajax: {
          url: this.urlValue,
          dataType: "json",
          delay: 250,
          data: function (params) {
            return {
              query: params.term,
              page: params.page || 1,
            };
          },
          processResults: function (data) {
            return {
              results: data.results,
            };
          },
        },
      })
      .on("select2:open", function () {
        $(this).next(".select2-container").addClass("focused");
      })
      .on("select2:close", function () {
        $(this).next(".select2-container").removeClass("focused");
      });
  }
}
