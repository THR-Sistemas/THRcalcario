unit uCadastroTabelaPreco;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Mask, DBCtrls, Buttons,
  ExtCtrls, DBCtrlsEh, DBLookupEh, ToolEdit, DBGridEh,
  JvExControls, JvComponent, JvSpeedButton, JvDBLookup, JvExMask,
  JvToolEdit, JvDBControls, AdvGlowButton, AdvToolBar, cxGraphics,
  cxLookAndFeels, cxLookAndFeelPainters, Menus, cxButtons, GridsEh,
  ComCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue;

type
  TfCadastroTabelaPreco = class(TForm)
    pCheque: TPanel;
    Panel2: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    sbPrimeiro: TAdvToolBarButton;
    sbAnterior: TAdvToolBarButton;
    sbProximo: TAdvToolBarButton;
    sbUltimo: TAdvToolBarButton;
    AdvToolBar2: TAdvToolBar;
    btNovo: TAdvGlowButton;
    btSalvar: TAdvGlowButton;
    btok: TAdvGlowButton;
    btCancelar: TAdvGlowButton;
    btSair: TAdvGlowButton;
    PageControl1: TPageControl;
    tsIndent: TTabSheet;
    Label1: TLabel;
    Panel1: TPanel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    DBText1: TDBText;
    DBText2: TDBText;
    DBText3: TDBText;
    DBText4: TDBText;
    pGrid: TPanel;
    dbgGrid: TDBGridEh;
    AdvDockPanel2: TAdvDockPanel;
    AdvToolBar4: TAdvToolBar;
    AdvGlowButton1: TAdvGlowButton;
    AdvGlowButton2: TAdvGlowButton;
    AdvGlowButton3: TAdvGlowButton;
    AdvGlowButton4: TAdvGlowButton;
    AdvGlowButton5: TAdvGlowButton;
    Panel3: TPanel;
    Label4: TLabel;
    Label18: TLabel;
    lcbProduto: TJvDBLookupCombo;
    lcbNomeProduto: TJvDBLookupCombo;
    lcbNomeIndice: TJvDBLookupCombo;
    lcbIndice: TJvDBLookupCombo;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    lcbCliente: TJvDBLookupCombo;
    lcbNomeCliente: TJvDBLookupCombo;
    dbVrUnit: TDBEdit;
    Label2: TLabel;
    dbVrFrete: TDBEdit;
    Label3: TLabel;
    Label5: TLabel;
    dbPercentual: TDBEdit;
    Label6: TLabel;
    dbCoeficiente: TDBEdit;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    lcbFCXA: TJvDBLookupCombo;
    lcbFCXA2: TJvDBLookupCombo;
    Label10: TLabel;
    lcbGCCUSTO: TJvDBLookupCombo;
    lcbGCCUSTO2: TJvDBLookupCombo;
    Label11: TLabel;
    lcbTCPG: TJvDBLookupCombo;
    lcbTCPG2: TJvDBLookupCombo;
    Label12: TLabel;
    DBEdit3: TDBEdit;
    Label17: TLabel;
    DBEdit4: TDBEdit;
    Label19: TLabel;
    JvDBLookupCombo1: TJvDBLookupCombo;
    JvDBLookupCombo2: TJvDBLookupCombo;
    procedure btNovoClick(Sender: TObject);
    procedure btSalvarClick(Sender: TObject);
    procedure btCancelarClick(Sender: TObject);
    procedure btSairClick(Sender: TObject);
    procedure sbPrimeiroClick(Sender: TObject);
    procedure sbAnteriorClick(Sender: TObject);
    procedure sbProximoClick(Sender: TObject);
    procedure sbUltimoClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btOKClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure VerificaCampos(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbIdentificadorChange(Sender: TObject);
    procedure dbIdentificadorMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure lcbCodBemMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure dbDataMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure adAlterarClick(Sender: TObject);
    procedure lcbClienteEnter(Sender: TObject);
    procedure lcbNomeClienteEnter(Sender: TObject);
    procedure lcbClienteChange(Sender: TObject);
    procedure lcbNomeClienteChange(Sender: TObject);
    procedure lcbProdutoEnter(Sender: TObject);
    procedure lcbNomeProdutoEnter(Sender: TObject);
    procedure AdvGlowButton1Click(Sender: TObject);
    procedure AdvGlowButton5Click(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure AdvGlowButton3Click(Sender: TObject);
    procedure AdvGlowButton4Click(Sender: TObject);
    procedure dbgGridDblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure lcbFCXAEnter(Sender: TObject);
    procedure lcbFCXA2Enter(Sender: TObject);
    procedure lcbGCCUSTOEnter(Sender: TObject);
    procedure lcbGCCUSTO2Enter(Sender: TObject);
    procedure lcbTCPGEnter(Sender: TObject);
    procedure lcbTCPG2Enter(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fCadastroTabelaPreco: TfCadastroTabelaPreco;
  Erro : string;

implementation

uses uDM, udmTabelaPreco, uMain, uFuncCustom, uVisaoTabelaPreco,
  uConfiguraColuna;

{$R *.dfm}

procedure TfCadastroTabelaPreco.btNovoClick(Sender: TObject);
begin
  if dmTabelaPreco.qCadastro.State in [dsEdit, dsInsert] then
  begin
    IF fMain.A020802.Enabled then
    begin
      if (Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
      begin
        btSalvarClick( sender );
        dmTabelaPreco.qCadastro.Append;
      end
      else
      begin
        dmTabelaPreco.qCadastro.Cancel;
        dmTabelaPreco.qCadastro.Append;
      end;
    end
    else
    begin
      dmTabelaPreco.qCadastro.Cancel;
      dmTabelaPreco.qCadastro.Append;
    end;
  end
  else
  begin
      dmTabelaPreco.qCadastro.Append;
  end;

end;

procedure TfCadastroTabelaPreco.btSalvarClick(Sender: TObject);
var campo : string;
begin

  Erro := '';
  VerificaCampos( sender );

  if (Erro = '') and (dmTabelaPreco.qCadastro.State in [dsEdit, dsInsert]) then
  begin

    dmTabelaPreco.qCadastroCODCOLIGADA.Value := fMain.Empresa;

    if dmTabelaPreco.qCadastro.State in [dsInsert] then
    begin
       dmTabelaPreco.qCadastroIDINDEX.Value := valorAutomatico('IDINDEX', 'C');
    end;

    campo := IntToStr( dmTabelaPreco.qCadastroIDINDEX.Value );

    fMain.MudaFonteTiraGrifado( dmTabelaPreco.qCadastro, Self );

    dmTabelaPreco.qCadastro.Post;

    IF FormAtivo(fVisaoTabelaPreco) then
       fVisaoTabelaPreco.sbAtualizarClick( sender );

    dmTabelaPreco.qVisao.Locate('IDINDEX', campo, [loCaseInsensitive, loPartialKey]);
  end;
end;

procedure TfCadastroTabelaPreco.btCancelarClick(Sender: TObject);
begin
  if dmTabelaPreco.qCadastro.State in [dsEdit, dsInsert] then
  begin
    if (Application.MessageBox('Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
    begin
      fMain.MudaFonteTiraGrifado( dmTabelaPreco.qCadastro, Self );
      dmTabelaPreco.qCadastro.Cancel;
    end;
  end;

end;

procedure TfCadastroTabelaPreco.btSairClick(Sender: TObject);
var botao : integer;
begin
  if dmTabelaPreco.qCadastro.State in [dsEdit, dsInsert] then
  begin
    if fMain.A020802.Enabled = true then
    begin
      botao := Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO);
      if botao = 6 then
      begin
        btSalvarClick( sender );
        if Erro = '' then
           Self.close;
      end

      else
      if botao = 7 then
      begin
        dmTabelaPreco.qCadastro.Cancel;
        Self.Close;
      end;
    end
    else
    begin
      dmTabelaPreco.qCadastro.Cancel;
      Self.Close;
    end
  end
  else
  begin
    dmTabelaPreco.qCadastro.Cancel;
    Self.Close;
  end;

end;

procedure TfCadastroTabelaPreco.sbPrimeiroClick(Sender: TObject);
begin
  Erro := '';

  if dmTabelaPreco.qCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020802.Enabled = true then
      begin
        if (Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmTabelaPreco.qVisao.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmTabelaPreco.qCadastro, Self );
          dmTabelaPreco.qCadastro.Cancel;
          dmTabelaPreco.qVisao.First;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmTabelaPreco.qCadastro, Self );
         dmTabelaPreco.qCadastro.Cancel;
         dmTabelaPreco.qVisao.First;
      end;
    end;
  end
  else
  begin
    dmTabelaPreco.qVisao.First;
  end;
end;

procedure TfCadastroTabelaPreco.sbAnteriorClick(Sender: TObject);
begin
  Erro := '';

  if dmTabelaPreco.qCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020802.Enabled = true then
      begin
        if (Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmTabelaPreco.qVisao.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmTabelaPreco.qCadastro, Self );
          dmTabelaPreco.qCadastro.Cancel;
          dmTabelaPreco.qVisao.Prior;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmTabelaPreco.qCadastro, Self );
         dmTabelaPreco.qCadastro.Cancel;
         dmTabelaPreco.qVisao.Prior;
      end;
    end;
  end
  else
  begin
    dmTabelaPreco.qVisao.Prior;
  end;
end;

procedure TfCadastroTabelaPreco.sbProximoClick(Sender: TObject);
begin
  Erro := '';

  if dmTabelaPreco.qCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020802.Enabled = true then
      begin
        if (Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmTabelaPreco.qVisao.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmTabelaPreco.qCadastro, Self );
          dmTabelaPreco.qCadastro.Cancel;
          dmTabelaPreco.qVisao.Next;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmTabelaPreco.qCadastro, Self );
         dmTabelaPreco.qCadastro.Cancel;
         dmTabelaPreco.qVisao.Next;
      end;
    end;
  end
  else
  begin
    dmTabelaPreco.qVisao.Next;
  end;
end;

procedure TfCadastroTabelaPreco.sbUltimoClick(Sender: TObject);
begin
  Erro := '';

  if dmTabelaPreco.qCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020802.Enabled = true then
      begin
        if (Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmTabelaPreco.qVisao.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmTabelaPreco.qCadastro, Self );
          dmTabelaPreco.qCadastro.Cancel;
          dmTabelaPreco.qVisao.Last;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmTabelaPreco.qCadastro, Self );
         dmTabelaPreco.qCadastro.Cancel;
         dmTabelaPreco.qVisao.Last;
      end;
    end;
  end
  else
  begin
    dmTabelaPreco.qVisao.Last;
  end;
end;

procedure TfCadastroTabelaPreco.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu( fCadastroTabelaPreco );
  fCadastroTabelaPreco := nil;
  Action := caFree;
end;

procedure TfCadastroTabelaPreco.btOKClick(Sender: TObject);
begin
  btSairClick( sender );
end;

procedure TfCadastroTabelaPreco.FormShow(Sender: TObject);
begin
  DM.qParTotal.Close;
  DM.qParTotal.Params[0].Value := fMain.Empresa;
  DM.qParTotal.Open;

  with dmTabelaPreco do
  begin
    qFCXA.Close;
    qFCXA.Params[0].Value := fMain.Empresa;

    if DM.qParTotal.FieldByName('ALIASGERENCIAL').AsString <> '' then
      qFCXA.Open;

    qGCCUSTO.Close;
    qGCCUSTO.Params[0].Value := fMain.Empresa;

    if DM.qParTotal.FieldByName('ALIASGERENCIAL').AsString <> '' then
      qGCCUSTO.Open;

    qTCPG.Close;
    qTCPG.Params[0].Value := fMain.Empresa;
    qTCPG.Open;
  end;

   if fMain.A020801.Enabled = false then
      btNovo.Enabled := false;

   if fMain.A020802.Enabled = false then
      btSalvar.Enabled := false;

   DM.qParTotal.Close;
   DM.qParTotal.Params[0].Value := fMain.Empresa;
   DM.qParTotal.Open;

   dmTabelaPreco.qCliente.Close;
   dmTabelaPreco.qCliente.Params[0].Value := fMain.Empresa;
   dmTabelaPreco.qCliente.Open;

   CarregaGrid( dbgGrid );
end;

procedure TfCadastroTabelaPreco.VerificaCampos(Sender: TObject);
begin
  IF lcbCliente.Text     = '' then Erro := Erro + 'Nome' + Chr(10);
  if dbPercentual.Text   = '' then Erro := Erro + 'Percentual do Cliente' + Chr(10);

  If Erro <> '' Then
  Begin
     MessageDlg('Aviso: O(s) seguinte(s) campo(s) não pode(m) ficar em branco:' + Chr(10) + Chr(10) + Erro, mtInformation,[mbOk], 1);
     lcbCliente.SetFocus;
  end;
end;

procedure TfCadastroTabelaPreco.FormKeyPress(Sender: TObject; var Key: Char);
begin
   fmain.flag_comp := false;
   fmain.flag_comp_enter := false;

   AchaComponente( Self );

  //Move para o próximo campo no formulário se a função 'Enter como Tab' estiver
  //setada como true no banco, por consequencia no menu
  if (Key = #13) and ( DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1 ) and
  (not fmain.flag_comp_enter) then
  begin
    Key := #0;
    Perform(Wm_NextDlgCtl,0,0);
  end;

  if (key = #27) and not ( fmain.flag_comp ) then
     btSairClick( sender );
end;

procedure TfCadastroTabelaPreco.dbIdentificadorChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmTabelaPreco.qCadastro, Self );
end;

procedure TfCadastroTabelaPreco.dbIdentificadorMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
 NomeCampoForm(Self, dmTabelaPreco.qCadastro, TDBEdit(Sender).Name, TDBEdit(Sender).Hint);
end;

procedure TfCadastroTabelaPreco.lcbCodBemMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  NomeCampoForm(Self, dmTabelaPreco.qCadastro, TJvDBLookupCombo(Sender).Name, TJvDBLookupCombo(Sender).Hint);
end;

procedure TfCadastroTabelaPreco.dbDataMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  NomeCampoForm(Self, dmTabelaPreco.qCadastro, TJvDBDateEdit(Sender).Name, TJvDBDateEdit(Sender).Hint);
end;

procedure TfCadastroTabelaPreco.adAlterarClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtual := dbgGrid;
  fConfiguraColuna.ShowModal;
end;

procedure TfCadastroTabelaPreco.lcbClienteEnter(Sender: TObject);
begin
   dmTabelaPreco.qCliente.Close;
   dmTabelaPreco.qCliente.Params[0].Value := fMain.Empresa;
   dmTabelaPreco.qCliente.SQL[10]  := 'ORDER BY CODCFO';
   dmTabelaPreco.qCliente.Open;
end;

procedure TfCadastroTabelaPreco.lcbNomeClienteEnter(Sender: TObject);
begin
   dmTabelaPreco.qCliente.Close;
   dmTabelaPreco.qCliente.Params[0].Value := fMain.Empresa;
   dmTabelaPreco.qCliente.SQL[10]  := 'ORDER BY NOME';
   dmTabelaPreco.qCliente.Open;
end;

procedure TfCadastroTabelaPreco.lcbClienteChange(Sender: TObject);
begin
  dmTabelaPreco.qCadastroCODCOLCFO.AsInteger := dmTabelaPreco.qClienteCODCOLIGADA.AsInteger;
end;

procedure TfCadastroTabelaPreco.lcbNomeClienteChange(Sender: TObject);
begin
  dmTabelaPreco.qCadastroCODCOLCFO.AsInteger := dmTabelaPreco.qClienteCODCOLIGADA.AsInteger;
end;

procedure TfCadastroTabelaPreco.lcbProdutoEnter(Sender: TObject);
begin
  dmTabelaPreco.qProduto.Close;
  dmTabelaPreco.qProduto.Params[0].Value := fMain.Empresa;
  dmTabelaPreco.qProduto.Params[1].Value := lcbCliente.KeyValue;
  dmTabelaPreco.qProduto.SQL[18] := 'ORDER BY CODIGOPRD';
  dmTabelaPreco.qProduto.Open;
end;

procedure TfCadastroTabelaPreco.lcbNomeProdutoEnter(Sender: TObject);
begin
  dmTabelaPreco.qProduto.Close;
  dmTabelaPreco.qProduto.Params[0].Value := fMain.Empresa;
  dmTabelaPreco.qProduto.Params[1].Value := lcbCliente.KeyValue;
  dmTabelaPreco.qProduto.SQL[18] := 'ORDER BY NOMEFANTASIA';
  dmTabelaPreco.qProduto.Open;
end;

procedure TfCadastroTabelaPreco.AdvGlowButton1Click(Sender: TObject);
begin
  dmTabelaPreco.qIndice.Close;
  dmTabelaPreco.qIndice.Params[0].Value := fMain.Empresa;
  dmTabelaPreco.qIndice.Open;

  dmTabelaPreco.qProduto.Close;
  dmTabelaPreco.qProduto.Params[0].Value := fMain.Empresa;
  dmTabelaPreco.qProduto.Params[1].Value := lcbCliente.KeyValue;
  dmTabelaPreco.qProduto.Open;

  dmTabelaPreco.qCadastroItem.Append;

  Panel3.Visible := TRUE;

  dbgGrid.Enabled := FALSE;

  AdvDockPanel2.Enabled := FALSE;

  Panel2.Enabled := FALSE;

end;

procedure TfCadastroTabelaPreco.AdvGlowButton5Click(Sender: TObject);
begin
  dmTabelaPreco.qIndice.Close;
  dmTabelaPreco.qIndice.Params[0].Value := fMain.Empresa;
  dmTabelaPreco.qIndice.Open;

  dmTabelaPreco.qProduto.Close;
  dmTabelaPreco.qProduto.Params[0].Value := fMain.Empresa;
  dmTabelaPreco.qProduto.Params[1].Value := lcbCliente.KeyValue;  
  dmTabelaPreco.qProduto.Open;

  Panel3.Visible := TRUE;

  dbgGrid.Enabled := FALSE;

  AdvDockPanel2.Enabled := FALSE;

  Panel2.Enabled := FALSE;  
end;

procedure TfCadastroTabelaPreco.cxButton2Click(Sender: TObject);
begin
  IF ( dmTabelaPreco.qCadastroItem.State IN [dsEdit,dsInsert] ) then
  begin
    if ( Application.MessageBox( 'Aviso: Deseja Cancelar as Alterações?', 'CRMi' , MB_YESNO or MB_ICONQUESTION ) = mrYes ) then
    begin
      dmTabelaPreco.qCadastroItem.Cancel;

      Panel3.Visible := FALSE;

      dbgGrid.Enabled := TRUE;

      AdvDockPanel2.Enabled := TRUE;

      Panel2.Enabled := TRUE;

    end;
  end
  else
  begin
    Panel3.Visible := FALSE;

    dbgGrid.Enabled := TRUE;

    AdvDockPanel2.Enabled := TRUE;

    Panel2.Enabled := TRUE;
  end;
end;

procedure TfCadastroTabelaPreco.cxButton1Click(Sender: TObject);
begin
  IF ( dmTabelaPreco.qCadastroItem.State IN [dsEdit,dsInsert] ) then
  begin
    if lcbProduto.Text = '' then
    begin
      ShowMessage( 'Aviso: Produto deve ser Informado!' );
      lcbProduto.SetFocus;
      Exit;
    end;

{    if lcbIndice.Text = '' then
    begin
      ShowMessage( 'Aviso: Índice deve ser Informado!' );
      lcbIndice.SetFocus;
      Exit;
    end;   }

    if dbVrUnit.Text = '' then
    begin
        ShowMessage( 'Aviso: Valor Unitário deve ser Informado!' );
        dbVrUnit.SetFocus;
        Exit;
    end;

    dmTabelaPreco.qCadastroItemIDPRD.AsInteger := dmTabelaPreco.qProdutoIDPRD.AsInteger;

    dmTabelaPreco.qCadastroItem.Post;

    Panel3.Visible := FALSE;

    dbgGrid.Enabled := TRUE;

    AdvDockPanel2.Enabled := TRUE;

    Panel2.Enabled := TRUE;
  end;
end;

procedure TfCadastroTabelaPreco.AdvGlowButton3Click(Sender: TObject);
begin
  dmTabelaPreco.qVisaoItem.Close;
  dmTabelaPreco.qVisaoItem.Params[0].Value := fMain.Empresa;
  dmTabelaPreco.qVisaoItem.Params[1].Value := dmTabelaPreco.qCadastroIDINDEX.AsInteger;
  dmTabelaPreco.qVisaoItem.Open;
end;

procedure TfCadastroTabelaPreco.AdvGlowButton4Click(Sender: TObject);
begin
  if ( Application.MessageBox( 'Aviso: Deseja Realmente excluir o item selecionado?','CRMi', MB_YESNO or MB_ICONQUESTION ) = mrYes ) then
  begin
    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' DELETE CRMITMINDEX WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND IDINDEX = ' + IntToStr( dmTabelaPreco.qVisaoItemIDINDEX.AsInteger ) );
    DM.QAux.SQL.Add( ' AND SEQUENCIAL = ' + IntToStr( dmTabelaPreco.qVisaoItemSEQUENCIAL.AsInteger ) );
    TRY
      BEGIN
        DM.QAux.ExecSQL;

        ShowMessage( 'Aviso: Excluído com Sucesso!' );
      end;
    except
      begin
        Application.MessageBox( 'Erro: Erro na Exclusão! Contate o Administrador.','CRMi', MB_OK or MB_ICONHAND );
      end;
    end;
  end;

  AdvGlowButton3Click( Sender );
end;

procedure TfCadastroTabelaPreco.dbgGridDblClick(Sender: TObject);
begin
  AdvGlowButton5Click( Sender );
end;

procedure TfCadastroTabelaPreco.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
     btNovoClick( sender );

  if Key = VK_F3 then
     btSalvarClick( sender );

  if Key = VK_F5 then
     btCancelarClick( sender );

  if Key = VK_F6 then
     btOKClick( sender );

  if Key = VK_F9 then
     btSairClick( sender );

end;

procedure TfCadastroTabelaPreco.FormCreate(Sender: TObject);
begin
  if fMain.A020807.Enabled then
  begin
    dbEdit2.Enabled := True;
    dbEdit2.Color := clWindow;
  end
  else
  begin
    dbEdit2.Enabled := False;
    dbEdit2.Color := clBtnFace;
  end;
end;

procedure TfCadastroTabelaPreco.lcbFCXAEnter(Sender: TObject);
begin
  with dmTabelaPreco do
  begin
    qFCXA.Close;
    qFCXA.Params[0].Value := fMain.Empresa;
    qFCXA.SQL[3] := 'ORDER BY CODCXA';
    qFCXA.Open;
  end;
end;

procedure TfCadastroTabelaPreco.lcbFCXA2Enter(Sender: TObject);
begin
  with dmTabelaPreco do
  begin
    qFCXA.Close;
    qFCXA.Params[0].Value := fMain.Empresa;
    qFCXA.SQL[3] := 'ORDER BY DESCRICAO';
    qFCXA.Open;
  end;
end;

procedure TfCadastroTabelaPreco.lcbGCCUSTOEnter(Sender: TObject);
begin
  with dmTabelaPreco do
  begin
    qGCCUSTO.Close;
    qGCCUSTO.Params[0].Value := fMain.Empresa;
    qGCCUSTO.SQL[3] := 'ORDER BY CODCCUSTO';
    qGCCUSTO.Open;
  end;
end;

procedure TfCadastroTabelaPreco.lcbGCCUSTO2Enter(Sender: TObject);
begin
  with dmTabelaPreco do
  begin
    qGCCUSTO.Close;
    qGCCUSTO.Params[0].Value := fMain.Empresa;
    qGCCUSTO.SQL[3] := 'ORDER BY NOME';
    qGCCUSTO.Open;
  end;
end;

procedure TfCadastroTabelaPreco.lcbTCPGEnter(Sender: TObject);
begin
  with dmTabelaPreco do
  begin
    qTCPG.Close;
    qTCPG.Params[0].Value := fMain.Empresa;
    qTCPG.SQL[8] := 'ORDER BY A.CODCPG';
    qTCPG.Open;
  end;
end;

procedure TfCadastroTabelaPreco.lcbTCPG2Enter(Sender: TObject);
begin
  with dmTabelaPreco do
  begin
    qTCPG.Close;
    qTCPG.Params[0].Value := fMain.Empresa;
    qTCPG.SQL[8] := 'ORDER BY B.NOME';
    qTCPG.Open;
  end;
end;

end.


