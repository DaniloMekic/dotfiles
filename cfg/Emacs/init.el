;;; init.el -*- lexical-binding: t; -*-

;; Enable absolute line numbering.
(global-display-line-numbers-mode 1)

(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)

(add-to-list 'package-selected-packages 'catppuccin-theme)
(unless (package-installed-p 'catppuccin-theme)
  (package-refresh-contents)
  (package-install 'catppuccin-theme :dont-select))

(load-theme 'catppuccin :no-confirm)
