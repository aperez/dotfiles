;;; -*- lexical-binding: t -*-

;; init.el is symlinked into the dotfiles repo: keep Customize out of it.
(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(load custom-file t)

;; Editing
(setq-default indent-tabs-mode nil)
(setq require-final-newline t
      use-short-answers t)
(electric-pair-mode)
(editorconfig-mode)

;; State across sessions: minibuffer history, recent files, cursor position
(savehist-mode)
(recentf-mode)
(save-place-mode)

;; Files
(setq auto-revert-avoid-polling t
      global-auto-revert-non-file-buffers t
      create-lockfiles nil
      backup-directory-alist `(("." . ,(expand-file-name "backups" user-emacs-directory))))
(global-auto-revert-mode)

;; UI
(add-hook 'prog-mode-hook #'display-line-numbers-mode)
(global-hl-line-mode)
(pixel-scroll-precision-mode)
(which-key-mode)
(setq project-mode-line t)

;; Minibuffer completion
(use-package vertico
  :init (vertico-mode))

(use-package orderless
  :custom
  (completion-styles '(orderless basic))
  ;; Files: keep partial-completion so ~/d/h/e expands to ~/dotfiles/home/emacs
  (completion-category-overrides '((file (styles partial-completion))))
  (completion-pcm-leading-wildcard t))

(use-package marginalia
  :init (marginalia-mode))

(use-package consult
  :bind (("C-s"     . consult-line)
         ("C-x b"   . consult-buffer)
         ("C-x 4 b" . consult-buffer-other-window)
         ("C-x p b" . consult-project-buffer)
         ("M-y"     . consult-yank-pop)
         ("M-g g"   . consult-goto-line)
         ("M-g i"   . consult-imenu)
         ("M-s r"   . consult-ripgrep)
         ("M-s f"   . consult-fd))
  :custom
  (xref-show-xrefs-function #'consult-xref)
  (xref-show-definitions-function #'consult-xref))

(load-theme 'base16-default-dark t)

(load (expand-file-name (system-name) user-emacs-directory) t)

(envrc-global-mode)
