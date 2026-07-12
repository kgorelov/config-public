(setq server-host "127.0.0.1") 
(setq server-use-tcp t)
(server-start)
(desktop-save-mode 1)
(setq desktop-restore-frames nil)
(setq auto-save-default nil)
;(setq desktop-files-not-to-save "^$") ; uncomment to allow saving tramp files
(setq debug-on-error t)

(setq inhibit-startup-message t)
(column-number-mode t)

; turn off cursor blinking
(blink-cursor-mode -1)

; turn off annying sounds
(setq ring-bell-function 'ignore)

;scroll
(setq scroll-preserve-screen-position t)
(setq scroll-step 1) ;; keyboard scroll one line at a time
(setq scroll-conservatively 1000)
(setq scroll-margin 0)
(setq redisplay-dont-pause t)

;highlighting
;(global-font-lock-mode t); syntax
;(setq-default transient-mark-mode t); active region

;copy/paste
;(pc-selection-mode)
;(pc-bindings-mode)
(cua-selection-mode t)
(setq x-select-enable-clipboard t)
(fset 'yes-or-no-p 'y-or-n-p)
;; (global-set-key (kbd "C-w") 'clipboard-kill-region)
;(global-set-key (kbd "M-w") 'clipboard-kill-ring-save)
;(global-set-key (kbd "C-y") 'clipboard-yank)
;(global-set-key "\C-w" 'clipboard-kill-region)
;(global-set-key "\M-w" 'clipboard-kill-ring-save)
;(global-set-key "\C-y" 'clipboard-yank)
;(global-set-key [(shift delete)] 'clipboard-kill-region)
;(global-set-key [(control insert)] 'clipboard-kill-ring-save)
;(global-set-key [(shift insert)] 'clipboard-yank)

;mouse
(mouse-wheel-mode 1)

;gui (or do it in .Xresources)
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(setq-default truncate-lines t)

;tabs
(setq-default tab-width 4)
(setq-default indent-tabs-mode nil)
;(setq tab-width 4)
;(setq default-tab-width 4)
(defun toggle-tabs-mode ()
  "Toggle variable indent-tabs-mode between t and nil."
  (interactive)
  (set-variable 'indent-tabs-mode (not indent-tabs-mode))
  (message "Tabs mode set to %s" indent-tabs-mode))

(global-set-key [(control meta t)]        'toggle-tabs-mode)
(global-set-key (kbd "RET") 'newline-and-indent)


; Org mode setup
;(require 'org-install)
;(add-to-list 'auto-mode-alist '("\\.org$" . org-mode))
;(define-key global-map "\C-cl" 'org-store-link)
;(define-key global-map "\C-ca" 'org-agenda)
;(setq org-log-done t)
;;(setq org-agenda-files (list "~/work/zim/2DO.org"))


;; Disable autoindent
;; (add-hook 'org-mode-hook
;;           (lambda ()
;;             (set (make-local-variable 'electric-indent-functions)
;;                  (list (lambda (arg) 'no-indent)))))
;; (add-hook 'haskell-mode-hook (lambda () (setq electric-indent-inhibit t)))
;; (add-hook 'haskell-mode-hook (lambda () (electric-indent-local-mode -1)))


; Add my ~/emacs to the load path
; (add-to-list 'load-path "~/emacs/")


; Chrome edit server
;; (require 'edit-server)
;; (edit-server-start)
;(when (require 'edit-server nil :noerror)
;  ;; (setq edit-server-new-frame nil)
;  (edit-server-start))
;(lambda () (kill-ring-save (point-min) (point-max)))

; Language hooks
(defun my-c++-mode-hook()
  (setq tab-width 4)
  (c-set-offset 'arglist-intro 0)
  (c-set-offset 'arglist-cont-nonempty '+)
  ;reindent-then-newline-and-indent
  ;(local-set-key (kbd "RET") 'newline-and-indent)
  ;(setq indent-tabs-mode 't)
  ;(c-set-offset 'access-label '--)
)

; FIXME Highlighting
;(setq fixme-modes '(erlang-mode java-mode c-mode c++-mode python-mode perl-mode emacs-lisp-mode scheme-mode))
;(make-face 'font-lock-fixme-face)
;(mapc (lambda (mode)
;        (font-lock-add-keywords
;         mode
;         '(("\\<\\(FIXME\\|2DO\\|XXX\\|TODO\\)" 1 'font-lock-fixme-face t))))
;      fixme-modes)
;(modify-face 'font-lock-fixme-face "Red" "Yellow" nil t nil t nil nil)

; fixme-mode
;(load-file "~/emacs/fixme-mode.el")

; graphviz mode
;(load-file "~/emacs/graphviz-dot-mode.el")

; protobuf mode
;(require 'protobuf-mode)

; QML mode
;(require 'qml-mode)

; taskjuggler mode
;(require 'taskjuggler-mode)

; my ispell setup
;(require 'myspell)

; Json mode
;(require 'json)


;(require 'python-mode)
;(defun my-python-mode-hook()
; (setq tab-width 4)
; (setq indent-tabs-mode nil)
; (define-key python-mode-map (kbd "<C-backspace>") (kbd "M-0 C-k"))
; )

;(defun my-java-mode-hook()
;  (setq tab-width 2)
;  (setq indent-tabs-mode nil))
;(defun my-xml-mode-hook()
;  (setq indent-tabs-mode t)
;  (setq sgml-basic-offset 4))
;
;(add-hook 'c++-mode-hook 'my-c++-mode-hook)
;(add-hook 'python-mode-hook 'my-python-mode-hook)
;(add-hook 'java-mode-hook 'my-java-mode-hook)
;(add-hook 'sgml-mode-hook 'my-xml-mode-hook)
;(add-hook 'html-mode-hook 'my-xml-mode-hook)
;
;backup
(setq-default make-backup-files nil)

;c++ mode
(setq c-default-style "ellemtel")
(setq c-basic-offset 4)
(setq c-tab-always-indent 't)
(add-to-list 'auto-mode-alist '("\\.h\\'" . c++-mode))
(which-function-mode 't)

;grep-find
;(setq grep-find-command "find . \\( -name '*.h' -o -name '*.cpp' -o -name '*.hpp' -o -name '*.c' -o -name '*.py' \\) -print0 | xargs -0 -e grep -n -e ")
;(setq grep-find-command "rgrep -n -e ")
;; (setq grep-find-command "ag --nogroup --numbers ")
(setq grep-find-command "ag --nogroup ")
;(setq grep-find-command "mgrep ")
;(global-set-key "\C-\M-f" 'grep-find)
(global-set-key "\C-F" 'grep-find)

;toggle between {cpp,c}/{h,hpp}
;(load-file "~/emacs/sourcepair.el")
;(define-key global-map "\C-xz" 'sourcepair-load)
;(setq sourcepair-source-path '( "." "../*" "../../*" ))
;(setq sourcepair-header-path '( "." "include" "../include" "../*" "include/yandex" "../include/yandex"))

; Disable C-z
(global-set-key "\C-Z" nil)
(global-set-key "\C-w" nil)

; Disabling vc mode for now, it's DAMN slow with arcadia
;; (setq auto-revert-check-vc-info nil)
;; (setq vc-handled-backends nil)

;buffer
(global-set-key (kbd "C-x C-b") 'buffer-menu)
;(global-set-key [?\C-`] 'bs-show);buffer list
(global-set-key [?\C-z] 'bs-show);buffer list
(defun my-kill-buffer ()
  (interactive)
  (kill-buffer (current-buffer)))
(defun my-revert-buffer ()
  (interactive)
  (revert-buffer (current-buffer)))
(global-set-key [C-f4] 'my-kill-buffer)
(global-set-key [C-w] 'my-kill-buffer)
(global-set-key "\C-w" 'my-kill-buffer) ; disabled it, too many times I accidentally closed a buffer
(global-set-key [C-f5] 'my-revert-buffer)
(defun switch-to-previous-buffer ()
  (interactive)
  (switch-to-buffer (other-buffer)))

;(global-set-key [C-tab] 'switch-to-previous-buffer)
(define-key global-map (kbd "C-<tab>") 'switch-to-previous-buffer)

(global-set-key [M-left] 'previous-buffer)
(global-set-key [M-right] 'next-buffer)

;; key-binding for goto-line
(global-set-key (kbd "C-l") 'goto-line)

;; key-binding for redraw-display to Ctrl-Shift-l
(global-set-key (kbd "C-S-l") 'redraw-display)


;window
(defun my-window-up ()
  (interactive)
  (other-window -1))
(defun my-window-down ()
  (interactive)
  (other-window 1))
(global-set-key [M-up] 'my-window-up)
(global-set-key [M-down] 'my-window-down)
(global-set-key (kbd "C-x r") 'windresize)

(global-set-key (kbd "<M-S-up>") 'shrink-window)
(global-set-key (kbd "<M-S-down>") 'enlarge-window)
(global-set-key (kbd "<M-S-left>") 'shrink-window-horizontally)
(global-set-key (kbd "<M-S-right>") 'enlarge-window-horizontally)

;; (prefer-coding-system 'utf-8)
;; (setq default-input-method "cyrillic-jcuken")

;shell color
;(add-hook 'shell-mode-hook 'ansi-color-for-comint-mode-on)

;misc
;(setq-global truncate-lines t);
;; (setq-default compile-command "( while [ ! -e Makefile ] && [ \"$PWD\" != \"/\" ]; do cd ..; done; if [ \"$PWD\" != \"/\" ]; then make -k; fi )")
;(setq-default compile-command "/home/kgorelov/yatool/ya make -r")
(global-set-key [f7] 'compile)
(global-set-key [f8] 'recompile)
;; make compile buffer appear at the bottom
(setq split-height-threshold nil)
(setq split-width-threshold most-positive-fixnum)

; bind C-backspace to delete everything
; from the beginning of the line to the point
(define-key global-map (kbd "C-<backspace>") (kbd "M-0 C-k"))

; Bind whitespace-mode to C-x w
(define-key global-map (kbd "C-x w") `whitespace-mode)

; Bind visual-line-mode to C-x v
(define-key global-map (kbd "C-x v") `visual-line-mode)

;(define-key global-map (kbd "C-w") `backward-kill-word)

;tramp
;(setq tramp-default-method "ssh")
;; (add-to-list 'tramp-remote-path "~/bin")
;; (add-to-list 'tramp-remote-path "/usr/local/bin")

;goto-line
;(global-set-key [?\M-l] 'goto-line)
;(global-set-key "l" 'goto-line)

;(set-face-background 'region "yellow") ; Set region background color
;(set-background-color        "wheat3") ; Set emacs bg color

;(defun my-mark-line ()
;  (interactive)
;  (beginning-of-line)
;  (cua-set-mark)
;  (end-of-line)
;  (next-line)
;  (beginning-of-line))
;
;(global-set-key [f4] 'my-mark-line)
;

;; Bookmarks
(global-set-key [f5] 'bookmark-set)
(global-set-key [f6] 'bookmark-jump)

;; eshell aliases
;(defalias 'open 'find-file)
;(defalias 'openo 'find-file-other-window)
;

;;
;(require 'browse-kill-ring)
;(global-set-key (kbd "C-c k") 'browse-kill-ring)
;
; jump between (){}
(global-set-key "%" 'match-paren)
(defun match-paren (arg)
  "Go to the matching paren if on a paren; otherwise insert %."
  (interactive "p")
  (cond ((looking-at "\\s\(") (forward-list 1) (backward-char 1))
        ((looking-at "\\s\)") (forward-char 1) (backward-list 1))
        (t (self-insert-command (or arg 1)))))

; go to last change
;(load-file "~/emacs/goto-last-change.el")
;(define-key global-map "\C-." 'goto-last-change)
;(global-set-key [(meta p)(u)] 'goto-last-change)
(global-set-key [?\C-.] 'goto-last-change)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Custom functions
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(defun curd () (interactive)
    (insert (shell-command-to-string "echo -n $(date \"+%Y-%m-%d\")")))

(defun curdw () (interactive)
    (insert (shell-command-to-string "echo -n $(date \"+%Y-%m-%d %A\")")))


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Package support
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(require 'package)
;; (setq package-archives '(("gnu" . "http://elpa.gnu.org/packages/")
;;                          ("marmalade" . "http://marmalade-repo.org/packages/")
;;                          ("melpa" . "http://melpa.milkbox.net/packages/")
;;                          ("melpa-stable" . "http://melpa-stable.milkbox.net/packages/")))

;; Add Melpa repo

(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)

;(add-to-list
;    'package-archives
;    '("melpa" . "https://melpa.org/packages/")
;    t)

(defun eval-and-replace (value)
  "Evaluate the sexp at point and replace it with its value"
  (interactive (list (eval-last-sexp nil)))
  (kill-sexp -1)
  (insert (format "%S" value)))

(package-initialize)

;(elpy-enable)

;; cpp mode
(defun my-cc-style ()
  (c-set-offset 'innamespace 0))

(add-hook 'c-mode-common-hook 'my-cc-style)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Recent files
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;(require 'recentf)
;(setq recentf-auto-cleanup 'never) ;; disable before we start recentf!
;(recentf-mode 1)
;;(setq recentf-max-menu-items 30)
;(global-set-key "\C-x\ \C-r" 'recentf-open-files)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Shell mode
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(require 'ansi-color)
(autoload 'ansi-color-for-comint-mode-on "ansi-color" nil t)
(add-hook 'shell-mode-hook 'ansi-color-for-comint-mode-on)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Compile mode
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(defun colorize-compilation-buffer ()
(interactive)
(toggle-read-only)
(linum-mode 0)
(ansi-color-filter-region (point-min) (point-max))
(toggle-read-only))
(add-hook 'compilation-filter-hook 'colorize-compilation-buffer)



;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Searching
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(defun search-all-buffers (regexp)
  (interactive "sRegexp: ")
  (multi-occur-in-matching-buffers "." regexp t))
;(global-set-key [f7] 'search-all-buffers)
(global-set-key (kbd "C-c g") 'multi-occur)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Tags
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(defun build-tags ()
  (interactive)
  (message "building tags")
  (shell-command (concat "ctags-exuberant -e -R"))
  (visit-tags)
  (message "tags built successfully"))

(defun visit-tags ()
  (interactive)
  (let ((tags-file "TAGS"))
    (visit-tags-table tags-file)
    (message (concat "Loaded " tags-file))))

(global-set-key (kbd "M->") 'pop-tag-mark)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Desktop file settings
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(setq desktop-buffers-not-to-save
      (concat "\\("
              "Makefile\\|CMakeLists.txt\\|ParketLists.txt"
              "\\|changelog\\|rules\\|control\\|compat\\|postinst\\|preinst"
              "\\)$"))
(add-to-list 'desktop-modes-not-to-save 'change-log-mode)
(add-to-list 'desktop-modes-not-to-save 'cmake-mode)
(add-to-list 'desktop-modes-not-to-save 'dired-mode)
(add-to-list 'desktop-modes-not-to-save 'makefile-mode)
(add-to-list 'desktop-modes-not-to-save 'makefile-gmake-mode)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; cmake
;(require 'cmake-mode)
;(put 'upcase-region 'disabled nil)
;(setq cmake-tab-width 4)
;(setq auto-mode-alist
;      (append
;       '(("CMakeLists\\.txt" . cmake-mode))
;       '(("ParketLists.txt" . cmake-mode))
;       '(("ya.make" . cmake-mode))
;       auto-mode-alist))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; один буфер dired
;; (load-file "~/emacs/dired-single.el") не работает


;; -----------------------------------------------------------------------------
;; Git support
;; -----------------------------------------------------------------------------
;(load "/usr/share/doc/git-core/contrib/emacs/git.el")
;(load "/usr/share/doc/git-core/contrib/emacs/git-blame.el")
;;(load "/usr/share/doc/git-core/contrib/emacs/vc-git.el")
;(add-to-list 'vc-handled-backends 'GIT)
;
; column highlighter
;(load-file "~/emacs/column-marker.el")
;(add-hook 'foo-mode-hook (lambda () (interactive) (column-marker-1 80)))
;(global-set-key [?\C-c ?m] 'column-marker-1)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Fonts
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; "Fixed" font requires bitmap fonts to be enabled
; "Un-disable" bitmap fonts
; sudo rm /etc/fonts/conf.d/70-no-bitmaps.conf
; Clear the font cache
; sudo fc-cache -f -v
;
; mkdir ~/.fonts
; cd ~/.fonts
; wget http://www.breitenlee.net/downloads/miscfixed.zip
; unzip miscfixed.zip
; sudo fc-cache -f -v
; XXX 2DO: Only set font when in X mode
;(set-face-font 'default "Fixed-11") ;; X-Term Font
;(set-face-font 'default "Fixed-12") ;; X-Term Font ; works better in xfce for some reason
;(set-face-font 'default "Monospace-12")

(when (display-graphic-p)
;  (set-face-font 'default "Terminus-21"))
;  (set-face-font 'default "Terminus-21:bold"))
;  (set-face-font 'default "Terminus-17:bold"))
;  (set-face-font 'default "Monospace-12"))
;  (set-face-font 'default "Monospace-14")) ; prev
  (set-face-font 'default "ModernDOS9x16-20")) ; DOS Turbo Pascal style
;  (set-face-font 'default "Courier New-14"))
  ;; (set-face-font 'default "Fixed-11")) ;; X-Term Font

; This gets executed everytime a new frame is created.
; I added this to make X emacsclient work properly
;(add-to-list 'default-frame-alist '(font . "Terminus-17"))
;; (add-to-list 'default-frame-alist '(font . "Fixed-11"))
;(add-to-list 'default-frame-alist '(font . "Monospace-12"))
;(add-to-list 'default-frame-alist '(font . "Monospace-14"))
(add-to-list 'default-frame-alist '(font . "ModernDOS9x16-20"))
;(add-to-list 'default-frame-alist '(font . "Terminus-17:bold"))
;(add-to-list 'default-frame-alist '(font . "Terminus-21:bold"))
;(add-to-list 'default-frame-alist '(font . "Terminus-21"))


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Multiple cursors
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; (require 'multiple-cursors)
;; (global-set-key (kbd "C-S-c C-S-c") 'mc/edit-lines)
;; (global-set-key (kbd "C->") 'mc/mark-next-like-this)
;; (global-set-key (kbd "C-<") 'mc/mark-previous-like-this)
;; (global-set-key (kbd "C-c C-<") 'mc/mark-all-like-this)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Holy Moly Cedet stuff
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Настроить как положено для emacs24
; При включенном semantic emacs тормозит що писец.
; Выключаю нахер. Печаль :(
; (load-file "~/emacs/my-semantic.el")


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; iSpell
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; XXX 2DO
; Try to use ispell-multi.el

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Mail stuff (pine && mutt)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; Tell (Al)pine generated mail files to go into text-mode
;(add-to-list 'auto-mode-alist '("\/tmp\/pico.[0-9]+" . text-mode))
;(add-to-list 'auto-mode-alist '("\/tmp\/mutt-.*" . mail-mode))
; Turn on spell checking and auto fill
;; (dolist (hook '(text-mode-hook))
;;   (add-hook hook (lambda () (flyspell-mode 1)))
;;   (add-hook hook (lambda () (turn-on-auto-fill)))
;;   (add-hook hook (lambda () (setq-default fill-column 78)))
;; )

;(dolist (hook '(mail-mode-hook))
;  (add-hook hook (lambda () (flyspell-mode 1)))
;  (add-hook hook (lambda () (visual-line-mode)))
;)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; codesearch
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;(require 'codesearch)
;(setq codesearch-csearch "~/bin/csearch")
;(setq codesearch-cindex "~/bin/cindex")
;(setq codesearch-csearchindex "~/.csearchindex")
;(global-set-key (kbd "C-c s") 'codesearch-search)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; yandex specific
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; отключаем в dired-mode показ группы
;; иначе видим мусор вида dpt_yandex_monetize_market_marketdev_index
;(setq dired-listing-switches "-alo")

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; fixes and crutches
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(add-to-list 'auto-mode-alist '(".*\.htm." . nxml-mode))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Color theme
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;(add-to-list 'custom-theme-load-path "~/emacs/themes")
(add-to-list 'custom-theme-load-path "~/.emacs.d/themes")
; Set the color theme
;;(load-theme 'manoj-dark t)
;(load-theme 'tango t)
;(load-theme 'tango-dark t)
;(load-theme 'wombat t)       ; Prev
;(load-theme 'deeper-blue t)
;(load-theme 'redshift2 t)
;(load-theme 'orange t)      ; Preferred
;(load-theme 'financial t)      ; Preferred
(load-theme 'turbo-pascal t)      ; Preferred
;(load-theme 'chalkboard t)  ; Preferred

;(load-theme 'green t)       ; Preferred, Favorite
;(load-theme 'white t)       ; Preferred, Favorite
;(load-theme 'organic-green t)

;(load-theme 'wheatgrass t)
;(load-theme `whiteboard t)  ; Sometimes
;(load-theme `adwaita t)     ; nice bright theme
;(color-theme-initialize)
;(color-theme-oswald)





(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-safe-themes
   '("2b5dfb97cde931e62b5b39bf4062e1d493d6e54ce5d2e6a4b4f7ac65e9e614f8" "8a3ccb92af132b7ce3386051168e18cb7e6ae465d0875ba3aebccc10929bcc10" "044347bac103246efcfa386be1e9651b65598508969dbbb0de37d4626ddd392f" "026c1944b6e5bd20db8795d02f67606e22fe33836d9804c582fa910307cb3c31" "aad960bdafabf99f6dfc8f4992620f9ea1700a226abd4537740a4cab532b5389" "c7960a05c0dbabaed42a335a66ebac2bea6749c015bd8f695ec8e25a686b939e" "21a988b1aca4dce864903b2bb8a9656618d34bf7a9be07ccd4366d68c5a2642b" "676cc06c1f5e58ea633ac0464d87c6e67359d854cffecdcd165a95a050d899d6" default))
 '(ispell-dictionary nil)
 '(package-selected-packages
   '(kotlin-mode grip-mode gh-md magit goto-last-change pandoc-mode edit-server treemacs leetcode go-mode solarized-theme gnu-elpa-keyring-update color-theme-solarized flymd markdown-preview-mode markdown-mode py-autopep8 pep8 codesearch cmake-mode)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
