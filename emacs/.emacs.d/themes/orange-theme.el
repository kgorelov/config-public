;;; orange-theme.el --- Custom face theme for Emacs  -*-coding: utf-8 -*-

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

(deftheme orange
  "Orange theme.")

(let ((class '((class color) (min-colors 89))))
  (custom-theme-set-faces
   'orange
   `(default ((,class (:background "black" :foreground "orange"))))
   `(cursor ((,class (:background "gold"))))
   ;; Highlighting faces
   `(fringe ((,class (:background "black"))))
   `(highlight ((,class (:background "SaddleBrown" :foreground "orange1"
			 :underline t))))
   `(region ((,class (:background "SaddleBrown" :foreground "orange1"))))
   `(secondary-selection ((,class (:background "orange4" :foreground "orange2"))))
   `(isearch ((,class (:background "DarkOrange4" :foreground "orange1"))))
   `(lazy-highlight ((,class (:background "DarkOrange4" :foreground "orange1"))))
   ;; Mode line faces
   `(mode-line ((,class (:background "DarkOrange4" :foreground "orange1"))))
   `(mode-line-inactive ((,class (:background "DarkOrange4" :foreground "orange1"))))
   ;; Escape and prompt faces
   `(minibuffer-prompt ((,class (:foreground "orange2"))))
   `(escape-glyph ((,class (:foreground "orange2" :weight bold))))
   ;; Font lock faces
   `(font-lock-builtin-face ((,class (:foreground "gold3"))))
   `(font-lock-comment-face ((,class (:foreground "DarkOrange3"))))
   `(font-lock-constant-face ((,class (:foreground "orange3"))))
   `(font-lock-function-name-face ((,class (:foreground "orange2"))))
   `(font-lock-keyword-face ((,class (:foreground "orange1" :weight bold))))
   `(font-lock-string-face ((,class (:foreground "OrangeRed1"))))
   `(font-lock-type-face ((,class (:foreground "gold3" :weight bold))))
   `(font-lock-variable-name-face ((,class (:foreground "orange"))))
   `(font-lock-warning-face ((,class (:foreground "OrangeRed2"))))
   ;; Button and link faces
   `(link ((,class (:foreground "yellow2" :underline t))))
   `(link-visited ((,class (:foreground "gold3" :underline t))))
   `(button ((,class (:background "orange4" :foreground "orange"))))
   `(header-line ((,class (:background "DarkOrange4" :foreground "orange"))))
   ;; Gnus faces
   `(gnus-group-news-1 ((,class (:weight bold :foreground "orange1"))))
   `(gnus-group-news-1-low ((,class (:foreground "orange2"))))
   `(gnus-group-news-2 ((,class (:weight bold :foreground "orange2"))))
   `(gnus-group-news-2-low ((,class (:foreground "orange3"))))
   `(gnus-group-news-3 ((,class (:weight bold :foreground "orange3"))))
   `(gnus-group-news-3-low ((,class (:foreground "orange4"))))
   `(gnus-group-news-4 ((,class (:weight bold :foreground "DarkOrange2"))))
   `(gnus-group-news-4-low ((,class (:foreground "DarkOrange3"))))
   `(gnus-group-news-5 ((,class (:weight bold :foreground "DarkOrange3"))))
   `(gnus-group-news-5-low ((,class (:foreground "DarkOrange4"))))
   `(gnus-group-news-low ((,class (:foreground "OrangeRed3"))))
   `(gnus-group-mail-1 ((,class (:weight bold :foreground "orange1"))))
   `(gnus-group-mail-1-low ((,class (:foreground "orange2"))))
   `(gnus-group-mail-2 ((,class (:weight bold :foreground "orange2"))))
   `(gnus-group-mail-2-low ((,class (:foreground "orange3"))))
   `(gnus-group-mail-3 ((,class (:weight bold :foreground "orange3"))))
   `(gnus-group-mail-3-low ((,class (:foreground "orange4"))))
   `(gnus-group-mail-low ((,class (:foreground "yellow3"))))
   `(gnus-header-content ((,class (:foreground "orange"))))
   `(gnus-header-from ((,class (:weight bold :foreground "orange1"))))
   `(gnus-header-subject ((,class (:foreground "orange"))))
   `(gnus-header-name ((,class (:foreground "orange1"))))
   `(gnus-header-newsgroups ((,class (:foreground "orange2"))))
   ;; Message faces
   `(message-header-name ((,class (:foreground "orange2" :weight bold))))
   `(message-header-cc ((,class (:foreground "orange2"))))
   `(message-header-other ((,class (:foreground "orange3"))))
   `(message-header-subject ((,class (:foreground "orange1"))))
   `(message-header-to ((,class (:foreground "orange1"))))
   `(message-cited-text ((,class (:foreground "orange2"))))
   `(message-separator ((,class (:foreground "orange4" :weight bold))))))

(custom-theme-set-variables
 'orange
 '(ansi-color-names-vector ["orange4" "orange2" "orange3" "orange2"
			    "DarkOrange2" "DarkOrange3" "orange1" "orange"]))

(provide-theme 'orange)

;; Local Variables:
;; no-byte-compile: t
;; End:

;;; orange-theme.el ends here
