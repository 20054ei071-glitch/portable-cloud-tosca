// Decompiled by Jad v1.5.8g. Copyright 2001 Pavel Kouznetsov.
// Jad home page: http://www.kpdus.com/jad.html
// Decompiler options: packimports(3) 
// Source File Name:   ProcessFile.java

package fileConv;

import com.itextpdf.text.*;
import com.itextpdf.text.pdf.PdfWriter;
import image.ConvertSpeed;
import java.io.*;

// Referenced classes of package fileConv:
//            PDFConv, TXTConv, DOCConv

public class ProcessFile
{

    public ProcessFile()
    {
    }

    public void convertFile(String fileIn, String fileOut, String from, String to)
        throws Exception
    {
        System.err.println(fileIn);
        System.out.println(fileOut);
        System.err.println(from);
        System.out.println(to);
        File folder = new File(fileOut.substring(0, fileOut.lastIndexOf("\\")));
        if(!folder.exists())
            folder.mkdirs();
        if(from.equals(to))
        {
            File in = new File(fileIn);
            File out = new File(fileOut);
            copyFiles(in, out);
        } else
        if(from.equals("pdf") & to.equals("doc"))
        {
            System.out.println(1);
            PDFConv pdc = new PDFConv();
            pdc.getDOC(fileIn, fileOut);
        } else
        if(from.equals("pdf") & to.equals("txt"))
        {
            System.out.println(2);
            PDFConv pdc = new PDFConv();
            pdc.getTXT(fileIn, fileOut);
        } else
        if(from.equals("txt") & to.equals("doc"))
        {
            System.out.println(3);
            TXTConv txt = new TXTConv();
            txt.getDOC(fileIn, fileOut);
        } else
        if(from.equals("txt") & to.equals("pdf"))
        {
            System.out.println(4);
            TXTConv txt = new TXTConv();
            txt.getPDF(fileIn, fileOut);
        } else
        if(from.equals("doc") & to.equals("txt"))
        {
            System.out.println(5);
            DOCConv doc = new DOCConv();
            doc.getTXT(fileIn, fileOut);
        } else
        if(from.equals("doc") & to.equals("pdf"))
        {
            System.out.println(6);
            DOCConv doc = new DOCConv();
            doc.getPDF(fileIn, fileOut);
        } else
        if(from.equals("jpg") & to.equals("png"))
        {
            System.out.println(7);
            ConvertSpeed con = new ConvertSpeed();
            File in = new File(fileIn);
            File out1 = con.convertion(in, "png");
            File out = new File(fileOut);
            copyFiles(in, out);
        } else
        if(from.equals("png") & to.equals("jpg"))
        {
            System.out.println(8);
            ConvertSpeed con = new ConvertSpeed();
            File in = new File(fileIn);
            File out1 = con.convertion(in, "jpg");
            File out = new File(fileOut);
            copyFiles(in, out);
        } else
        if(from.equals("jpg") & to.equals("gif"))
        {
            System.out.println(7);
            ConvertSpeed con = new ConvertSpeed();
            File in = new File(fileIn);
            File out1 = con.convertion(in, "gif");
            File out = new File(fileOut);
            copyFiles(in, out);
        } else
        if(from.equals("png") & to.equals("gif"))
        {
            System.out.println(7);
            ConvertSpeed con = new ConvertSpeed();
            File in = new File(fileIn);
            File out1 = con.convertion(in, "gif");
            File out = new File(fileOut);
            copyFiles(in, out);
        } else
        if(from.equals("gif") & to.equals("png"))
        {
            System.out.println(7);
            ConvertSpeed con = new ConvertSpeed();
            File in = new File(fileIn);
            File out1 = con.convertion(in, "png");
            File out = new File(fileOut);
            copyFiles(in, out);
        } else
        if(from.equals("gif") & to.equals("jpg"))
        {
            System.out.println(7);
            ConvertSpeed con = new ConvertSpeed();
            File in = new File(fileIn);
            File out1 = con.convertion(in, "jpg");
            File out = new File(fileOut);
            copyFiles(in, out);
        }
    }

    public void savePDF(String text, String file)
        throws Exception
    {
        Document document = new Document(PageSize.A4, 36F, 72F, 108F, 180F);
        PdfWriter.getInstance(document, new FileOutputStream(file));
        document.open();
        document.add(new Paragraph(text));
        System.out.println("Text is inserted into pdf file");
        document.close();
    }

    public void saveTXT(String text, String file)
        throws Exception
    {
        PrintWriter pw = new PrintWriter(file);
        pw.print(text);
        pw.close();
    }

    public void saveDOC(String text, String file)
        throws Exception
    {
        PrintWriter pw = new PrintWriter(file);
        pw.print(text);
        pw.close();
    }

    public static void copyFiles(File src, File dest)
        throws Exception
    {
        FileInputStream fin;
        FileOutputStream fout;
        byte buffer[];
        if(src.exists() && !src.canRead())
            throw new Exception((new StringBuilder("copyFiles: No right to source: ")).append(src.getAbsolutePath()).append(".").toString());
        if(src.isDirectory())
        {
            if(!dest.exists() && !dest.mkdirs())
                throw new Exception((new StringBuilder("copyFiles: Could not create direcotry: ")).append(dest.getAbsolutePath()).append(".").toString());
            String list[] = src.list();
            for(int i = 0; i < list.length; i++)
            {
                File dest1 = new File(dest, list[i]);
                File src1 = new File(src, list[i]);
                copyFiles(src1, dest1);
            }

            break MISSING_BLOCK_LABEL_327;
        }
        if(!dest.exists())
            dest.createNewFile();
        fin = null;
        fout = null;
        buffer = new byte[4096];
        try
        {
            fin = new FileInputStream(src);
            fout = new FileOutputStream(dest);
            int bytesRead;
            while((bytesRead = fin.read(buffer)) >= 0) 
                fout.write(buffer, 0, bytesRead);
        }
        catch(Exception e)
        {
            Exception wrapper = new Exception((new StringBuilder("copyFiles: Unable to copy file: ")).append(src.getAbsolutePath()).append(" to ").append(dest.getAbsolutePath()).append(".").toString());
            wrapper.initCause(e);
            wrapper.setStackTrace(e.getStackTrace());
            throw wrapper;
        }
        break MISSING_BLOCK_LABEL_311;
        Exception exception;
        //exception;
        if(fin != null)
            fin.close();
        if(fout != null)
            fin.close();
        throw exception;
        if(fin != null)
            fin.close();
        if(fout != null)
            fin.close();
    }
}
