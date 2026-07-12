;;; turbo-pascal-theme.el --- DOS Turbo Pascal IDE theme

;; Copyright (C) 2026 Antigravity

;; Author: Antigravity
;; Keywords: themes, retro, pascal, borland
;; Version: 1.0

;;; Commentary:
;; An Emacs custom theme recreating the nostalgic look and feel of the
;; DOS-era Turbo Pascal Integrated Development Environment (IDE).
;; Features the iconic bright yellow text on a deep blue background.

;;; Code:

(deftheme turbo-pascal
  "A retro theme recreating the classic DOS Turbo Pascal IDE (yellow on blue).")

(let ((bg-blue      "#0000A8") ; Classic Borland Blue background
      (fg-yellow    "#FFFF55") ; Classic high-intensity Yellow text
      (fg-white     "#FFFFFF") ; White for keywords
      (fg-cyan      "#55FFFF") ; Light Cyan for strings/constants
      (fg-green     "#55FF55") ; Light Green for comments
      (fg-gray      "#AAAAAA") ; Light Gray for punctuation/subtle text
      (fg-darkgray  "#555555") ; Dark Gray for disabled/subtle elements
      (fg-magenta   "#FF55FF") ; Magenta for special values
      (fg-red       "#FF5555") ; Red for errors/warnings
      (bg-cyan      "#00AAAA") ; Cyan background for highlights/menus
      (bg-cyan-hi   "#55FFFF") ; High-intensity Cyan background
      (bg-gray      "#AAAAAA") ; Gray background
      (bg-black     "#000000") ; Black background
      )

  (custom-theme-set-faces
   'turbo-pascal

   ;; Standard faces
   `(default ((t (:foreground ,fg-yellow :background ,bg-blue))))
   `(cursor ((t (:background ,fg-green :foreground ,bg-blue))))
   `(region ((t (:foreground ,bg-blue :background ,fg-gray))))
   `(secondary-selection ((t (:background ,bg-cyan :foreground ,fg-white))))
   `(query-replace ((t (:background ,fg-magenta :foreground ,bg-blue))))

   ;; Interface / Borders
   `(vertical-border ((t (:foreground ,fg-white :background ,bg-blue))))
   `(fringe ((t (:foreground ,fg-white :background ,bg-blue))))
   `(linum ((t (:foreground ,fg-gray :background ,bg-blue))))
   `(line-number ((t (:foreground ,fg-gray :background ,bg-blue))))
   `(line-number-current-line ((t (:foreground ,fg-white :background ,bg-blue :weight bold))))

   ;; Mode Line (Classic DOS status/menu line appearance)
   `(mode-line ((t (:foreground ,bg-black :background ,fg-gray :box nil))))
   `(mode-line-inactive ((t (:foreground ,fg-darkgray :background ,fg-gray :box nil))))
   `(mode-line-buffer-id ((t (:foreground ,bg-black :weight bold))))
   `(mode-line-emphasis ((t (:foreground ,bg-black :weight bold))))
   `(mode-line-highlight ((t (:foreground ,fg-yellow :background ,bg-black :weight bold))))

   ;; Header Line (Top menu bar in Turbo Pascal)
   `(header-line ((t (:foreground ,bg-black :background ,bg-cyan :box nil))))

   ;; Font Lock (Syntax Highlighting)
   `(font-lock-comment-face ((t (:foreground ,fg-green :slant italic))))
   `(font-lock-comment-delimiter-face ((t (:foreground ,fg-green :slant italic))))
   `(font-lock-doc-face ((t (:foreground ,fg-green :slant italic))))
   `(font-lock-keyword-face ((t (:foreground ,fg-white :weight bold))))
   `(font-lock-builtin-face ((t (:foreground ,fg-white :weight bold))))
   `(font-lock-function-name-face ((t (:foreground ,fg-yellow :weight bold :underline t))))
   `(font-lock-variable-name-face ((t (:foreground ,fg-yellow))))
   `(font-lock-type-face ((t (:foreground ,fg-white))))
   `(font-lock-string-face ((t (:foreground ,fg-cyan))))
   `(font-lock-constant-face ((t (:foreground ,fg-magenta))))
   `(font-lock-number-face ((t (:foreground ,fg-cyan))))
   `(font-lock-preprocessor-face ((t (:foreground ,fg-white :weight bold))))
   `(font-lock-warning-face ((t (:foreground ,fg-red :weight bold))))
   `(font-lock-negation-char-face ((t (:foreground ,fg-white))))
   `(font-lock-regexp-grouping-backslash ((t (:foreground ,fg-magenta :weight bold))))
   `(font-lock-regexp-grouping-construct ((t (:foreground ,fg-magenta :weight bold))))

   ;; Search and Match
   `(isearch ((t (:foreground ,bg-blue :background ,fg-cyan :weight bold))))
   `(isearch-fail ((t (:foreground ,fg-white :background ,fg-red :weight bold))))
   `(lazy-highlight ((t (:foreground ,bg-blue :background ,fg-gray))))
   `(match ((t (:foreground ,bg-blue :background ,fg-cyan :weight bold))))

   ;; Parenthesis matching
   `(show-paren-match ((t (:background ,bg-cyan :foreground ,fg-white :weight bold))))
   `(show-paren-mismatch ((t (:background ,fg-red :foreground ,fg-white :weight bold))))

   ;; Minibuffer and Prompt
   `(minibuffer-prompt ((t (:foreground ,fg-white :weight bold))))
   `(escape-glyph ((t (:foreground ,fg-magenta :weight bold))))

   ;; Git / Diff
   `(diff-added ((t (:foreground ,fg-green))))
   `(diff-removed ((t (:foreground ,fg-red))))
   `(diff-changed ((t (:foreground ,fg-cyan))))
   `(diff-header ((t (:foreground ,fg-white :background ,bg-cyan))))
   `(diff-file-header ((t (:foreground ,fg-white :background ,bg-cyan :weight bold))))

   ;; Org Mode
   `(org-level-1 ((t (:foreground ,fg-white :weight bold :height 1.1))))
   `(org-level-2 ((t (:foreground ,fg-cyan :weight bold))))
   `(org-level-3 ((t (:foreground ,fg-green :weight bold))))
   `(org-level-4 ((t (:foreground ,fg-yellow :weight bold))))
   `(org-level-5 ((t (:foreground ,fg-magenta :weight bold))))
   `(org-level-6 ((t (:foreground ,fg-white :weight bold))))
   `(org-level-7 ((t (:foreground ,fg-cyan :weight bold))))
   `(org-level-8 ((t (:foreground ,fg-green :weight bold))))
   `(org-block ((t (:background "#000080" :foreground ,fg-yellow))))
   `(org-block-begin-line ((t (:foreground ,fg-gray :slant italic))))
   `(org-block-end-line ((t (:foreground ,fg-gray :slant italic))))
   `(org-table ((t (:foreground ,fg-yellow :background "#000080"))))
   `(org-date ((t (:foreground ,fg-cyan :underline t))))
   `(org-todo ((t (:foreground ,fg-red :weight bold))))
   `(org-done ((t (:foreground ,fg-green :weight bold))))

   ;; Dired
   `(dired-directory ((t (:foreground ,fg-white :weight bold))))
   `(dired-ignored ((t (:foreground ,fg-darkgray))))
   `(dired-mark ((t (:foreground ,fg-magenta :weight bold))))
   `(dired-marked ((t (:background ,bg-cyan :foreground ,fg-white))))
   `(dired-permwrite ((t (:foreground ,fg-green))))
   `(dired-symlink ((t (:foreground ,fg-cyan :weight bold))))
   `(dired-warning ((t (:foreground ,fg-red :weight bold))))

   ;; Markdown
   `(markdown-header-face-1 ((t (:foreground ,fg-white :weight bold :height 1.1))))
   `(markdown-header-face-2 ((t (:foreground ,fg-cyan :weight bold))))
   `(markdown-header-face-3 ((t (:foreground ,fg-green :weight bold))))
   `(markdown-code-face ((t (:background "#000080" :foreground ,fg-yellow))))

   ;; LSP / Flycheck
   `(flycheck-error ((t (:underline (:style wave :color ,fg-red)))))
   `(flycheck-warning ((t (:underline (:style wave :color ,fg-yellow)))))
   `(flycheck-info ((t (:underline (:style wave :color ,fg-cyan)))))

   ;; Neotree / Treemacs
   `(neo-dir-link-face ((t (:foreground ,fg-white :weight bold))))
   `(neo-file-link-face ((t (:foreground ,fg-yellow))))
   ))

;;;###autoload
(when (and (boundp 'custom-theme-load-path)
           load-file-name)
  (add-to-list 'custom-theme-load-path
               (file-name-as-directory (file-name-directory load-file-name))))

(provide-theme 'turbo-pascal)

;;; turbo-pascal-theme.el ends here
