// Decompiled by Jad v1.5.8g. Copyright 2001 Pavel Kouznetsov.
// Jad home page: http://www.kpdus.com/jad.html
// Decompiler options: packimports(3) 
// Source File Name:   UID.java

package SQLBean;

import java.io.Serializable;
import java.util.Random;

public class UID
    implements Serializable
{

    public UID()
    {
    }

    public static String getUnique_ID()
    {
        char buf[] = new char[8];
        for(int i = 0; i < buf.length; i++)
            buf[i] = chars.charAt(r.nextInt(chars.length()));

        Unique_ID = new String(buf);
        return Unique_ID;
    }

    public static String getUnique_ID1()
    {
        char buf[] = new char[8];
        for(int i = 0; i < buf.length; i++)
            buf[i] = chars.charAt(r.nextInt(chars.length()));

        Unique_ID1 = new String(buf);
        return Unique_ID1;
    }

    private static String Unique_ID = "";
    private static String Unique_ID1 = "";
    private static final int NUM_CHARS = 8;
    private static String chars = "abcdefghijklmonpqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    private static String chars1 = "qazwsxedcrfvtgbyhnujmikolp0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ";
    private static Random r = new Random();

}
