;;; init.el -*- lexical-binding: t; -*-

(keymap-global-set "M-o" 'other-window)

;;; **************************************************
;;; UI
;;; **************************************************

;; Enable absolute line numbering.
(global-display-line-numbers-mode 1)
;; Disable tool bar, menu bar, and scroll bar
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
;; Visualize whitespace characters (spaces, tabs, newlines, and trailing whitespace) across all buffers
(global-whitespace-mode 1)

;;; **************************************************
;;; PACKAGES
;;; **************************************************
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)

(add-to-list 'package-selected-packages 'catppuccin-theme)
(unless (package-installed-p 'catppuccin-theme)
  (package-refresh-contents)
  (package-install 'catppuccin-theme :dont-select))

(load-theme 'catppuccin :no-confirm)

;;; **************************************************
;;; TREE-SITTER
;;; **************************************************

;; Languages Emacs supports itself
(require 'treesit)
(setopt treesit-auto-install-grammar 'always) ; or 'ask
(setopt treesit-enabled-modes t)
(setopt treesit-font-lock-level 4)

;;; PowerShell (not built in)
(add-to-list 'treesit-language-source-alist
             '(powershell "https://github.com/airbus-cert/tree-sitter-powershell" "v0.24.4"))
(unless (treesit-language-available-p 'powershell)
  (treesit-install-language-grammar 'powershell))
(unless (package-installed-p 'powershell-ts-mode)
  (package-vc-install "https://github.com/dmille56/powershell-ts-mode"))
(add-to-list 'auto-mode-alist
              '("\\.ps[dm]?1\\'" . powershell-ts-mode))
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-vc-selected-packages
   '((powershell-ts-mode :vc-backend Git :url
			 "https://github.com/dmille56/powershell-ts-mode"))))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
