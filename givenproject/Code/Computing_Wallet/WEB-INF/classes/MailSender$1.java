// Decompiled by Jad v1.5.8g. Copyright 2001 Pavel Kouznetsov.
// Jad home page: http://www.kpdus.com/jad.html
// Decompiler options: packimports(3) 
// Source File Name:   MailSender.java

package Common;

import javax.mail.Authenticator;
import javax.mail.PasswordAuthentication;

// Referenced classes of package Common:
//            MailSender

class MailSender$1 extends Authenticator
{

    public PasswordAuthentication getPasswordAuthentication()
    {
        return new PasswordAuthentication("krishnanmou@gmail.com", "krishnan");
    }

    final MailSender this$0;

    MailSender$1()
    {
        this$0 = MailSender.this;
        super();
    }
}
