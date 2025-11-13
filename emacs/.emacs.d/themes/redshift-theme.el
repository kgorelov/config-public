;;; redshift-theme.el --- Custom face theme for Emacs  -*-coding: utf-8 -*-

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

(deftheme redshift
  "Medium-contrast faces with a dark red background.")

(let ((class '((class color) (min-colors 89))))
  (custom-theme-set-faces
   'redshift
   `(default ((,class (:background "#010000" :foreground "#ff0000"))))
   `(cursor ((,class (:background "#ff0000"))))
   ;; Highlighting faces
   `(fringe ((,class (:background "#010000"))))
   `(highlight ((,class (:background "#770000" :foreground "#ff0000"
			 :underline t))))
   ;; `(region ((,class (:background "#350000" :foreground "#ff0000"))))
   `(region ((,class (:background "#400000" :foreground "#ee0000"))))
   `(secondary-selection ((,class (:background "#330000" :foreground "#f60000"))))
   `(isearch ((,class (:background "#340000" :foreground "#950000"))))
   `(lazy-highlight ((,class (:background "#380000" :foreground "#a00000"))))
   ;; Mode line faces
   `(mode-line ((,class (:background "#440000" :foreground "#f60000"))))
   `(mode-line-inactive ((,class (:background "#440000" :foreground "#850000"))))
   ;; Escape and prompt faces
   `(minibuffer-prompt ((,class (:foreground "#e50000"))))
   `(escape-glyph ((,class (:foreground "#dd0000" :weight bold))))
   ;; Font lock faces
   `(font-lock-builtin-face ((,class (:foreground "#e5786d"))))
   `(font-lock-comment-face ((,class (:foreground "#750000"))))
   `(font-lock-constant-face ((,class (:foreground "#e50000"))))
   `(font-lock-function-name-face ((,class (:foreground "#ca0000"))))
   `(font-lock-keyword-face ((,class (:foreground "#cc0000" :weight bold))))
   `(font-lock-string-face ((,class (:foreground "#aa0000"))))
   `(font-lock-type-face ((,class (:foreground "#bb0000" :weight bold))))
   `(font-lock-variable-name-face ((,class (:foreground "#ca0000"))))
   `(font-lock-warning-face ((,class (:foreground "#cc0000"))))
   ;; Button and link faces
   `(link ((,class (:foreground "#8a0000" :underline t))))
   `(link-visited ((,class (:foreground "#e5786d" :underline t))))
   `(button ((,class (:background "#330000" :foreground "#f60000"))))
   `(header-line ((,class (:background "#500000" :foreground "#e70000"))))
   ;; Gnus faces
   `(gnus-group-news-1 ((,class (:weight bold :foreground "#950000"))))
   `(gnus-group-news-1-low ((,class (:foreground "#950000"))))
   `(gnus-group-news-2 ((,class (:weight bold :foreground "#ca0000"))))
   `(gnus-group-news-2-low ((,class (:foreground "#ca0000"))))
   `(gnus-group-news-3 ((,class (:weight bold :foreground "#cc0000"))))
   `(gnus-group-news-3-low ((,class (:foreground "#cc0000"))))
   `(gnus-group-news-4 ((,class (:weight bold :foreground "#990000"))))
   `(gnus-group-news-4-low ((,class (:foreground "#990000"))))
   `(gnus-group-news-5 ((,class (:weight bold :foreground "#ca0000"))))
   `(gnus-group-news-5-low ((,class (:foreground "#ca0000"))))
   `(gnus-group-news-low ((,class (:foreground "#990000"))))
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
 'redshift
 '(ansi-color-names-vector ["#940000" "#e50000" "#950000" "#ca0000"
			    "#8a0000" "#950000" "#cc0000" "#f60000"]))

(provide-theme 'redshift)

;; Local Variables:
;; no-byte-compile: t
;; End:

;;; redshift-theme.el ends here
