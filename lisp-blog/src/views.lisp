(in-package #:blog)

(defun render-index ()
  (with-html-output-to-string (*standard-output* nil)
    (:html
     (:head
      (:title "My Lisp Blog"))
     (:body
      (:h1 "My Lisp Blog")
      (:ul
       (dolist (post *posts*)
         (htm
          (:li
           (:a :href (format nil "/post?id=~A"
                             (getf post :id))
               (str (getf post :title)) )))))))))


(defun find-post (id)
  (find id *posts* :key (lambda (p) (getf p :id))))

(defun render-post (post)
  (with-html-output-to-string (*standard-output* nil)
    (:html
     (:head
      (:title (getf post :title)))
     (:body
      (:h1 (getf post :title))
      (:p (getf post :content))
      (:a :href "/" "<- Back")))))
