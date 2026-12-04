[StagingDefinition = [Kind = "FastCopy"]]
section Section1;
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "olist_customers_dataset csv_DataDestination", IsNewTarget = true], Settings = [Kind = "Automatic", TypeSettings = [Kind = "File", TransformationQueryName = "olist_customers_dataset csv_DataDestinationTransform"]]]}]
shared #"olist_customers_dataset csv" = let
  Source = Lakehouse.Contents(null),
  Navigation = Source{[workspaceId = "c5f62be6-7b28-48d7-a534-aa778344c05c"]}[Data],
  #"Navigation 1" = Navigation{[lakehouseId = "623fdbf5-a89d-449a-a93f-2a88f47f1b47"]}[Data],
  #"Navigation 2" = #"Navigation 1"{[Id = "Files", ItemKind = "Folder"]}[Data],
  #"Navigation 3" = #"Navigation 2"{[Name = "Raw data"]}[Content],
  #"Navigation 4" = #"Navigation 3"{[Name = "olist_customers_dataset.csv"]}[Content],
  #"Imported CSV" = Csv.Document(#"Navigation 4", [Delimiter = ",", Columns = 5, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(#"Imported CSV", [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"customer_id", type text}, {"customer_unique_id", type text}, {"customer_zip_code_prefix", Int64.Type}, {"customer_city", type text}, {"customer_state", type text}})
in
  #"Changed column type";
shared #"olist_customers_dataset csv_DataDestination" = let
  Pattern = Lakehouse.Contents([CreateNavigationProperties = false, EnableFolding = false, HierarchicalNavigation = true]),
  Navigation_1 = Pattern{[workspaceId = "f76d7dca-1b74-4323-9ece-51adb9552e16"]}[Data],
  Navigation_2 = Navigation_1{[lakehouseId = "1c170484-3449-471b-afb2-c2c582c13d44"]}[Data],
  Navigation_3 = Navigation_2{[Id = "Files", ItemKind = "Folder"]}[Data],
  Navigation_4 = Navigation_3{[Name = "DataflowGen2"]}[Content],
  FileNavigation = Navigation_4{[Name = "olist_customers_dataset csv.csv"]}?[Content]?
in
  FileNavigation;
shared #"olist_customers_dataset csv_DataDestinationTransform" = Csv.OutputConfiguration([Encoding = 65001, Delimiter = ","]);
