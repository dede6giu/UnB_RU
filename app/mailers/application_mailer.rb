# Classe base dos e-mails. Gerada pelo Rails; o sistema ainda não envia nenhum e-mail.
class ApplicationMailer < ActionMailer::Base
  default from: "from@example.com"
  layout "mailer"
end
