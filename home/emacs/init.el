;;; -*- lexical-binding: t -*-

;; init.el is a read-only store copy: keep Customize out of it.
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
(keymap-global-set "M-p" project-prefix-map)
(setopt mode-line-collapse-minor-modes '(which-key-mode eldoc-mode))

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

;; In-buffer completion popup
(use-package corfu
  :custom
  (corfu-popupinfo-delay '(0.5 . 0.2))
  ;; Emacs 30+ offers dictionary words in text modes
  (text-mode-ispell-word-completion nil)
  :init
  (global-corfu-mode)
  (corfu-history-mode)
  (corfu-popupinfo-mode))

(use-package magit
  :bind ("C-x g" . magit-status))

;; Languages: grammars come from Nix, language servers from each
;; project's devshell (via envrc), except Nix tooling which is global.
(setopt treesit-enabled-modes t)

(use-package nix-ts-mode
  :mode "\\.nix\\'")

(use-package markdown-ts-mode
  :mode "\\.md\\'")

(use-package eglot
  :hook ((nix-ts-mode rust-ts-mode) . eglot-ensure)
  :bind (:map eglot-mode-map ("C-c f" . eglot-format-buffer))
  :config
  (add-hook 'before-save-hook (lambda () (when (eglot-managed-p) (eglot-format-buffer))))
  (add-to-list 'eglot-server-programs '(nix-ts-mode . ("nixd")))
  ;; Option completion only in repos with hosts/<this host> (run at project root)
  (setq-default eglot-workspace-configuration
                (lambda (_server)
                  (let ((fmt '(:command ["nixfmt"])))
                    (if (file-exists-p (format "hosts/%s" (system-name)))
                        (let ((host (format "(import %s).%s"
                                            (directory-file-name (expand-file-name default-directory))
                                            (system-name))))
                          `(:nixd (:formatting ,fmt
                                   :options (:nixos (:expr ,(concat host ".options"))
                                             :home-manager (:expr ,(concat host ".options.home-manager.users.type.getSubOptions []"))))))
                      `(:nixd (:formatting ,fmt)))))))

(load-theme 'base16-default-dark t)

(load (expand-file-name (system-name) user-emacs-directory) t)

(envrc-global-mode)
