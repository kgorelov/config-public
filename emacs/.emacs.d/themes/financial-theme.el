;;; financial-theme.el --- Custom face theme for Emacs  -*-coding: utf-8 -*-

;; Copyright (C) 2011-2012 Free Software Foundation, Inc.

;; Author: Kirill Gorelov <kgorelov@yandex-team.ru>

;; This file is part of GNU Emacs.

;; GNU Emacs is free software: you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation, either version 3 of the License, or
;; (at your option) any later version.

;; GNU Emacs is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.

;; You should have received a copy of the GNU General Public License
;; along with GNU Emacs.  If not, see <http://www.gnu.org/licenses/>.

;;; Code:

(deftheme financial
  "Financial theme.")

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Palette
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Default
;; (defconst financial-orange "#D78E22"
;;   "A custom color named FinancialOrange.")
;; (defconst financial-orange2 "#FB8B1E"
;;   "A custom color named FinancialOrange.")

;; ;; Red
;; (defconst financial-red2 "#CC152D"
;;   "A custom color named FinancialRed2.")
;; (defconst financial-red3 "#CD4B4B"
;;   "A custom color named FinancialRed3.")

(defconst financial-red "#870F1E" "Financial Red")
(defconst financial-purple "#5E2750" "Financial Purple.")
(defconst financial-orange "#D78E22" "Financial Orange.")
(defconst financial-orange2 "#E69824" "Financial Orange2.")
(defconst financial-orange3 "#F2A026" "Financial Orange3.")
(defconst financial-orange-dark "#B3761C" "Financial Orange Dark.")
(defconst market-green "#4CAF50" "Market Green.")
(defconst loss-red "#E53935" "Loss Red.")
(defconst dark-gray "#232323" "Dark Gray.")
(defconst neutral-gray "#B0BEC5" "Neutral Gray.")
(defconst midnight-blue "#003366" "Midnight Blue.")
(defconst highlight-yellow "#FFEB3B" "Highlight Yellow.")
(defconst data-cyan "#00ACC1" "Data Cyan.")
(defconst background-black "#000000" "Background Black.")
(defconst text-white "#FFFFFF" "Text White.")
(defconst financial-gold "#FFA028"  "Financial Gold.")

(let ((class '((class color) (min-colors 89))))
  (custom-theme-set-faces
   'financial

   `(default ((,class (:background "black" :foreground ,financial-orange))))
   `(cursor ((,class (:background ,market-green))))

   ;; Highlighting faces
   `(fringe ((,class (:background "black"))))
   `(highlight ((,class (:background ,financial-red :foreground ,financial-orange :underline t))))
   `(region ((,class (:background ,financial-purple :foreground ,financial-orange))))
   `(secondary-selection ((,class (:background ,financial-orange-dark :foreground ,financial-gold))))
   `(isearch ((,class (:background ,highlight-yellow :foreground ,financial-orange-dark))))
   `(lazy-highlight ((,class (:background ,financial-orange-dark :foreground ,financial-orange2))))

   ;; Mode line faces
   `(mode-line ((,class (:background ,financial-red :foreground ,financial-orange))))
   `(mode-line-inactive ((,class (:background ,dark-gray :foreground ,financial-orange))))

   ;; Escape and prompt faces
   `(minibuffer-prompt ((,class (:foreground ,financial-orange))))
   `(escape-glyph ((,class (:foreground ,financial-orange2 :weight bold))))

   ;; Font lock faces
   `(font-lock-builtin-face ((,class (:foreground ,financial-gold))))
   `(font-lock-comment-face ((,class (:foreground ,neutral-gray))))
   `(font-lock-constant-face ((,class (:foreground ,financial-orange3))))
   `(font-lock-function-name-face ((,class (:background ,dark-gray :foreground ,financial-orange2))))
   `(font-lock-keyword-face ((,class (:foreground ,market-green :weight bold))))
   `(font-lock-string-face ((,class (:foreground ,data-cyan))))
   `(font-lock-number-face ((,class (:foreground ,market-green))))
   `(font-lock-type-face ((,class (:foreground ,financial-orange3 :weight bold))))
   `(font-lock-variable-name-face ((,class (:foreground ,financial-gold))))
   `(font-lock-warning-face ((,class (:foreground ,loss-red))))

   ;; Button and link faces
   `(link ((,class (:foreground ,data-cyan :underline t))))
   `(link-visited ((,class (:foreground ,financial-purple :underline t))))
   `(button ((,class (:background ,financial-orange :foreground "black"))))
   `(header-line ((,class (:background ,dark-gray :foreground "orange"))))
   ;; Gnus faces
   `(gnus-group-news-1 ((,class (:weight bold :foreground ,financial-orange))))
   `(gnus-group-news-1-low ((,class (:foreground ,financial-orange2))))
   `(gnus-group-news-2 ((,class (:weight bold :foreground ,financial-orange2))))
   `(gnus-group-news-2-low ((,class (:foreground ,financial-orange3))))
   `(gnus-group-news-3 ((,class (:weight bold :foreground ,financial-orange3))))
   `(gnus-group-news-3-low ((,class (:foreground ,financial-orange-dark))))
   `(gnus-group-news-4 ((,class (:weight bold :foreground ,financial-orange2))))
   `(gnus-group-news-4-low ((,class (:foreground ,financial-orange-dark))))
   `(gnus-group-news-5 ((,class (:weight bold :foreground ,financial-orange))))
   `(gnus-group-news-5-low ((,class (:foreground ,financial-orange-dark))))
   `(gnus-group-news-low ((,class (:foreground ,loss-red))))

   `(gnus-group-mail-1 ((,class (:weight bold :foreground ,financial-orange))))
   `(gnus-group-mail-1-low ((,class (:foreground ,financial-orange-dark))))
   `(gnus-group-mail-2 ((,class (:weight bold :foreground ,financial-orange2))))
   `(gnus-group-mail-2-low ((,class (:foreground ,financial-orange-dark))))
   `(gnus-group-mail-3 ((,class (:weight bold :foreground ,financial-orange3))))
   `(gnus-group-mail-3-low ((,class (:foreground ,financial-orange-dark))))
   `(gnus-group-mail-low ((,class (:foreground ,financial-orange-dark))))
   `(gnus-header-content ((,class (:foreground ,financial-orange))))
   `(gnus-header-from ((,class (:weight bold :foreground ,financial-gold))))
   `(gnus-header-subject ((,class (:foreground ,financial-gold))))
   `(gnus-header-name ((,class (:foreground ,market-green))))
   `(gnus-header-newsgroups ((,class (:foreground ,neutral-gray))))

   ;; Message faces
   `(message-header-name ((,class (:foreground ,market-green :weight bold))))
   `(message-header-cc ((,class (:foreground ,financial-gold))))
   `(message-header-other ((,class (:foreground ,financial-orange))))
   `(message-header-subject ((,class (:foreground ,highlight-yellow))))
   `(message-header-to ((,class (:foreground ,market-green))))
   `(message-cited-text ((,class (:foreground ,neutral-gray))))
   `(message-separator ((,class (:foreground ,financial-orange :weight bold))))

   ;; Dired
   ;; (set-face-attribute 'dired-directory nil :foreground ,financial-gold :weight 'bold)
   ;; (set-face-attribute 'dired-directory nil :foreground financial-gold :weight 'bold)
   ;; (set-face-foreground 'dired-directory market-green)



   ;; `(default ((t (:background ,background-black :foreground ,text-white))))
   ;; `(highlight ((t (:background ,highlight-yellow :foreground ,background-black))))
   `(error ((t (:foreground ,loss-red :weight bold))))
   `(success ((t (:foreground ,market-green :weight bold))))
   `(warning ((t (:foreground ,financial-orange :weight bold))))
   ;; `(link ((t (:foreground ,data-cyan :underline t))))
   ;; `(region ((t (:background ,neutral-gray :foreground ,background-black))))


   ;; EShell
   `(eshell-prompt ((,class (:foreground ,market-green :weight bold))))
   
   ) ;; end of custom-theme-set-faces
  )

(custom-theme-set-variables
 'financial
 '(ansi-color-names-vector [,financial-orange ,financial-orange2 ,financial-orange3
			    ,financial-orange-dark, "DarkOrange3" "orange1" "orange"]))

(provide-theme 'financial)

;; Local Variables:
;; no-byte-compile: t
;; End:

;;; financial-theme.el ends here
