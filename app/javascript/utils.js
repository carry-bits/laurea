import "select2";

document.addEventListener("turbo:frame-load", function (event) {
  $(".select2").select2({
    placeholder: "Escolha uma cidade",
    allowClear: true,
  });
});

$(".select2").select2({
  placeholder: "Escolha uma cidade",
  allowClear: true,
});
