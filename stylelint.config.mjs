/** @type {import("stylelint").Config} */
export default {
  extends: ["stylelint-config-standard-scss", "stylelint-config-recess-order"],
  ignoreFiles: ["index.scss", "vendor/**"],
  rules: {
    "declaration-empty-line-before": null,
    "scss/dollar-variable-empty-line-before": null
  }
};
