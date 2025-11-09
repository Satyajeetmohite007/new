package com.mba.plantwala.utils;

import com.lowagie.text.*;
import com.lowagie.text.pdf.*;
import com.mba.plantwala.dto.Plants;

import java.awt.Color;
import java.io.File;
import java.io.FileOutputStream;
import java.nio.file.Paths;
import java.text.DecimalFormat;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

public class PdfGenerator {

    public static String generateReceipt(String receiptNo, String customerName, String mobile, String city,
                                         List<Plants> cartdata, double gst, double taxAmount,
                                         double discount, double grandTotal) throws Exception {

        DecimalFormat df = new DecimalFormat("0.00");

        customerName = customerName == null ? "N/A" : customerName;
        mobile = mobile == null ? "N/A" : mobile;
        city = city == null ? "N/A" : city;

        String relativeFolder = "receipts";
        String filename = receiptNo + "_" + System.currentTimeMillis() + ".pdf";
        String relativePath = "/" + relativeFolder + "/" + filename;

        String absolutePath = Paths.get("src/main/resources/static", relativeFolder, filename).toString();
        File dir = new File(Paths.get("src/main/resources/static", relativeFolder).toString());
        if (!dir.exists()) dir.mkdirs();

        Document document = new Document(PageSize.A4);
        PdfWriter writer = PdfWriter.getInstance(document, new FileOutputStream(absolutePath));
        document.open();

        document.addAuthor("The AgroChat- Smart Nursery Partner");
        document.addTitle("Receipt - " + receiptNo);

        Font titleFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 18, Color.GREEN);
        Paragraph title = new Paragraph("The AgroChat - Receipt", titleFont);
        title.setAlignment(Paragraph.ALIGN_CENTER);
        title.setSpacingAfter(15);
        document.add(title);

        Font boldFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 12);

        // Header
        document.add(new Paragraph("Receipt No: " + receiptNo, boldFont));
        String today = new SimpleDateFormat("dd-MM-yyyy").format(new Date());
        document.add(new Paragraph("Date: " + today, boldFont));
        document.add(new Paragraph("Customer: " + customerName));
        document.add(new Paragraph("Mobile: " + mobile));
        document.add(new Paragraph("City: " + city));
        document.add(new Paragraph(" "));

        // Table with 6 columns: Plant, Subplant, Category, Quantity, Price, Total
        PdfPTable table = new PdfPTable(6);
        table.setWidthPercentage(100f);
        table.setSpacingBefore(10f);
        table.setSpacingAfter(10f);
        table.setWidths(new float[]{2.5f, 2.5f, 2.5f, 1.5f, 1.5f, 2f});

        addTableHeader(table, "Plant", "Subplant", "Category", "Qty", "Price", "Total");

        for (Plants p : cartdata) {
            table.addCell(p.getPlantName() != null ? p.getPlantName() : "-");
            table.addCell(p.getSubPlantName() != null && !p.getSubPlantName().isEmpty() ? p.getSubPlantName() : "-");
            table.addCell(p.getCategory() != null ? p.getCategory() : "-");
            table.addCell(p.getQuantity() != null ? p.getQuantity().toString() : "0");
            table.addCell("₹ " + df.format(p.getPrice()));
            table.addCell("₹ " + df.format(p.getTotalAmount()));
        }

        document.add(table);

        // Summary
        document.add(new Paragraph("GST (" + gst + "%): ₹ " + df.format(taxAmount), boldFont));
        document.add(new Paragraph("Discount: ₹ " + df.format(discount), boldFont));

        Paragraph total = new Paragraph("Grand Total: ₹ " + df.format(grandTotal),
                FontFactory.getFont(FontFactory.HELVETICA_BOLD, 14));
        total.setSpacingBefore(10f);
        document.add(total);

        Paragraph thanks = new Paragraph("\nThank you for shopping with MBA Plantwala Nursery 🌱", boldFont);
        thanks.setSpacingBefore(20f);
        document.add(thanks);

        document.close();
        writer.close();

        return relativePath;
    }

    private static void addTableHeader(PdfPTable table, String... headers) {
        Font headerFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 12, Color.WHITE);
        Color bgColor = new Color(34, 139, 34); // forest green

        for (String header : headers) {
            PdfPCell cell = new PdfPCell(new Phrase(header, headerFont));
            cell.setBackgroundColor(bgColor);
            cell.setHorizontalAlignment(Element.ALIGN_CENTER);
            cell.setPadding(5f);
            table.addCell(cell);
        }
    }
}
