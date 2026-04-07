;; ===============================
;; Basic UI / Behavior
;; ===============================

(setq inhibit-startup-message t)

(scroll-bar-mode -1)
(tool-bar-mode -1)
(tooltip-mode -1)
(set-fringe-mode 10)
(menu-bar-mode -1)

(setq visible-bell t)

(set-face-attribute 'default nil :font "Liberation Mono")

(load-theme 'wombat t)

(setq frame-title-format "%b")

(setq display-line-numbers-type 'relative)
(global-display-line-numbers-mode 1)


;; ===============================
;; Python Keybinding
;; ===============================

(defun run-python-file ()
  (interactive)
  (async-shell-command
   (concat "python3 " (shell-quote-argument (buffer-file-name)))))

(with-eval-after-load 'python
  (define-key python-mode-map (kbd "C-c C-p") #'run-python-file))


;; ===============================
;; Package System
;; ===============================

(require 'package)

(setq package-archives
      '(("melpa" . "https://melpa.org/packages/")
        ("gnu"   . "https://elpa.gnu.org/packages/")
        ("org"   . "https://orgmode.org/elpa/")))

(package-initialize)

(unless package-archive-contents
  (package-refresh-contents))

(unless (package-installed-p 'use-package)
  (package-install 'use-package))

(require 'use-package)
(setq use-package-always-ensure t)


;; ===============================
;; Packages
;; ===============================

;; Flycheck
(use-package flycheck
  :hook ((python-mode . flycheck-mode)
         (js-mode . flycheck-mode)))

;; Vterm
(use-package vterm)


;; ===============================
;; Completion System (CORRECT SETUP)
;; CAPF + Corfu + CAPE
;; ===============================

;; Corfu (UI)
(use-package corfu
  :defer t
  :custom
  (corfu-auto t)
  (corfu-auto-delay 0.2)
  (corfu-auto-prefix 2)
  (corfu-cycle t)
  (corfu-preselect 'prompt)

  :init
  (global-corfu-mode))

;; Emacs completion behavior
(use-package emacs
  :custom
  (tab-always-indent 'complete)
  (completion-cycle-threshold 3))

;; Dabbrev (text-based completion)
(use-package dabbrev
  :bind (("M-/" . dabbrev-completion)
         ("C-M-/" . dabbrev-expand)))

;; CAPE (extra sources)
(use-package cape
  :init
  (add-to-list 'completion-at-point-functions #'cape-dabbrev)
  (add-to-list 'completion-at-point-functions #'cape-file)
  (add-to-list 'completion-at-point-functions #'cape-keyword))

;; Optional: better filtering (recommended)
(use-package orderless
  :custom
  (completion-styles '(orderless basic))
  (completion-category-overrides '((file (styles partial-completion))))
  (completion-category-defaults nil))
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages '(cape corfu flycheck magit orderless vterm)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )


;; ===============================
;; Mgit config
;; ===============================

(use-package magit
  :ensure t)

