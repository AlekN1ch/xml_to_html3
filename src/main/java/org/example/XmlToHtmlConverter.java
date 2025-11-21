package org.example;

import javax.xml.transform.Transformer;
import javax.xml.transform.TransformerFactory;
import javax.xml.transform.stream.StreamSource;
import javax.xml.transform.stream.StreamResult;
import java.io.*;

public class XmlToHtmlConverter {

    public static void convertXmlToHtml(String xmlFilePath, String xsltFilePath, String htmlFilePath) {
        try {
            // Создаем фабрику трансформеров
            TransformerFactory factory = TransformerFactory.newInstance();

            // Загружаем XSLT шаблон
            StreamSource xslt = new StreamSource(new File(xsltFilePath));
            Transformer transformer = factory.newTransformer(xslt);

            // Загружаем XML файл
            StreamSource xml = new StreamSource(new File(xmlFilePath));

            // Создаем результат преобразования
            StreamResult html = new StreamResult(new File(htmlFilePath));

            // Выполняем преобразование
            transformer.transform(xml, html);

            System.out.println("HTML файл успешно создан: " + htmlFilePath);

        } catch (Exception e) {
            System.err.println("Ошибка при преобразовании: " + e.getMessage());
            e.printStackTrace();
        }
    }

    public static void main(String[] args) {
        // Укажите пути к вашим файлам
        String xmlFile = "Xml.xml";
        String xsltFile = "Xsl.xsl";
        String htmlFile = "invoice.html";

        convertXmlToHtml(xmlFile, xsltFile, htmlFile);
    }
}