unit uVisaoLiberacaoGerencial;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, JvExDBGrids, JvDBGrid, StdCtrls, ExtCtrls,
  AdvToolBar, Mask, JvExMask, JvToolEdit, AdvGlowButton, ImgList,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinsDefaultPainters, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxImageComboBox, Menus, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary,
  dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp,
  dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue;

type
  TfLiberacaoGerencial = class(TForm)
    AdvDockPanel1: TAdvDockPanel;
    Panel1: TPanel;
    lbTotalItem: TLabel;
    Panel2: TPanel;
    dbgLiberacao: TJvDBGrid;
    AdvToolBar1: TAdvToolBar;
    AdvToolBarContainer2: TAdvToolBarContainer;
    Label1: TLabel;
    btPesquisar: TAdvGlowButton;
    edtCliente: TEdit;
    ImageList1: TImageList;
    Label2: TLabel;
    cbLiberado: TcxImageComboBox;
    PopupMenu1: TPopupMenu;
    CancelarLanamentoFinanceiro1: TMenuItem;
    Label3: TLabel;
    Label4: TLabel;
    dtInicio: TJvDateEdit;
    dtFim: TJvDateEdit;
    AdvToolBarContainer1: TAdvToolBarContainer;
    sbAlteraColuna: TAdvToolBarButton;
    CancelarAnlise1: TMenuItem;
    AdvGlowButton1: TAdvGlowButton;
    Label5: TLabel;
    cbTipo: TcxImageComboBox;
    AdvGlowButton2: TAdvGlowButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btPesquisarClick(Sender: TObject);
    procedure dbgLiberacaoDblClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbgLiberacaoDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure cbLiberadoPropertiesChange(Sender: TObject);
    procedure edtClienteKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CancelarLanamentoFinanceiro1Click(Sender: TObject);
    procedure sbAlteraColunaClick(Sender: TObject);
    procedure CancelarAnlise1Click(Sender: TObject);
    procedure AdvGlowButton1Click(Sender: TObject);
    procedure AdvGlowButton2Click(Sender: TObject);
    procedure dbgLiberacaoTitleClick(Column: TColumn);
  private
    { Private declarations }
  public
    { Public declarations }
    cOrdem : String;
    Flag : Integer;
  end;

var
  fLiberacaoGerencial: TfLiberacaoGerencial;

implementation

uses udmGerencial, uMain, uFuncCustom, untVisaoGerencial,
  uCadastroLiberacaoGerencial, uConfiguraColuna, ActnList, uDM, DB;

{$R *.dfm}

procedure TfLiberacaoGerencial.FormCreate(Sender: TObject);
begin
  if dmGerencial = Nil then
    Application.CreateForm(TdmGerencial, dmGerencial);
end;

procedure TfLiberacaoGerencial.FormShow(Sender: TObject);
begin
  Ajustatela ( fLiberacaoGerencial );

  CarregaGridj( dbgLiberacao );

  CancelarAnlise1.Enabled := fMain.A051201.Enabled;
  CancelarLanamentoFinanceiro1.Enabled := fMain.A051202.Enabled;
end;

procedure TfLiberacaoGerencial.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu(fLiberacaoGerencial);

//  if fVisaoGerencial = Nil then
//    FreeAndNil(dmGerencial);

  fLiberacaoGerencial := Nil;
  Action := caFree;
end;

procedure TfLiberacaoGerencial.btPesquisarClick(Sender: TObject);
begin
  with DM do
  begin
    qParTotal.Close;
    qParTotal.Params[0].Value := fMain.Empresa;
    qParTotal.Open;
  end;

  with dmGerencial do
  begin
    qLiberacao.Close;
    qLiberacao.SQL.Clear;

    if Trim(DM.qParTotal.FieldByName('ALIASGERENCIAL').AsString) <> '' then
      qLiberacao.SQL.Add(StringReplace(StringReplace(sqlLiberacao,'FCFO', 'FCFO', [rfReplaceAll]),'FTB1', DM.qParTotal.FieldByName('ALIASGERENCIAL').AsString + '..FTB1', [rfReplaceAll]))
//      qLiberacao.SQL.Add(StringReplace(StringReplace(sqlLiberacao,'FCFO', DM.qParTotal.FieldByName('ALIASGERENCIAL').AsString + '..FCFO', [rfReplaceAll]),'FTB1', DM.qParTotal.FieldByName('ALIASGERENCIAL').AsString + '..FTB1', [rfReplaceAll]))
    else
      qLiberacao.SQL.Add(sqlLiberacao);

    if cbLiberado.ItemIndex = 1 then
      qLiberacao.SQL.Add(' AND A.IDLAN IS NULL ')
    else if cbLiberado.ItemIndex = 2 then
      qLiberacao.SQL.Add(' AND A.IDLAN IS NOT NULL ');

    if cbTipo.ItemIndex = 0 then
      qLiberacao.SQL.Add(' AND A.TIPO = ''1'' ')
    else if cbTipo.ItemIndex = 1 then
      qLiberacao.SQL.Add(' AND A.TIPO = ''3'' ')
    else if cbTipo.ItemIndex = 2 then
      qLiberacao.SQL.Add(' AND A.TIPO = ''4'' ')
    else if cbTipo.ItemIndex = 3 then
      qLiberacao.SQL.Add(' AND A.TIPO = ''2'' ');

    if (dtInicio.Date <> 0) and (dtFim.Date <> 0) then
      qLiberacao.SQL.Add(' AND A.DATAVENCIMENTO BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtFim.Date)))
    else if (dtInicio.Date <> 0) and (dtFim.Date = 0) then
      qLiberacao.SQL.Add(' AND A.DATAVENCIMENTO >= ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtInicio.Date)))
    else if (dtInicio.Date = 0) and (dtFim.Date <> 0) then
      qLiberacao.SQL.Add(' AND A.DATAVENCIMENTO <= ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtFim.Date)));

    if Trim(edtCliente.Text) <> '' then
      qLiberacao.SQL.Add(' AND B.NOME LIKE ' + QuotedStr(edtCliente.Text) + ' ');

    qLiberacao.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
//    qLiberacao.SQL.SaveToFile('C:\SQL.txt');
    qLiberacao.Open;
  end;
end;

procedure TfLiberacaoGerencial.dbgLiberacaoDblClick(Sender: TObject);
begin
  if fCadastroLiberacaoGerencial = nil then
  begin
    Application.CreateForm( TfCadastroLiberacaoGerencial, fCadastroLiberacaoGerencial);
    fMain.AdicionaMenu( fCadastroLiberacaoGerencial );
    fCadastroLiberacaoGerencial.ShowModal;
  end
  else
    fCadastroLiberacaoGerencial.ShowModal;
end;

procedure TfLiberacaoGerencial.FormKeyPress(Sender: TObject;
  var Key: Char);
begin
  if Key = #27 then
    Close;
end;

procedure TfLiberacaoGerencial.dbgLiberacaoDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if dmGerencial.qLiberacao.IsEmpty then
    Exit;

  if UpperCase(Column.Field.FieldName) = 'IDLAN' then
  begin
    if dmGerencial.qLiberacaoIDLAN.AsString <> '' then
    begin
      dbgLiberacao.Canvas.FillRect(Rect);
      ImageList1.Draw(dbgLiberacao.Canvas, Rect.Left + 19 , Rect.Top + 1, 1);
    end
    else
    begin
      dbgLiberacao.Canvas.FillRect(Rect);
      ImageList1.Draw(dbgLiberacao.Canvas, Rect.Left + 19 , Rect.Top + 1, 0);
    end;
  end;
end;

procedure TfLiberacaoGerencial.cbLiberadoPropertiesChange(Sender: TObject);
begin
  btPesquisarClick(Nil);
end;

procedure TfLiberacaoGerencial.edtClienteKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then
    btPesquisarClick(Nil);
end;

procedure TfLiberacaoGerencial.CancelarLanamentoFinanceiro1Click(
  Sender: TObject);
begin
  if dmGerencial.qLiberacaoIDLAN.AsString = '' then
    Application.MessageBox('Lançamento Financeiro não liberado!', 'CRMi', MB_ICONINFORMATION)
  else if Application.MessageBox('Confirma o cancelamento deste Lançamento?', 'CRMi', MB_YESNO + MB_ICONQUESTION) = idYes then
  begin
    with dmGerencial do
    begin
      qAuxAlias2.Close;
      qAuxAlias2.SQL.Clear;
      qAuxAlias2.SQL.Add(' SELECT STATUSLAN FROM FLAN WHERE IDLAN = ' + IntToStr(qLiberacaoIDLAN.Value) + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
      qAuxAlias2.Open;

      if qAuxAlias2.FieldByName('STATUSLAN').AsString <> '1' then
      begin
        qAuxAlias2.Close;
        qAuxAlias2.SQL.Clear;
        qAuxAlias2.SQL.Add('DELETE FROM FLANCOMPL WHERE IDLAN = ' + IntToStr(qLiberacaoIDLAN.Value) + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
        qAuxAlias2.ExecSQL;

        qAuxAlias2.Close;
        qAuxAlias2.SQL.Clear;
        qAuxAlias2.SQL.Add('DELETE FROM FLOGVALORES WHERE IDLAN = ' + IntToStr(qLiberacaoIDLAN.Value) + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
        qAuxAlias2.ExecSQL;

        qAuxAlias2.Close;
        qAuxAlias2.SQL.Clear;
        qAuxAlias2.SQL.Add('DELETE FROM FLANRATCCU WHERE IDLAN = ' + IntToStr(qLiberacaoIDLAN.Value) + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
        qAuxAlias2.ExecSQL;

        qAuxAlias2.Close;
        qAuxAlias2.SQL.Clear;
        qAuxAlias2.SQL.Add('DELETE FROM FLANLOG WHERE IDLAN = ' + IntToStr(qLiberacaoIDLAN.Value) + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
        qAuxAlias2.ExecSQL;

        qAuxAlias2.Close;
        qAuxAlias2.SQL.Clear;
        qAuxAlias2.SQL.Add('DELETE FROM TMOVLAN WHERE IDLAN = ' + IntToStr(qLiberacaoIDLAN.Value) + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
        qAuxAlias2.ExecSQL;

(*        qAuxAlias2.Close;
        qAuxAlias2.SQL.Clear;
        qAuxAlias2.SQL.Add('DELETE FROM FLANCONT WHERE IDLAN = ' + IntToStr(qLiberacaoIDLAN.Value) + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
        qAuxAlias2.ExecSQL;   *)

        qAuxAlias2.Close;
        qAuxAlias2.SQL.Clear;
        qAuxAlias2.SQL.Add('DELETE FROM FLAN WHERE IDLAN = ' + IntToStr(qLiberacaoIDLAN.Value) + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
        qAuxAlias2.ExecSQL;

        qAux.Close;
        qAux.SQL.Clear;
        qAux.SQL.Add('UPDATE CRMANALISEFECHAMENTO SET IDLAN = NULL, NUMERODOCUMENTO = NULL WHERE IDCRMANALISEFECHAMENTO = ' + IntToStr(qLiberacaoIDCRMANALISEFECHAMENTO.Value) + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
        qAux.ExecSQL;

        Application.MessageBox('Cancelamento de Lançamento finalizado!', 'CRMi', MB_ICONINFORMATION);

        btPesquisarClick(Nil);
      end
      else
        Application.MessageBox('Lançamento financeiro já baixado, não pode ser cancelado!', 'CRMi', MB_ICONINFORMATION);
    end;
  end;
end;

procedure TfLiberacaoGerencial.sbAlteraColunaClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtualj := dbgLiberacao;
  fConfiguraColuna.ShowModal;
end;

procedure TfLiberacaoGerencial.CancelarAnlise1Click(Sender: TObject);
begin
  if (dmGerencial.qLiberacaoIDLAN.AsString <> '') and (dmGerencial.qLiberacaoIDLAN.AsString <> '-1') then
    Application.MessageBox('Análise já liberada, não pode ser reprovada!', 'CRMi', MB_ICONINFORMATION)
  else if Application.MessageBox('Confirma o cancelamento desta Análise?', 'CRMi', MB_YESNO + MB_ICONQUESTION) = idYes then
  begin
    with dmGerencial do
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add('DELETE CRMMOVIMENTOGERENCIALGERADO WHERE IDCRMANALISEFECHAMENTO = ' + IntToStr(qLiberacaoIDCRMANALISEFECHAMENTO.Value) +
                   ' AND CODTB1FLX = ' + QuotedStr(qLiberacaoCODTB1FLX.AsString) +
                   ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
      qAux.ExecSQL;

      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add('DELETE TMOVGERENCIALGERADO WHERE IDCRMANALISEFECHAMENTO = ' + IntToStr(qLiberacaoIDCRMANALISEFECHAMENTO.Value) +
                   ' AND CODTB1FLX = ' + QuotedStr(qLiberacaoCODTB1FLX.AsString) +
                   ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
      qAux.ExecSQL;

      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add('DELETE CRMPESAGEMGERENCIALGERADO WHERE IDCRMANALISEFECHAMENTO = ' + IntToStr(qLiberacaoIDCRMANALISEFECHAMENTO.Value) +
                   ' AND CODTB1FLX = ' + QuotedStr(qLiberacaoCODTB1FLX.AsString) +
                   ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
      qAux.ExecSQL;

      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add('DELETE CRMANALISEFECHAMENTO WHERE IDCRMANALISEFECHAMENTO = ' + IntToStr(qLiberacaoIDCRMANALISEFECHAMENTO.Value) + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
      qAux.ExecSQL;

      Application.MessageBox('Cancelamento de Análise finalizado!', 'CRMi', MB_ICONINFORMATION);

      btPesquisarClick(Nil);
    end;
  end;
end;

procedure TfLiberacaoGerencial.AdvGlowButton1Click(Sender: TObject);
begin
  with dmGerencial do
  begin
    if qLiberacao.IsEmpty then
    begin
      Application.MessageBox('Não existe dados para exibição!', 'CRMi', MB_ICONINFORMATION);
      Exit;
    end
    else
      pprRelLiberacao.Print;
  end;
end;

procedure TfLiberacaoGerencial.AdvGlowButton2Click(Sender: TObject);
begin
  with dmGerencial do
  begin
    TipoImpressao := 'REIMPRESSAO';

    qRelDemonstrativo.Close;
    qRelDemonstrativo.SQL.Clear;
    qRelDemonstrativo.SQL.Add(' SELECT A.CODFILIAL, ' +
                              '        A.CODCOLIGADA, ' +
                              '        A.CODCFO, ' +
                              '        A.NOME, ' +
                              '        A.CODIGOPRD, ' +
                              '        A.IDPRD, ' +
                              '        A.DESCRICAO, ' +
                              '        CAST(A.CODCPG AS VARCHAR(10)) CODCPG, ' +
                              '        CAST( SUM(ISNULL(A.QTDEPESAGEM, 0)) AS NUMERIC(14,2)) QTDEPESAGEM, ' +
                              '        CAST( SUM(ISNULL(A.VALORPESAGEM, 0)) AS NUMERIC(14,2)) VALORPESAGEM, ' +
                              '        CAST( SUM(ISNULL(A.QTDECOMNOTA, 0)) AS NUMERIC(14,2)) QTDECOMNOTA, ' +
                              '        CAST( SUM(ISNULL(A.VALORCOMNOTA, 0)) AS NUMERIC(14,2)) VALORCOMNOTA, ' +
                              '        CAST( SUM(ISNULL(A.QTDEPESAGEM_COMPRA, 0)) AS NUMERIC(14,2)) QTDEPESAGEM_COMPRA, ' +
                              '        CAST( SUM(ISNULL(A.VALORPESAGEM_COMPRA, 0)) AS NUMERIC(14,2)) VALORPESAGEM_COMPRA, ' +
                              '        CAST( SUM(ISNULL(A.QTDEFRETE, 0)) AS NUMERIC(14,2)) QTDEFRETE, ' +
                              '        CAST( SUM(ISNULL(A.VALORFRETE, 0)) AS NUMERIC(14,2)) VALORFRETE, ' +
                              '        CAST( SUM(ISNULL(A.QTDEPESAGEM, 0)) - SUM(ISNULL(A.QTDECOMNOTA, 0)) AS NUMERIC(14,2)) QTDEDIFERENCA, ' +
                              '        CAST( SUM(ISNULL(A.VALORPESAGEM, 0)) - SUM(ISNULL(A.VALORCOMNOTA, 0)) AS NUMERIC(14,2)) VALORDIFERENCA, ' +
                              '        MAX(A.OBSERVACAOPRODUTO) OBSERVACAOPRODUTO ' +
                              ' FROM ( ');

    {sqlDetalheSN}
    qRelDemonstrativo.SQL.Add(' SELECT A.CODFILIAL, ' +
                              '        A.CODCOLIGADA, ' +
                              '        E.CODCFO, ' +
                              '        E.NOME, ' +
                              '        D.CODIGOPRD, ' +
                              '        D.IDPRD, ' +
                              '        D.DESCRICAO, ' +
                              '        CAST(SUM(C.PESOLIQUIDOTOTAL / 1000) AS FLOAT) QTDEPESAGEM , ' +
                              '        CAST(SUM((C.PESOLIQUIDOTOTAL / 1000) * CASE ISNULL(ROUND(G.VROP2, 2), 0) WHEN 0 THEN ROUND(G.VROP1, 2) ELSE ROUND(G.VROP2, 2) END) AS FLOAT) as VALORPESAGEM, ' +
                              '        NULL QTDECOMNOTA, ' +
                              '        NULL VALORCOMNOTA, ' +
                              '        NULL QTDEPESAGEM_COMPRA, ' +
                              '        NULL VALORPESAGEM_COMPRA, ' +
                              '        NULL QTDEFRETE, ' +
                              '        NULL VALORFRETE, ' +
//                              '        (SELECT CODCPG FROM CRMINDEX WHERE CODCOLCFO = A.CODCOLCFO AND CODCFO = A.CODCFO) CODCPG, ' +
                              '        CAST(A.CODCPG AS VARCHAR(10)) CODCPG, ' +
                              '        MAX(A.OBSERVACAOPRODUTO) OBSERVACAOPRODUTO ' +
                              ' FROM CRMMOVIMENTO A, CRMITMMOVIMENTO B, CRMPESAGEM C, TPRD D, FCFO E, CRMINDEX F , CRMITMINDEX G, CRMCLIENTEDEPARAPRODUTO H ' +
                              ' WHERE A.CODCOLIGADA = B.CODCOLIGADA ' +
                              '   AND A.IDMOV = B.IDMOV ' +
                              '   AND B.CODCOLIGADA = C.CODCOLIGADA ' +
                              '   AND B.IDPESAGEM = C.IDPESAGEM ' +
                              '   AND B.IDPRD = D.IDPRD ' +
                              '   AND B.CODCOLIGADA = D.CODCOLIGADA ' +
                              '   AND A.CODCFO = E.CODCFO ' +
                              '   AND A.CODCOLCFO = E.CODCOLIGADA ' +
                              '   AND A.CODCFO = F.CODCFO ' +
                              '   AND A.CODCOLIGADA = F.CODCOLIGADA ' +
                              '   AND F.CODCOLIGADA = G.CODCOLIGADA ' +
                              '   AND F.IDINDEX = G.IDINDEX ' +
                              '   AND G.CODCOLIGADA = C.CODCOLIGADA ' +
                              '   AND E.CODCOLIGADA = H.CODCOLCFO ' +
                              '   AND E.CODCFO = H.CODCFO ' +
                              '   AND CAST(G.IDPRD2 AS VARCHAR ) + ''-'' + CAST(ROUND(B.VROP1, 2) AS VARCHAR) = B.IDPRD2 ' +
                              '   AND A.IDMOV IN (SELECT IDMOV FROM CRMMOVIMENTOGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFILIAL AND IDCRMANALISEFECHAMENTOPAI = ' + IntToStr(qLiberacaoIDCRMANALISEFECHAMENTOPAI.AsInteger) + ') ' +
                              '   AND A.CODCOLIGADA = :CODCOLIGADA ' +
                              '   AND C.STATUS <> ''2'' ' +
                              '   AND A.TIPOMOVIMENTO <> ''3'' ' +
                              '   AND A.CODFILIAL = :CODFILIAL ');

    if Trim(qLiberacaoCODCPG.AsString) <> '' then
      qRelDemonstrativo.SQL.Add(' AND A.CODCPG = ' + QuotedStr(Trim(qLiberacaoCODCPG.AsString)));

    qRelDemonstrativo.SQL.Add('   AND E.CODCFO = ' + QuotedStr(qLiberacaoCODCFO.AsString));

    qRelDemonstrativo.SQL.Add(' GROUP BY A.CODFILIAL, A.CODCOLIGADA, E.CODCFO , E.NOME, D.CODIGOPRD, D.IDPRD, D.DESCRICAO, A.CODCFO, A.CODCOLCFO, A.CODCPG ');

    qRelDemonstrativo.SQL.Add(' UNION ');

    {sqlDetalheCN}
    qRelDemonstrativo.SQL.Add(' SELECT A.CODFILIAL, ' +
                              '        A.CODCOLIGADA, ' +
                              '        D.CODCFO, ' +
                              '        D.NOME, ' +
                              '        (SELECT H.CODIGOPRD ' +
                              '        FROM CRMCLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H ' +
                              '        WHERE F.CODCOLIGADA=G.CODCOLIGADA AND ' +
                              '              F.IDCLIENTEDEPARA=G.IDCLIENTEDEPARA AND ' +
                              '              G.CODCOLIGADA=H.CODCOLIGADA AND ' +
                              '              G.CODIGOPRDPARA=H.CODIGOPRD AND ' +
                              '              F.CODCFO=D.CODCFO AND ' +
                              '              G.CODIGOPRDDE=C.CODIGOPRD) AS CODIGOPRD, ' +
                              '        (SELECT H.IDPRD ' +
                              '        FROM CRMCLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H ' +
                              '        WHERE F.CODCOLIGADA=G.CODCOLIGADA AND ' +
                              '              F.IDCLIENTEDEPARA=G.IDCLIENTEDEPARA AND ' +
                              '              G.CODCOLIGADA=H.CODCOLIGADA AND ' +
                              '              G.CODIGOPRDPARA=H.CODIGOPRD AND ' +
                              '              F.CODCFO=D.CODCFO AND ' +
                              '              G.CODIGOPRDDE=C.CODIGOPRD) AS IDPRD, ' +
                              '        (SELECT H.DESCRICAO ' +
                              '        FROM CRMCLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H ' +
                              '        WHERE F.CODCOLIGADA=G.CODCOLIGADA AND ' +
                              '              F.IDCLIENTEDEPARA=G.IDCLIENTEDEPARA AND ' +
                              '              G.CODCOLIGADA=H.CODCOLIGADA AND ' +
                              '              G.CODIGOPRDPARA=H.CODIGOPRD AND ' +
                              '              F.CODCFO=D.CODCFO AND ' +
                              '              G.CODIGOPRDDE=C.CODIGOPRD) AS DESCRICAO, ' +
                              '        NULL QTDEPESAGEM, ' +
                              '        NULL VALORPESAGEM, ' +
                              '        SUM(B.QUANTIDADE) QTDECOMNOTA, ' +
                              '        SUM(B.VALORTOTALITEM) VALORCOMNOTA, ' +
                              '        NULL QTDEPESAGEM_COMPRA, ' +
                              '        NULL VALORPESAGEM_COMPRA, ' +
                              '        NULL QTDEFRETE, ' +
                              '        NULL VALORFRETE, ' +
//                              '        (SELECT CODCPG FROM CRMINDEX WHERE CODCOLCFO = A.CODCOLCFO AND CODCFO = A.CODCFO) CODCPG, ' +
                              '        CAST(A.CODCPG AS VARCHAR(10)) CODCPG, ' +
                              '        NULL OBSERVACAOPRODUTO ' +
                              ' FROM TMOV A, TITMMOV B, TPRD C,  FCFO D,  CRMCLIENTEDEPARAPRODUTO F ' +
                              ' WHERE A.CODCOLIGADA = B.CODCOLIGADA ' +
                              '   AND A.IDMOV = B.IDMOV ' +
                              '   AND B.CODCOLIGADA = C.CODCOLIGADA ' +
                              '   AND B.IDPRD = C.IDPRD ' +
                              '   AND A.CODCOLCFO = D.CODCOLIGADA ' +
                              '   AND A.CODCFO = D.CODCFO ' +
                              '   AND A.CODFILIAL IN (1,5) ' +
//                              '   AND A.CODCOLIGADA = E.CODCOLDESTINO ' +
//                              '   AND A.IDMOV = E.IDMOVDESTINO ' +
                              '   AND D.CODCOLIGADA = F.CODCOLCFO ' +
                              '   AND D.CODCFO = F.CODCFO ' +
                              '   AND A.CODCOLIGADA = :CODCOLIGADA ' +
                              '   AND A.IDMOV IN (SELECT IDMOV FROM TMOVGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFILIAL AND IDCRMANALISEFECHAMENTOPAI = ' + IntToStr(qLiberacaoIDCRMANALISEFECHAMENTOPAI.AsInteger) + ') ' +
                              '   AND A.CODTMV IN (''2.2.10'', ''2.2.12'', ''2.2.20'',''2.2.21'', ''2.2.30'') ' +
                              '   AND A.STATUS <> ''C'' ' +
                              '   AND A.IDMOV NOT IN (SELECT IDMOVDESTINO FROM TMOVRELAC WHERE TIPORELAC = ''V'') ' +
                              '   AND A.CODFILIAL = :CODFILIAL ');

    qRelDemonstrativo.SQL.Add('   AND D.CODCFO = ' + QuotedStr(qLiberacaoCODCFO.AsString));

    if Trim(qLiberacaoCODCPG.AsString) <> '' then
      qRelDemonstrativo.SQL.Add(' AND A.CODCPG = ' + QuotedStr(Trim(qLiberacaoCODCPG.AsString)));

    qRelDemonstrativo.SQL.Add(' GROUP BY A.CODFILIAL, A.CODCOLIGADA, D.CODCFO, D.NOME, C.CODIGOPRD, C.IDPRD, C.DESCRICAO, A.CODCFO, A.CODCOLCFO, A.CODCPG ');

    qRelDemonstrativo.SQL.Add(' UNION ');

    {sqlDetalheCalcario}
    qRelDemonstrativo.SQL.Add(' SELECT A.CODFILIAL, ' +
                              '        A.CODCOLIGADA, ' +
                              '        E.CODCFO, ' +
                              '        E.NOME, ' +
                              '        (SELECT H.CODIGOPRD ' +
                              '          FROM CRMCLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H ' +
                              '          WHERE F.CODCOLIGADA=G.CODCOLIGADA AND ' +
                              '                F.IDCLIENTEDEPARA=G.IDCLIENTEDEPARA AND ' +
                              '                G.CODCOLIGADA=H.CODCOLIGADA AND ' +
                              '                G.CODIGOPRDPARA=H.CODIGOPRD AND ' +
                              '                F.CODCFO=E.CODCFO AND ' +
                              '                G.CODIGOPRDDE=D.CODIGOPRD) AS CODIGOPRD, ' +
                              '        (SELECT H.IDPRD ' +
                              '          FROM CRMCLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H ' +
                              '          WHERE F.CODCOLIGADA=G.CODCOLIGADA AND ' +
                              '                F.IDCLIENTEDEPARA=G.IDCLIENTEDEPARA AND ' +
                              '                G.CODCOLIGADA=H.CODCOLIGADA AND ' +
                              '                G.CODIGOPRDPARA=H.CODIGOPRD AND ' +
                              '                F.CODCFO=E.CODCFO AND ' +
                              '                G.CODIGOPRDDE=D.CODIGOPRD) AS IDPRD, ' +
                              '        (SELECT H.DESCRICAO ' +
                              '          FROM CRMCLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H ' +
                              '          WHERE F.CODCOLIGADA=G.CODCOLIGADA AND ' +
                              '                F.IDCLIENTEDEPARA=G.IDCLIENTEDEPARA AND ' +
                              '                G.CODCOLIGADA=H.CODCOLIGADA AND ' +
                              '                G.CODIGOPRDPARA=H.CODIGOPRD AND ' +
                              '                F.CODCFO=E.CODCFO AND ' +
                              '                G.CODIGOPRDDE=D.CODIGOPRD) AS DESCRICAO, ' +
                              '        CAST(SUM(C.PESOLIQUIDOTOTAL / 1000) AS FLOAT) QTDEPESAGEM , ' +
                              '        CAST(SUM((C.PESOLIQUIDOTOTAL / 1000) * isnull(B.PRECOUNITARIO, 0)) AS FLOAT) as VALORPESAGEM, ' +
                              '        NULL QTDECOMNOTA, ' +
                              '        NULL VALORCOMNOTA, ' +
                              '        NULL QTDEPESAGEM_COMPRA, ' +
                              '        NULL VALORPESAGEM_COMPRA, ' +
                              '        NULL QTDEFRETE, ' +
                              '        NULL VALORFRETE, ' +
//                              '        (SELECT CODCPG FROM CRMINDEX WHERE CODCOLCFO = A.CODCOLCFO AND CODCFO = A.CODCFO) CODCPG, ' +
                              '        CAST(A.CODCPG AS VARCHAR(10)) CODCPG, ' +
                              '        MAX(A.OBSERVACAOPRODUTO) OBSERVACAOPRODUTO ' +
                              ' FROM CRMMOVIMENTO A, CRMITMMOVIMENTO B, CRMPESAGEM C, TPRD D, FCFO E, CRMCLIENTEDEPARAPRODUTO F ' +
                              ' WHERE A.CODCOLIGADA = B.CODCOLIGADA ' +
                              '   AND A.IDMOV = B.IDMOV ' +
                              '   AND B.CODCOLIGADA = C.CODCOLIGADA ' +
                              '   AND B.IDPESAGEM = C.IDPESAGEM ' +
                              '   AND B.IDPRD = D.IDPRD ' +
                              '   AND B.CODCOLIGADA = D.CODCOLIGADA ' +
                              '   AND A.CODCFO = E.CODCFO ' +
                              '   AND A.CODCOLCFO = E.CODCOLIGADA ' +
                              '   AND A.CODCOLIGADA = :CODCOLIGADA ' +
                              '   AND E.CODCOLIGADA = F.CODCOLCFO ' +
                              '   AND E.CODCFO = F.CODCFO ' +
                              '   AND A.IDMOV IN (SELECT IDMOV FROM CRMMOVIMENTOGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFILIAL AND IDCRMANALISEFECHAMENTOPAI = ' + IntToStr(qLiberacaoIDCRMANALISEFECHAMENTOPAI.AsInteger) + ') ' +
                              '   AND C.STATUS <> ''2'' ' +
                              '   AND A.TIPOMOVIMENTO = ''2'' ' +
                              '   AND A.CODFILIAL = :CODFILIAL ');

    qRelDemonstrativo.SQL.Add('   AND E.CODCFO = ' + QuotedStr(qLiberacaoCODCFO.AsString));

    if Trim(qLiberacaoCODCPG.AsString) <> '' then
      qRelDemonstrativo.SQL.Add(' AND A.CODCPG = ' + QuotedStr(Trim(qLiberacaoCODCPG.AsString)));

    qRelDemonstrativo.SQL.Add(' GROUP BY A.CODFILIAL, A.CODCOLIGADA, E.CODCFO, E.NOME, D.CODIGOPRD, D.IDPRD, D.DESCRICAO, A.CODCFO, A.CODCOLCFO, A.CODCPG ');

    qRelDemonstrativo.SQL.Add(' UNION ');

    {sqlDetalheFrete}
    qRelDemonstrativo.SQL.Add('  SELECT A.CODFILIAL, ' +
                              '         A.CODCOLIGADA, ' +
                              '         E.CODCFO, ' +
                              '         E.NOME, ' +
                              '         D.CODIGOPRD, ' +
                              '         D.IDPRD, ' +
                              '         D.DESCRICAO, ' +
                              '         NULL QTDEPESAGEM , ' +
                              '         NULL as VALORPESAGEM, ' +
                              '         NULL QTDECOMNOTA, ' +
                              '         NULL VALORCOMNOTA, ' +
                              '         NULL QTDEPESAGEM_COMPRA, ' +
                              '         NULL VALORPESAGEM_COMPRA, ' +
                              '         CAST (SUM(C.PESOLIQUIDOTOTAL/1000)AS FLOAT) AS QTDEFRETE, ' +
                              '         CAST (SUM(CASE WHEN I.IDTIPOVEICULO=''1'' THEN ((C.PESOLIQUIDOTOTAL/1000)* ISNULL(G.VRFRETE,0)) ELSE ' +
                              '                    CASE WHEN I.IDTIPOVEICULO=''3'' THEN ((C.PESOLIQUIDOTOTAL/1000)* ISNULL(G.VRFRETE2,0)) ELSE 0 END END )AS FLOAT) AS VALORFRETE, ' +
//                              '         (SELECT CODCPG FROM CRMINDEX WHERE CODCOLCFO = A.CODCOLCFO AND CODCFO = A.CODCFO) CODCPG, ' +
                              '        CAST(A.CODCPG AS VARCHAR(10)) CODCPG, ' +
                              '        MAX(A.OBSERVACAOPRODUTO) OBSERVACAOPRODUTO ' +
                              '  FROM CRMMOVIMENTO A, CRMITMMOVIMENTO B, CRMPESAGEM C, TPRD D, ' +
                              '        FCFO E, CRMINDEX F , CRMITMINDEX G, CRMCLIENTEDEPARAPRODUTO H ,  CRMVEICULO I, CRMVEICULOTRANSPORTADORA J, CRMCALCFRETE K ' +
                              '  WHERE  A.CODCOLIGADA = B.CODCOLIGADA ' +
                              '         AND A.IDMOV = B.IDMOV ' +
                              '         AND B.CODCOLIGADA = C.CODCOLIGADA ' +
                              '         AND B.IDPESAGEM = C.IDPESAGEM ' +
                              '         AND B.IDPRD = D.IDPRD ' +
                              '         AND B.CODCOLIGADA = D.CODCOLIGADA ' +
                              '         AND A.CODCFO = E.CODCFO ' +
                              '         AND A.CODCOLCFO = E.CODCOLIGADA ' +
                              '         AND A.CODCFO = F.CODCFO ' +
                              '         AND A.CODCOLIGADA = F.CODCOLIGADA ' +
                              '         AND F.CODCOLIGADA = G.CODCOLIGADA ' +
                              '         AND F.IDINDEX = G.IDINDEX ' +
                              '         AND G.CODCOLIGADA = C.CODCOLIGADA ' +
                              '         AND E.CODCOLIGADA = H.CODCOLCFO ' +
                              '         AND E.CODCFO = H.CODCFO ' +
                              '         AND C.CODCOLIGADA=I.CODCOLIGADA ' +
                              '         AND C.IDVEICULO=I.IDVEICULO ' +
                              '         AND I.CODCOLIGADA=J.CODCOLIGADA ' +
                              '         AND I.IDVEICULO=J.IDVEICULO ' +
                              '         AND A.CODCOLCFO = K.CODCOLCFO ' +
                              '         AND A.CODCFO = K.CODCFO ' +
                              '         AND J.CODTRANSPORTADORA = K.CODTRANSPORTADORA ' +
                              '         AND CAST(G.IDPRD2 AS VARCHAR ) + ''-'' + CAST(ROUND(B.VROP1, 2) AS VARCHAR) = B.IDPRD2 ' +
                              '         AND A.IDMOV IN (SELECT IDMOV FROM CRMMOVIMENTOGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFILIAL AND IDCRMANALISEFECHAMENTOPAI = ' + IntToStr(qLiberacaoIDCRMANALISEFECHAMENTOPAI.AsInteger) + ') ' +
                              '         AND C.IDPESAGEM IN (SELECT IDPESAGEM FROM CRMPESAGEMGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFILIAL AND IDCRMANALISEFECHAMENTOPAI = ' + IntToStr(qLiberacaoIDCRMANALISEFECHAMENTOPAI.AsInteger) + ') ' +
                              '         AND A.CODCOLIGADA = :CODCOLIGADA ' +
                              '         AND A.CODFILIAL = :CODFILIAL ' +
                              '         AND A.TIPOMOVIMENTO<>''3'' ' +
                              '         AND C.STATUS <> ''2'' ');

    qRelDemonstrativo.SQL.Add('   AND E.CODCFO = ' + QuotedStr(qLiberacaoCODCFO.AsString));

    if Trim(qLiberacaoCODCPG.AsString) <> '' then
      qRelDemonstrativo.SQL.Add(' AND A.CODCPG = ' + QuotedStr(Trim(qLiberacaoCODCPG.AsString)));

    qRelDemonstrativo.SQL.Add(' GROUP BY A.CODFILIAL, A.CODCOLIGADA, E.CODCFO, E.NOME, D.CODIGOPRD, D.IDPRD, D.DESCRICAO, A.CODCFO, A.CODCOLCFO, A.CODCPG ');

    qRelDemonstrativo.SQL.Add(' UNION ');

    {sqlDetalheCompra}
    qRelDemonstrativo.SQL.Add('  SELECT A.CODFILIAL, ' +
                              '         A.CODCOLIGADA, ' +
                              '         E.CODCFO, ' +
                              '         E.NOME, ' + 
                              '         (SELECT H.CODIGOPRD ' +
                              '          FROM CRMCLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H ' + 
                              '          WHERE F.CODCOLIGADA=G.CODCOLIGADA AND ' +
                              '                F.IDCLIENTEDEPARA=G.IDCLIENTEDEPARA AND ' + 
                              '                G.CODCOLIGADA=H.CODCOLIGADA AND ' +
                              '                G.CODIGOPRDPARA=H.CODIGOPRD AND ' + 
                              '                F.CODCFO=E.CODCFO AND ' +
                              '                G.CODIGOPRDDE=D.CODIGOPRD) AS CODIGOPRD, ' + 
                              '         (SELECT H.IDPRD ' +
                              '          FROM CRMCLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H ' + 
                              '          WHERE F.CODCOLIGADA=G.CODCOLIGADA AND ' +
                              '                F.IDCLIENTEDEPARA=G.IDCLIENTEDEPARA AND ' + 
                              '                G.CODCOLIGADA=H.CODCOLIGADA AND ' +
                              '                G.CODIGOPRDPARA=H.CODIGOPRD AND ' + 
                              '                F.CODCFO=E.CODCFO AND ' +
                              '                G.CODIGOPRDDE=D.CODIGOPRD) AS IDPRD, ' + 
                              '          (SELECT H.DESCRICAO ' +
                              '           FROM CRMCLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H ' + 
                              '           WHERE F.CODCOLIGADA=G.CODCOLIGADA AND ' +
                              '                 F.IDCLIENTEDEPARA=G.IDCLIENTEDEPARA AND ' + 
                              '                 G.CODCOLIGADA=H.CODCOLIGADA AND ' +
                              '                 G.CODIGOPRDPARA=H.CODIGOPRD AND ' + 
                              '                 F.CODCFO=E.CODCFO AND ' +
                              '                 G.CODIGOPRDDE=D.CODIGOPRD) AS DESCRICAO, ' + 
                              '           NULL QTDEPESAGEM , ' +
                              '           NULL VALORPESAGEM, ' +
                              '           NULL QTDECOMNOTA,  ' +
                              '           NULL VALORCOMNOTA , ' +
                              '           CAST(SUM(C.PESOLIQUIDOTOTAL / 1000) AS FLOAT) QTDEPESAGEM_COMPRA , ' +
                              '           CAST(SUM((C.PESOLIQUIDOTOTAL / 1000) * ISNULL(B.PRECOUNITARIO, 0)) AS FLOAT) as VALORPESAGEM_COMPRA, ' +
                              '        NULL QTDEFRETE, ' +
                              '        NULL VALORFRETE, ' +
//                              '        (SELECT CODCPG FROM CRMINDEX WHERE CODCOLCFO = A.CODCOLCFO AND CODCFO = A.CODCFO) CODCPG, ' +
                              '        CAST(A.CODCPG AS VARCHAR(10)) CODCPG, ' +
                              '        MAX(A.OBSERVACAOPRODUTO) OBSERVACAOPRODUTO ' +
                              ' FROM CRMMOVIMENTO A, CRMITMMOVIMENTO B, CRMPESAGEM C, ' +
                              '      TPRD D, FCFO E, CRMCLIENTEDEPARAPRODUTO F ' +
                              ' WHERE    A.CODCOLIGADA = B.CODCOLIGADA ' + 
                              '      AND A.IDMOV = B.IDMOV ' +
                              '      AND B.CODCOLIGADA = C.CODCOLIGADA ' + 
                              '      AND B.IDPESAGEM = C.IDPESAGEM ' +
                              '      AND B.IDPRD = D.IDPRD ' +
                              '      AND B.CODCOLIGADA = D.CODCOLIGADA ' + 
                              '      AND A.CODCFO = E.CODCFO ' +
                              '      AND A.CODCOLCFO = E.CODCOLIGADA ' + 
                              '      AND A.CODCOLIGADA = :CODCOLIGADA ' +
                              '      AND E.CODCOLIGADA = F.CODCOLCFO ' + 
                              '      AND E.CODCFO = F.CODCFO ' +
                              '      AND A.TIPOMOVIMENTO = ''3'' ' +
                              '      AND A.IDMOV IN (SELECT IDMOV FROM CRMMOVIMENTOGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFILIAL AND IDCRMANALISEFECHAMENTOPAI = ' + IntToStr(qLiberacaoIDCRMANALISEFECHAMENTOPAI.AsInteger) + ') ' +
                              '      AND C.STATUS <> ''2'' ' +
                              '      AND A.CODFILIAL = :CODFILIAL ');

    qRelDemonstrativo.SQL.Add('   AND E.CODCFO = ' + QuotedStr(qLiberacaoCODCFO.AsString));

    if Trim(qLiberacaoCODCPG.AsString) <> '' then
      qRelDemonstrativo.SQL.Add(' AND A.CODCPG = ' + QuotedStr(Trim(qLiberacaoCODCPG.AsString)));

    qRelDemonstrativo.SQL.Add(' GROUP BY A.CODFILIAL, A.CODCOLIGADA, E.CODCFO, E.NOME, D.CODIGOPRD, D.IDPRD, D.DESCRICAO, A.CODCFO, A.CODCOLCFO, A.CODCPG ');

    qRelDemonstrativo.SQL.Add(' ) A WHERE 1 = 1 ');

    qRelDemonstrativo.SQL.Add(' GROUP BY A.CODFILIAL, A.CODCOLIGADA, A.CODCFO, A.NOME, A.CODIGOPRD, A.IDPRD, A.DESCRICAO, A.CODCPG ' +
                              ' ORDER BY 1, 3');

    qRelDemonstrativo.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qRelDemonstrativo.ParamByName('CODFILIAL').Value := qLiberacaoCODFILIAL.AsString;
    qRelDemonstrativo.Open;

//    if (qVisaoResumoQTDEFRETE.AsFloat > 0) then
    begin
      qRelDemonstrativoFrete.Close;
      qRelDemonstrativoFrete.SQL.Clear;
      qRelDemonstrativoFrete.SQL.Add(' SELECT A.CODFILIAL, ' +
                                     '        A.CODCOLIGADA, ' +
                                     '        A.CODCFO, ' +
                                     '        A.NOME, ' +
                                     '        A.CODIGOPRD, ' +
                                     '        A.IDPRD, ' +
                                     '        A.DESCRICAO, ' +
                                     '        A.CODCPG, ' +
                                     '        CAST( SUM(ISNULL(A.QTDEPESAGEM, 0)) AS NUMERIC(14,2)) QTDEPESAGEM, ' +
                                     '        CAST( SUM(ISNULL(A.VALORPESAGEM, 0)) AS NUMERIC(14,2)) VALORPESAGEM, ' +
                                     '        CAST( SUM(ISNULL(A.QTDECOMNOTA, 0)) AS NUMERIC(14,2)) QTDECOMNOTA, ' +
                                     '        CAST( SUM(ISNULL(A.VALORCOMNOTA, 0)) AS NUMERIC(14,2)) VALORCOMNOTA, ' +
                                     '        CAST( SUM(ISNULL(A.QTDEPESAGEM_COMPRA, 0)) AS NUMERIC(14,2)) QTDEPESAGEM_COMPRA, ' +
                                     '        CAST( SUM(ISNULL(A.VALORPESAGEM_COMPRA, 0)) AS NUMERIC(14,2)) VALORPESAGEM_COMPRA, ' +
                                     '        CAST( SUM(ISNULL(A.QTDEFRETE, 0)) AS NUMERIC(14,2)) QTDEFRETE, ' +
                                     '        CAST( SUM(ISNULL(A.VALORFRETE, 0)) AS NUMERIC(14,2)) VALORFRETE, ' +
                                     '        CAST( SUM(ISNULL(A.QTDEPESAGEM, 0)) - SUM(ISNULL(A.QTDECOMNOTA, 0)) AS NUMERIC(14,2)) QTDEDIFERENCA, ' +
                                     '        CAST( SUM(ISNULL(A.VALORPESAGEM, 0)) - SUM(ISNULL(A.VALORCOMNOTA, 0)) AS NUMERIC(14,2)) VALORDIFERENCA ' +
                                     ' FROM ( ');

      {sqlDetalheFrete}
      qRelDemonstrativoFrete.SQL.Add('  SELECT A.CODFILIAL, ' +
                                     '         A.CODCOLIGADA, ' +
                                     '         E.CODCFO, ' +
                                     '         E.NOME, ' +
                                     '         D.CODIGOPRD, ' +
                                     '         D.IDPRD, ' +
                                     '         D.DESCRICAO, ' +
                                     '         NULL QTDEPESAGEM , ' +
                                     '         NULL as VALORPESAGEM, ' +
                                     '         NULL QTDECOMNOTA, ' +
                                     '         NULL VALORCOMNOTA, ' +
                                     '         NULL QTDEPESAGEM_COMPRA, ' +
                                     '         NULL VALORPESAGEM_COMPRA, ' +
                                     '         CAST (SUM(C.PESOLIQUIDOTOTAL/1000)AS FLOAT) AS QTDEFRETE, ' +
                                     '         CAST (SUM(CASE WHEN I.IDTIPOVEICULO=''1'' THEN ((C.PESOLIQUIDOTOTAL/1000)* ISNULL(G.VRFRETE,0)) ELSE ' +
                                     '                    CASE WHEN I.IDTIPOVEICULO=''3'' THEN ((C.PESOLIQUIDOTOTAL/1000)* ISNULL(G.VRFRETE2,0)) ELSE 0 END END )AS FLOAT) AS VALORFRETE, ' +
                                     '         (SELECT CODCPG FROM CRMINDEX WHERE CODCOLCFO = A.CODCOLCFO AND CODCFO = A.CODCFO) CODCPG ' +
                                     '  FROM CRMMOVIMENTO A, CRMITMMOVIMENTO B, CRMPESAGEM C, TPRD D, ' +
                                     '        FCFO E, CRMINDEX F , CRMITMINDEX G, CRMCLIENTEDEPARAPRODUTO H ,  CRMVEICULO I, CRMVEICULOTRANSPORTADORA J, CRMCALCFRETE K ' +
                                     '  WHERE  A.CODCOLIGADA = B.CODCOLIGADA ' +
                                     '         AND A.IDMOV = B.IDMOV ' +
                                     '         AND B.CODCOLIGADA = C.CODCOLIGADA ' +
                                     '         AND B.IDPESAGEM = C.IDPESAGEM ' +
                                     '         AND B.IDPRD = D.IDPRD ' +
                                     '         AND B.CODCOLIGADA = D.CODCOLIGADA ' +
                                     '         AND A.CODCFO = E.CODCFO ' +
                                     '         AND A.CODCOLCFO = E.CODCOLIGADA ' +
                                     '         AND A.CODCFO = F.CODCFO ' +
                                     '         AND A.CODCOLIGADA = F.CODCOLIGADA ' +
                                     '         AND F.CODCOLIGADA = G.CODCOLIGADA ' +
                                     '         AND F.IDINDEX = G.IDINDEX ' +
                                     '         AND G.CODCOLIGADA = C.CODCOLIGADA ' + 
                                     '         AND E.CODCOLIGADA = H.CODCOLCFO ' +
                                     '         AND E.CODCFO = H.CODCFO ' + 
                                     '         AND C.CODCOLIGADA=I.CODCOLIGADA ' +
                                     '         AND C.IDVEICULO=I.IDVEICULO ' + 
                                     '         AND I.CODCOLIGADA=J.CODCOLIGADA ' +
                                     '         AND I.IDVEICULO=J.IDVEICULO ' +
                                     '         AND A.CODCOLCFO = K.CODCOLCFO ' +
                                     '         AND A.CODCFO = K.CODCFO ' +
                                     '         AND J.CODTRANSPORTADORA = K.CODTRANSPORTADORA ' +
                                     '         AND CAST(G.IDPRD2 AS VARCHAR ) + ''-'' + CAST(ROUND(B.VROP1, 2) AS VARCHAR) = B.IDPRD2 ' +
                                     '         AND A.IDMOV IN (SELECT IDMOV FROM CRMMOVIMENTOGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFILIAL AND IDCRMANALISEFECHAMENTOPAI = ' + IntToStr(qLiberacaoIDCRMANALISEFECHAMENTOPAI.AsInteger) + ') ' +
                                     '         AND C.IDPESAGEM IN (SELECT IDPESAGEM FROM CRMPESAGEMGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFILIAL AND IDCRMANALISEFECHAMENTOPAI = ' + IntToStr(qLiberacaoIDCRMANALISEFECHAMENTOPAI.AsInteger) + ') ' +
                                     '         AND A.CODCOLIGADA = :CODCOLIGADA ' +
                                     '         AND A.CODFILIAL = :CODFILIAL ' +
                                     '         AND A.TIPOMOVIMENTO<>''3'' ' +
                                     '         AND C.STATUS <> ''2'' ');

      qRelDemonstrativoFrete.SQL.Add('   AND E.CODCFO = ' + QuotedStr(qLiberacaoCODCFO.AsString));

      qRelDemonstrativoFrete.SQL.Add(' GROUP BY A.CODFILIAL, A.CODCOLIGADA, E.CODCFO, E.NOME, D.CODIGOPRD, D.IDPRD, D.DESCRICAO, A.CODCFO, A.CODCOLCFO ');

      qRelDemonstrativoFrete.SQL.Add(' ) A WHERE 1 = 1 ');

      qRelDemonstrativoFrete.SQL.Add(' GROUP BY A.CODFILIAL, A.CODCOLIGADA, A.CODCFO, A.NOME, A.CODIGOPRD, A.IDPRD, A.DESCRICAO, A.CODCPG ' +
                                     ' ORDER BY 1, 3');

      qRelDemonstrativoFrete.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
      qRelDemonstrativoFrete.ParamByName('CODFILIAL').Value := qLiberacaoCODFILIAL.AsInteger;
      qRelDemonstrativoFrete.Open;
    end;

//    if (qVisaoResumoQTDEPESAGEM_COMPRA.AsFloat > 0) then
    begin
      qRelDemonstrativoCompra.Close;
      qRelDemonstrativoCompra.SQL.Clear;
      qRelDemonstrativoCompra.SQL.Add(' SELECT A.CODFILIAL, ' +
                                      '        A.CODCOLIGADA, ' +
                                      '        A.CODCFO, ' +
                                      '        A.NOME, ' +
                                      '        A.CODIGOPRD, ' +
                                      '        A.IDPRD, ' +
                                      '        CASE A.IDPRD WHEN 271 THEN ''ARGILA 1B2A'' ELSE A.DESCRICAO END AS DESCRICAO, ' +
                                      '        A.CODCPG, ' +
                                      '        CAST( SUM(ISNULL(A.QTDEPESAGEM, 0)) AS NUMERIC(14,2)) QTDEPESAGEM, ' +
                                      '        CAST( SUM(ISNULL(A.VALORPESAGEM, 0)) AS NUMERIC(14,2)) VALORPESAGEM, ' +
                                      '        CAST( SUM(ISNULL(A.QTDECOMNOTA, 0)) AS NUMERIC(14,2)) QTDECOMNOTA, ' +
                                      '        CAST( SUM(ISNULL(A.VALORCOMNOTA, 0)) AS NUMERIC(14,2)) VALORCOMNOTA, ' +
                                      '        CAST( SUM(ISNULL(A.QTDEPESAGEM_COMPRA, 0)) AS NUMERIC(14,2)) QTDEPESAGEM_COMPRA, ' +
                                      '        CAST( SUM(ISNULL(A.VALORPESAGEM_COMPRA, 0)) AS NUMERIC(14,2)) VALORPESAGEM_COMPRA, ' +
                                      '        CAST( SUM(ISNULL(A.QTDEFRETE, 0)) AS NUMERIC(14,2)) QTDEFRETE, ' +
                                      '        CAST( SUM(ISNULL(A.VALORFRETE, 0)) AS NUMERIC(14,2)) VALORFRETE, ' +
                                      '        CAST( SUM(ISNULL(A.QTDEPESAGEM, 0)) - SUM(ISNULL(A.QTDECOMNOTA, 0)) AS NUMERIC(14,2)) QTDEDIFERENCA, ' +
                                      '        CAST( SUM(ISNULL(A.VALORPESAGEM, 0)) - SUM(ISNULL(A.VALORCOMNOTA, 0)) AS NUMERIC(14,2)) VALORDIFERENCA ' +
                                      ' FROM ( ');

      {sqlDetalheCompra}
      qRelDemonstrativoCompra.SQL.Add('  SELECT A.CODFILIAL, ' +
                                      '         A.CODCOLIGADA, ' +
                                      '         E.CODCFO, ' +
                                      '         E.NOME, ' +
                                      '         (SELECT H.CODIGOPRD ' + 
                                      '          FROM CRMCLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H ' +
                                      '          WHERE F.CODCOLIGADA=G.CODCOLIGADA AND ' + 
                                      '                F.IDCLIENTEDEPARA=G.IDCLIENTEDEPARA AND ' +
                                      '                G.CODCOLIGADA=H.CODCOLIGADA AND ' + 
                                      '                G.CODIGOPRDPARA=H.CODIGOPRD AND ' +
                                      '                F.CODCFO=E.CODCFO AND ' + 
                                      '                G.CODIGOPRDDE=D.CODIGOPRD) AS CODIGOPRD, ' +
                                      '         (SELECT H.IDPRD ' + 
                                      '          FROM CRMCLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H ' +
                                      '          WHERE F.CODCOLIGADA=G.CODCOLIGADA AND ' + 
                                      '                F.IDCLIENTEDEPARA=G.IDCLIENTEDEPARA AND ' +
                                      '                G.CODCOLIGADA=H.CODCOLIGADA AND ' + 
                                      '                G.CODIGOPRDPARA=H.CODIGOPRD AND ' +
                                      '                F.CODCFO=E.CODCFO AND ' + 
                                      '                G.CODIGOPRDDE=D.CODIGOPRD) AS IDPRD, ' +
                                      '          (SELECT H.DESCRICAO ' +
                                      '           FROM CRMCLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H ' +
                                      '           WHERE F.CODCOLIGADA=G.CODCOLIGADA AND ' + 
                                      '                 F.IDCLIENTEDEPARA=G.IDCLIENTEDEPARA AND ' +
                                      '                 G.CODCOLIGADA=H.CODCOLIGADA AND ' + 
                                      '                 G.CODIGOPRDPARA=H.CODIGOPRD AND ' +
                                      '                 F.CODCFO=E.CODCFO AND ' + 
                                      '                 G.CODIGOPRDDE=D.CODIGOPRD) AS DESCRICAO, ' +
                                      '           NULL QTDEPESAGEM , ' + 
                                      '           NULL VALORPESAGEM, ' +
                                      '           NULL QTDECOMNOTA,  ' +
                                      '           NULL VALORCOMNOTA , ' +
                                      '           CAST(SUM(C.PESOLIQUIDOTOTAL / 1000) AS FLOAT) QTDEPESAGEM_COMPRA , ' +
                                      '           CAST(SUM((C.PESOLIQUIDOTOTAL / 1000) * ISNULL(B.PRECOUNITARIO, 0)) AS FLOAT) as VALORPESAGEM_COMPRA, ' +
                                      '        NULL QTDEFRETE, ' +
                                      '        NULL VALORFRETE, ' +
                                      '        (SELECT CODCPG FROM CRMINDEX WHERE CODCOLCFO = A.CODCOLCFO AND CODCFO = A.CODCFO) CODCPG ' +
                                      ' FROM CRMMOVIMENTO A, CRMITMMOVIMENTO B, CRMPESAGEM C, ' +
                                      '      TPRD D, FCFO E, CRMCLIENTEDEPARAPRODUTO F ' +
                                      ' WHERE    A.CODCOLIGADA = B.CODCOLIGADA ' + 
                                      '      AND A.IDMOV = B.IDMOV ' +
                                      '      AND B.CODCOLIGADA = C.CODCOLIGADA ' +
                                      '      AND B.IDPESAGEM = C.IDPESAGEM ' +
                                      '      AND B.IDPRD = D.IDPRD ' +
                                      '      AND B.CODCOLIGADA = D.CODCOLIGADA ' + 
                                      '      AND A.CODCFO = E.CODCFO ' +
                                      '      AND A.CODCOLCFO = E.CODCOLIGADA ' +
                                      '      AND A.CODCOLIGADA = :CODCOLIGADA ' + 
                                      '      AND E.CODCOLIGADA = F.CODCOLCFO ' +
                                      '      AND E.CODCFO = F.CODCFO ' +
                                      '      AND A.TIPOMOVIMENTO = ''3'' ' +
                                      '      AND A.IDMOV IN (SELECT IDMOV FROM CRMMOVIMENTOGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFILIAL AND IDCRMANALISEFECHAMENTOPAI = ' + IntToStr(qLiberacaoIDCRMANALISEFECHAMENTOPAI.AsInteger) + ') ' +
                                      '      AND C.STATUS <> ''2'' ' +
                                      '      AND A.CODFILIAL = :CODFILIAL ');

      qRelDemonstrativoCompra.SQL.Add('   AND A.CODCFO = ' + QuotedStr(qLiberacaoCODCFO.AsString));

      qRelDemonstrativoCompra.SQL.Add(' GROUP BY A.CODFILIAL, A.CODCOLIGADA, E.CODCFO, E.NOME, D.CODIGOPRD, D.IDPRD, D.DESCRICAO, A.CODCFO, A.CODCOLCFO ');

      qRelDemonstrativoCompra.SQL.Add(' ) A WHERE 1 = 1 ');

      qRelDemonstrativoCompra.SQL.Add(' GROUP BY A.CODFILIAL, A.CODCOLIGADA, A.CODCFO, A.NOME, A.CODIGOPRD, A.IDPRD, A.DESCRICAO, A.CODCPG ' +
                                      ' ORDER BY 1, 3');

      qRelDemonstrativoCompra.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
      qRelDemonstrativoCompra.ParamByName('CODFILIAL').Value := qLiberacaoCODFILIAL.AsInteger;
//      qRelDemonstrativoCompra.SQL.SaveToFile('C:\SQL.txt');
      qRelDemonstrativoCompra.Open;
    end;

//    if (qVisaoResumoQTDEFRETE.AsFloat = 0) and (qVisaoResumoQTDEPESAGEM_COMPRA.AsFloat = 0) then
//      ppSubReport1.Visible := False
//    else
      ppSubReport1.Visible := True;

    if qRelDemonstrativo.IsEmpty then
      Application.MessageBox('Não existe dados para exibição!', 'CRMi', MB_ICONWARNING)
    else
      pprRelDemonstrativo.Print;
  end;
end;

procedure TfLiberacaoGerencial.dbgLiberacaoTitleClick(Column: TColumn);
var I,IdColuna : integer;
begin
   IdColuna := Column.Index;
   cOrdem := Column.FieldName;

   if cOrdem = 'CODCOLIGADA' then
     cOrdem := 'A.CODCOLIGADA'
   else if cOrdem = 'DESCRICAO' then
     cOrdem := 'C.DESCRICAO'
   else if cOrdem = 'CODFILIAL' then
     cOrdem := 'C.CODFILIAL';

  with dmGerencial do
  begin
    qLiberacao.Close;
    qLiberacao.SQL.Clear;

    if Trim(DM.qParTotal.FieldByName('ALIASGERENCIAL').AsString) <> '' then
      qLiberacao.SQL.Add(StringReplace(StringReplace(sqlLiberacao,'FCFO', DM.qParTotal.FieldByName('ALIASGERENCIAL').AsString + '..FCFO', [rfReplaceAll]),'FTB1', DM.qParTotal.FieldByName('ALIASGERENCIAL').AsString + '..FTB1', [rfReplaceAll]))
    else
      qLiberacao.SQL.Add(sqlLiberacao);

    if cbLiberado.ItemIndex = 1 then
      qLiberacao.SQL.Add(' AND A.IDLAN IS NULL ')
    else if cbLiberado.ItemIndex = 2 then
      qLiberacao.SQL.Add(' AND A.IDLAN IS NOT NULL ');

    if cbTipo.ItemIndex = 0 then
      qLiberacao.SQL.Add(' AND A.TIPO = ''1'' ')
    else if cbTipo.ItemIndex = 1 then
      qLiberacao.SQL.Add(' AND A.TIPO = ''3'' ')
    else if cbTipo.ItemIndex = 2 then
      qLiberacao.SQL.Add(' AND A.TIPO = ''4'' ')
    else if cbTipo.ItemIndex = 3 then
      qLiberacao.SQL.Add(' AND A.TIPO = ''2'' ');

    if (dtInicio.Date <> 0) and (dtFim.Date <> 0) then
      qLiberacao.SQL.Add(' AND A.DATAVENCIMENTO BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtFim.Date)))
    else if (dtInicio.Date <> 0) and (dtFim.Date = 0) then
      qLiberacao.SQL.Add(' AND A.DATAVENCIMENTO >= ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtInicio.Date)))
    else if (dtInicio.Date = 0) and (dtFim.Date <> 0) then
      qLiberacao.SQL.Add(' AND A.DATAVENCIMENTO <= ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtFim.Date)));

    if Trim(edtCliente.Text) <> '' then
      qLiberacao.SQL.Add(' AND B.NOME LIKE ' + QuotedStr(edtCliente.Text) + ' ');

    qLiberacao.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  end;

   if flag = 1 then
   begin
      dmGerencial.qLiberacao.SQL.Add( ' ORDER BY ' + cOrdem );
      flag := 0;
   end
   else
   if flag = 0 then
   begin
     dmGerencial.qLiberacao.SQL.Add( ' ORDER BY ' + cOrdem + ' DESC');
     flag := 1;
   end;

   dmGerencial.qLiberacao.Open;

   For i := 0 to dbgLiberacao.Columns.Count -1 do
     dbgLiberacao.Columns[i].Title.Font.Color := clNavy;

   dbgLiberacao.Columns[IdColuna].Title.Font.Color := clRed;

   SalvaGridj ( dbgLiberacao, True, flag );
end;

end.
