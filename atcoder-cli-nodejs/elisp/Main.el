#!/usr/bin/env emacs --script
;; -*- lexical-binding: t -*-
;; このコードは、事前公開している以下のテンプレートを使用しています(生成AIで作成したコードを含む)
;; https://github.com/smkwlab/atcoder-env/blob/main/atcoder-cli-nodejs/elisp/Main.el

;;
;; Helper functions
;;

;; 文字列1行読み込み
;; in:
;; rikka
;; out:
;; "rikka"
(defun read-string ()
  "Read a single string line from input."
  (read-from-minibuffer ""))

;; 整数1行読み込み
;; in:
;; 155
;; out:
;; 155
(defun read-integer ()
  "Read a single integer from input."
  (string-to-number (read-string)))

;; 文字列配列1行読み込み
;; in:
;; rikka akane namiko
;; out:
;; ("rikka" "akane" "namiko")
(defun read-string-array ()
  "Read a space-separated string array from one line."
  (split-string (read-string) " " t))

;; 整数配列1行読み込み
;; in:
;; 155 149 150
;; out:
;; (155 149 150)
(defun read-integer-array ()
  "Read a space-separated integer array from one line."
  (mapcar #'string-to-number (read-string-array)))

;; 文字列N行読み込み
;; in:
;; rikka
;; akane
;; namiko
;; out: (n=3)
;; ("rikka" "akane" "namiko")
(defun read-string-lines (n)
  "Read N string lines from input."
  (let ((result '()))
    (dotimes (_ n)
      (push (read-string) result))
    (nreverse result)))

;; 整数N行読み込み
;; in:
;; 155
;; 149
;; 150
;; out: (n=3)
;; (155 149 150)
(defun read-integer-lines (n)
  "Read N integer lines from input."
  (mapcar #'string-to-number (read-string-lines n)))

;; 2次元文字列配列N行読み込み
;; in:
;; rikka akane namiko
;; yume chise mujina
;; out: (n=2)
;; (("rikka" "akane" "namiko") ("yume" "chise" "mujina"))
(defun read-multi-string-array (n)
  "Read N rows of space-separated string arrays."
  (let ((result '()))
    (dotimes (_ n)
      (push (read-string-array) result))
    (nreverse result)))

;; 2次元整数配列N行読み込み
;; in:
;; 155 149 150
;; 160 144 175
;; out: (n=2)
;; ((155 149 150) (160 144 175))
(defun read-multi-integer-array (n)
  "Read N rows of space-separated integer arrays."
  (let ((result '()))
    (dotimes (_ n)
      (push (read-integer-array) result))
    (nreverse result)))

;;
;; Utility functions
;;

(defun min-int (a b)
  "Return the minimum of A and B."
  (if (< a b) a b))

(defun max-int (a b)
  "Return the maximum of A and B."
  (if (> a b) a b))

;;
;; Main
;;

(defun main ()
  "Main function for AtCoder problem."
  (let* ((n (read-integer))
         (m (read-integer))
         (s (read-string))
         (ia (read-integer-array))
         (sa (read-string-array))
         (result (solve n)))
    (princ result)
    (terpri)))

(defun solve (n)
  "Solve the problem."
  ;; TODO: Implement solution here
  0)

;; Run main
(main)
