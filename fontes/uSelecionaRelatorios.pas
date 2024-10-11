unit uSelecionaRelatorios;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, Buttons, JvExControls, JvComponent,
  JvDBLookup, DB, DBTables, Mask, JvExMask, JvToolEdit;

type
  TfSelecionaRelatorios = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    btOK: TBitBtn;
    btSair: TBitBtn;
    dsRelatorio: TDataSource;
    qRelatorio: TQuery;
    qRelatorioFOLDER_ID: TIntegerField;
    qRelatorioITEM_NAME: TStringField;
    qRelatorioITEM_ID: TAutoIncField;
    Panel3: TPanel;
    Panel4: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    lcbRelatorio: TJvDBLookupCombo;
    Label1: TLabel;
    edDataIni: TJvDateEdit;
    edDataFim: TJvDateEdit;
    Panel5: TPanel;
    lcbNomeClie: TJvDBLookupCombo;
    Label4: TLabel;
    lcbCodClie: TJvDBLookupCombo;
    qClientes: TQuery;
    dsClientes: TDataSource;
    qClientesCODCFO: TStringField;
    qClientesNOME: TStringField;
    qClientesNOMEFANTASIA: TStringField;
    Label5: TLabel;
    lcbCodProdIni: TJvDBLookupCombo;
    lcbNomeProdIni: TJvDBLookupCombo;
    lcbCodProdFim: TJvDBLookupCombo;
    lcbNomeProdFim: TJvDBLookupCombo;
    Label6: TLabel;
    qProd: TQuery;
    dsProd: TDataSource;
    qProdCODIGOPRD: TStringField;
    qProdNOMEFANTASIA: TStringField;
    procedure btOKClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btSairClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure lcbCodClieChange(Sender: TObject);
    procedure lcbNomeClieChange(Sender: TObject);
    procedure lcbCodClieEnter(Sender: TObject);
    procedure lcbNomeClieEnter(Sender: TObject);
    procedure lcbCodProdIniChange(Sender: TObject);
    procedure lcbCodProdFimChange(Sender: TObject);
    procedure lcbNomeProdIniChange(Sender: TObject);
    procedure lcbNomeProdFimChange(Sender: TObject);
    procedure lcbCodProdIniEnter(Sender: TObject);
    procedure lcbNomeProdIniEnter(Sender: TObject);
    procedure lcbCodProdFimEnter(Sender: TObject);
    procedure lcbNomeProdFimEnter(Sender: TObject);
    procedure AtribuiDados;
    procedure lcbRelatorioChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fSelecionaRelatorios: TfSelecionaRelatorios;

implementation

uses uDM, uFuncCustom, uMain;

{$R *.dfm}

procedure TfSelecionaRelatorios.btOKClick(Sender: TObject);
begin
  fMain.cNomeRelGeral := '';
  fMain.folder_idGeral := 0;

  IF lcbRelatorio.Text = '' then
  begin
    Application.MessageBox('Aviso: Nenhum Relatório Selecionado !', 'CRMi', MB_ICONHAND or MB_OK);
    exit;
  end;

  fMain.cNomeRelGeral  := qRelatorioITEM_NAME.AsString;
  fMain.folder_idGeral := qRelatorioFOLDER_ID.AsInteger;

  fMain.dataIni := edDataIni.Date;
  fMain.dataFim := edDataFim.Date;
  
  if lcbCodClie.Text = 'Todos' then
     fMain.codcfo := 'Todos'
  else
     fMain.codcfo := lcbCodClie.KeyValue;

  IF lcbCodProdIni.Text <> '' THEN
     fMain.codigoPrdIni := lcbCodProdIni.KeyValue;

  IF lcbCodProdFim.Text <> '' THEN
     fMain.codigoPrdFim := lcbCodProdFim.KeyValue;

  fMain.flag_cancela := false;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' SELECT * FROM CRMINFREL WHERE IDREL = ' + IntToStr( lcbRelatorio.KeyValue ) );
  DM.QAux.SQL.Add( ' AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux.SQL.Add( ' AND CODUSUARIO = ' + QuotedStr( fMain.Usuario ) );
  DM.QAux.SQL.Add( ' AND IDFOLDER = ' + IntToStr( qRelatorioFOLDER_ID.AsInteger )  );
  DM.QAux.Open;

  IF DM.QAux.IsEmpty THEN
  BEGIN
    InsertMov( 'CRMINFREL', 'CODCOLIGADA;IDREL;IDFOLDER;CODUSUARIO;DATAINI;DATAFIM;CODPRDINI;CODRPRFIM;CODCFO',
                     VarArrayOf( [ fMain.Empresa, lcbRelatorio.KeyValue, qRelatorioFOLDER_ID.AsInteger,
                                   fMain.Usuario, FormatDateTime( 'MM/DD/YYYY', fMain.dataIni ), FormatDateTime( 'MM/DD/YYYY', fMain.dataFim ),
                                   fMain.codigoPrdIni, fMain.codigoPrdFim, fMain.codcfo
                     ] ) );

  END
  ELSE
  BEGIN
    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' UPDATE CRMINFREL SET DATAINI = ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', fMain.dataIni ) ) );
    DM.QAux.SQL.Add( ' , DATAFIM = ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', fMain.dataFim ) ) );
    DM.QAux.SQL.Add( ' , CODPRDINI = ' + QuotedStr( fMain.codigoPrdIni ) );
    DM.QAux.SQL.Add( ' , CODRPRFIM = ' + QuotedStr(  fMain.codigoPrdFim ) );
    DM.QAux.SQL.Add( ' , CODCFO = ' + QuotedStr( fMain.codcfo ) );
    DM.QAux.SQL.Add( ' WHERE IDREL = ' + IntToStr( lcbRelatorio.KeyValue ) );
    DM.QAux.SQL.Add( ' AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND CODUSUARIO = ' + QuotedStr( fMain.Usuario ) );
    DM.QAux.SQL.Add( ' AND IDFOLDER = ' + IntToStr( qRelatorioFOLDER_ID.AsInteger ) );
    DM.QAux.ExecSQL;
  END;

  Self.Close;

end;

procedure TfSelecionaRelatorios.FormShow(Sender: TObject);
begin
  DM.qParTotal.Close;
  DM.qParTotal.Params[0].Value := fMain.Empresa;
  DM.qParTotal.Open;

  qRelatorio.Close;
  qRelatorio.Open;

  qClientes.Close;
  qClientes.Params[0].Value := fMain.Empresa;
  qClientes.Open;

end;

procedure TfSelecionaRelatorios.btSairClick(Sender: TObject);
begin
  fMain.flag_cancela := true;
  Self.Close;
end;

procedure TfSelecionaRelatorios.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TfSelecionaRelatorios.lcbCodClieChange(Sender: TObject);
begin
  lcbNomeClie.KeyValue := lcbCodClie.KeyValue;  
end;

procedure TfSelecionaRelatorios.lcbNomeClieChange(Sender: TObject);
begin
  lcbCodClie.KeyValue := lcbNomeClie.KeyValue;
end;

procedure TfSelecionaRelatorios.lcbCodClieEnter(Sender: TObject);
begin
  qClientes.Close;
  qClientes.Params[0].Value := fMain.Empresa;
  qClientes.SQL[10] := ' ORDER BY CODCFO ';
  qClientes.Open;
end;

procedure TfSelecionaRelatorios.lcbNomeClieEnter(Sender: TObject);
begin
  qClientes.Close;
  qClientes.Params[0].Value := fMain.Empresa;
  qClientes.SQL[10] := ' ORDER BY NOME ';
  qClientes.Open;
end;

procedure TfSelecionaRelatorios.lcbCodProdIniChange(Sender: TObject);
begin
  lcbNomeProdIni.KeyValue := lcbCodProdIni.KeyValue;
end;

procedure TfSelecionaRelatorios.lcbCodProdFimChange(Sender: TObject);
begin
  lcbNomeProdFim.KeyValue := lcbCodProdFim.KeyValue;
end;

procedure TfSelecionaRelatorios.lcbNomeProdIniChange(Sender: TObject);
begin
  lcbCodProdIni.KeyValue := lcbNomeProdIni.KeyValue;
end;

procedure TfSelecionaRelatorios.lcbNomeProdFimChange(Sender: TObject);
begin
  lcbCodProdFim.KeyValue := lcbNomeProdFim.KeyValue;
end;

procedure TfSelecionaRelatorios.lcbCodProdIniEnter(Sender: TObject);
begin
  qProd.Close;
  qProd.Params[0].Value := fMain.Empresa;
  qProd.SQL[10] := ' ORDER BY CODIGOPRD ';
  qProd.Open;
end;

procedure TfSelecionaRelatorios.lcbNomeProdIniEnter(Sender: TObject);
begin
  qProd.Close;
  qProd.Params[0].Value := fMain.Empresa;
  qProd.SQL[10] := ' ORDER BY NOMEFANTASIA ';
  qProd.Open;
end;

procedure TfSelecionaRelatorios.lcbCodProdFimEnter(Sender: TObject);
begin
  qProd.Close;
  qProd.Params[0].Value := fMain.Empresa;
  qProd.SQL[10] := ' ORDER BY CODIGOPRD ';
  qProd.Open;
end;

procedure TfSelecionaRelatorios.lcbNomeProdFimEnter(Sender: TObject);
begin
  qProd.Close;
  qProd.Params[0].Value := fMain.Empresa;
  qProd.SQL[10] := ' ORDER BY NOMEFANTASIA ';
  qProd.Open;
end;

procedure TfSelecionaRelatorios.AtribuiDados;
var qConsulta: TQuery;
begin
  qConsulta := TQuery.Create(nil);
  qConsulta.DatabaseName := DM.CRM.DatabaseName;

  qConsulta.SQL.Clear;
  qConsulta.SQL.Add( ' SELECT * FROM CRMINFREL WHERE IDREL = ' + IntToStr( lcbRelatorio.KeyValue ) );
  qConsulta.SQL.Add( ' AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qConsulta.SQL.Add( ' AND CODUSUARIO = ' + QuotedStr( fMain.Usuario ) );
  qConsulta.SQL.Add( ' AND IDFOLDER = ' + IntToStr( qRelatorioFOLDER_ID.AsInteger ) );
  qConsulta.Open;

  edDataIni.Date := qConsulta.FieldByName( 'DATAINI' ).AsDateTime;
  edDataFim.Date := qConsulta.FieldByName( 'DATAFIM' ).AsDateTime;

  lcbCodClie.KeyValue  := qConsulta.FieldByName( 'CODCFO' ).AsString;
  lcbNomeClie.KeyValue := qConsulta.FieldByName( 'CODCFO' ).AsString;

  lcbCodProdIni.KeyValue  := qConsulta.FieldByName( 'CODPRDINI' ).AsString;
  lcbNomeProdIni.KeyValue := qConsulta.FieldByName( 'CODPRDINI' ).AsString;

  lcbCodProdFim.KeyValue  := qConsulta.FieldByName( 'CODRPRFIM' ).AsString;
  lcbNomeProdFim.KeyValue := qConsulta.FieldByName( 'CODRPRFIM' ).AsString;

end;

procedure TfSelecionaRelatorios.lcbRelatorioChange(Sender: TObject);
begin
  AtribuiDados;
end;

end.
