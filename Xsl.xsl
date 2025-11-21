<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="html" indent="yes" encoding="UTF-8"/>

    <xsl:template match="/">
        <html>
            <head>
                <title>Счет-фактура и документ об отгрузке</title>
                <style>
                    body {
                    font-family: Arial, sans-serif;
                    margin: 20px;
                    line-height: 1.6;
                    }
                    .header {
                    text-align: center;
                    border-bottom: 2px solid #333;
                    margin-bottom: 20px;
                    padding-bottom: 10px;
                    }
                    .section {
                    margin-bottom: 20px;
                    border: 1px solid #ddd;
                    padding: 15px;
                    border-radius: 5px;
                    }
                    .section-title {
                    background-color: #f5f5f5;
                    padding: 10px;
                    margin: -15px -15px 15px -15px;
                    font-weight: bold;
                    border-bottom: 1px solid #ddd;
                    }
                    .company-info {
                    display: flex;
                    justify-content: space-between;
                    margin-bottom: 20px;
                    }
                    .company-details {
                    width: 48%;
                    }
                    .table {
                    width: 100%;
                    border-collapse: collapse;
                    margin: 10px 0;
                    }
                    .table th, .table td {
                    border: 1px solid #ddd;
                    padding: 8px;
                    text-align: left;
                    }
                    .table th {
                    background-color: #f2f2f2;
                    font-weight: bold;
                    }
                    .total-row {
                    font-weight: bold;
                    background-color: #e8f4fd;
                    }
                    .product-row:nth-child(even) {
                    background-color: #f9f9f9;
                    }
                    .signature {
                    margin-top: 30px;
                    text-align: right;
                    }
                    .contact-info {
                    margin-top: 10px;
                    font-size: 0.9em;
                    color: #666;
                    }
                </style>
            </head>
            <body>
                <div class="header">
                    <h1>Счет-фактура и документ об отгрузке товаров</h1>
                    <p>КНД: <xsl:value-of select="Файл/Документ/@КНД"/></p>
                    <p>Дата составления: <xsl:value-of select="Файл/Документ/СвСчФакт/@ДатаДок"/></p>
                    <p>Номер документа: <xsl:value-of select="Файл/Документ/СвСчФакт/@НомерДок"/></p>
                </div>

                <!-- Информация о компании -->
                <div class="section">
                    <div class="section-title">Информация о документе</div>
                    <div class="company-info">
                        <div class="company-details">
                            <h3>Продавец:</h3>
                            <xsl:apply-templates select="Файл/Документ/СвСчФакт/СвПрод"/>
                        </div>
                        <div class="company-details">
                            <h3>Покупатель:</h3>
                            <xsl:apply-templates select="Файл/Документ/СвСчФакт/СвПокуп"/>
                        </div>
                    </div>
                </div>

                <!-- Грузоотправитель и получатель -->
                <div class="section">
                    <div class="section-title">Грузоотправитель и грузополучатель</div>
                    <div class="company-info">
                        <div class="company-details">
                            <h4>Грузоотправитель:</h4>
                            <xsl:apply-templates select="Файл/Документ/СвСчФакт/ГрузОт/ГрузОтпр"/>
                        </div>
                        <div class="company-details">
                            <h4>Грузополучатель:</h4>
                            <xsl:apply-templates select="Файл/Документ/СвСчФакт/ГрузПолуч"/>
                        </div>
                    </div>
                </div>

                <!-- Таблица товаров -->
                <div class="section">
                    <div class="section-title">Товары и услуги</div>
                    <table class="table">
                        <thead>
                            <tr>
                                <th>№</th>
                                <th>Наименование</th>
                                <th>Кол-во</th>
                                <th>Ед. изм.</th>
                                <th>Цена</th>
                                <th>Ставка НДС</th>
                                <th>Стоимость без НДС</th>
                                <th>Сумма НДС</th>
                                <th>Стоимость с НДС</th>
                            </tr>
                        </thead>
                        <tbody>
                            <xsl:apply-templates select="Файл/Документ/ТаблСчФакт/СведТов"/>
                        </tbody>
                        <tfoot>
                            <xsl:apply-templates select="Файл/Документ/ТаблСчФакт/ВсегоОпл"/>
                        </tfoot>
                    </table>
                </div>

                <!-- Дополнительная информация -->
                <div class="section">
                    <div class="section-title">Дополнительная информация</div>
                    <p><strong>Дата отгрузки:</strong>
                        <xsl:value-of select="Файл/Документ/СвСчФакт/ИнфПолФХЖ1/ТекстИнф[@Идентиф='ОтгрузкаДата']/@Значен"/>
                    </p>
                    <p><strong>Склад:</strong>
                        <xsl:value-of select="Файл/Документ/СвСчФакт/ИнфПолФХЖ1/ТекстИнф[@Идентиф='СкладНаименование']/@Значен"/>
                        (код: <xsl:value-of select="Файл/Документ/СвСчФакт/ИнфПолФХЖ1/ТекстИнф[@Идентиф='СкладКод']/@Значен"/>)
                    </p>
                </div>

                <!-- Подпись -->
                <div class="signature">
                    <p>Генеральный директор</p>
                    <p>
                        <xsl:value-of select="Файл/Документ/Подписант/ФИО/@Фамилия"/>
                        <xsl:text> </xsl:text>
                        <xsl:value-of select="Файл/Документ/Подписант/ФИО/@Имя"/>
                        <xsl:text> </xsl:text>
                        <xsl:value-of select="Файл/Документ/Подписант/ФИО/@Отчество"/>
                    </p>
                    <p>Дата: <xsl:value-of select="Файл/Документ/@ДатаИнфПр"/></p>
                </div>
            </body>
        </html>
    </xsl:template>

    <!-- Шаблон для информации о компании -->
    <xsl:template match="СвПрод|СвПокуп|ГрузОтпр|ГрузПолуч">
        <div class="company-details">
            <p><strong>Наименование:</strong> <xsl:value-of select="ИдСв/СвЮЛУч/@НаимОрг"/></p>
            <p><strong>ИНН:</strong> <xsl:value-of select="ИдСв/СвЮЛУч/@ИННЮЛ"/></p>
            <p><strong>КПП:</strong> <xsl:value-of select="ИдСв/СвЮЛУч/@КПП"/></p>
            <p><strong>Адрес:</strong>
                <xsl:value-of select="Адрес/АдрРФ/@Индекс"/>,
                <xsl:value-of select="Адрес/АдрРФ/@НаимРегион"/>,
                <xsl:value-of select="Адрес/АдрРФ/@Улица"/>,
                д. <xsl:value-of select="Адрес/АдрРФ/@Дом"/>
            </p>
            <xsl:if test="БанкРекв">
                <p><strong>Банк:</strong> <xsl:value-of select="БанкРекв/СвБанк/@НаимБанк"/></p>
                <p><strong>БИК:</strong> <xsl:value-of select="БанкРекв/СвБанк/@БИК"/></p>
                <p><strong>Счет:</strong> <xsl:value-of select="БанкРекв/@НомерСчета"/></p>
            </xsl:if>
            <xsl:if test="Контакт">
                <div class="contact-info">
                    <p><strong>Телефон:</strong> <xsl:value-of select="Контакт/Тлф"/></p>
                    <p><strong>Email:</strong> <xsl:value-of select="Контакт/ЭлПочта"/></p>
                </div>
            </xsl:if>
        </div>
    </xsl:template>

    <!-- Шаблон для строк товаров -->
    <xsl:template match="СведТов">
        <tr class="product-row">
            <td><xsl:value-of select="@НомСтр"/></td>
            <td>
                <strong><xsl:value-of select="@НаимТов"/></strong>
                <xsl:if test="ДопСведТов/@АртикулТов">
                    <br/><small>Артикул: <xsl:value-of select="ДопСведТов/@АртикулТов"/></small>
                </xsl:if>
                <xsl:if test="ДопСведТов/@КодТов">
                    <br/><small>Код: <xsl:value-of select="ДопСведТов/@КодТов"/></small>
                </xsl:if>
            </td>
            <td><xsl:value-of select="@КолТов"/></td>
            <td><xsl:value-of select="@НаимЕдИзм"/></td>
            <td><xsl:value-of select="format-number(@ЦенаТов, '#,##0.00')"/></td>
            <td><xsl:value-of select="@НалСт"/></td>
            <td><xsl:value-of select="format-number(@СтТовБезНДС, '#,##0.00')"/></td>
            <td><xsl:value-of select="format-number(СумНал/СумНал, '#,##0.00')"/></td>
            <td><xsl:value-of select="format-number(@СтТовУчНал, '#,##0.00')"/></td>
        </tr>
    </xsl:template>

    <!-- Шаблон для итогов -->
    <xsl:template match="ВсегоОпл">
        <tr class="total-row">
            <td colspan="6"><strong>ВСЕГО:</strong></td>
            <td><strong><xsl:value-of select="format-number(@СтТовБезНДСВсего, '#,##0.00')"/></strong></td>
            <td><strong><xsl:value-of select="format-number(СумНалВсего/СумНал, '#,##0.00')"/></strong></td>
            <td><strong><xsl:value-of select="format-number(@СтТовУчНалВсего, '#,##0.00')"/></strong></td>
        </tr>
    </xsl:template>
</xsl:stylesheet>