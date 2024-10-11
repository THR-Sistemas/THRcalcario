unit uGeracaoLotes;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, dxSkinsCore, dxSkinsDefaultPainters, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxContainer, cxButtonEdit, cxDBEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  StdCtrls, cxGridLevel, cxClasses, cxGridCustomView, FileCtrl,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  ExtCtrls, Menus, cxButtons, DBTables, DBClient, Mask, JvExMask,
  JvToolEdit, JvDBControls;

type
  TfrmGeracaoLotes = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Label1: TLabel;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    Panel3: TPanel;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    cxDBLookupComboBox2: TcxDBLookupComboBox;
    Label3: TLabel;
    cxDBLookupComboBox3: TcxDBLookupComboBox;
    cxDBLookupComboBox4: TcxDBLookupComboBox;
    cxEditLote: TcxDBButtonEdit;
    Label4: TLabel;
    Label5: TLabel;
    cxButton2: TcxButton;
    cxButton3: TcxButton;
    cxButton4: TcxButton;
    qryPrd: TQuery;
    dtsPrd: TDataSource;
    qryPrdIDPRD: TIntegerField;
    qryPrdCODIGOPRD: TStringField;
    qryPrdNOMEFANTASIA: TStringField;
    cxDBLookupComboBox5: TcxDBLookupComboBox;
    qryCli: TQuery;
    qryCliCODCFO: TStringField;
    qryCliNOMEFANTASIA: TStringField;
    qryCliCGCCFO: TStringField;
    dtsCli: TDataSource;
    cdsTemp: TClientDataSet;
    dtsTemp: TDataSource;
    cdsTempIDPRD: TIntegerField;
    cdsTempCODCFO: TStringField;
    cdsTempARQLOTE: TStringField;
    cxButton5: TcxButton;
    JvDateEdit1: TJvDateEdit;
    cdsDados: TClientDataSet;
    dtsDados: TDataSource;
    cdsDadosSEQ: TAutoIncField;
    cdsDadosNUMLOTE: TStringField;
    cxGrid1DBTableView1SEQ: TcxGridDBColumn;
    cxGrid1DBTableView1NUMLOTE: TcxGridDBColumn;
    OpenDialog1: TOpenDialog;
    qryCliCODCOLIGADA: TSmallintField;
    cxDBTextEdit1: TcxDBTextEdit;
    Label6: TLabel;
    cdsTempLINHA: TStringField;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxDBButtonEdit1PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure cxButton4Click(Sender: TObject);
    procedure cxButton5Click(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure cxButton3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmGeracaoLotes: TfrmGeracaoLotes;

implementation

uses uMain, uFuncCustom, uDM;

{$R *.dfm}

procedure TfrmGeracaoLotes.FormShow(Sender: TObject);
begin
  qryPrd.Close;
  qryPrd.Params[0].Value := fmain.Empresa;
  qryPrd.Open;
  //
  qryCli.Close;
  qryCli.Open;
  //
  AjustaTela(frmGeracaoLotes);
end;

procedure TfrmGeracaoLotes.FormCreate(Sender: TObject);
begin
  cdsTemp.CreateDataSet;
  cdsDados.CreateDataSet;
end;

procedure TfrmGeracaoLotes.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu( frmGeracaoLotes );
  frmGeracaoLotes := nil;
  Action := caFree;
end;

procedure TfrmGeracaoLotes.cxDBButtonEdit1PropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
var
  dir : string;
begin
  if not (cdsTemp.State in [dsEdit, dsInsert]) then
    cdsTemp.Edit;
  //
  if OpenDialog1.Execute then
  begin
    if OpenDialog1.FileName <> '' then
     cdsTempARQLOTE.AsString := OpenDialog1.FileName;
  end;
end;

procedure TfrmGeracaoLotes.cxButton4Click(Sender: TObject);
begin
  self.Close;
end;

procedure TfrmGeracaoLotes.cxButton5Click(Sender: TObject);
var   arq: TextFile; { declarando a variável "arq" do tipo arquivo texto }
    linha: string;
    repetiu : boolean;
begin
  if cxEditLote.Text <> '' then
  begin
    cdsDados.EmptyDataSet;
    //
    // [ 1 ] Associa a variável do programa "arq" ao arquivo externo.
    //       na unidade de disco "d"
    AssignFile(arq, cxEditLote.Text);

    {$I-}         // desativa a diretiva de Input
    Reset(arq);   // [ 3 ] Abre o arquivo texto para leitura
    {$I+}         // ativa a diretiva de Input

    if (IOResult <> 0) then // verifica o resultado da operação de abertura
      ShowMessage('Erro na abertura do arquivo !!!')
    else
    begin
      // [ 11 ] verifica se o ponteiro de arquivo atingiu a marca de final de arquivo
      while (not eof(arq)) do
      begin
        readln(arq, linha); // [ 6 ] Lê uma linha do arquivo
        repetiu := false;
        cdsDados.First;
        while not cdsDados.Eof do
        begin
          if cdsDadosNUMLOTE.AsString = linha then
            repetiu := true
          else
            repetiu := false;
          cdsDados.Next;
        end;

        if not (repetiu) then
        begin
          cdsDados.Append;
          cdsDadosNUMLOTE.AsString := linha;
          cdsDados.Post;
        end;
        
      end;
      CloseFile(arq); // [ 8 ] Fecha o arquivo texto aberto
    end;
  end;
end;

procedure TfrmGeracaoLotes.cxButton2Click(Sender: TObject);
begin
  if not cdsDados.IsEmpty then
    cdsDados.EmptyDataSet;
end;

procedure TfrmGeracaoLotes.cxButton3Click(Sender: TObject);
var
  idlote : integer;
begin
  if cdsTemp.State in [dsEdit, dsInsert] then
    cdsTemp.Post;
  if cdsTempIDPRD.AsInteger = 0 then
  begin
    ShowMessage('Produto não foi informado!');
    exit;
  end;

  if cdsTempCODCFO.AsString = '' then
  begin
    ShowMessage('Cliente não foi informado!');
    exit;
  end;

  if JvDateEdit1.Date = 0 then
  begin
    ShowMessage('Data Base não informada!');
    exit;
  end;

  if cdsTempLINHA.AsString = '' then
  begin
    ShowMessage('Guia não informada!');
    exit;
  end;

  if not cdsDados.IsEmpty then
  begin
    cdsDados.First;
    while not cdsDados.Eof do
    begin
      idlote := valorAutomatico('IDLOTEPRD', 'T');
      with dm, qAux do
      begin
        close;
        sql.clear;
        sql.add(' SELECT NUMLOTE FROM TLOTEPRD WHERE CODCOLIGADA ='+ IntToStr(fmain.Empresa) +
                ' AND NUMLOTE = '+ QuotedStr(cdsDadosNUMLOTE.AsString) +
                ' AND IDPRD = '+ cdsTempIDPRD.AsString +' AND CODCFO = '+ QuotedStr(cdsTempCODCFO.AsString) ); 
        open;
        if isEmpty then
        begin
          close;
          sql.clear;
          sql.add(' INSERT INTO TLOTEPRD (CODCOLIGADA, IDLOTE, IDSTATUS, CODCFO, IDPRD, NUMLOTE, CODCOLCFO, CAMPOLIVRE1, DATAENTRADA) '+
                  'VALUES ('+ IntToStr(fmain.Empresa) + ',' + IntToStr(idlote) +', 1, '+  QuotedStr(cdsTempCODCFO.AsString) +
                  ', ' + cdsTempIDPRD.AsString +', '+ QuotedStr(cdsDadosNUMLOTE.AsString) + ', '+  IntToStr(qryCliCODCOLIGADA.AsInteger) +
                  ', ' + QuotedStr(cdsTempLINHA.AsString)+ ', ' + QuotedStr(FormatDateTime('MM/DD/YYYY', JvDateEdit1.Date)) +
                  ')');
          try
            ExecSql;
          except on E: Exception do ShowMessage(E.Message);
          end;
        end
        else
        begin
          ShowMessage('O Lote '+ cdsDadosNUMLOTE.asString +' já existe! O Processo será abortado.');
          exit;
        end;
      end;
      cdsDados.Next
    end;
    ShowMessage('Lotes incluídos com Sucesso!');
    cdsDados.EmptyDataSet;
  end;
end;

end.
