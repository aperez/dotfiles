;;; -*- lexical-binding: t -*-

(setq inhibit-startup-screen t
      initial-scratch-message nil)

(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)

(push '(background-color . "#262427") default-frame-alist)
(push '(foreground-color . "#fcfcfc") default-frame-alist)

(load (expand-file-name (concat (system-name) "-early") user-emacs-directory) t)
