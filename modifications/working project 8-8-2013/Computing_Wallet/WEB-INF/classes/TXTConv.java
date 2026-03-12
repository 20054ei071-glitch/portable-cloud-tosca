// Decompiled by Jad v1.5.8g. Copyright 2001 Pavel Kouznetsov.
// Jad home page: http://www.kpdus.com/jad.html
// Decompiler options: packimports(3) 
// Source File Name:   TXTConv.java

package fileConv;

import com.itextpdf.text.*;
import com.itextpdf.text.pdf.PdfWriter;
import java.io.*;

public class TXTConv
{

    public TXTConv()
    {
        text = "";
    }

    public String getPDF(String fileIn, String fileOut)
        throws Exception
    {
        text = "";
        text = getFromText(fileIn);
        Document document = new Document(PageSize.A4, 36F, 72F, 108F, 180F);
        PdfWriter.getInstance(document, new FileOutputStream(fileOut));
        document.open();
        document.add(new Paragraph(text));
        document.close();
        return fileOut;
    }

    public String getDOC(String fileIn, String fileOut)
        throws Exception
    {
        text = "";
        text = getFromText(fileIn);
        PrintWriter pw = new PrintWriter(fileOut);
        pw.print(text);
        pw.close();
        return fileOut;
    }

    public String getFromText(String fileIn)
        throws Exception
    {
        String text1 = "";
        String url = fileIn;
        System.out.println(url);
        BufferedReader input = new BufferedReader(new FileReader(url));
        for(String line = ""; (line = input.readLine()) != null;)
            text1 = (new StringBuilder(String.valueOf(text1))).append(line).append("\n").toString();

        input.close();
        return text1;
    }

    public static void main(String args[])
        throws Exception
    {
        TXTConv tx = new TXTConv();
        String fileIn = "C:\\docTO.txt";
        String fileOut = "C:\\txtTO.pdf";
        String fileOut1 = "C:\\txtTO.doc";
        tx.getPDF(fileIn, fileOut);
        tx.getPDF(fileIn, fileOut1);
    }

    public String text;
}
