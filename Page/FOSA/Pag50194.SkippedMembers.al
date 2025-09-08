page 50194 "Skipped Member Numbers"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Skipped Member Numbers";
    Caption = 'Skipped Member Numbers';
    
    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Member No."; Rec."Member No.")
                {
                    ApplicationArea = All;
                }
                field(Available; Rec.Available)
                {
                    ApplicationArea = All;
                 }
                // field("Date Added"; Rec."Date Added")
                // {
                //     ApplicationArea = All;
                // }
                // field("Added By"; Rec."Added By")
                // {
                //     ApplicationArea = All;
                // }
            }
        }
    }
    
    trigger OnOpenPage()
    begin
        
    end;
    
    // actions
    // {
    //     area(Processing)
    //     {
    //         action(ImportSkippedNumbers)
    //         {
    //             ApplicationArea = All;
    //             Caption = 'Import Skipped Numbers';
    //             Promoted = true;
    //             PromotedCategory = Process;
    //             Image = Import;
                
    //             trigger OnAction()
    //             var
    //                 TempExcelBuffer: Record "Excel Buffer" temporary;
    //                 FileMgt: Codeunit "File Management";
    //                 UploadResult: Boolean;
    //                 FileName: Text;
    //                 SheetName: Text;
    //             begin
    //             end;
    //         }
    //     }
    // }
}

