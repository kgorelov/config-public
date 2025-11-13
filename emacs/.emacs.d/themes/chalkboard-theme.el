;;; chalkboard-theme.el --- Custom face theme for Emacs  -*-coding: utf-8 -*-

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

(deftheme chalkboard
  "Chalkboard theme.")

(let ((class '((class color) (min-colors 89))))
  (custom-theme-set-faces
   'chalkboard
   `(default ((,class (:background "#10281a" :foreground "gray95"))))
   `(cursor ((,class (:background "gray95"))))
   ;; Highlighting faces
   `(fringe ((,class (:background "#10281a"))))
   `(highlight ((,class (:background "gray30" :foreground "gray95"
			 :underline t))))
   `(region ((,class (:background "gray30" :foreground "gray95"))))
   `(secondary-selection ((,class (:background "gray30" :foreground "gray95"))))
   `(isearch ((,class (:background "gray45" :foreground "gray95"))))
   `(lazy-highlight ((,class (:background "gray30" :foreground "gray95"))))
   ;; Mode line faces
   `(mode-line ((,class (:background "gray40" :foreground "gray90"))))
   `(mode-line-inactive ((,class (:background "gray40" :foreground "gray90"))))
   ;; Escape and prompt faces
   `(minibuffer-prompt ((,class (:foreground "gray85"))))
   `(escape-glyph ((,class (:foreground "gray85" :weight bold))))
   ;; Font lock faces
   `(font-lock-builtin-face ((,class (:foreground "gray85"))))
   `(font-lock-comment-face ((,class (:foreground "gray50"))))
   `(font-lock-constant-face ((,class (:foreground "gray85"))))
   `(font-lock-function-name-face ((,class (:foreground "gray95"))))
   `(font-lock-keyword-face ((,class (:foreground "gray90" :weight bold))))
   `(font-lock-string-face ((,class (:foreground "gray85"))))
   `(font-lock-type-face ((,class (:foreground "gray85" :weight bold))))
   `(font-lock-variable-name-face ((,class (:foreground "white"))))
   `(font-lock-warning-face ((,class (:foreground "white"))))
   ;; Button and link faces
   `(link ((,class (:foreground "green2" :underline t))))
   `(link-visited ((,class (:foreground "green4" :underline t))))
   `(button ((,class (:background "gray50" :foreground "white"))))
   `(header-line ((,class (:background "gray40" :foreground "white"))))
   ;; Gnus faces
   `(gnus-group-news-1 ((,class (:weight bold :foreground "gray90"))))
   `(gnus-group-news-1-low ((,class (:foreground "gray80"))))
   `(gnus-group-news-2 ((,class (:weight bold :foreground "gray80"))))
   `(gnus-group-news-2-low ((,class (:foreground "gray75"))))
   `(gnus-group-news-3 ((,class (:weight bold :foreground "gray70"))))
   `(gnus-group-news-3-low ((,class (:foreground "gray70"))))
   `(gnus-group-news-4 ((,class (:weight bold :foreground "gray80"))))
   `(gnus-group-news-4-low ((,class (:foreground "gray75"))))
   `(gnus-group-news-5 ((,class (:weight bold :foreground "gray75"))))
   `(gnus-group-news-5-low ((,class (:foreground "gray70"))))
   `(gnus-group-news-low ((,class (:foreground "gray70"))))
   `(gnus-group-mail-1 ((,class (:weight bold :foreground "gray90"))))
   `(gnus-group-mail-1-low ((,class (:foreground "gray80"))))
   `(gnus-group-mail-2 ((,class (:weight bold :foreground "gray80"))))
   `(gnus-group-mail-2-low ((,class (:foreground "gray75"))))
   `(gnus-group-mail-3 ((,class (:weight bold :foreground "gray75"))))
   `(gnus-group-mail-3-low ((,class (:foreground "gray70"))))
   `(gnus-group-mail-low ((,class (:foreground "gray70"))))
   `(gnus-header-content ((,class (:foreground "white"))))
   `(gnus-header-from ((,class (:weight bold :foreground "gray90"))))
   `(gnus-header-subject ((,class (:foreground "white"))))
   `(gnus-header-name ((,class (:foreground "gray90"))))
   `(gnus-header-newsgroups ((,class (:foreground "gray80"))))
   ;; Message faces
   `(message-header-name ((,class (:foreground "gray80" :weight bold))))
   `(message-header-cc ((,class (:foreground "gray80"))))
   `(message-header-other ((,class (:foreground "gray80"))))
   `(message-header-subject ((,class (:foreground "gray90"))))
   `(message-header-to ((,class (:foreground "gray90"))))
   `(message-cited-text ((,class (:foreground "gray80"))))
   `(message-separator ((,class (:foreground "gray75" :weight bold))))))

(custom-theme-set-variables
 'chalkboard
 '(ansi-color-names-vector ["gray90" "gray85" "gray80" "gray75"
			    "gray70" "gray65" "gray60" "white"]))

(provide-theme 'chalkboard)

;; Local Variables:
;; no-byte-compile: t
;; End:

;;; chalkboard-theme.el ends here
