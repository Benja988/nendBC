report 50022 "Mobile Loan Report"
{
    DefaultLayout = RDLC;
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    RDLCLayout = 'Report/BOSA/Mobile-Loan.rdl';
    dataset
    {
        dataitem("Loan Application"; "Loan Application")
        {
            //PrintOnlyIfDetail = true;
            DataItemTableView = where(Posted = filter(true), Reversed = filter(false), "Loan Product Type" = FILTER('MOB'));
            RequestFilterFields = "Member No.";

            column(No; "No.")
            {
            }
            column(MemberNo; "Member No.")
            {

            }
            column(MemberName; "Member Name")
            {
            }
            Column(Disbursal_Account_No_; "Disbursal Account No.")
            {

            }
            Column(Description; Description)
            {

            }
            column(Requested_Amount; "Requested Amount")
            {

            }
            column(Approved_Amount; "Approved Amount")
            {

            }

            Column(Outstanding_Balance; "Outstanding Balance")
            {

            }
            Column(Total_Principle; "Total Principle")
            {

            }
            Column(Total_Interest; "Total Interest")
            {

            }
            Column(Date_of_Completion; "Date of Completion")
            {

            }
            Column(TotalPrincipal; TotalPrincipal)
            {

            }
            Column(TotalInterest; TotalInterest)
            {

            }
            Column(Totalloan; Totalloan)
            {

            }
            Column(IssueDate; IssueDate)
            {

            }
            Column(Disbursal_Date; "Disbursal Date")
            {

            }
            Column(loanSerries; loanSerries)
            {

            }
            column(Picture; CompanyInfo.Picture)
            {
            }
            column(Name; CompanyInfo.Name)
            {
            }
            column(varTellNo; varTellNo)
            {
            }
            column(Classification; Classification)
            {

            }

            trigger OnAfterGetRecord()
            begin
                Totalloan := 0;
                Totalloan := "Total Principle" + "Total Interest";

                varTellNo := fnGetMemberPhoneNo("Member No.");
                loanSerries := fnGetMobileLoan("Member No.");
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
        ReportTitle = 'Mobile Loan';
    }
    trigger OnPreReport()
    begin
        CompanyInfo.GET;
        CompanyInfo.CALCFIELDS(Picture);
    end;

    local procedure fnGetMemberPhoneNo(No: code[20]) phoneNo: code[20]
    begin
        objMember.Reset();
        objMember.SETRANGE("No.", No);
        if objMember.find('-') then begin
            phoneNo := objMember."Phone No.";
            exit(phoneNo);
        end;

    end;

    local procedure fnGetMobileLoan(No: code[20]) NoOfLoans: Integer;
    begin

        objMember.Reset();
        objMember.SETRANGE("No.", No);

        if objMember.find('-') then begin
            objMember.CalcFields("Mobile Loan Serries");
            NoOfLoans := objMember."Mobile Loan Serries";
            exit(NoOfLoans);
        end;

    end;



    var
        CompanyInfo: Record "Company Information";
        Member: Record Member;
        DetailedCustLedger: Record "Detailed Cust. Ledg. Entry";
        Cust: Record Customer;
        TransactionTypeCodeSetup: Record "Transaction Type Code Setup";
        TotalPrincipal: Decimal;
        TotalInterest: Decimal;
        Totalloan: Decimal;
        IssueDate: Date;
        StartDate: Date;
        EndDate: Date;
        InterestDue: Decimal;
        InterestPaid: Decimal;
        PrincipalPaid: Decimal;
        PrincipalDue: Decimal;
        PrincipalArrears: Decimal;
        PrincipalOverpayment: Decimal;
        InterestOverpayment: Decimal;
        InterestArrears: Decimal;
        varTellNo: Code[20];
        objMember: Record Member;
        loanSerries: Integer;


}
