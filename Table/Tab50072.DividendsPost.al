table 50072 DividendsPost
{
    Caption = 'DividendsPost';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "No"; Integer)
        {
            Caption = 'No';
        }
        field(2; "Doc No"; Code[20])
        {
            Caption = 'Doc No';
            TableRelation = Member."No.";

        }
        field(3; "Member Name"; Text[100])
        {
            Caption = 'Member Name';
        }
        field(4; "Gross Amount"; Decimal)
        {
            Caption = 'Gross Amount';
        }
        field(5; "W/Tax"; Decimal)
        {
            Caption = 'W/Tax';
        }
        field(6; "Net Earning"; Decimal)
        {
            Caption = 'Net Earning';
        }
        field(7; "Channel"; Option)
        {
            Caption = 'Channel';
            OptionCaption = 'Loans,Savings,Cash,Shares';
            OptionMembers = Loans,Savings,Cash,Shares;
        }
        field(8; "Loan_No"; Code[20])
        {
            Caption = 'Loan Number';
            TableRelation = "Loan Application"."No.";
            Editable = false;
        }
    }

    keys
    {
        key(PK; "No")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    begin
        ValidateChannelFields();
    end;

    trigger OnModify()
    begin
        ValidateChannelFields();
    end;

    local procedure ValidateChannelFields()
    begin
        if Channel <> Channel::Loans then
            Loan_No := '';
    end;
}