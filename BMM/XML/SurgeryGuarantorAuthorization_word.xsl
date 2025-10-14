<?xml version="1.0" encoding="utf-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:template match="/Details">
    <html>
      <head>
        <style type="text/css">
			body { font-family: 'Times New Roman', serif; font-size: 12pt; }
			th, td { vertical-align: top; padding: 3px 5px; }
			table { width: 100%; border-collapse: collapse; margin-bottom: 8px; }
			.section-table td { padding: 3px 5px; }
			.underline-space { border-bottom: 1px solid #000; display: inline-block; width: 200px; }
		</style>
      </head>
      <body>
        <table>
			<!--<p>&#160;</p>
			<p>&#160;</p>
			<p>&#160;</p>-->
			<!-- non-breaking space = blank line -->
          <tr>
            <td><strong>To:</strong>&#160;<xsl:value-of select="Provider/Name"/></td>
            
          </tr>
        </table>
		  <p style="margin:0; line-height:1.5;">&#160;</p>

        <table>
          <tr>
            <td>
              BY THESE PRESENTS <xsl:value-of select="Company/LongName"/> ("<xsl:value-of select="Company/Name"/>"), hereby authorizes your facility to provide the designated medical services to the individual identified herein in accordance with the terms of our guaranty of payment to your facility.
            </td>
          </tr>
        </table>
		  <p style="margin:0; line-height:1.5;">&#160;</p>
        <table class="section-table">
          <tr>
            <td style="padding-bottom:10px;"><strong>Name:</strong>&#160; <xsl:value-of select="Patient/FirstName"/>&#160; <xsl:value-of select="Patient/LastName"/></td>
            <td colspan="2" style="text-align:right;"><strong>Phone:</strong>&#160; <xsl:value-of select="Patient/Phone"/></td>
          </tr>
			
          <tr>
            <td colspan="2" style="padding-bottom:10px;">
              <strong>Address:</strong> &#160;
              <xsl:value-of select="Patient/Street1"/><br/>
              <xsl:if test="Patient/Street2 != ''">
                <xsl:value-of select="Patient/Street2"/><br/>
              </xsl:if>
              <xsl:value-of select="Patient/City"/>, <xsl:value-of select="Patient/State"/> <xsl:value-of select="Patient/ZipCode"/>
            </td>
          </tr>
          <tr>
            <td style="padding-bottom:14px;"><strong>SSN:</strong> &#160;
              <xsl:choose>
                <xsl:when test="string-length(Patient/SSN) > 0">
                  <xsl:value-of select="Patient/SSN"/>
                </xsl:when>
                <xsl:otherwise>____________</xsl:otherwise>
              </xsl:choose>
            </td>
            <td style="text-align:center;"><strong>Date of Birth:</strong>&#160; <xsl:value-of select="Patient/DateOfBirth"/></td>
			  <td style="text-align:right;">
				  <strong>Date of Accident:</strong>&#160;
				  <xsl:choose>
					  <xsl:when test="DateOfAccident">
						  <xsl:value-of select="DateOfAccident"/>
					  </xsl:when>
					  <xsl:otherwise>__________</xsl:otherwise>
				  </xsl:choose>
			  </td>
          </tr>
        </table>

        <xsl:for-each select="Procedures/Procedure">
          <table class="section-table">
            <tr>
              <td style="padding-bottom:10px;"><strong>Procedure:</strong>&#160; <xsl:value-of select="Name"/></td>
            </tr>
            <xsl:if test="position() = 1">
              <tr>
                <td style="padding-bottom:10px;"><strong>Physician:</strong>&#160; <xsl:value-of select="../../Physician/FirstName"/> &#160;<xsl:value-of select="../../Physician/LastName"/></td>
              </tr>
              <xsl:if test="../../Physician/Contacts">
                <tr>
                  <td>
                    <strong>Contacts:</strong>&#160;
                    <xsl:for-each select="../../Physician/Contacts/Contact">
                      <xsl:if test="position() > 1"><br/></xsl:if>
                      <xsl:value-of select="Name"/>, <xsl:value-of select="Position"/>
                      <xsl:if test="Phone">, <xsl:value-of select="Phone"/></xsl:if>
                    </xsl:for-each>
                  </td>
                </tr>
              </xsl:if>
            </xsl:if>
            <tr>
              <td style="padding-bottom:15px;">
                <strong>Date<xsl:if test="count(Dates/Date)>1">s</xsl:if> of Procedure:</strong>&#160;
                <xsl:for-each select="Dates/Date">
                  <xsl:if test="position() > 1">, </xsl:if>
                  <xsl:value-of select="."/>
                </xsl:for-each>
              </td>
            </tr>
          </table>
        </xsl:for-each>

        <table>
          <tr>
            <td style="padding-bottom:17px;">
              We have also enclosed a copy of a medical authorization to provide our company with copies of the medical report(s) and bill(s) that are generated as a result of rendering these services to the patient. Please forward the report(s) and bill(s) on the standard billing form(s) to <xsl:value-of select="Company/Address"/>, <xsl:value-of select="Company/CityStateZip"/>. If possible, please notify our office by phone at <xsl:value-of select="Company/Phone"/> that this patient has not arrived for the appointment so that we can make any additional arrangement as may be necessary.
            </td>
          </tr>
          <tr>
            <td style="padding-bottom:20px;">
              Attached is a prescription from the attending physician of the patient, setting forth the procedure(s) to be performed by you.
            </td>
          </tr>
			<tr>
				<td style="padding-bottom:17px;">
					<br/><br/>
					__________________________, Louisiana, this _______________ day of _______________, 20______.
					<br/><br/>
				</td>
			</tr>
			<tr>
				<td style="padding-bottom:24px;">
					Thank you very much,
					<br/><br/><br/>
				</td>
			</tr>
			<tr>
				<td>
					<xsl:value-of select="User/FirstName"/>
					&#160; 
					<xsl:value-of select="User/LastName"/>
					<br/>
					<xsl:value-of select="User/Position"/>
				</td>
          </tr>
        </table>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
