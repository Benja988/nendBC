report 50055 "Send Defaulter Notice"
{
    ProcessingOnly = true;
    UsageCategory = Tasks;
    ApplicationArea = All;

    dataset
    {
        dataitem("Loan Defaulter Entry"; "Loan Defaulter Entry")
        {
            DataItemTableView = SORTING("Entry No.");

            trigger OnAfterGetRecord()
            var
                Loan: Record "Loan Application";
            begin
                i += 1;
                IF NOT Loan.GET("Loan No.") THEN
                    EXIT;

                IF GUIALLOWED AND IsProgressWindowOpen THEN BEGIN
                    ProgressWindow.UPDATE(1, "Member No.");
                    ProgressWindow.UPDATE(2, "Member Name");
                    ProgressWindow.UPDATE(3, "Loan No.");
                    ProgressWindow.UPDATE(4, Description);
                    BOSAManagement.SendDefaulterNotice("Loan Defaulter Entry");
                    ProgressWindow.UPDATE(5, (i / TotalLoan * 10000) DIV 1);
                END ELSE BEGIN
                    BOSAManagement.SendDefaulterNotice("Loan Defaulter Entry");
                END;
            end;

            trigger OnPostDataItem()
            begin
                IF IsProgressWindowOpen THEN
                    ProgressWindow.CLOSE;
                IsProgressWindowOpen := false;
            end;

            trigger OnPreDataItem()
            begin
                TotalLoan := COUNT;
                i := 0;
                IF GUIALLOWED AND (TotalLoan > 0) THEN BEGIN
                    ProgressWindow.OPEN(Text000 + Text001 + Text002 + Text003 + Text004 + Text005);
                    IsProgressWindowOpen := true;
                END;
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(content)
            {
            }
        }
        actions
        {
        }
    }

    labels
    {
    }

    var
        BOSAManagement: Codeunit "BOSA Management";
        ProgressWindow: Dialog;
        i: Integer;
        TotalLoan: Integer;
        IsProgressWindowOpen: Boolean;
        Text000: Label 'Sending Defaulter Notice\';
        Text001: Label 'Member No.      #1#############################\';
        Text002: Label 'Member Name  #2#############################\';
        Text003: Label 'Loan No.          #3#############################\\';
        Text004: Label 'Description       #4#############################\';
        Text005: Label 'Progress          @5@@@@@@@@@@@@@@@@@@@@@@@\';
}