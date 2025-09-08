report 59012 "Loan Offer Letter"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = 'Report/BOSA/LoanOfferLetter1.rdl';
    dataset
    {
        dataitem("Loan Application"; "Loan Application")
        {
            //  DataItemTableView = where(Posted = filter(true));

            column(CompPicture; CompInfo.Picture)
            {

            }
            column(CompName; CompInfo.Name)
            {

            }
            column(No_; "No.")
            {

            }
            column(Member_No_; "Member No.")
            {

            }
            column(insurranceFee; insurranceFee)
            {

            }
            column(Member_Name; Uppercase("Member Name"))
            {

            }
            column(Loan_Product_Type; "Loan Product Type")
            {

            }
            column(Description; Description)
            {

            }
            column(Approved_Amount; "Approved Amount")
            {

            }
            column(Repayment_Period; "Repayment Period")
            {

            }
            column(RepaymentAmount; Round(RepaymentAmount))
            {

            }
            column(loanPurpose; loanPurpose)
            {

            }
            column(Interest_Rate; "Interest Rate")
            {

            }
            column(Created_By; "Created By")
            {

            }
            column(Created_Date; "Created Date")
            {

            }
            column(Appraised_By; "Appraised By")
            {

            }
            column(Appraisal_Date; "Appraisal Date")
            {

            }
            column(Approved_By; "Approved By")
            {

            }
            column(Approved_Date; "Approved Date")
            {

            }
            column(Disbursed_By; "Disbursed By")
            {

            }
            column(Disbursal_Date; "Disbursal Date")
            {

            }
            column(AmountInWords; AmountInWords)
            {

            }
            column(Outstanding_Balance; "Outstanding Balance")
            { }
            column(TotalArrears; TotalArrears)
            { }
            column(dateRun; dateRun)
            { }
            column(rates; rates)
            { }
            column(limitType; limitType)
            { }
            dataitem("Loan Guarantor"; "Loan Guarantor")
            {
                DataItemLink = "Loan No." = field("No.");
                column(Member_Code_; "Member No.")
                {

                }
                column(Member_txt; "Member Name")
                {

                }
                column(Amount_To_Guarantee; "Amount To Guarantee")
                {

                }



            }
            trigger OnAfterGetRecord()
            var

            begin
                AmountInWords := UpperCase(GlobalManagement.GetAmountInWords("Approved Amount"));
                if EcSubSector.Get("Economic Sector Sub-Category") then
                    loanPurpose := EcSubSector.Description;

                RepaySched.Reset();
                RepaySched.SetRange("Loan No.", "No.");
                if RepaySched.FindFirst() then begin
                    RepaymentAmount := RepaySched."Total Installment";
                end;
                limitType := '';
                dateRun := Today;

                case "Loan Product Type" of
                    'BM':
                        limitType := 'Short Term';
                    'CR':
                        limitType := 'Long Term';
                    'DEFAULTER':
                        limitType := 'Long Term';
                    'DL':
                        limitType := 'Long Term';
                    'EME':
                        limitType := 'Short Term';
                    'MOB':
                        limitType := 'Short Term';
                    'NL':
                        limitType := 'Long Term';
                    'NL-1':
                        limitType := 'Long Term';
                    'SA':
                        limitType := 'Short Term';
                    'SCH':
                        limitType := 'Long Term'

                    else
                        limitType := '';
                end;
                if "Approved Amount" < 1000000 then begin
                    rates := '1%';
                    insurranceFee := "Approved Amount" * 0.01;
                    if "Loan Application"."Sub Category" = "Loan Application"."Sub Category"::Corporate then
                        insurranceFee := 0
                end else begin
                    rates := '2%';
                    insurranceFee := "Approved Amount" * 0.02;
                    if "Loan Application"."Sub Category" = "Loan Application"."Sub Category"::Corporate then
                        insurranceFee := 0
                end;


            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                    /*  field(NO)
                     {
                         ApplicationArea = All;

                     } */
                }
            }
        }

        actions
        {
            area(processing)
            {
                action(ActionName)
                {
                    ApplicationArea = All;

                }
            }
        }
    }
    trigger OnPreReport()
    var

    begin
        CompInfo.get();
        CompInfo.CalcFields(Picture);
    end;

    var
        LoanProductTpe: Record "Loan Product Type";
        CompInfo: Record "Company Information";
        GlobalManagement: Codeunit "Global Management";
        AmountInWords: Text[250];
        RepaymentAmount: Decimal;
        GlobalM: Codeunit "Global Management";
        ArrearaAmount: array[5] of Decimal;
        Overpay: array[3] of Decimal;
        TotalArrears: Decimal;
        RepaySched: Record "Loan Repayment Schedule";
        loanPurpose: text;
        EcSubSector: Record "Economic Sector Sub-Category";
        dateRun: Date;
        limitType: Text;
        rates: Code[5];
        insurranceFee: Decimal;

}