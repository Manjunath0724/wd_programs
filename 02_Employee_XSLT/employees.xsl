<!-- XSLT Stylesheet for Employee Details -->
<!-- This file transforms XML data into HTML table format -->
<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    
    <xsl:template match="/">
        <html>
            <head>
                <title>Employee Details</title>
                <style>
                    body {
                        font-family: Arial, sans-serif;
                        margin: 20px;
                        background-color: #f5f5f5;
                    }
                    h1 {
                        color: #333;
                        text-align: center;
                    }
                    table {
                        width: 100%;
                        border-collapse: collapse;
                        background-color: white;
                        box-shadow: 0 2px 5px rgba(0,0,0,0.1);
                        margin-top: 20px;
                    }
                    th {
                        background-color: #0066cc;
                        color: white;
                        padding: 12px;
                        text-align: left;
                        border: 1px solid #ddd;
                    }
                    td {
                        padding: 10px;
                        border: 1px solid #ddd;
                    }
                    tr:nth-child(even) {
                        background-color: #f9f9f9;
                    }
                    tr:hover {
                        background-color: #f0f0f0;
                    }
                </style>
            </head>
            <body>
                <h1>Employee Details Table</h1>
                
                <!-- Create table from XML data -->
                <table>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Designation</th>
                        <th>Department</th>
                        <th>Salary</th>
                        <th>Email</th>
                    </tr>
                    
                    <!-- Loop through each employee -->
                    <xsl:for-each select="employees/employee">
                        <tr>
                            <td><xsl:value-of select="id"/></td>
                            <td><xsl:value-of select="name"/></td>
                            <td><xsl:value-of select="designation"/></td>
                            <td><xsl:value-of select="department"/></td>
                            <td>$<xsl:value-of select="salary"/></td>
                            <td><xsl:value-of select="email"/></td>
                        </tr>
                    </xsl:for-each>
                </table>
            </body>
        </html>
    </xsl:template>
    
</xsl:stylesheet>
