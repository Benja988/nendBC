report 50440 "Receipt Voucher"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    RDLCLayout = 'Report\Finance\ReceiptVoucher.rdl';
    dataset
    {
        dataitem("Receipt Header"; "Receipt Header")
        {
            RequestFilterFields = "No.";
            column(No_; "No.")
            {

            }
            column(Description; Description)
            {

            }
            column(Bank_Account_No_; "Bank Account No.")
            {

            }
             column(Payee_Name; "Member Name")
             {

             }
            //   column(Payee_Name; "Prospective Name")
            // {

            // }
            column(Payment_Mode; "Payment Method")
            {

            }
            column(Bank_Account_Name; "Bank Account Name")
            {

            }
            column(Total_Line_Amount; "Total Line Amount")
            {

            }
            column(Created_Date; "Created Date")
            {

            }
            column(Created_By; "Created By")
            {

            }
            column(AmountInWords; AmountInWords)
            {

            }
            column(Picture; CompanyInfo.Picture)
            {

            }
            column(CompanyInfo_Name; CompanyInfo.Name)
            {
            }
            column(CompanyInfo_Email; CompanyInfo."E-Mail")
            {
            }
            column(CompanyInfo_Phone; CompanyInfo."Phone No.")
            {
            }
            column(CompanyInfo_Address; CompanyInfo.Address)
            {
            }
            column(CompanyInfo_Pcode; CompanyInfo."Post Code")
            {
            }
            column(CompanyInfo_City; CompanyInfo.City)
            {
            }
            column(Shares; Shares)
            { }
            column(Deposits; Deposits)
            { }
            column(LoansBal; LoansBal)
            { }
            dataitem("Receipt Line"; "Receipt Line")
            {
                DataItemLink = "Document No." = field("No.");
                column(Document_No_; "Document No.")
                {

                }
                column(Account_Type; "Account Type")
                {

                }
                column(Account_No_; "Account No.")
                {

                }
                column(Account_Name; "Account Name")
                {

                }
                column(Description2; Description)
                {

                }
                column(Line_Amount; "Line Amount")
                {

                }

            }


            trigger OnAfterGetRecord()
            var

            begin
                CalcFields("Total Line Amount");
                AmountInWords := GlobalManagement.GetAmountInWords("Total Line Amount");

                LoansBal := 0;
                Deposits := 0;
                Shares := 0;

                Loans.Reset();
                 Loans.SetRange("Member No.", "Receipt Header"."Member No.");
               // Loans.SetRange("Member No.", "Receipt Header"."Prospective No.");
                Loans.SetRange(Posted, true);
                If Loans.FindSet() then begin
                    repeat
                        Loans.CalcFields("Outstanding Balance");
                        LoansBal += Loans."Outstanding Balance";
                    until Loans.Next = 0;
                end;

                AccountType.Reset();
                If AccountType.FindSet() then begin
                    repeat
                        If AccountType.Type = AccountType.Type::"Share Capital" then begin
                            Vend.Reset();
                            Vend.SetRange("Account Type", AccountType.Code);
                             Vend.SetRange("Member No.", "Receipt Header"."Member No.");
                           // Vend.SetRange("Member No.", "Receipt Header"."Prospective No.");
                            If Vend.FindFirst() then begin
                                Vend.CalcFields(Balance);
                                Shares := Vend.Balance;
                            end;
                        end;
                        If AccountType.Type = AccountType.Type::"Member Deposit" then begin
                            Vend.Reset();
                            Vend.SetRange("Account Type", AccountType.Code);
                            Vend.SetRange("Member No.", "Receipt Header"."Member No.");
                           // Vend.SetRange("Member No.", "Receipt Header"."Prospective No.");
                            If Vend.FindFirst() then begin
                                Vend.CalcFields(Balance);
                                Deposits := Vend.Balance;
                            end;
                        end;
                    until AccountType.Next = 0;
                end;
            end;
        }
    }

    requestpage
    {
        layout
        {
            /*             area(Content)
                        {
                            group(GroupName)
                            {
                                field(Name; SourceExpression)
                                {
                                    ApplicationArea = All;

                                }
                            }
                        } */
        }

        actions
        {
            area(processing)
            {
                /*    action(ActionName)
                   {
                       ApplicationArea = All;

                   } */
            }
        }
    }
    trigger OnPreReport()
    var

    begin
        CompanyInfo.get();
        CompanyInfo.CalcFields(Picture);
    end;

    var
        CompanyInfo: Record "Company Information";
        GlobalManagement: Codeunit "Global Management";
        AmountInWords: Text;
        Loans: Record "Loan Application";
        LoansBal: Decimal;
        Shares: Decimal;
        Deposits: Decimal;
        AccountType: Record "Account Type";
        Vend: Record Vendor;
}