page 50210 "Loan Guarantor List"
{
    // version TL2.0

    AutoSplitKey = true;
    PageType = List;
    SourceTable = "Loan Guarantor";
    UsageCategory = Lists;
    ApplicationArea = All;
    //Editable = LoanPosted;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Member No."; "Member No.")
                {

                    ApplicationArea = All;
                }
                field("Member Name"; "Member Name")
                {

                    ApplicationArea = All;
                }
                field("Account No."; "Account No.")
                {

                    ApplicationArea = All;
                }
                field("Account Name"; "Account Name")
                {

                    ApplicationArea = All;
                }
                field("Account Balance"; "Account Balance")
                {

                    ApplicationArea = All;
                }
                field("Other Guaranteed Amount"; "Other Guaranteed Amount")
                {

                    ApplicationArea = All;
                }
                field("Net Account Balance"; "Net Account Balance")
                {

                    ApplicationArea = All;
                }
                field("Amount To Guarantee"; "Amount To Guarantee")
                {

                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }
    trigger OnOpenPage()
    begin
        LoanPosted := false;

    end;

    trigger OnAfterGetCurrRecord()
    var
        loanref: Record "Loan Refinancing Entry";
        LoanGuarantor: Record "Loan Guarantor";
        LoanGuarantor1: Record "Loan Guarantor";
    begin
        LoanApp.Reset();
        LoanApp.SetFilter("Top-up", '%1', true);
        LoanApp.SetRange("No.", "Loan No.");
        if LoanApp.Find('-') then begin

            loanref.Reset();
            loanref.SetRange("Loan No.", LoanApp."No.");
            if loanref.FindSet() then begin
                repeat

                    LoanGuarantor.Reset();
                    LoanGuarantor.SetRange("Loan No.", loanref."Loan To Refinance");
                    if LoanGuarantor.FindSet() then begin
                        repeat

                            LoanApp1.Get(LoanGuarantor."Loan No.");

                            LoanApp1.CalcFields("Outstanding Balance");
                            if ((LoanApp1."Outstanding Balance" > 0)) then begin


                                LoanGuarantor1.TransferFields(LoanGuarantor);
                                LoanGuarantor1."Loan No." := LoanApp."No.";

                                if LoanGuarantor1.Insert() then
                                    Commit();

                                LoanGuarantor.Delete();






                            end;
                        until LoanGuarantor.Next() = 0;
                    end;

                until loanref.Next() = 0;
            end;

        end;

    end;

    var
        LoanPosted: Boolean;
        LoanApp: Record "Loan Application";
        LoanApp1: Record "Loan Application";
}

