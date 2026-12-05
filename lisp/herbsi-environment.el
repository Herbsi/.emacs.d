;;; herbsi-environment.el --- Setup environment -*- lexical-binding: t -*-
;;; Commentary:
;;; Code:


(use-package buffer-env
  :hook ((hack-local-variables-hook comint-mode-hook) . buffer-env-update)
  :config
  (advice-add 'buffer-env-update :around
              (lambda (fn &rest args)
                (let ((shell-file-name (executable-find "sh")))
                  (apply fn args))))
  (add-to-list 'buffer-env-command-alist '("/\\.envrc\\'" . "direnv exec . env -0")))



(provide 'herbsi-environment)
;;; herbsi-environment.el ends here
