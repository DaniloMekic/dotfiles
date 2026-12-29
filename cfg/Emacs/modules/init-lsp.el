;;; init-lsp.el --- LSP configuration -*- lexical-binding: t; -*-

(use-package eglot
             :ensure nil
             :hook ((c-mode c++-mode c-ts-mode c++-ts-mode python-base-mode) . eglot-ensure)
             :bind (:map eglot-mode-map
                         ("C-c r" . eglot-rename)
                         ("C-c a" . eglot-code-actions)
                         ("C-c f" . eglot-format)))

(provide 'init-lsp)
