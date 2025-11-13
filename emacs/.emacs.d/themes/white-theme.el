;;; white-theme.el --- Custom face theme for Emacs  -*-coding: utf-8 -*-

;; Copyright (C) 2011-2014 Free Software Foundation, Inc.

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

(deftheme white
  "White theme.")

(let ((class '((class color) (min-colors 89))))
  (custom-theme-set-faces
   'white
   `(default ((,class (:background "white" :foreground "black"))))
   `(cursor ((,class (:background "black"))))
   ;; Highlighting faces
   `(fringe ((,class (:background "white"))))
   `(highlight ((,class (:background "gray80" :foreground "black"
			 :underline t))))
   `(region ((,class (:background "gray85" :foreground "black"))))
   `(secondary-selection ((,class (:background "gray85" :foreground "black"))))
   `(isearch ((,class (:background "gray75" :foreground "black"))))
   `(lazy-highlight ((,class (:background "gray85" :foreground "black"))))
   ;; Mode line faces
   `(mode-line ((,class (:background "gray80" :foreground "black"))))
   `(mode-line-inactive ((,class (:background "gray70" :foreground "black"))))
   ;; Escape and prompt faces
   `(minibuffer-prompt ((,class (:foreground "black"))))
   `(escape-glyph ((,class (:foreground "black" :weight bold))))
   ;; Font lock faces
   `(font-lock-builtin-face ((,class (:foreground "black"))))
   `(font-lock-comment-face ((,class (:foreground "gray44"))))
   `(font-lock-constant-face ((,class (:foreground "black"))))
   `(font-lock-function-name-face ((,class (:foreground "black"))))
   `(font-lock-keyword-face ((,class (:foreground "black" :weight bold))))
   `(font-lock-string-face ((,class (:foreground "black"))))
   `(font-lock-type-face ((,class (:foreground "black" :weight bold))))
   `(font-lock-variable-name-face ((,class (:foreground "black"))))
   `(font-lock-warning-face ((,class (:foreground "black"))))
   ;; Button and link faces
   `(link ((,class (:foreground "black" :underline t))))
   `(link-visited ((,class (:foreground "black" :underline t))))
   `(button ((,class (:background "gray66" :foreground "black"))))
   `(header-line ((,class (:background "white" :foreground "black"))))
   ;; Gnus faces
   `(gnus-group-news-1 ((,class (:weight bold :foreground "black"))))
   `(gnus-group-news-1-low ((,class (:foreground "black"))))
   `(gnus-group-news-2 ((,class (:weight bold :foreground "black"))))
   `(gnus-group-news-2-low ((,class (:foreground "black"))))
   `(gnus-group-news-3 ((,class (:weight bold :foreground "black"))))
   `(gnus-group-news-3-low ((,class (:foreground "black"))))
   `(gnus-group-news-4 ((,class (:weight bold :foreground "black"))))
   `(gnus-group-news-4-low ((,class (:foreground "black"))))
   `(gnus-group-news-5 ((,class (:weight bold :foreground "black"))))
   `(gnus-group-news-5-low ((,class (:foreground "black"))))
   `(gnus-group-news-low ((,class (:foreground "black"))))
   `(gnus-group-mail-1 ((,class (:weight bold :foreground "black"))))
   `(gnus-group-mail-1-low ((,class (:foreground "black"))))
   `(gnus-group-mail-2 ((,class (:weight bold :foreground "black"))))
   `(gnus-group-mail-2-low ((,class (:foreground "black"))))
   `(gnus-group-mail-3 ((,class (:weight bold :foreground "black"))))
   `(gnus-group-mail-3-low ((,class (:foreground "black"))))
   `(gnus-group-mail-low ((,class (:foreground "black"))))
   `(gnus-header-content ((,class (:foreground "black"))))
   `(gnus-header-from ((,class (:weight bold :foreground "black"))))
   `(gnus-header-subject ((,class (:foreground "black"))))
   `(gnus-header-name ((,class (:foreground "black"))))
   `(gnus-header-newsgroups ((,class (:foreground "black"))))
   ;; Message faces
   `(message-header-name ((,class (:foreground "black" :weight bold))))
   `(message-header-cc ((,class (:foreground "black"))))
   `(message-header-other ((,class (:foreground "black"))))
   `(message-header-subject ((,class (:foreground "black"))))
   `(message-header-to ((,class (:foreground "black"))))
   `(message-cited-text ((,class (:foreground "black"))))
   `(message-separator ((,class (:foreground "black" :weight bold))))))

(custom-theme-set-variables
 'white
 '(ansi-color-names-vector ["black" "black" "black" "black"
			    "black" "black" "black" "black"]))

(provide-theme 'white)

;; Local Variables:
;; no-byte-compile: t
;; End:

;;; white-theme.el ends here
