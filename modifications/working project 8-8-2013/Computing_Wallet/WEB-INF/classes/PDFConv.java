// Decompiled by Jad v1.5.8g. Copyright 2001 Pavel Kouznetsov.
// Jad home page: http://www.kpdus.com/jad.html
// Decompiler options: packimports(3) 
// Source File Name:   PDFConv.java

package fileConv;

import java.io.*;
import org.pdfbox.cos.COSDocument;
import org.pdfbox.pdfparser.PDFParser;
import org.pdfbox.pdmodel.PDDocument;
import org.pdfbox.pdmodel.PDDocumentInformation;
import org.pdfbox.util.PDFTextStripper;

public class PDFConv
{

    public PDFConv()
    {
    }

    public String getDOC(String fileIn, String fileOut)
        throws Exception
    {
        pdfText = "";
        pdfText = getFromPDF(fileIn);
        PrintWriter pw = new PrintWriter(fileOut);
        pw.print(pdfText);
        pw.close();
        return fileOut;
    }

    public String getTXT(String fileIn, String fileOut)
        throws Exception
    {
        pdfText = "";
        pdfText = getFromPDF(fileIn);
        PrintWriter pw = new PrintWriter(fileOut);
        pw.print(pdfText);
        pw.close();
        return fileOut;
    }

    public String getFromPDF(String fileIn)
        throws Exception
    {
        File f = new File(fileIn);
        parser = new PDFParser(new FileInputStream(f));
        parser.parse();
        cosDoc = parser.getDocument();
        pdfStripper = new PDFTextStripper();
        pdDoc = new PDDocument(cosDoc);
        parsedText = pdfStripper.getText(pdDoc);
        System.out.println("Done.");
        return parsedText;
    }

    public static void main(String args[])
        throws Exception
    {
        PDFConv tx = new PDFConv();
        String fileIn = "C:\\docTO.pdf";
        String fileOut = "C:\\pdfTO.doc";
        String fileOut1 = "C:\\pdfTO.txt";
        tx.getDOC(fileIn, fileOut);
        tx.getTXT(fileIn, fileOut1);
    }

    PDFParser parser;
    String pdfText;
    String parsedText;
    PDFTextStripper pdfStripper;
    PDDocument pdDoc;
    COSDocument cosDoc;
    PDDocumentInformation pdDocInfo;
}
