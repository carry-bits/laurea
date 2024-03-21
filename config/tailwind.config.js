const defaultTheme = require("tailwindcss/defaultTheme")

module.exports = {
  content: [
    "./public/*.html",
    "./app/helpers/**/*.rb",
    "./app/javascript/**/*.js",
    "./app/views/**/*.{erb,haml,html,slim}"
  ],
  theme: {
    extend: {
      fontFamily: {
        sans: ["Roboto", "Inter var", ...defaultTheme.fontFamily.sans],
      }, colors: {
        "light-primary": "var(--md-sys-light-primary)",
        "light-surface-tint": "var(--md-sys-light-surface-tint)",
        "light-on-primary": "var(--md-sys-light-on-primary)",
        "light-primary-container": "var(--md-sys-light-primary-container)",
        "light-on-primary-container":
          "var(--md-sys-light-on-primary-container)",
        "light-secondary": "var(--md-sys-light-secondary)",
        "light-on-secondary": "var(--md-sys-light-on-secondary)",
        "light-secondary-container": "var(--md-sys-light-secondary-container)",
        "light-on-secondary-container":
          "var(--md-sys-light-on-secondary-container)",
        "light-tertiary": "var(--md-sys-light-tertiary)",
        "light-on-tertiary": "var(--md-sys-light-on-tertiary)",
        "light-tertiary-container": "var(--md-sys-light-tertiary-container)",
        "light-on-tertiary-container":
          "var(--md-sys-light-on-tertiary-container)",
        "light-error": "var(--md-sys-light-error)",
        "light-on-error": "var(--md-sys-light-on-error)",
        "light-error-container": "var(--md-sys-light-error-container)",
        "light-on-error-container": "var(--md-sys-light-on-error-container)",
        "light-background": "var(--md-sys-light-background)",
        "light-on-background": "var(--md-sys-light-on-background)",
        "light-surface": "var(--md-sys-light-surface)",
        "light-on-surface": "var(--md-sys-light-on-surface)",
        "light-surface-variant": "var(--md-sys-light-surface-variant)",
        "light-on-surface-variant": "var(--md-sys-light-on-surface-variant)",
        "light-outline": "var(--md-sys-light-outline)",
        "light-outline-variant": "var(--md-sys-light-outline-variant)",
        "light-shadow": "var(--md-sys-light-shadow)",
        "light-scrim": "var(--md-sys-light-scrim)",
        "light-inverse-surface": "var(--md-sys-light-inverse-surface)",
        "light-inverse-on-surface": "var(--md-sys-light-inverse-on-surface)",
        "light-inverse-primary": "var(--md-sys-light-primary-fixed)",
        "light-primary-fixed": "var(--md-sys-light-inverse-primary)",
        "light-on-primary-fixed": "var(--md-sys-light-on-primary-fixed)",
        "light-primary-fixed-dim": "var(--md-sys-light-primary-fixed-dim)",
        "light-on-primary-fixed-variant":
          "var(--md-sys-light-on-primary-fixed-variant)",
        "light-secondary-fixed": "var(--md-sys-light-secondary-fixed)",
        "light-on-secondary-fixed": "var(--md-sys-light-on-secondary-fixed)",
        "light-secondary-fixed-dim": "var(--md-sys-light-secondary-fixed-dim)",
        "light-on-secondary-fixed-variant":
          "var(--md-sys-light-on-secondary-fixed-variant)",
        "light-tertiary-fixed": "var(--md-sys-light-tertiary-fixed)",
        "light-on-tertiary-fixed": "var(--md-sys-light-on-tertiary-fixed)",
        "light-tertiary-fixed-dim": "var(--md-sys-light-tertiary-fixed-dim)",
        "light-on-tertiary-fixed-variant":
          "var(--md-sys-light-on-tertiary-fixed-variant)",
        "light-surface-dim": "var(--md-sys-light-surface-dim)",
        "light-surface-bright": "var(--md-sys-light-surface-bright)",
        "light-surface-container-lowest":
          "var(--md-sys-light-surface-container-lowest)",
        "light-surface-container-low":
          "var(--md-sys-light-surface-container-low)",
        "light-surface-container": "var(--md-sys-light-surface-container)",
        "light-surface-container-high":
          "var(--md-sys-light-surface-container-high)",
        "light-surface-container-highest":
          "var(--md-sys-light-surface-container-highest)",
        "dark-primary": "var(--md-sys-dark-primary)",
        "dark-surface-tint": "var(--md-sys-dark-surface-tint)",
        "dark-on-primary": "var(--md-sys-dark-on-primary)",
        "dark-primary-container": "var(--md-sys-dark-primary-container)",
        "dark-on-primary-container": "var(--md-sys-dark-on-primary-container)",
        "dark-secondary": "var(--md-sys-dark-secondary)",
        "dark-on-secondary": "var(--md-sys-dark-on-secondary)",
        "dark-secondary-container": "var(--md-sys-dark-secondary-container)",
        "dark-on-secondary-container":
          "var(--md-sys-dark-on-secondary-container)",
        "dark-tertiary": "var(--md-sys-dark-tertiary)",
        "dark-on-tertiary": "var(--md-sys-dark-on-tertiary)",
        "dark-tertiary-container": "var(--md-sys-dark-tertiary-container)",
        "dark-on-tertiary-container":
          "var(--md-sys-dark-on-tertiary-container)",
        "dark-error": "var(--md-sys-dark-error)",
        "dark-on-error": "var(--md-sys-dark-on-error)",
        "dark-error-container": "var(--md-sys-dark-error-container)",
        "dark-on-error-container": "var(--md-sys-dark-on-error-container)",
        "dark-background": "var(--md-sys-dark-background)",
        "dark-on-background": "var(--md-sys-dark-on-background)",
        "dark-surface": "var(--md-sys-dark-surface)",
        "dark-on-surface": "var(--md-sys-dark-on-surface)",
        "dark-surface-variant": "var(--md-sys-dark-surface-variant)",
        "dark-on-surface-variant": "var(--md-sys-dark-on-surface-variant)",
        "dark-outline": "var(--md-sys-dark-outline)",
        "dark-outline-variant": "var(--md-sys-dark-outline-variant)",
        "dark-shadow": "var(--md-sys-dark-shadow)",
        "dark-scrim": "var(--md-sys-dark-scrim)",
        "dark-inverse-surface": "var(--md-sys-dark-inverse-surface)",
        "dark-inverse-on-surface": "var(--md-sys-dark-inverse-on-surface)",
        "dark-inverse-primary": "var(--md-sys-dark-inverse-primary)",
        "dark-primary-fixed": "var(--md-sys-dark-primary-fixed)",
        "dark-on-primary-fixed": "var(--md-sys-dark-on-primary-fixed)",
        "dark-primary-fixed-dim": "var(--md-sys-dark-primary-fixed-dim)",
        "dark-on-primary-fixed-variant":
          "var(--md-sys-dark-on-primary-fixed-variant)",
        "dark-secondary-fixed": "var(--md-sys-dark-secondary-fixed)",
        "dark-on-secondary-fixed": "var(--md-sys-dark-on-secondary-fixed)",
        "dark-secondary-fixed-dim": "var(--md-sys-dark-secondary-fixed-dim)",
        "dark-on-secondary-fixed-variant":
          "var(--md-sys-dark-on-secondary-fixed-variant)",
        "dark-tertiary-fixed": "var(--md-sys-dark-tertiary-fixed)",
        "dark-on-tertiary-fixed": "var(--md-sys-dark-on-tertiary-fixed)",
        "dark-tertiary-fixed-dim": "var(--md-sys-dark-tertiary-fixed-dim)",
        "dark-on-tertiary-fixed-variant":
          "var(--md-sys-dark-on-tertiary-fixed-variant)",
        "dark-surface-dim": "var(--md-sys-dark-surface-dim)",
        "dark-surface-bright": "var(--md-sys-dark-surface-bright)",
        "dark-surface-container-lowest":
          "var(--md-sys-dark-surface-container-lowest)",
        "dark-surface-container-low":
          "var(--md-sys-dark-surface-container-low)",
        "dark-surface-container": "var(--md-sys-dark-surface-container)",
        "dark-surface-container-high":
          "var(--md-sys-dark-surface-container-high)",
        "dark-surface-container-highest":
          "var(--md-sys-dark-surface-container-highest)",
      },
    },
  },
  plugins: [
    require("@tailwindcss/forms"),
    require("@tailwindcss/aspect-ratio"),
    require("@tailwindcss/typography"),
    require("@tailwindcss/container-queries"),
  ]
}
