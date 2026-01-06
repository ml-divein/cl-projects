(in-package #:blog)

(define-easy-handler (index-handler :uri "/") ()
  (render-index))

(define-easy-handler (post-handler :uri "/post") (id)
  (let ((post (find-post (parse-integer id))))
    (if post
        (render-post post)
        "Post not found")))


;; (defun start-server (&optional (port 8080))
;;   (start
;;    (make-instance 'easy-acceptor :port port)))




(defvar *server* nil)

(defun start-server (&optional (port 8080))
  (setf *server*
        (make-instance 'easy-acceptor
                       :port port))
  (start *server*)
  (format t "Server started on http://localhost:~A/~%" port))

(defun stop-server ()
  (when *server*
    (stop *server*)
    (setf *server* nil)
    (format t "Server stopped~%")))
