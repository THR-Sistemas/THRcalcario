unit uCadastroLiberacaoGerencial;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, AdvGlowButton, AdvToolBar, ExtCtrls, JvExMask, JvToolEdit,
  JvDBControls, JvExControls, JvDBLookup, StdCtrls, Mask, DBCtrls, DB;

type
  TfCadastroLiberacaoGerencial = class(TForm)
    Panel1: TPanel;
    Panel2: TAdvDockPanel;
    AdvToolBar2: TAdvToolBar;
    btSalvar: TAdvGlowButton;
    btSair: TAdvGlowButton;
    btLiberar: TAdvGlowButton;
    Label1: TLabel;
    dbCodClassifica1: TDBEdit;
    Label2: TLabel;
    Label3: TLabel;
    DBEdit2: TJvDBLookupCombo;
    Label4: TLabel;
    dtVencimento: TJvDBDateEdit;
    Label5: TLabel;
    dbNumDoc: TDBEdit;
    Label6: TLabel;
    lcbTDO: TJvDBLookupCombo;
    Label7: TLabel;
    DBEdit5: TDBEdit;
    Label8: TLabel;
    lcbFTB1: TJvDBLookupCombo;
    dbTDO: TDBEdit;
    dbFTB1: TDBEdit;
    Label9: TLabel;
    JvDBLookupCombo1: TJvDBLookupCombo;
    DBEdit3: TDBEdit;
    Label10: TLabel;
    JvDBLookupCombo2: TJvDBLookupCombo;
    DBEdit4: TDBEdit;
    Label11: TLabel;
    JvDBLookupCombo3: TJvDBLookupCombo;
    DBEdit6: TDBEdit;
    edFilialPara: TEdit;
    JvDBLookupCombo4: TJvDBLookupCombo;
    procedure btSairClick(Sender: TObject);
    procedure btSalvarClick(Sender: TObject);
    procedure btLiberarClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    Erro : String;
  public
    { Public declarations }
  end;

var
  fCadastroLiberacaoGerencial: TfCadastroLiberacaoGerencial;

implementation

uses udmGerencial, uMain, uFuncCustom, uVisaoLiberacaoGerencial, uDM;

{$R *.dfm}

procedure TfCadastroLiberacaoGerencial.btSairClick(Sender: TObject);
begin
  Close;
end;

procedure TfCadastroLiberacaoGerencial.btSalvarClick(Sender: TObject);
var campo: string;
begin
  erro := '';
//  VerificaCampos( sender);

  if ( dmGerencial.qCadastroLiberacao.State in [dsEdit, dsinsert] ) and ( erro = '' ) then
  begin
    try
      dmGerencial.qCadastroLiberacao.Post;

      campo:= inttostr( dmGerencial.qCadastroLiberacaoIDCRMANALISEFECHAMENTO.Value );

      dmGerencial.qLiberacao.Close;
      dmGerencial.qLiberacao.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
      dmGerencial.qLiberacao.Open;

      dmGerencial.qLiberacao.Locate('CODCOLIGADA;IDCRMANALISEFECHAMENTO', VarArrayOf([fMain.Empresa, campo]), [loCaseInsensitive, loPartialKey]);

//      fMain.MudaFonteTiraGrifado( dmGrupoCusto.qGrupoCusto, Self );
    except on E: Exception do
      ShowMessage('Erro: ' + e.Message);
    end;
  end;
end;

function BuscaFilialPara(Coligada: Integer; Filial: Integer): Integer;
begin
  with dmGerencial do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add('SELECT * FROM CRMFILIALDEPARA WHERE CODCOLIGADA = ' + IntToStr(Coligada) + ' AND CODFILIALDE = ' + IntToStr(Filial));
    qAux.Open;

    Result := qAux.FieldByName('CODFILIALPARA').AsInteger;
  end;
end;

procedure TfCadastroLiberacaoGerencial.btLiberarClick(Sender: TObject);
var IDLAN, varTIPOCONTABILLAN, varCODEVENTOAPROPRIACAO, varCODEVENTOBAIXA : Integer;
    Campo : String;

  function ExisteClienteBaseGerencial(CodCFO: String): Boolean;
  begin
    with dmGerencial do
    begin
      qAuxAlias2.Close;
      qAuxAlias2.SQL.Clear;
      qAuxAlias2.SQL.Add('SELECT * FROM FCFO WHERE ((CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ') OR (CODCOLIGADA = 0)) AND CODCFO = ' + QuotedStr(CodCFO));
      qAuxAlias2.Open;

      Result := not qAuxAlias2.IsEmpty;
    end;
  end;
begin
  if ( dmGerencial.qCadastroLiberacao.State in [dsEdit, dsinsert] ) then
    btSalvarClick(Nil);

  if Trim(DM.qParTotal.FieldByName('ALIASGERENCIAL').AsString) = '' then
  begin
    Application.MessageBox('Atenção, alias gerencial não parametrizado!', 'CRMi', MB_ICONWARNING);
    Abort;
  end;

  with DM do
  begin
    qParTotal.Close;
    qParTotal.Params[0].Value := fMain.Empresa;
    qParTotal.Open;
  end;

  with dmGerencial do
  begin
    if qCadastroLiberacaoIDLAN.AsString <> '' then
    begin
      Application.MessageBox('Lançamento já liberado!', 'CRMi', MB_ICONWARNING);
      Abort;
    end;

    try
      DM.CRMGerencial.Connected := False;
      DM.CRMGerencial.LoginPrompt := False;
      DM.CRMGerencial.AliasName := DM.qParTotal.FieldByName('ALIASGERENCIAL').AsString;
      DM.CRMGerencial.Connected := True;
    except on e: exception do
      begin
        Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
        Abort;
      end;
    end;

    if not ExisteClienteBaseGerencial(qCadastroLiberacaoCODCFO.AsString) then
    begin
      Application.MessageBox('Atenção, cliente não cadastrado na base gerencial!', 'CRMi', MB_ICONWARNING) ;
      Abort;
    end;

    if qCadastroLiberacaoVALORORIGINAL.Value > 0 then
    begin
      if qCadastroLiberacaoPAGREC.AsString = '1' then
      begin
        { RECEBER }
        varCODEVENTOAPROPRIACAO := DM.qParTotal.FieldByName('CODEVENTOAPROPRECEBER').AsInteger;
        varCODEVENTOBAIXA := DM.qParTotal.FieldByName('CODEVENTOBAIXARECEBER').AsInteger;

        if (varCODEVENTOAPROPRIACAO = 0) or (varCODEVENTOBAIXA = 0) then
        begin
          Application.MessageBox('Atenção, evento(s) de baixa e/ou apropriação não parametrizados!', 'CRMi', MB_ICONWARNING) ;
          Abort;
        end;
      end
      else
      begin
        { PAGAR }
        varCODEVENTOAPROPRIACAO := DM.qParTotal.FieldByName('CODEVENTOAPROPPAGAR').AsInteger;
        varCODEVENTOBAIXA := DM.qParTotal.FieldByName('CODEVENTOBAIXAPAGAR').AsInteger;

        if (varCODEVENTOAPROPRIACAO = 0) or (varCODEVENTOBAIXA = 0) then
        begin
          Application.MessageBox('Atenção, evento(s) de baixa e/ou apropriação não parametrizados!', 'CRMi', MB_ICONWARNING) ;
          Abort;
        end;
      end;

      IDLAN := valorAutomaticoAlias2('IDLAN', 'F');

//      if qCadastroLiberacaoCODTDO.Value = 'REC' then
//        varTIPOCONTABILLAN := 1
//      else
      varTIPOCONTABILLAN := 3;

      InsertMovAlias2('FLAN',
                      'CODCOLIGADA;' +
                      'CODFILIAL;' +
                      'IDLAN;' +
                      'DATAVENCIMENTO;' +
                      'NUMERODOCUMENTO;' +
                      'DATAPREVBAIXA;' +
                      'CODTDO;' +
                      'CODTB1FLX;' +
                      'VALORORIGINAL;' +
                      'CODCFO;' +
                      'CODCOLCFO;' +
                      'NFOUDUP;' +
                      'CLASSIFICACAO;' +
                      'PAGREC;' +
                      'STATUSLAN;' +
                      'CODCXA;' +
                      'CODCCUSTO;' +
                      'CODCOLCXA;' +
                      'TIPOCONTABILLAN;' +
                      'INSSEMOUTRAEMPRESA;' +
                      'REUTILIZACAO;' +
                      'DATAEMISSAO;' +
                      'DATACRIACAO;' +
                      'USUARIOCRIACAO;' +
                      'SERIEDOCUMENTO;' +
                      'CODMOEVALORORIGINAL;' +
                      'VALORSERVICO;' +
                      'CODAPLICACAO;' +
                      'VALORAUXILIAR;' +
                      'LIBAUTORIZADA;' +
                      'RECCREATEDBY;' +
                      'RECCREATEDON;' +
                      'CODEVENTO;' +
                      'CODEVENTOBAIXA'
                      ,VarArrayOf([
                       qCadastroLiberacaoCODCOLIGADA.Value,
                       BuscaFilialPara(qCadastroLiberacaoCODCOLIGADA.Value, qCadastroLiberacaoCODFILIAL.Value),
                       IDLAN,
                       FormatDateTime('YYYY-MM-DD', qCadastroLiberacaoDATAVENCIMENTO.Value),
                       qCadastroLiberacaoNUMERODOCUMENTO.Value,
                       FormatDateTime('YYYY-MM-DD', qCadastroLiberacaoDATAVENCIMENTO.Value),
                       qCadastroLiberacaoCODTDO.Value,
                       qCadastroLiberacaoCODTB1FLX.Value,
                       qCadastroLiberacaoVALORORIGINAL.Value,
                       qCadastroLiberacaoCODCFO.Value,
                       qCadastroLiberacaoCODCOLCFO.Value,
                       0,
                       0,
                       qCadastroLiberacaoPAGREC.Value,
                       0,
                       qCadastroLiberacaoCODCXAGERENCIAL.AsString,
                       qCadastroLiberacaoCODCCUSTOGERENCIAL.AsString,
                       1,
                       varTIPOCONTABILLAN,
                       0,
                       0,
                       FormatDateTime('YYYY-MM-DD', qCadastroLiberacaoDATAEMISSAO.Value),
                       FormatDateTime( 'MM/DD/YYYY', Trunc(Now)),
                       fMain.Usuario,
                       '@@@',
                       'R$',
                       '0.000',
                       'F',
                       '1.0000',
                       '0',
                       fMain.Usuario,
                       FormatDateTime('YYYY-MM-DD HH:NN:SS', Now),
                       varCODEVENTOAPROPRIACAO,
                       varCODEVENTOBAIXA
                       ]));

      InsertMovAlias2('FLANCOMPL', 'CODCOLIGADA;IDLAN',
                        VarArrayOf( [ fMain.Empresa, IDLAN ] ) );

    end;

    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add('UPDATE CRMANALISEFECHAMENTO SET IDLAN = ' + IntToStr(IDLAN) + ' WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                 ' AND IDCRMANALISEFECHAMENTO = ' + IntToStr(dmGerencial.qLiberacaoIDCRMANALISEFECHAMENTO.Value));
    qAux.ExecSQL;

    dbFTB1.ReadOnly := True;
    lcbFTB1.ReadOnly := True;
    dtVencimento.ReadOnly := True;
    dbNumDoc.ReadOnly := True;
    dbTDO.ReadOnly := True;
    lcbTDO.ReadOnly := True;

    Campo := qCadastroLiberacaoIDCRMANALISEFECHAMENTO.AsString;

    fLiberacaoGerencial.btPesquisarClick(Nil);

    qLiberacao.Locate('CODCOLIGADA;IDCRMANALISEFECHAMENTO', VarArrayOf([fMain.Empresa, Campo]), []);

    Application.MessageBox('Liberação de Lançamento finalizada!', 'CRMi', MB_ICONINFORMATION);

    btSairClick(Nil);
  end;
end;

procedure TfCadastroLiberacaoGerencial.FormKeyPress(Sender: TObject;
  var Key: Char);
begin
  if Key = #27 then
    Close;
end;

procedure TfCadastroLiberacaoGerencial.FormShow(Sender: TObject);
begin
  DM.qParTotal.Close;
  DM.qParTotal.Params[0].Value := fMain.Empresa;
  DM.qParTotal.Open;

  if dmGerencial.qCadastroLiberacaoCODTDO.AsString = '' then
  begin
    if dmGerencial.qCadastroLiberacao.State = dsBrowse then
      dmGerencial.qCadastroLiberacao.Edit;

    dmGerencial.qCadastroLiberacaoCODTDO.AsString := DM.qParTotal.FieldByName('CODTDOGERENCIAL').AsString;
  end;

  if dmGerencial.qCadastroLiberacaoIDLAN.AsString <> '' then
  begin
    dbFTB1.ReadOnly := True;
    lcbFTB1.ReadOnly := True;
    dtVencimento.ReadOnly := True;
    dbNumDoc.ReadOnly := True;
    dbTDO.ReadOnly := True;
    lcbTDO.ReadOnly := True;
  end
  else
  begin
    dbFTB1.ReadOnly := False;
    lcbFTB1.ReadOnly := False;
    dtVencimento.ReadOnly := False;
    dbNumDoc.ReadOnly := False;
    dbTDO.ReadOnly := False;
    lcbTDO.ReadOnly := False;
  end;

  with dmGerencial do
  begin
    qFCFO.Close;
    qFCFO.ParamByName('CODCOLIGADA').Value := fmain.Empresa;
    qFCFO.Open;

    qFTB1.Close;
    qFTB1.ParamByName('CODCOLIGADA').Value := fmain.Empresa;
    qFTB1.Open;

    qTDO.Close;
    qTDO.ParamByName('CODCOLIGADA').Value := fmain.Empresa;
    qTDO.Open;

    qFCXA.Close;
    qFCXA.ParamByName('CODCOLIGADA').Value := fmain.Empresa;
    qFCXA.Open;

    qGCCUSTO.Close;
    qGCCUSTO.ParamByName('CODCOLIGADA').Value := fmain.Empresa;
    qGCCUSTO.Open;

    qFilial.Close;
    qFilial.ParamByName('CODCOLIGADA').Value := fmain.Empresa;
    qFilial.Open;
  end;

  edFilialPara.Text := IntToStr(BuscaFilialPara(dmGerencial.qCadastroLiberacaoCODCOLIGADA.Value, dmGerencial.qCadastroLiberacaoCODFILIAL.Value));
end;

end.
