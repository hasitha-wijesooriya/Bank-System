package lk.example.app.web.servlet;

import com.itextpdf.kernel.pdf.PdfDocument;
import com.itextpdf.kernel.pdf.PdfWriter;
import com.itextpdf.layout.Document;
import com.itextpdf.layout.element.Paragraph;
import com.itextpdf.layout.element.Table;
import com.itextpdf.layout.properties.TextAlignment;
import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.example.app.core.model.Transaction;
import lk.example.app.core.service.TransactionService;


import java.io.IOException;
import java.util.List;

@WebServlet("/report-servlet")
public class Report extends HttpServlet {

    @EJB
    private TransactionService transactionService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        resp.setContentType("application/pdf");

        try {
            if ("all_transactions".equals(action)) {

                resp.setHeader("Content-Disposition", "attachment; filename=\"transaction_report.pdf\"");
                generateFullReport(resp);

            } else if ("single_invoice".equals(action)) {

                Long transactionId = Long.parseLong(req.getParameter("id"));
                resp.setHeader("Content-Disposition", "inline; filename=\"invoice_" + transactionId + ".pdf\"");
                generateSingleInvoice(resp, transactionId);
            }
        } catch (Exception e){
            e.printStackTrace();
            resp.setContentType("text/html");
            resp.getWriter().println("Error generating PDF: " + e.getMessage());
        }
    }

    private void generateFullReport(HttpServletResponse resp) throws IOException {
        try (PdfWriter writer = new PdfWriter(resp.getOutputStream());
             PdfDocument pdf = new PdfDocument(writer);
             Document document = new Document(pdf)) {

            document.add(new Paragraph("Full Transaction History Report").setBold().setFontSize(20).setTextAlignment(TextAlignment.CENTER));
            document.add(new Paragraph("Generated on: " + new java.util.Date()));
            document.add(new Paragraph("\n"));

            List<Transaction> transactions = transactionService.getAllTransactions();

            Table table = new Table(new float[]{1, 3, 3, 2, 3, 2});
            table.setWidth(100);
            table.addHeaderCell("ID");
            table.addHeaderCell("From Account");
            table.addHeaderCell("To Account");
            table.addHeaderCell("Amount (LKR)");
            table.addHeaderCell("Date");
            table.addHeaderCell("Performed By");

            for (Transaction t : transactions) {
                table.addCell(String.valueOf(t.getId()));
                table.addCell(t.getFromAccount());
                table.addCell(t.getToAccount());
                table.addCell(String.format("%,.2f", t.getAmount()));
                table.addCell(t.getDate().toString());
                table.addCell(t.getUser_role() != null ? t.getUser_role() : "USER");
            }
            document.add(table);
        }
    }

    private void generateSingleInvoice(HttpServletResponse resp, Long transactionId) throws IOException {
        try (PdfWriter writer = new PdfWriter(resp.getOutputStream());
             PdfDocument pdf = new PdfDocument(writer);
             Document document = new Document(pdf)) {

            Transaction t = transactionService.getTransactionById(transactionId);

            if (t != null) {
                document.add(new Paragraph("Transaction Invoice").setBold().setFontSize(24).setTextAlignment(TextAlignment.CENTER));
                document.add(new Paragraph("Secure Bank PLC").setTextAlignment(TextAlignment.CENTER));
                document.add(new Paragraph("\n\n"));

                document.add(new Paragraph("Transaction ID: " + t.getId()));
                document.add(new Paragraph("Date & Time: " + t.getDate()));
                document.add(new Paragraph("--------------------------------------------------"));
                document.add(new Paragraph("From Account: " + t.getFromAccount()));
                document.add(new Paragraph("To Account: " + t.getToAccount()));
                document.add(new Paragraph("Amount: LKR " + String.format("%,.2f", t.getAmount())).setBold().setFontSize(16));
                document.add(new Paragraph("--------------------------------------------------"));
                document.add(new Paragraph("\nThank you for banking with us!"));

            } else {
                document.add(new Paragraph("Invoice not found."));
            }
        }
    }
}