const defaultTheme = require("tailwindcss/defaultTheme");

module.exports = {
  content: [
    "./public/*.html",
    "./app/helpers/**/*.rb",
    "./app/javascript/**/*.js",
    "./app/views/**/*.{erb,haml,html,slim}",
  ],
  theme: {
    extend: {
      fontFamily: {
        sans: ["Roboto", "Inter var", ...defaultTheme.fontFamily.sans],
      },
      colors: {
        "light-primary": "rgb(var(--md-sys-light-primary))",
        "light-surface-tint": "rgb(var(--md-sys-light-surface-tint))",
        "light-on-primary": "rgb(var(--md-sys-light-on-primary))",
        "light-primary-container": "rgb(var(--md-sys-light-primary-container))",
        "light-on-primary-container":
          "rgb(var(--md-sys-light-on-primary-container))",
        "light-secondary": "rgb(var(--md-sys-light-secondary))",
        "light-on-secondary": "rgb(var(--md-sys-light-on-secondary))",
        "light-secondary-container":
          "rgb(var(--md-sys-light-secondary-container))",
        "light-on-secondary-container":
          "rgb(var(--md-sys-light-on-secondary-container))",
        "light-tertiary": "rgb(var(--md-sys-light-tertiary))",
        "light-on-tertiary": "rgb(var(--md-sys-light-on-tertiary))",
        "light-tertiary-container":
          "rgb(var(--md-sys-light-tertiary-container))",
        "light-on-tertiary-container":
          "rgb(var(--md-sys-light-on-tertiary-container))",
        "light-error": "rgb(var(--md-sys-light-error))",
        "light-on-error": "rgb(var(--md-sys-light-on-error))",
        "light-error-container": "rgb(var(--md-sys-light-error-container))",
        "light-on-error-container":
          "rgb(var(--md-sys-light-on-error-container))",
        "light-warning": "rgb(var(--md-sys-light-warning))",
        "light-on-warning": "rgb(var(--md-sys-light-on-warning))",
        "light-warning-container": "rgb(var(--md-sys-light-on-warning))",
        "light-on-warning-container":
          "rgb(var(--md-sys-light-on-warning-container))",
        "light-background": "rgb(var(--md-sys-light-background))",
        "light-on-background": "rgb(var(--md-sys-light-on-background))",
        "light-surface": "rgb(var(--md-sys-light-surface))",
        "light-on-surface": "rgb(var(--md-sys-light-on-surface))",
        "light-surface-variant": "rgb(var(--md-sys-light-surface-variant))",
        "light-on-surface-variant":
          "rgb(var(--md-sys-light-on-surface-variant))",
        "light-outline": "rgb(var(--md-sys-light-outline))",
        "light-outline-variant": "rgb(var(--md-sys-light-outline-variant))",
        "light-shadow": "rgb(var(--md-sys-light-shadow))",
        "light-scrim": "rgb(var(--md-sys-light-scrim))",
        "light-inverse-surface": "rgb(var(--md-sys-light-inverse-surface))",
        "light-inverse-on-surface":
          "rgb(var(--md-sys-light-inverse-on-surface))",
        "light-inverse-primary": "rgb(var(--md-sys-light-primary-fixed))",
        "light-primary-fixed": "rgb(var(--md-sys-light-inverse-primary))",
        "light-on-primary-fixed": "rgb(var(--md-sys-light-on-primary-fixed))",
        "light-primary-fixed-dim": "rgb(var(--md-sys-light-primary-fixed-dim))",
        "light-on-primary-fixed-variant":
          "rgb(var(--md-sys-light-on-primary-fixed-variant))",
        "light-secondary-fixed": "rgb(var(--md-sys-light-secondary-fixed))",
        "light-on-secondary-fixed":
          "rgb(var(--md-sys-light-on-secondary-fixed))",
        "light-secondary-fixed-dim":
          "rgb(var(--md-sys-light-secondary-fixed-dim))",
        "light-on-secondary-fixed-variant":
          "rgb(var(--md-sys-light-on-secondary-fixed-variant))",
        "light-tertiary-fixed": "rgb(var(--md-sys-light-tertiary-fixed))",
        "light-on-tertiary-fixed": "rgb(var(--md-sys-light-on-tertiary-fixed))",
        "light-tertiary-fixed-dim":
          "rgb(var(--md-sys-light-tertiary-fixed-dim))",
        "light-on-tertiary-fixed-variant":
          "rgb(var(--md-sys-light-on-tertiary-fixed-variant))",
        "light-surface-dim": "rgb(var(--md-sys-light-surface-dim))",
        "light-surface-bright": "rgb(var(--md-sys-light-surface-bright))",
        "light-surface-container-lowest":
          "rgb(var(--md-sys-light-surface-container-lowest))",
        "light-surface-container-low":
          "rgb(var(--md-sys-light-surface-container-low))",
        "light-surface-container": "rgb(var(--md-sys-light-surface-container))",
        "light-surface-container-high":
          "rgb(var(--md-sys-light-surface-container-high))",
        "light-surface-container-highest":
          "rgb(var(--md-sys-light-surface-container-highest))",
        "light-success": "rgb(var(--md-sys-light-success))",
        "light-on-success": "rgb(var(--md-sys-light-on-success))",
        "light-success-container": "rgb(var(--md-sys-light-success-container))",
        "light-on-success-container":
          "rgb(var(--md-sys-light-on-success-container))",
        "dark-primary": "rgb(var(--md-sys-dark-primary))",
        "dark-surface-tint": "rgb(var(--md-sys-dark-surface-tint))",
        "dark-on-primary": "rgb(var(--md-sys-dark-on-primary))",
        "dark-primary-container": "rgb(var(--md-sys-dark-primary-container))",
        "dark-on-primary-container":
          "rgb(var(--md-sys-dark-on-primary-container))",
        "dark-secondary": "rgb(var(--md-sys-dark-secondary))",
        "dark-on-secondary": "rgb(var(--md-sys-dark-on-secondary))",
        "dark-secondary-container":
          "rgb(var(--md-sys-dark-secondary-container))",
        "dark-on-secondary-container":
          "rgb(var(--md-sys-dark-on-secondary-container))",
        "dark-tertiary": "rgb(var(--md-sys-dark-tertiary))",
        "dark-on-tertiary": "rgb(var(--md-sys-dark-on-tertiary))",
        "dark-tertiary-container": "rgb(var(--md-sys-dark-tertiary-container))",
        "dark-on-tertiary-container":
          "rgb(var(--md-sys-dark-on-tertiary-container))",
        "dark-error": "rgb(var(--md-sys-dark-error))",
        "dark-on-error": "rgb(var(--md-sys-dark-on-error))",
        "dark-error-container": "rgb(var(--md-sys-dark-error-container))",
        "dark-on-error-container": "rgb(var(--md-sys-dark-on-error-container))",
        "dark-warning": "rgb(var(--md-sys-dark-warning))",
        "dark-on-warning": "rgb(var(--md-sys-dark-on-warning))",
        "dark-warning-container": "rgb(var(--md-sys-dark-on-warning))",
        "dark-on-warning-container":
          "rgb(var(--md-sys-dark-on-warning-container))",
        "dark-background": "rgb(var(--md-sys-dark-background))",
        "dark-on-background": "rgb(var(--md-sys-dark-on-background))",
        "dark-surface": "rgb(var(--md-sys-dark-surface))",
        "dark-on-surface": "rgb(var(--md-sys-dark-on-surface))",
        "dark-surface-variant": "rgb(var(--md-sys-dark-surface-variant))",
        "dark-on-surface-variant": "rgb(var(--md-sys-dark-on-surface-variant))",
        "dark-outline": "rgb(var(--md-sys-dark-outline))",
        "dark-outline-variant": "rgb(var(--md-sys-dark-outline-variant))",
        "dark-shadow": "rgb(var(--md-sys-dark-shadow))",
        "dark-scrim": "rgb(var(--md-sys-dark-scrim))",
        "dark-inverse-surface": "rgb(var(--md-sys-dark-inverse-surface))",
        "dark-inverse-on-surface": "rgb(var(--md-sys-dark-inverse-on-surface))",
        "dark-inverse-primary": "rgb(var(--md-sys-dark-inverse-primary))",
        "dark-primary-fixed": "rgb(var(--md-sys-dark-primary-fixed))",
        "dark-on-primary-fixed": "rgb(var(--md-sys-dark-on-primary-fixed))",
        "dark-primary-fixed-dim": "rgb(var(--md-sys-dark-primary-fixed-dim))",
        "dark-on-primary-fixed-variant":
          "rgb(var(--md-sys-dark-on-primary-fixed-variant))",
        "dark-secondary-fixed": "rgb(var(--md-sys-dark-secondary-fixed))",
        "dark-on-secondary-fixed": "rgb(var(--md-sys-dark-on-secondary-fixed))",
        "dark-secondary-fixed-dim":
          "rgb(var(--md-sys-dark-secondary-fixed-dim))",
        "dark-on-secondary-fixed-variant":
          "rgb(var(--md-sys-dark-on-secondary-fixed-variant))",
        "dark-tertiary-fixed": "rgb(var(--md-sys-dark-tertiary-fixed))",
        "dark-on-tertiary-fixed": "rgb(var(--md-sys-dark-on-tertiary-fixed))",
        "dark-tertiary-fixed-dim": "rgb(var(--md-sys-dark-tertiary-fixed-dim))",
        "dark-on-tertiary-fixed-variant":
          "rgb(var(--md-sys-dark-on-tertiary-fixed-variant))",
        "dark-surface-dim": "rgb(var(--md-sys-dark-surface-dim))",
        "dark-surface-bright": "rgb(var(--md-sys-dark-surface-bright))",
        "dark-surface-container-lowest":
          "rgb(var(--md-sys-dark-surface-container-lowest))",
        "dark-surface-container-low":
          "rgb(var(--md-sys-dark-surface-container-low))",
        "dark-surface-container": "rgb(var(--md-sys-dark-surface-container))",
        "dark-surface-container-high":
          "rgb(var(--md-sys-dark-surface-container-high))",
        "dark-surface-container-highest":
          "rgb(var(--md-sys-dark-surface-container-highest))",
          "light-ranking-gold": "rgb(var(--md-sys-light-ranking-gold))",
        "light-ranking-silver": "rgb(var(--md-sys-light-ranking-silver))",
        "light-ranking-bronze": "rgb(var(--md-sys-light-ranking-bronze))",
          "dark-ranking-gold": "rgb(var(--md-sys-dark-ranking-gold))",
          "dark-ranking-silver": "rgb(var(--md-sys-dark-ranking-silver))",
          "dark-ranking-bronze": "rgb(var(--md-sys-dark-ranking-bronze))",
        "dark-success": "rgb(var(--md-sys-dark-success))",
        "dark-on-success": "rgb(var(--md-sys-dark-on-success))",
        "dark-success-container": "rgb(var(--md-sys-dark-success-container))",
        "dark-on-success-container": "rgb(var(--md-sys-dark-on-success-container))",
        "light-league-gold": "rgb(var(--md-sys-light-league-gold))",
        "light-league-silver": "rgb(var(--md-sys-light-league-silver))",
        "light-league-bronze": "rgb(var(--md-sys-light-league-bronze))",
        "dark-league-gold": "rgb(var(--md-sys-dark-league-gold))",
        "dark-league-silver": "rgb(var(--md-sys-dark-league-silver))",
        "dark-league-bronze": "rgb(var(--md-sys-dark-league-bronze))",
        "light-league-platinum": "rgb(var(--md-sys-light-league-platinum))",
        "light-league-diamond": "rgb(var(--md-sys-light-league-diamond))",
        "light-league-legend": "rgb(var(--md-sys-light-league-legend))",
        "dark-league-platinum": "rgb(var(--md-sys-dark-league-platinum))",
        "dark-league-diamond": "rgb(var(--md-sys-dark-league-diamond))",
        "dark-league-legend": "rgb(var(--md-sys-dark-league-legend))",
      },
    },
  },
  plugins: [
    require("@tailwindcss/forms"),
    require("@tailwindcss/aspect-ratio"),
    require("@tailwindcss/typography"),
    require("@tailwindcss/container-queries"),
  ],
};
