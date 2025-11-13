;;; redshift2-theme.el --- Custom face theme for Emacs  -*-coding: utf-8 -*-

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

(deftheme redshift2
  "Medium-contrast faces with a dark red background.")

(let ((class '((class color) (min-colors 89))))
  (custom-theme-set-faces
   'redshift2
   `(default ((,class (:background "black" :foreground "red1"))))
   `(cursor ((,class (:background "red"))))
   ;; Highlighting faces
   `(fringe ((,class (:background "black"))))
   `(highlight ((,class (:background "red4" :foreground "red"
			 :underline t))))
   `(region ((,class (:background "brown4" :foreground "firebrick3"))))
   `(secondary-selection ((,class (:background "firebrick4" :foreground "firebrick2"))))
   `(isearch ((,class (:background "red4" :foreground "brown2"))))
   `(lazy-highlight ((,class (:background "DarkRed" :foreground "red2"))))
   ;; Mode line faces
   `(mode-line ((,class (:background "DarkRed" :foreground "red2"))))
   `(mode-line-inactive ((,class (:background "DarkRed" :foreground "red3"))))
   ;; Escape and prompt faces
   `(minibuffer-prompt ((,class (:foreground "red2"))))
   `(escape-glyph ((,class (:foreground "red2" :weight bold))))
   ;; Font lock faces
   `(font-lock-builtin-face ((,class (:foreground "red3"))))
   `(font-lock-comment-face ((,class (:foreground "red4"))))
   `(font-lock-constant-face ((,class (:foreground "brown2"))))
   `(font-lock-function-name-face ((,class (:foreground "firebrick2"))))
   `(font-lock-keyword-face ((,class (:foreground "firebrick" :weight bold))))
   `(font-lock-string-face ((,class (:foreground "brown1"))))
   `(font-lock-type-face ((,class (:foreground "firebrick3" :weight bold))))
   `(font-lock-variable-name-face ((,class (:foreground "IndianRed2"))))
   `(font-lock-warning-face ((,class (:foreground "IndianRed1"))))
   ;; Button and link faces
   `(link ((,class (:foreground "red3" :underline t))))
   `(link-visited ((,class (:foreground "IndianRed3" :underline t))))
   `(button ((,class (:background "DarkRed" :foreground "firebrick2"))))
   `(header-line ((,class (:background "firebrick4" :foreground "red2"))))
   ;; Gnus faces
   `(gnus-group-news-1 ((,class (:weight bold :foreground "red4"))))
   `(gnus-group-news-1-low ((,class (:foreground "red4"))))
   `(gnus-group-news-2 ((,class (:weight bold :foreground "red3"))))
   `(gnus-group-news-2-low ((,class (:foreground "brown4"))))
   `(gnus-group-news-3 ((,class (:weight bold :foreground "firebrick3"))))
   `(gnus-group-news-3-low ((,class (:foreground "firebrick4"))))
   `(gnus-group-news-4 ((,class (:weight bold :foreground "brown2"))))
   `(gnus-group-news-4-low ((,class (:foreground "brown4"))))
   `(gnus-group-news-5 ((,class (:weight bold :foreground "IndianRed4"))))
   `(gnus-group-news-5-low ((,class (:foreground "IndianRed3"))))
   `(gnus-group-news-low ((,class (:foreground "firebrick3"))))
   `(gnus-group-mail-1 ((,class (:weight bold :foreground "#950000"))))
   `(gnus-group-mail-1-low ((,class (:foreground "#950000"))))
   `(gnus-group-mail-2 ((,class (:weight bold :foreground "#ca0000"))))
   `(gnus-group-mail-2-low ((,class (:foreground "#ca0000"))))
   `(gnus-group-mail-3 ((,class (:weight bold :foreground "#cc0000"))))
   `(gnus-group-mail-3-low ((,class (:foreground "#cc0000"))))
   `(gnus-group-mail-low ((,class (:foreground "#990000"))))
   `(gnus-header-content ((,class (:foreground "#8a0000"))))
   `(gnus-header-from ((,class (:weight bold :foreground "#950000"))))
   `(gnus-header-subject ((,class (:foreground "#ca0000"))))
   `(gnus-header-name ((,class (:foreground "#8a0000"))))
   `(gnus-header-newsgroups ((,class (:foreground "#ca0000"))))
   ;; Message faces
   `(message-header-name ((,class (:foreground "#8a0000" :weight bold))))
   `(message-header-cc ((,class (:foreground "#950000"))))
   `(message-header-other ((,class (:foreground "#950000"))))
   `(message-header-subject ((,class (:foreground "#ca0000"))))
   `(message-header-to ((,class (:foreground "#ca0000"))))
   `(message-cited-text ((,class (:foreground "#990000"))))
   `(message-separator ((,class (:foreground "#e50000" :weight bold))))))

(custom-theme-set-variables
 'redshift2
 '(ansi-color-names-vector ["#940000" "#e50000" "#950000" "#ca0000"
			    "#8a0000" "#950000" "#cc0000" "#f60000"]))

(provide-theme 'redshift2)

;; Local Variables:
;; no-byte-compile: t
;; End:

;;; redshift2-theme.el ends here
