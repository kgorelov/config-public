;;; green-theme.el --- Custom face theme for Emacs  -*-coding: utf-8 -*-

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

(deftheme green
  "Green theme.")

(let ((class '((class color) (min-colors 89))))
  (custom-theme-set-faces
   'green
   `(default ((,class (:background "black" :foreground "green"))))
   `(cursor ((,class (:background "chartreuse"))))
   ;; Highlighting faces
   `(fringe ((,class (:background "black"))))
   `(highlight ((,class (:background "SeaGreen4" :foreground "green1"
			 :underline t))))
   `(region ((,class (:background "SeaGreen4" :foreground "green1"))))
   `(secondary-selection ((,class (:background "green4" :foreground "green2"))))
   `(isearch ((,class (:background "ForestGreen" :foreground "green1"))))
   `(lazy-highlight ((,class (:background "ForestGreen" :foreground "green1"))))
   ;; Mode line faces
   `(mode-line ((,class (:background "ForestGreen" :foreground "green1"))))
   `(mode-line-inactive ((,class (:background "ForestGreen" :foreground "green1"))))
   ;; Escape and prompt faces
   `(minibuffer-prompt ((,class (:foreground "green2"))))
   `(escape-glyph ((,class (:foreground "green2" :weight bold))))
   ;; Font lock faces
   `(font-lock-builtin-face ((,class (:foreground "chartreuse3"))))
   `(font-lock-comment-face ((,class (:foreground "ForestGreen"))))
   `(font-lock-constant-face ((,class (:foreground "green3"))))
   `(font-lock-function-name-face ((,class (:foreground "green2"))))
   `(font-lock-keyword-face ((,class (:foreground "green1" :weight bold))))
   `(font-lock-string-face ((,class (:foreground "SeaGreen"))))
   `(font-lock-type-face ((,class (:foreground "chartreuse3" :weight bold))))
   `(font-lock-variable-name-face ((,class (:foreground "green"))))
   `(font-lock-warning-face ((,class (:foreground "SeaGreen"))))
   ;; Button and link faces
   `(link ((,class (:foreground "LimeGreen" :underline t))))
   `(link-visited ((,class (:foreground "GreenYellow" :underline t))))
   `(button ((,class (:background "green4" :foreground "green"))))
   `(header-line ((,class (:background "DarkGreen" :foreground "green"))))
   ;; Gnus faces
   `(gnus-group-news-1 ((,class (:weight bold :foreground "green1"))))
   `(gnus-group-news-1-low ((,class (:foreground "green2"))))
   `(gnus-group-news-2 ((,class (:weight bold :foreground "green2"))))
   `(gnus-group-news-2-low ((,class (:foreground "green3"))))
   `(gnus-group-news-3 ((,class (:weight bold :foreground "green3"))))
   `(gnus-group-news-3-low ((,class (:foreground "green4"))))
   `(gnus-group-news-4 ((,class (:weight bold :foreground "ForestGreen"))))
   `(gnus-group-news-4-low ((,class (:foreground "ForestGreen"))))
   `(gnus-group-news-5 ((,class (:weight bold :foreground "ForestGreen"))))
   `(gnus-group-news-5-low ((,class (:foreground "ForestGreen"))))
   `(gnus-group-news-low ((,class (:foreground "GreenYellow"))))
   `(gnus-group-mail-1 ((,class (:weight bold :foreground "green1"))))
   `(gnus-group-mail-1-low ((,class (:foreground "green2"))))
   `(gnus-group-mail-2 ((,class (:weight bold :foreground "green2"))))
   `(gnus-group-mail-2-low ((,class (:foreground "green3"))))
   `(gnus-group-mail-3 ((,class (:weight bold :foreground "green3"))))
   `(gnus-group-mail-3-low ((,class (:foreground "green4"))))
   `(gnus-group-mail-low ((,class (:foreground "GreenYellow"))))
   `(gnus-header-content ((,class (:foreground "green"))))
   `(gnus-header-from ((,class (:weight bold :foreground "green1"))))
   `(gnus-header-subject ((,class (:foreground "green"))))
   `(gnus-header-name ((,class (:foreground "green1"))))
   `(gnus-header-newsgroups ((,class (:foreground "green2"))))
   ;; Message faces
   `(message-header-name ((,class (:foreground "green2" :weight bold))))
   `(message-header-cc ((,class (:foreground "green2"))))
   `(message-header-other ((,class (:foreground "green3"))))
   `(message-header-subject ((,class (:foreground "green1"))))
   `(message-header-to ((,class (:foreground "green1"))))
   `(message-cited-text ((,class (:foreground "green2"))))
   `(message-separator ((,class (:foreground "green4" :weight bold))))))

(custom-theme-set-variables
 'green
 '(ansi-color-names-vector ["green4" "green2" "green3" "green2"
			    "ForestGreen" "ForestGreen" "green1" "green"]))

(provide-theme 'green)

;; Local Variables:
;; no-byte-compile: t
;; End:

;;; green-theme.el ends here
