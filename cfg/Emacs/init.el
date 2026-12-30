;;; init.el -*- lexical-binding: t; -*-

(add-to-list 'load-path (expand-file-name "modules" user-emacs-directory))
(require 'init-lsp)

(keymap-global-set "M-o" 'other-window)

;; Completion
(setq tab-always-indent 'complete             ; TAB indents, then completes
      completions-format 'one-column          ; Vertical list
      completions-max-height 15
      completion-auto-select 'second-tab)     ; Second TAB jumps into the list

;; Grey inline suggestions while typing, TAB accepts
(add-hook 'prog-mode-hook #'completion-preview-mode)

;; Use spaces instead of literal tabs globally
(setq-default indent-tabs-mode nil)

;; Set TAB stops at every 4 characters
(setq-default tab-width 4)

;; Sync terminal Emacs with system clipboard
(use-package xclip
  :ensure t
  :config
  (xclip-mode 1))

;; **************************************************
;;; UI
;; **************************************************

;; Disable title bar (GUI frame), rendered via CSD (Client-Side Decoration)
(add-to-list 'default-frame-alist '(undecorated . t))

;; Font (GUI frames)
(add-to-list 'default-frame-alist '(font . "JetBrainsMono Nerd Font-12"))

;; Enable absolute line numbering.
(global-display-line-numbers-mode 1)
;; Disable tool bar, menu bar, and scroll bar
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
;; Visualize whitespace characters (spaces, tabs, newlines, and trailing whitespace) across all buffers
(global-whitespace-mode 1)

;; Display the cursor's current horizontal column position in the mode line
(column-number-mode 1)

;; **************************************************
;;; PACKAGES
;; **************************************************
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)

(add-to-list 'package-selected-packages 'catppuccin-theme)
(unless (package-installed-p 'catppuccin-theme)
  (package-refresh-contents)
  (package-install 'catppuccin-theme :dont-select))

(load-theme 'catppuccin :no-confirm)

;; **************************************************
;;; TREE-SITTER
;; **************************************************
;;;; Tree-sitter Components
;;;;; 1. The Grammar (grammar.js) written in JavaScript DSL
;; The grammar defines the syntax rules, token patterns, operator precedence, and structural hierarchy of a specific programming language.
;;;;; 2. The Language Parser (parser.c / .so / .dylib)
;; The Tree-sitter CLI compiles grammar.js into an intermediate grammar.json, and then generates a self-contained parser.c file. This C code is compiled to a shared library (.so), which the editor loads. Standard Tree-sitter documentation differentiates between the grammar (grammar.js source rules) and the parser (the compiled C code), Emacs's manual, variables, and commands conflate the two into "language grammar."
;;;;; 3. The Core Runtime (libtree-sitter)
;;;;; 4. Queries & Host Bindings
;; S-expression queries (.scm), pattern-matching files (such as highlights.scm or indents.scm), and language bindings, since the core runtime and compiled parsers expose a standard C ABI, where host applications in Rust, Python, Go, or Elisp interact with them through Foreign Function Interfaces (FFI).
;; Languages Emacs supports itself
(require 'treesit) ; https://github.com/emacs-mirror/emacs/blob/master/lisp/treesit.el
(setopt treesit-auto-install-grammar 'always) ; or 'ask
(setopt treesit-enabled-modes t) ;  Automatically remap all classic major modes (like c-mode or python-mode) to their Tree-sitter equivalents (c-ts-mode, python-ts-mode) by updating major-mode-remap-alist under the hood
(setopt treesit-font-lock-level 4) ; Set syntax highlighting to the highest detail level (1 = minimal comments/definitions, 3 = default, 4 = highlights operators, delimiters, brackets, and punctuation)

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
 '(package-selected-packages '(catppuccin-theme powershell-ts-mode xclip))
 '(package-vc-selected-packages
   '((powershell-ts-mode :vc-backend Git :url
                         "https://github.com/dmille56/powershell-ts-mode"))))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )

