report 50025 "Demographic Report"
{
    DefaultLayout = RDLC;
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    RDLCLayout = 'Report/BOSA/Demographic.rdl';
    dataset
    {
        dataitem("Global Setup"; "Global Setup")
        {
            //PrintOnlyIfDetail = true;


            column(Female; Female)
            {
            }
            column(male; male)
            {

            }
            column(Age1; "18-40")
            {

            }
            column(Age2; "41..45")
            {

            }
            column(Age3; "18-40-Male")
            {

            }
            column(Age4; "18-40-Female")
            {

            }
            column(Age5; "41..45-Male")
            {

            }
            column(Age6; "41..45-Female")
            {

            }
            column(Age7; "Above 45")
            {

            }
            column(Age8; "Above 45-Male")
            {

            }
            column(Age9; "Above 45-Female")
            {

            }
            column(Picture; CompanyInfo.Picture)
            {
            }
            column(Name; CompanyInfo.Name)
            {
            }









            trigger OnPreDataItem()
            begin








            end;

            trigger OnAfterGetRecord()
            begin






            end;



        }

    }


    requestpage
    {
        layout
        {
            area(content)
            {
                group(GroupName)
                {

                }
            }
        }
        actions
        {
            area(processing)
            {

            }
        }

    }
    labels
    {
        ReportTitle = 'Demographic Summary';
    }
    trigger OnPreReport()
    begin
        CompanyInfo.GET;
        CompanyInfo.CALCFIELDS(Picture);
    end;







    var
        CompanyInfo: Record "Company Information";





}
