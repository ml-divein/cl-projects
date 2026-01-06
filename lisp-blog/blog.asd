(asdf:defsystem #:blog
  :serial t
  :depends-on (#:hunchentoot #:cl-who)
  :components
  ((:file "src/package")
   (:file "src/posts")
   (:file "src/views")
   (:file "src/server")))
