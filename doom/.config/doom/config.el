(setq doom-theme 'doom-one)
(setq display-line-numbers-type t)
(setq org-return-follows-link t)

(add-hook 'org-mode-hook #'org-superstar-mode)
(add-hook 'org-mode-hook #'org-appear-mode)

(after! org
  (setq org-directory "~/sdocs/Org/"
        org-default-notes-file (expand-file-name "notes.org" org-directory)
        org-ellipsis " ▼ "
        org-superstar-headline-bullets-list '("◉" "●" "○" "◆" "●" "○" "◆")
        org-superstar-itembullet-alist '((?+ . ?➤) (?- . ?✦))
        org-log-done 'time
        org-hide-emphasis-markers t
        org-link-abbrev-alist
          '(("google" . "http://www.google.com/search?q=")
            ("arch-wiki" . "https://wiki.archlinux.org/index.php/")
            ("ddg" . "https://duckduckgo.com/?q=")
            ("wiki" . "https://en.wikipedia.org/wiki/"))))

(after! org
  (setq org-agenda-files '("~/sdocs/Org/agenda2026.org")
        org-agenda-skip-scheduled-if-done t
        org-agenda-skip-deadline-if-done t))

(after! org
  (require 'org-habit))

(after! org
  (setq org-roam-directory "~/sdocs/Org/RoamNotes/")
  (setq org-roam-graph-viewer
        (cond
         ((file-exists-p "/usr/bin/brave") "/usr/bin/brave")
         ((file-exists-p "/usr/bin/brave-browser") "/usr/bin/brave-browser")
         (t "/usr/bin/brave"))))

;; === org-download (carga directa) ===
(add-to-list 'load-path "/home/joris/.config/emacs/.local/straight/build-30.2/async")
(add-to-list 'load-path "/home/joris/.config/emacs/.local/straight/build-30.2/org-download")
(require 'async)
(require 'org-download)
(autoload 'org-download-clipboard "org-download" nil t)

(setq org-download-method 'directory
      org-download-image-dir "./images"
      org-download-heading-lvl nil)

(cond
 ((executable-find "wl-paste")
  (setq org-download-screenshot-method "wl-paste -t image/png > %s"))
 ((executable-find "xclip"))
 ((executable-find "xsel")
  (setq org-download-screenshot-method "xsel --clipboard --output > %s"))
 (t
  (message "org-download: No se ha encontrado wl-paste, xclip ni xsel.")))

(map! :map org-mode-map
      :localleader
      :desc "Pegar imagen desde portapapeles" "u" #'org-download-clipboard)

;(after! org
;  (setq org-yank-image-save-method "~/sdocs/Org/RoamNotes/attachments/drag_drop/"
;        org-yank-dnd-method 'file-link))
(after! org
  (defun my/org-yank-image-dir ()
    (let ((base "~/sdocs/Org/RoamNotes/attachments/"))
      (read-directory-name "Guardar imagen en: " base base)))

  (setq org-yank-image-save-method #'my/org-yank-image-dir
        org-yank-image-file-name-function #'org-yank-image-read-filename
        org-yank-dnd-method 'file-link))

(map! :leader
      (:prefix ("n r" . "org-roam")
       :desc "Completion at point" "c" #'completion-at-point
       :desc "Find node"           "f" #'org-roam-node-find
       :desc "Show graph"          "g" #'org-roam-graph
       :desc "Insert node"         "i" #'org-roam-node-insert
       :desc "Capture to node"     "n" #'org-roam-capture
       :desc "Toggle roam buffer"  "r" #'org-roam-buffer-toggle))

(map! :leader
      :desc "Switch to perspective NAME"       "DEL" #'persp-switch
      :desc "Switch to buffer in perspective"  "," #'persp-switch-to-buffer
      :desc "Switch to next perspective"       "]" #'persp-next
      :desc "Switch to previous perspective"   "[" #'persp-prev
      :desc "Add a buffer current perspective" "+" #'persp-add-buffer
      :desc "Remove perspective by name"       "-" #'persp-remove-by-name)

(use-package! websocket
    :after org-roam)

(use-package! org-roam-ui
    :after org-roam
    :config
    (setq org-roam-ui-sync-theme t
          org-roam-ui-follow t
          org-roam-ui-update-on-save t
          org-roam-ui-open-on-start t))

;;(setq elfeed-feeds (quote
;;                    (("https://www.reddit.com/r/linux.rss" reddit linux)
;;                     ("https://www.hackaday.com/blog/feed/" hackaday linux))))
(use-package elfeed
  :config
  (setq elfeed-search-feed-face ":foreground #ffffff :weight bold"
        elfeed-feeds (quote
                       (("https://www.reddit.com/r/linux.rss" reddit linux)
                        ("https://www.reddit.com/r/commandline.rss" reddit commandline)
                        ("https://www.reddit.com/r/distrotube.rss" reddit distrotube)
                        ("https://www.reddit.com/r/emacs.rss" reddit emacs)
                        ("https://hackaday.com/blog/feed/" hackaday linux)
                        ("https://opensource.com/feed" opensource linux)
                        ("https://itsfoss.com/feed/" itsfoss linux)
                        ("https://www.nasa.gov/rss/dyn/breaking_news.rss" astronomy nasa)
                        ("https://www.nasa.gov/rss/dyn/lg_image_of_the_day.rss" astronomy daily_picture)
                        ("https://www.space.com/feeds/all.rss.xml" astronomy space)
                        ("https://www.esa.int/ESA_Multimedia/Video/ESA_Web_TV_rss.xml" astronomy esa)
                        ("https://feeds.arstechnica.com/arstechnica/index" tech science)
                        ("https://spectrum.ieee.org/feed.rss" engineering electronics)
                        ("https://www.tomshardware.com/feeds/all" hardware gadgets)
                        ("https://phys.org/rss-feed/" physics tech)
                        ("https://www.wired.com/feed/rss" science tech)
                        ("https://www.phoronix.com/rss.php" phoronix linux)
                        ("https://www.reutersagency.com/feed/" worldwide_news)
                        ("https://xkcd.com/rss.xml" geek comics)
                        ("https://what-if.xkcd.com/feed/" whatif)
                        ("https://www.computerworld.com/index.rss" computerworld linux)
                        ("https://www.networkworld.com/category/linux/index.rss" networkworld linux)
                        ("https://distrowatch.com/news/dwd.xml" distrowatch linux)
                         ;; Ciberseguridad
                         ("https://krebsonsecurity.com/feed/" security krebs)
                         ("https://feeds.feedburner.com/TheHackersNews" security hackersnews)
                         ("https://www.bleepingcomputer.com/feed/" security bleeping)
                         ("https://www.schneier.com/feed/atom/" security schneier)
                         ("https://www.cisa.gov/feeds/cybersecurity-alerts.xml" security cisa)
                         ("https://portswigger.net/research/rss" security portswigger)))))
 

(use-package elfeed-goodies
  :init
  (elfeed-goodies/setup)
  :config
  (setq elfeed-goodies/entry-pane-size 0.5))

(use-package eradio
  :init
  (setq eradio-player '("mpv" "--no-video" "--no-terminal"))
  :config
  (setq eradio-channels '(("Deep Space One" . "https://somafm.com/deepspaceone130.pls")
                          ("SonicUniverse" . "https://somafm.com/sonicuniverse130.pls")
                          ("Groove salad classic" . "https://somafm.com/gsclassic130.pls")
                          ("FluxFM ChillHop 128" . "https://streams.fluxfm.de/Chillhop/mp3-128/streams.fluxfm.de/play.pls")
                          ("Illinois Street Lounge" . "https://somafm.com/illstreet130.pls")
                          ("ThistleRadio Celtic" . "https://somafm.com/thistle130.pls"))))
