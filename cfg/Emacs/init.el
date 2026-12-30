;;; init.el -*- lexical-binding: t; -*-

;; Keep Custom settings written by Emacs out of init.el
(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(load custom-file 'noerror)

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
;;; KEYBINDINGS
;; **************************************************
(keymap-global-set "M-o" 'other-window)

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

;; Visualize non-printing characters and highlight formatting issues,
;; except highlighting lines longer than 80 columns
(require 'whitespace)
(setq whitespace-style (remq 'lines whitespace-style))
(global-whitespace-mode 1)

;; Display the cursor's current horizontal column position in the mode line
(column-number-mode 1)

;; **************************************************
;;; PACKAGES
;; **************************************************
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)

;; https://github.com/protesilaos/doric-themes
(use-package doric-themes
  :ensure t
  :demand t
  :config
  ;; These are the default values.
  (setq doric-themes-to-toggle '(doric-light doric-dark))
  (setq doric-themes-to-rotate doric-themes-collection)

  (doric-themes-select 'doric-dark)

  :bind
  (("<f5>" . doric-themes-toggle)
   ("C-<f5>" . doric-themes-select)
   ("M-<f5>" . doric-themes-rotate)))

;; **************************************************
;;; TREE-SITTER
;; **************************************************
;;;; Tree-sitter Components:
;;;;; 1. The Grammar (grammar.js) written in JavaScript DSL
;;;;; 2. The Language Parser (parser.c / .so / .dylib)
;; The Tree-sitter CLI compiles grammar.js into an intermediate grammar.json,
;; and then generates a self-contained parser.c file.
;; This C code is compiled to a shared library (.so), which the editor loads.
;; Tree-sitter documentation differentiates between the grammar and the parser.
;; Emacs uses a different terminology from upstream Tree-sitter,
;; conflating the concepts of grammar and parser under the single term grammar
;;;;; 3. The Core Runtime (libtree-sitter)
;;;;; 4. Queries & Host Bindings
;; S-expression queries (.scm), pattern-matching files,
;; such as highlights.scm or indents.scm, and language bindings,
;; since the core runtime and compiled parsers expose a standard C ABI,
;; where host applications in Rust, Python, Go, or Elisp
;; interact with them through Foreign Function Interfaces (FFI).

;; Languages Emacs supports itself
(require 'treesit)
(setopt treesit-auto-install-grammar 'always) ; or 'ask
;; Remap classic major modes to their Tree-sitter equivalents,
;; by updating major-mode-remap-alist under the hood
(setopt treesit-enabled-modes t)
;; Set syntax highlighting to the highest level
;; 1 = minimal (comments, definitions)
;; 2 = basic (keywords, strings, data types)
;; 3 = default (assignments, numbers, constants, and built-ins)
;; 4 = maximum (highlights operators, delimiters, brackets, and punctuation)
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

;; **************************************************
;;; LSP SERVERS
;; **************************************************
(use-package eglot
             :ensure nil
             :hook ((c-mode c++-mode c-ts-mode c++-ts-mode python-base-mode lua-mode lua-ts-mode sh-base-mode) . eglot-ensure)
             :bind (:map eglot-mode-map
                         ("C-c r" . eglot-rename)
                         ("C-c a" . eglot-code-actions)
                         ("C-c f" . eglot-format)))

