// Decompiled by Jad v1.5.8g. Copyright 2001 Pavel Kouznetsov.
// Jad home page: http://www.kpdus.com/jad.html
// Decompiler options: packimports(3) 
// Source File Name:   DOCConv.java

package fileConv;

import com.itextpdf.text.*;
import com.itextpdf.text.pdf.PdfWriter;
import java.io.*;
import org.apache.poi.hwpf.HWPFDocument;
import org.apache.poi.hwpf.extractor.WordExtractor;

public class DOCConv
{

    public DOCConv()
    {
        text = "";
    }

    public String getPDF(String fileIn, String fileOut)
        throws Exception
    {
        text = "";
        text = getFromDOC(fileIn);
        Document document = new Document(PageSize.A4, 36F, 72F, 108F, 180F);
        PdfWriter.getInstance(document, new FileOutputStream(fileOut));
        document.open();
        document.add(new Paragraph(text));
        System.out.println("Text is inserted into pdf file");
        document.close();
        return fileOut;
    }

    public String getTXT(String fileIn, String fileOut)
        throws Exception
    {
        text = "";
        text = getFromDOC(fileIn);
        PrintWriter pw = new PrintWriter(fileOut);
        pw.print(text);
        pw.close();
        return fileOut;
    }

    public String getFromDOC(String fileIn)
        throws Exception
    {
        File docFile = null;
        WordExtractor docExtractor = null;
        String docArray[];
        int i;
        File docFile = new File(fileIn);
        FileInputStream fis = new FileInputStream(docFile.getAbsolutePath());
        HWPFDocument doc = new HWPFDocument(fis);
        WordExtractor docExtractor = new WordExtractor(doc);
        docArray = docExtractor.getParagraphText();
        i = 0;
          //goto  L1, L3:
        if(docArray[i] == null)
            continue; /* Loop/switch isn't completed */
       // this;
       // text;
       /* JVM INSTR new Class StringBuilder;
        JVM INSTR dup_x1 ;
        JVM INSTR swap ;
        String.valueOf();
        StringBuilder();
        docArray[i];
        append();
        toString();
        //text;*/
        i++;
//L1:
        if(i < docArray.length) //goto _L3; else goto _L2
//L2:
        break MISSING_BLOCK_LABEL_129;
        Exception exep;
        //exep;
        exep.printStackTrace();
        System.out.println(exep.getMessage());
        return text;
    }

    public static void main(String args[])
        throws Exception
    {
        DOCConv tx = new DOCConv();
        String fileIn = "C:\\sample.doc";
        String fileOut = "C:\\docTO.txt";
        String fileOut1 = "C:\\docTO.pdf";
        tx.getTXT(fileIn, fileOut);
        tx.getPDF(fileIn, fileOut1);
    }

    public String text;
}
