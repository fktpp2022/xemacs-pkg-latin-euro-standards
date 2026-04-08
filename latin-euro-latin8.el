;;; latin-euro-latin8.el --- Define language environment -*- coding: iso-2022-8 -*-

;; Copyright (C) 2002 Free Software Foundation, Inc

;; Author: Stephen J. Turnbull
;; Keywords: mule, charsets
;; Created: 2002 October 24 (as latin-unity-latin8.el)
;; Last-modified: 2005 February 7

;; This file is part of XEmacs.

;; XEmacs is free software; you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation; either version 2, or (at your option)
;; any later version.

;; XEmacs is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.	 See the
;; GNU General Public License for more details.

;; You should have received a copy of the GNU General Public License
;; along with XEmacs; see the file COPYING.  If not, write to the
;; Free Software Foundation, Inc., 59 Temple Place - Suite 330,
;; Boston, MA 02111-1307, USA.


;;; Commentary:

;; Provides the latin-8 language environment, character set and coding
;; system.

;;; Code:

;;;###autoload
(defvar latin-euro-recognize-safe-charsets
  (condition-case nil
      (progn
	(coding-system-property (find-coding-system 'iso-8859-1-unix)
				'safe-charsets)
	t)
    (error nil))
  "t if this XEmacs understands the `safe-charsets' coding-system property.")

;;;###autoload
(unless (find-charset 'latin-iso8859-14)
  ;; Create character set
  (make-charset
   'latin-iso8859-14 "ISO8859-14 (Latin 8)"
   ;; sheesh, what we do for backward compatibility
   '(short-name "Latin-8"
     long-name "ISO8859-16 (Latin 8)"
     registry "iso8859-14"
     dimension 1
     columns 1
     chars 96
     final ?_			; octet 05/15; cf ISO-IR 199
     graphic 1
     direction l2r))
  (loop for c from 32 to 127
    do (modify-syntax-entry (make-char 'latin-iso8859-14 c) "w"))
  (loop for c in '(#xA3 #xA7 #xA9 #xAD #xAE #xB6)
    do (modify-syntax-entry (make-char 'latin-iso8859-14 c) "_")))

;;;###autoload
(unless (find-coding-system 'iso-8859-14)
  ;; Create coding system
  (make-coding-system
   'iso-8859-14 'iso2022 "MIME ISO-8859-14"
   `(charset-g0 ascii
     charset-g1 latin-iso8859-14
     charset-g2 t			; grrr
     charset-g3 t			; grrr
     mnemonic "MIME/Ltn-8"
     ,@(if latin-euro-recognize-safe-charsets
           '(safe-charsets (ascii control-1 latin-iso8859-14))))))

;;;###autoload
(unless (assoc "Latin-8" language-info-alist)
  (defun setup-latin8-environment ()
    "Set up multilingual environment (MULE) for European Latin-8 users."
    (interactive)
    (set-language-environment "Latin-8"))

  (set-language-info-alist
   "Latin-8"
   `((charset ascii latin-iso8859-14)
     (coding-system iso-8859-14)
     (coding-priority iso-8859-14)
     (input-method . "latin-8-prefix")
     (sample-text . ,(apply 'format "\
Following is the first paragraph of Myles na gCopaleen's An B%cal Bocht, %c
Eibhl%cn N%c Nuall%cin, 1941, 1999.  The first asterisked word is a rendering
of \"diversions\" in Irish orthography, and the second \"adventures\":

\"T%c na nithe at%c luaithe agam sa scr%cbhinn seo %c gcur agam ann de %cr%c go
%cfuil an saol eile ag druidim liom go sciobtha -- i %cfad uainn go l%cir an
drochrud agus n%cr aithn%c an t-ainspiorad mar %cr%cthair m%c -- agus f%cs 'mar
n%c beidh %cr leith%cid%c ar%cs ann.' Is c%cir cu%c go gcuirf%c ar f%cil don %cuintir
a leanann sinn faisn%cis %cigin ar na dibheairseans* agus na haidbhintiurs** a
bh%c ann len%cr linn mar nach mbeidh %cr sampla%c ar%cs ann go br%cch agus mar
nach mbeidh aon saol úd againne nach %cfuil anois ann. \"

* scl%cip
** eachtra%c" (mapcar #'(lambda (code) (make-char 'latin-iso8859-14 code))
                      '(105 41 109 109 97 97 97 109 97 34 109 34 34 105 97 
                        109 34 97 105 115 97 97 105 109 109 115 109 109 97 
                        53 105 105 109 97 97 109 109 97 34 105 109))))
     (documentation . "\
This is a generic language environment for Latin-8 (ISO-8859-14).  It
supports Celtic and most Western European languages."))
   '("European")))

(provide 'latin-euro-latin8)

;; The above sample text format string was generated using this code and the
;; text following it; 
;; 
;; (let ((res ()))
;;   (while (re-search-forward 
;; 	  (format "[%c-%c]" 
;; 		  (make-char 'latin-iso8859-14 32)
;; 		  (make-char 'latin-iso8859-14 127)) nil t)
;;     (push (cadr (split-char (elt (match-string 0) 0))) res)
;;     (replace-match "%c"))
;;   (nreverse res))
;; 
;; "Following is the first paragraph of Myles na gCopaleen's An B-_éal Bocht, ©-A
;; Eibhl-_ín Ní Nualláin, 1941, 1999.  The first asterisked word is a rendering-A
;; of \"diversions\" in Irish orthography, and the second \"adventures\":
;; 
;; \"T-_á na nithe atá luaithe agam sa scríbhinn seo á gcur agam ann de ¢rí go-A
;; -_¢fuil an saol eile ag druidim liom go sciobtha -- i ¢fad uainn go léir an-A
;; drochrud agus n-_ár aithní an t-ainspiorad mar ¢ráthair mé -- agus fós 'mar-A
;; n-_á beidh ár leithéidí arís ann.' Is cóir cuí go gcuirfí ar fáil don µuintir-A
;; a leanann sinn faisn-_éis éigin ar na dibheairseans* agus na haidbhintiurs** a-A
;; bh-_í ann lenár linn mar nach mbeidh ár samplaí arís ann go brách agus mar-A
;; nach mbeidh aon saol úd againne nach -_¢fuil anois ann. \"-A
;; 
;; * scl-_éip-A
;; ** eachtra-_í-A
;; "

;;; end of latin-euro-latin8.el
