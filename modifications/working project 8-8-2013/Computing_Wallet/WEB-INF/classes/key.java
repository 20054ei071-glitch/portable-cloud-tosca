// Decompiled by Jad v1.5.8g. Copyright 2001 Pavel Kouznetsov.
// Jad home page: http://www.kpdus.com/jad.html
// Decompiler options: packimports(3) 
// Source File Name:   key.java

import java.io.PrintStream;
import java.util.UUID;

public class key
{

    public key()
    {
    }

    public static void main(String args[])
    {
        String newid[] = new String[6];
        String Acti = "";
        String id = UUID.randomUUID().toString();
        newid = id.split("-");
        Acti = newid[4];
        System.out.println((new StringBuilder("The Valu is")).append(id).toString());
        System.out.println((new StringBuilder("The Valu is")).append(Acti).toString());
    }
}
