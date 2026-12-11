;;; herbsi-python.el --- Python editing -*- lexical-binding: t -*-
;;; Commentary:
;;; Code:


(use-feature python
  :defer t
  :config
  (setopt python-shell-interpreter "uv")
  (setopt python-shell-interpreter-args "run -- ipython -i --simple-prompt")
  (setopt python-check-command "ruff check"))



(provide 'herbsi-python)
;;; herbsi-python.el ends here
