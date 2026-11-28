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

(load-theme 'base16-default-dark t)

(load (expand-file-name (system-name) user-emacs-directory) t)

(envrc-global-mode)
