import { Controller } from "@hotwired/stimulus";
import "select2";
// Connects to data-controller="select2"
export default class extends Controller {
  static values = { url: String };
  connect() {
    $(".select2").select2({
      placeholder: "Escolha uma cidade",
      allowClear: true,
      style: "width: 100%",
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
    });
  }
}
