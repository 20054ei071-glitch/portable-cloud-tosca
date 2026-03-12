// Decompiled by Jad v1.5.8g. Copyright 2001 Pavel Kouznetsov.
// Jad home page: http://www.kpdus.com/jad.html
// Decompiler options: packimports(3) 
// Source File Name:   MailSender.java

package Common;

import com.sun.net.ssl.internal.ssl.Provider;
import java.io.PrintStream;
import java.security.Security;
import java.util.Properties;
import javax.mail.*;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;

public class MailSender
{

    public MailSender()
    {
    }

    public void mailing(String username, String password, String recipients, String content, String block)
    {
        System.out.println((new StringBuilder("Usrename is**************")).append(recipients).toString());
        System.out.println((new StringBuilder("mail iddddddddddddddd")).append(recipients).toString());
        String mailhost = "smtp.gmail.com";
        String subject = content;
        String sender = "krishnanmou@gmail.com";
        String body = block;
        System.out.println((new StringBuilder("The Body Content is")).append(body).toString());
        Security.addProvider(new Provider());
        try
        {
            Properties props = new Properties();
            props.setProperty("mail.transport.protocol", "smtp");
            props.setProperty("mail.host", mailhost);
            props.put("mail.smtp.auth", "true");
            props.put("mail.smtp.port", "465");
            props.put("mail.smtp.socketFactory.port", "465");
            props.put("mail.smtp.socketFactory.class", "javax.net.ssl.SSLSocketFactory");
            props.put("mail.smtp.socketFactory.fallback", "false");
            props.setProperty("mail.smtp.quitwait", "false");
            Authenticator pa = null;
            pa = new Authenticator() {

                public PasswordAuthentication getPasswordAuthentication()
                {
                    return new PasswordAuthentication("krishnanmou@gmail.com", "krishnan");
                }

                final MailSender this$0;

            
            {
                this$0 = MailSender.this;
                super();
            }
            }
;
            Session session1 = Session.getInstance(props, pa);
            MimeMessage message = new MimeMessage(session1);
            message.setSender(new InternetAddress(sender));
            message.setSubject(subject);
            message.setContent(body, "text/plain");
            if(recipients.indexOf(',') > 0)
                message.setRecipients(javax.mail.Message.RecipientType.TO, InternetAddress.parse(recipients));
            else
                message.setRecipient(javax.mail.Message.RecipientType.TO, new InternetAddress(recipients));
            Transport.send(message);
        }
        catch(Exception e)
        {
            System.out.println(e);
        }
    }
}
