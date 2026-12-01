;;; early-init.el --- Early startup configuration  -*- lexical-binding: t; -*-

;;; Commentary:
;; Loaded before the package system and the first frame are initialised.
;; Settings here take effect before any UI is drawn.

;;; Code:

;; Avoid garbage collection during startup, then restore a sane threshold.
(setq gc-cons-threshold most-positive-fixnum)
(add-hook 'emacs-startup-hook
          (lambda () (setq gc-cons-threshold (* 16 1024 1024))))

(setq native-comp-async-report-warnings-errors 'silent)

(setq package-archives '(("gnu" . "https://elpa.gnu.org/packages/")
                         ("nongnu" . "https://elpa.nongnu.org/nongnu/")
                         ("melpa" . "https://melpa.org/packages/")))

;; Hide the menu bar, tool bar and scroll bars, and set the font, via frame
;; parameters so they are never drawn and also apply to emacsclient frames.
(push '(menu-bar-lines . 0) default-frame-alist)
(push '(tool-bar-lines . 0) default-frame-alist)
(push '(vertical-scroll-bars) default-frame-alist)
(push '(font . "Hack") default-frame-alist)

;;; early-init.el ends here
