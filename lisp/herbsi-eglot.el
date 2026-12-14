;;; herbsi-eglot.el --- LSP Support -*- lexical-binding: t -*-
;;; Commentary:
;;; Code:


(use-feature eglot
  :hook (ess-r-mode-hook . eglot-ensure)
  :hook (janet-ts-mode-hook . eglot-ensure)
  :hook ((python-mode-hook python-ts-mode-hook) . eglot-ensure)
  :hook (rustic-mode-hook . eglot-ensure)
  :config
  (setopt eglot-sync-connect nil)
  (setopt eglot-autoshutdown t)
  (setopt eglot-connect-timeout 10)
  (setopt eglot-send-changes-idle-time 0.5)
  (setopt eglot-watch-files-outside-project-root nil)
  (fset #'jsonrpc--log-event #'ignore)
  (add-to-list
   'eglot-server-programs
   '(ess-r-mode . ("air" "language-server")))
  (add-to-list
   'eglot-server-programs
   '(janet-ts-mode . ("janet-lsp" "--stdio")))
  (add-to-list
   'eglot-server-programs
   '((python-base-mode :language-id "python") . ("pyrefly" "lsp")))
  (add-to-list
   'eglot-server-programs
   '(rustic-mode
     ("rust-analyzer" :initializationOptions (:check (:command "clippy")))))
  (add-to-list
   'eglot-server-programs
   '(typst-ts-mode . ("tinymist" "lsp"))))


(use-package consult-eglot
  :after (consult eglot)
  :bind (:map eglot-mode-map ([remap xref-find-apropos] . consult-eglot-symbols)))


(use-feature treesit
  :config
  (dolist (grammar
           '((css "https://github.com/tree-sitter/tree-sitter-css")
             (elisp "https://github.com/Wilfred/tree-sitter-elisp")
             (janet-simple "https://github.com/sogaiu/tree-sitter-janet-simple")
             (json "https://github.com/tree-sitter/tree-sitter-json")
             (lua "https://github.com/tjdevries/tree-sitter-lua")
             (markdown "https://github.com/tree-sitter-grammars/tree-sitter-markdown")
             (nix "https://github.com/nix-community/tree-sitter-nix")
             (org "https://github.com/milisims/tree-sitter-org")
             (python "https://github.com/tree-sitter/tree-sitter-python")
             (r "https://github.com/r-lib/tree-sitter-r")
             (rust "https://github.com/tree-sitter/tree-sitter-rust")
             (toml "https://github.com/tree-sitter/tree-sitter-toml")
             (typst "https://github.com/uben0/tree-sitter-typst")
             (yaml "https://github.com/tree-sitter-grammars/tree-sitter-yaml")))
    (add-to-list 'treesit-language-source-alist grammar))
  (dolist (mapping '((css-mode . css-ts-mode)
                     (json-mode . json-ts-mode)
                     (js-json-mode . json-ts-mode)
                     (python-mode . python-ts-mode)))
    (add-to-list 'major-mode-remap-alist mapping)))



(provide 'herbsi-eglot)
;;; herbsi-eglot.el ends here
