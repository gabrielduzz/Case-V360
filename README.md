# README

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

* Ruby version

* System dependencies

* Configuration

* Database creation

* Database initialization

* How to run the test suite

* Services (job queues, cache servers, search engines, etc.)

* Deployment instructions

* ...

Estratégia de Autenticação: Notei que o Rails 8 introduziu um gerador de autenticação nativo e moderno. No entanto, tomei a decisão arquitetural de utilizar a gem Devise. Como a vaga tem foco em segurança, o Devise me pareceu a escolha mais madura por ser o padrão de mercado e por oferecer módulos robustos, como proteção contra força bruta e auditoria, "out-of-the-box", permitindo focar a energia do desenvolvimento na regra de negócio do To-Do List em vez de reinventar a roda na segurança de acesso.

[![Class Diagram](https://img.plantuml.biz/plantuml/svg/hLDDYnH13Bqtz7-8SrAX5q7mC2pBBepAeZ2mx7XGP8XTcUvWVJHLQNNOzUJ1to4U_27znqnLBukZNXQzXRoNrCkhv3G9HXcThQjxqfCZ62oohwkU3K7BiRLKL-az-m4ZEh3iIVO3GOZIXxggAs6n12l6Jd44hNhgXGqQQYx8Oil1eoCl0UvVXcOLu2KdWLUFdpnwaCiLOTd3OfCeBW0JZ1h0LLq1F0Gsi0JsGftcZeyxyXHHo9oSPBnfPXOvPAl4995zTvFpRTmFIjqEcDB74Cq1eOsK-snHD6qq57QKWN4mVmC-_oer3r2asZp9dQJEPXrApGDlVoj_zcAk-oUTvqAkw6GDxgRJK6eZ3wAVftIXJrBK13TOKhBcteLW2JsyCRJ3qSeITcWJlPthipF_TQQo5TVNJHEkPjkNiEWnRHtw_QAkIke6BjCUmdNbWn14xdg1i2kMvnUVKzH5OJG11h81LlI14nqLIDTTfGC2Zf8TRN7wCNqFHzbV0xdVdtspZ5oylltKxhRDsUPoVN7--cpwEdrPboSsJcdZz2ro0A-jOGXwFTXIIXWXCx1qB4SLHec7ZvzgM0xt9m00)](https://editor.plantuml.com/uml/hLDDYnH13Bqtz7-8SrAX5q7mC2pBBepAeZ2mx7XGP8XTcUvWVJHLQNNOzUJ1to4U_27znqnLBukZNXQzXRoNrCkhv3G9HXcThQjxqfCZ62oohwkU3K7BiRLKL-az-m4ZEh3iIVO3GOZIXxggAs6n12l6Jd44hNhgXGqQQYx8Oil1eoCl0UvVXcOLu2KdWLUFdpnwaCiLOTd3OfCeBW0JZ1h0LLq1F0Gsi0JsGftcZeyxyXHHo9oSPBnfPXOvPAl4995zTvFpRTmFIjqEcDB74Cq1eOsK-snHD6qq57QKWN4mVmC-_oer3r2asZp9dQJEPXrApGDlVoj_zcAk-oUTvqAkw6GDxgRJK6eZ3wAVftIXJrBK13TOKhBcteLW2JsyCRJ3qSeITcWJlPthipF_TQQo5TVNJHEkPjkNiEWnRHtw_QAkIke6BjCUmdNbWn14xdg1i2kMvnUVKzH5OJG11h81LlI14nqLIDTTfGC2Zf8TRN7wCNqFHzbV0xdVdtspZ5oylltKxhRDsUPoVN7--cpwEdrPboSsJcdZz2ro0A-jOGXwFTXIIXWXCx1qB4SLHec7ZvzgM0xt9m00)
