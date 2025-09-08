table 50363 "PettyCash Line"
{

    fields
    {

        field(1; "Document No."; Code[20])
        {
        }
        field(3; "Line No."; Integer)
        {
        }
        field(4; "Account Type"; Enum "Gen. Journal Account Type")
        {
            trigger OnValidate()
            var

            begin
                if "Account Type" in ["Account Type"::Customer, "Account Type"::"Fixed Asset", "Account Type"::"IC Partner"] then
                    Error(AccountTypeNotAllowed, "Account Type");
            end;
        }
        field(5; "Account No."; Code[20])
        {
            TableRelation = IF ("Account Type" = filter("G/L Account")) "G/L Account"
            ELSE
            IF ("Account Type" = filter(Vendor)) Vendor WHERE("Vendor Type" = filter(0));

            trigger OnValidate();
            var
                GL: Record "G/L Account";
            begin

                If "Account Type" = "Account Type"::Vendor then begin
                    Vendor.Get("Account No.");
                    "Account Name" := Vendor.Name;
                    Description := "Account Name";
                end;
                If "Account Type" = "Account Type"::"G/L Account" then begin
                    GL.Get("Account No.");
                    "Account Name" := GL.Name;
                    Description := "Account Name";
                end;
            end;


        }
        field(6; "Account Name"; Text[50])
        {
            Editable = false;
        }
        field(7; Description; Text[50])
        {
        }

        field(8; "Line Amount"; Decimal)
        {


        }
        field(9; "VAT Amount"; Decimal)
        {
            Editable = false;
        }
        field(10; "W/Tax Amount"; Decimal)
        {
            Editable = false;
        }
        field(11; "Net Amount"; Decimal)
        {
            Editable = false;

            trigger OnValidate();
            begin
            end;
        }


        field(14; "Charge Withholding Tax"; Boolean)
        {
            trigger OnValidate()
            var
            begin
                GlobalSetup.Get();
                if "Charge Withholding Tax" then begin
                    GlobalSetup.TestField("Withholding Tax %");
                    "W/Tax Amount" := GlobalSetup."Withholding Tax %" / 100 * "Line Amount"
                end else
                    "W/Tax Amount" := 0;
            end;
        }

        field(18; "VAT Business Posting Group"; Code[10])
        {
            TableRelation = "VAT Business Posting Group";
            trigger OnValidate()
            var
            begin
                CalculateVATAmount();
            end;
        }
        field(19; "VAT Product Posting Group"; Code[10])
        {
            TableRelation = "VAT Product Posting Group";
            trigger OnValidate()
            var
            begin
                CalculateVATAmount();
            end;
        }
        field(23; "Applies to Doc Type"; Enum "Gen. Journal Document Type")
        {

        }


        field(26; "Applies to Doc. No"; Code[20])
        {

            trigger OnLookup();
            var
                AppliesToDocNo: Code[20];
                RemainingAmount: Decimal;

            begin
                TestField("Account Type", "Account Type"::Vendor);
                TestField("Account No.");
                CashManagement.GetAppliesToDocVendorInfo("Account No.", AppliesToDocNo, RemainingAmount);
                "Applies to Doc. No" := AppliesToDocNo;
                "Line Amount" := abs(RemainingAmount);
            end;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
        }
    }

    fieldgroups
    {
    }
    local procedure CalculateVATAmount()
    var
        VATPostingSetup: Record "VAT Posting Setup";
    begin
        if VATPostingSetup.get("VAT Business Posting Group", "VAT Product Posting Group") then
            "VAT Amount" := VATPostingSetup."VAT %" / 100 * "Line Amount";
    end;

    procedure DeleteRelatedLinks(DocNo: Code[20])
    var

    begin
        PettyCashLine.Reset();
        PettyCashLine.SetRange("Document No.", DocNo);
        PettyCashLine.DeleteAll();
    end;

    procedure PettyCashLinesExist(DocNo: Code[20]): Boolean
    var

    begin
        PettyCashLine.Reset();
        PettyCashLine.SetRange("Document No.", DocNo);
        exit(PettyCashLine.FindFirst());
    end;





    var
        GenJournalLine: Record "Gen. Journal Line";
        CashManagement: Codeunit "Cash Management";
        VendLedgEntry: Record "Vendor Ledger Entry";
        PurchInvHeader: Record "Purch. Inv. Header";
        Vendor: Record Vendor;

        CustLedgerEntry: Record "Cust. Ledger Entry";
        GLAccount: Record "G/L Account";
        Customer: Record Customer;
        GlobalSetup: Record "Global Setup";
        PettyCashHeader: Record "PettyCash Header";
        PettyCashLine: Record "PettyCash Line";
        AccountTypeNotAllowed: Label '%1 is not allowed';
        Member: Record Member;



}

