;;; herbsi-howm.el --- howm -*- lexical-binding: t -*-
;;; Commentary:
;;; Code:


(defun herbsi-howm-memo-file ()
  "Return a fresh howm memo file for `org-capture'."
  (require 'howm)
  (expand-file-name (howm-file-name) howm-directory))


(defun herbsi-howm-strip-keys ()
  "Remove every binding howm installs outside its own UI buffers."
  (mapc (lambda (entry)
          (let ((k (nth 0 entry))
                (list-mode-p (nth 2 entry))
                (global-p (nth 3 entry)))
            (when global-p
              (define-key global-map (concat howm-prefix k) nil))
            (when list-mode-p
              (dolist (m (list howm-view-summary-mode-map
                               howm-view-contents-mode-map))
                (define-key m k nil)
                (define-key m (concat howm-prefix k) nil)))))
        howm-default-key-table)

  (define-key global-map howm-prefix nil)
  (setcdr howm-mode-map nil)
  (define-key howm-menu-mode-map "\C-h" nil)
  (define-key riffle-summary-mode-map "\C-h" nil)
  (define-key howm-view-contents-mode-map "\C-h" nil))


(use-package howm
  :init
  (require 'howm-org)
  (setopt howm-file-name-format "%Y%m%dT%H%M%S.org")
  (setopt howm-follow-theme t)
  (with-eval-after-load 'org-capture
    (add-to-list 'org-capture-templates
                 '("h" "Howm memo" entry
                   (file herbsi-howm-memo-file)
                   "* %?\n%U\n"
                   :empty-lines 1
                   :no-save t
                   :jump-to-captured t
                   :kill-buffer t)))
  :hook (text-mode-hook . howm-mode)
  :config
  (setopt howm-home-directory org-directory)
  (setopt howm-directory org-directory)
  (setopt howm-keyword-file (expand-file-name ".howm-keys" howm-home-directory))
  (setopt howm-history-file (expand-file-name ".howm-history" howm-home-directory))
  (setopt howm-view-use-grep t)
  (setopt howm-view-grep-command "rg")
  (setopt howm-view-grep-option "-nH --no-heading --color never")
  (setq howm-view-grep-expr-option nil)
  (setq howm-view-grep-extended-option nil)
  (setopt howm-view-grep-fixed-option "-F")
  (setopt howm-view-grep-file-stdin-option nil)

  (define-advice howm-exclude-p (:around (_ filename) whitelist)
    (not (string-match-p "\\.\\(org\\|md\\|txt\\|typ\\)$" filename)))

  (herbsi-howm-strip-keys))



(provide 'herbsi-howm)
;;; herbsi-howm.el ends here
