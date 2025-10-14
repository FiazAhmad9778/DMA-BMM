namespace BMM_Reports
{
    using System;
    using System.ComponentModel;
    using System.Configuration;
    using System.Drawing;
    using System.Windows.Forms;
    using Telerik.Reporting;
    using Telerik.Reporting.Drawing;

    /// <summary>
    /// Summary description for AllTestsAndProceduresForAttorneys.
    /// </summary>
    public partial class AllTestsAndProceduresForAttorneys : Telerik.Reporting.Report
    {
        public AllTestsAndProceduresForAttorneys()
        {
            
            //
            // Required for telerik Reporting designer support
            //
            InitializeComponent();
            this.GetMonthlyGrandTotalTestsAndSurgeries.ConnectionString = Properties.Settings.Default.BMM2ConnectionString;
            this.sqlDataSource1.ConnectionString = Properties.Settings.Default.BMM2ConnectionString;
            //TODO: Add any constructor code after InitializeComponent call
            //
        }
    }
}