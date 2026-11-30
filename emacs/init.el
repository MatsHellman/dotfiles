
;;; init.el --- Personal Emacs configuration -*- lexical-binding: t; -*-

;;; ------------------------------------------------------------
;;; Basic settings
;;; ------------------------------------------------------------

(setq inhibit-startup-screen t
      initial-scratch-message nil
      ring-bell-function 'ignore
      make-backup-files t
      backup-directory-alist '(("." . "~/.emacs.d/backups/"))
      auto-save-file-name-transforms
      `((".*" "~/.emacs.d/auto-save/" t))
      create-lockfiles nil
      confirm-kill-emacs 'y-or-n-p
      sentence-end-double-space nil
      require-final-newline t
      scroll-conservatively 10
      scroll-margin 5
      use-short-answers t)

(setq-default
 indent-tabs-mode nil
 tab-width 4
 fill-column 80)

;;; ------------------------------------------------------------
;;; Appearance
;;; ------------------------------------------------------------

(setq frame-title-format '("%b - Emacs"))

(menu-bar-mode 1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(tooltip-mode -1)

(set-fringe-mode 8)
(global-hl-line-mode 1)
(global-display-line-numbers-mode 1)
(column-number-mode 1)
(size-indication-mode 1)
(show-paren-mode 1)

;; Font
(when (display-graphic-p)
  (set-face-attribute 'default nil
                      :family "Fira Code"
                      :height 120))

;;; ------------------------------------------------------------
;;; Package management
;;; ------------------------------------------------------------

(require 'package)

(setq package-archives
      '(("gnu"   . "https://elpa.gnu.org/packages/")
        ("melpa" . "https://melpa.org/packages/")))

(package-initialize)

(require 'use-package)

(setq use-package-always-ensure t)

;;; ------------------------------------------------------------
;;; Theme
;;; ------------------------------------------------------------

(use-package nord-theme
  :ensure t
  :config
  (load-theme 'nord t))

;;; ------------------------------------------------------------
;;; Quality of life
;;; ------------------------------------------------------------

(electric-pair-mode 1)
(delete-selection-mode 1)
(global-auto-revert-mode 1)
(save-place-mode 1)
(recentf-mode 1)
(savehist-mode 1)

(setq recentf-max-saved-items 100
      history-length 100)

;; Better minibuffer completion.
(fido-vertical-mode 1)

;; Line numbers in programming buffers.
(add-hook 'prog-mode-hook #'display-line-numbers-mode)

;;; ------------------------------------------------------------
;;; Git integration
;;; ------------------------------------------------------------

(use-package magit
  :commands (magit-status)
  :bind ("C-x g" . magit-status))

;;; ------------------------------------------------------------
;;; Programming
;;; ------------------------------------------------------------

;; C and C++
(setq-default c-basic-offset 4)

(add-hook 'c-mode-hook
          (lambda ()
            (setq-local indent-tabs-mode nil)))

(add-hook 'c++-mode-hook
          (lambda ()
            (setq-local indent-tabs-mode nil)))

;; JavaScript
(add-hook 'js-mode-hook
          (lambda ()
            (setq-local js-indent-level 2)))

;; Language server support.
;; Install clangd and typescript-language-server separately.

(add-hook 'c-mode-hook #'eglot-ensure)
(add-hook 'c++-mode-hook #'eglot-ensure)
(add-hook 'js-mode-hook #'eglot-ensure)
(add-hook 'js-ts-mode-hook #'eglot-ensure)
(add-hook 'typescript-ts-mode-hook #'eglot-ensure)

;;; ------------------------------------------------------------
;;; Keybindings
;;; ------------------------------------------------------------

(global-set-key (kbd "C-x C-b") #'ibuffer)
(global-set-key (kbd "M-/") #'completion-at-point)
(global-set-key (kbd "C-c r") #'recentf-open-files)

;;; ------------------------------------------------------------
;;; End
;;; ------------------------------------------------------------

(provide 'init)
;;; init.el ends here
