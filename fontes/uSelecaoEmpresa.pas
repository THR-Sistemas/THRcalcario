unit uSelecaoEmpresa;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, DB, DBTables, StdCtrls, Buttons, ExtCtrls, ActnList,
  DBGridEh, JvExControls, JvComponent, JvSpeedButton, GridsEh,
  AdvToolBar, AdvToolBarStylers, AdvGlowButton, Menus, AdvMenus,
  ImgList, AdvOfficeHint, AdvMenuStylers,
  AdvShapeButton, AdvPreviewMenu, AdvPreviewMenuStylers, ShellAPI;

type
  TfSelecaoEmpresa = class(TForm)
    qSelecao: TQuery;
    dsqSelecao: TDataSource;
    qPerfilSel: TQuery;
    qPerfilAcesso: TQuery;
    dbSelecao: TDBGridEh;
    qSelecaoCODCOLIGADA: TSmallintField;
    qSelecaoNOME: TStringField;
    qSelecaoCGC: TStringField;
    qPerfilAcessoCODCOLIGADA: TIntegerField;
    qPerfilAcessoCODPERFIL: TStringField;
    qPerfilAcessoNOME: TStringField;
    qPerfilAcessoMENUS: TMemoField;
    qPerfilAcessoAPLICACAO: TStringField;
    qPerfilSelCODCOLIGADA: TIntegerField;
    qPerfilSelCODUSUARIO: TStringField;
    qPerfilSelCODPERFIL: TStringField;
    qPerfilSelAPLICACAO: TStringField;
    AdvDockPanel1: TAdvDockPanel;
    p2: TAdvToolBar;
    SpeedButton1: TAdvToolBarButton;
    SpeedButton2: TAdvToolBarButton;
    SpeedButton3: TAdvToolBarButton;
    SpeedButton4: TAdvToolBarButton;
    AdvToolBarSeparator1: TAdvToolBarSeparator;
    AdvToolBarMenuButton2: TAdvToolBarMenuButton;
    AdvToolBarMenuButton3: TAdvToolBarMenuButton;
    btPesquisa: TAdvToolBarButton;
    AdvToolBarMenuButton4: TAdvToolBarMenuButton;
    cbLista: TComboBox;
    edPes: TEdit;
    btOK: TAdvToolBarButton;
    Timer1: TTimer;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dbSelecaoDblClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure cbListaClick(Sender: TObject);
    procedure btPesquisaClick(Sender: TObject);
    procedure edPesKeyPress(Sender: TObject; var Key: Char);
    procedure dbSelecaoKeyPress(Sender: TObject; var Key: Char);
    procedure VerificaPerfil(Sender: TObject);
    procedure btOKClick(Sender: TObject);
    procedure RotinaEmergencia;
    procedure Timer1Timer(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fSelecaoEmpresa: TfSelecaoEmpresa;
  cAcessos : string;

implementation

uses uDM, uMain, uFuncCustom, udmIntegracao, udmEmail, uSeleciona;

{$R *.dfm}

procedure TfSelecaoEmpresa.FormShow(Sender: TObject);
var i : integer;
begin
  qSELECAO.Active := True ;
  fMain.Enabled := False;
  for i := 0 to fMain.ComponentCount -1 do
  if fMain.Components[i] is TAction then
  begin
    TAction(fMain.Components[i]).Enabled := false;
  end;
end;

procedure TfSelecaoEmpresa.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if UpperCase(fMain.Usuario) = UpperCase(fMain.UsuarioEmergencia) then
    RotinaEmergencia;

  if (UpperCase(fMain.Usuario) = 'GERENCIAL') then
    fMain.TimerIntegracao.Enabled := True;

//  dbSelecaoDblClick(Self);
  qSELECAO.Active := False;
  Action := caFree;
end;

procedure TfSelecaoEmpresa.dbSelecaoDblClick(Sender: TObject);
var x : integer;
    movimentos, credito : string;
    BarraIniciar, Janela: HWND; {Barra Iniciar}
    tmAltura, tmFixo: Integer;
    tmRect: TRect;
begin
  //localiza o Handle da janela iniciar
  BarraIniciar := FindWindow('Shell_TrayWnd', nil);
  //Pega o "retângulo" que envolve a barra e sua altura
  GetWindowRect(BarraIniciar, tmRect);

  tmAltura := tmRect.Bottom - tmRect.Top;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' SELECT ESCONDEMENU, APMENU, APSTATUS FROM CRMUSUARIO ' );
  DM.QAux.SQL.Add( ' WHERE CODUSUARIO = ' + QuotedStr(fMain.Usuario));
  DM.QAux.Open;

  IF DM.QAux.FieldByName('ESCONDEMENU').Value = 1 then
  begin
     fMain.flag_collaps := true;
     fMain.AdvToolBarPager1.Collaps;
  end
  else
  begin
     fMain.AdvToolBarPager1.Expand;
     fMain.flag_collaps := false;
  end;

  fMain.MudaCor;

  x := 1;//VerificaEmpresa(qSelecao.fieldByname('CODCOLIGADA').asinteger);
  if x = 1 then
    begin
      fMain.Empresa := qSelecao.fieldByname('CODCOLIGADA').asinteger;

      DM.VerificaIntegracaoDelphi;

      DM.qParTotal.Close;
      DM.qParTotal.Params[0].Value := fMain.Empresa;
      DM.qParTotal.Open;

      DM.ConectaAliasGerencial;

      fMain.intervalo := DM.qParTotal.FieldByName( 'INTERVALO' ).AsInteger;

      fMain.envia     := DM.qParTotal.FieldByName( 'SINCRONIZA' ).AsInteger;

      fMain.recebe    := DM.qParTotal.FieldByName( 'SINCRONIZA1' ).AsInteger;

      fMain.UsuarioEmergencia := DM.qParTotal.FieldByName( 'USUARIOEMERGENCIA' ).AsString;

      fMain.Caption := ' CRMi '+ fMain.versao_aplicativo + fMain.versao_intermediaria + ' | '+'Alias: '+ fMain.AliasName+
                       ' | EMPRESA: ' + InttoStr(qSelecao.fieldByname('CODCOLIGADA').asinteger)+' - '+ qSelecao.fieldByname('nome').asstring;
      fmain.AdvToolBarPager1.Caption.Caption := fMain.Caption;
      fMain.Enabled := True;
      VerificaPerfil ( Sender ) ;

      fSelecaoEmpresa.Close;
    end
   else
    begin
      fSelecaoEmpresa.Close;
      fMain.Close;
    end;

    fMain.Esconde_Barra_Tarefa(True);

    fMain.Height := FMAIN.Height - ( tmAltura ) + tmAltura;

    fMain.ConfiguraTimerSeguranca;
end;

procedure TfSelecaoEmpresa.SpeedButton1Click(Sender: TObject);
begin
  qSelecao.First;
end;

procedure TfSelecaoEmpresa.SpeedButton2Click(Sender: TObject);
begin
  qSelecao.Prior;
end;

procedure TfSelecaoEmpresa.SpeedButton3Click(Sender: TObject);
begin
  qSelecao.Next;
end;

procedure TfSelecaoEmpresa.SpeedButton4Click(Sender: TObject);
begin
  qSelecao.Last;
end;

procedure TfSelecaoEmpresa.cbListaClick(Sender: TObject);
begin
  edPes.SetFocus;
end;

procedure TfSelecaoEmpresa.btPesquisaClick(Sender: TObject);
Var cCampo :String;
begin
  cCampo := '';
  if cbLista.Text = 'Código da Empresa' then
   cCampo := 'CODEMPRESA';
  if cbLista.Text = 'Nome da Empresa' then
   cCampo := 'NOME';
  if cbLista.Text = 'CNPJ da Empresa' then
   cCampo := 'CNPJ';

  if qSelecao.Locate( cCampo, edPes.Text, [ loPartialKey, loCaseInsensitive ] ) then
     dbSelecao.SetFocus;
end;

procedure TfSelecaoEmpresa.edPesKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then btPesquisaClick(Self);
end;

procedure TfSelecaoEmpresa.dbSelecaoKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
     dbSelecaoDblClick( Self );
end;

procedure TfSelecaoEmpresa.VerificaPerfil(Sender: TObject);
var j : integer;
    cAux : string;
begin
    With QPerfilSel do
    begin
      Close;
      Params[0].Value := fMain.Usuario;
      Params[1].Value := fMain.aplicacao;
      Params[2].Value := fMain.Empresa;
      Open;
      First;

      For j := 1 To QPerfilSel.RecordCount do
      begin
          With QPerfilAcesso do
          begin
            Close;
            Params[0].Value := qPerfilSelCODPERFIL.Value;
            Params[1].Value := fMain.Empresa;
            Params[2].Value := fMain.aplicacao;
            Open;
          end;


          cAcessos := QPerfilAcessoMENUS.Value;

          while cAcessos <> '' do
          begin

             if Pos( '.', cAcessos ) > 0 then
             begin
                cAux := Copy( cAcessos, 1, Pos( '.', cAcessos ) - 1 );
                cAcessos := Copy( cAcessos, Pos( '.', cAcessos ) + 1, Length( cAcessos ) );
             end
             else
             begin
               cAux := cAcessos;
               cAcessos := '';
             end;

             if fMain.FindComponent(cAux) is TAction then
                TAction( fMain.FindComponent(cAux) ).Enabled := True;
          end;

          QPerfilSel.Next;
     end;
   end;
end;


procedure TfSelecaoEmpresa.btOKClick(Sender: TObject);
begin
  dbSelecao.OnDblClick (Sender);
end;

procedure TfSelecaoEmpresa.RotinaEmergencia;
begin
  with DM do
  begin
    try
      QAux.Close;
      QAux.SQL.Clear;
      QAux.SQL.Add(' INSERT INTO CRMLOGEMERGENCIA(CODCOLIGADA, CODUSUARIO, DATACRIACAO, COMPUTADOR) VALUES (' +
                    IntToStr(fMain.Empresa) + ', ' + QuotedStr(fMain.Usuario) + ', ' + QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', Now)) + ', ' + QuotedStr(NomeComputador) + ')');
      QAux.ExecSQL;

      with dmEmail do
      begin
        ConectaSMTP;

        if SMTP.Connected then
        begin
          MandaEmailEmergencia(FormatDateTime('DD/MM/YYYY HH:NN:SS', Now), fMain.Usuario, NomeComputador);
          DesconectaSMTP;
        end;
      end;
    except
    end;

    try
      QAux.Close;
      QAux.SQL.Clear;
      QAux.SQL.Add(' DELETE FROM CRMPESAGEM ');
      QAux.ExecSQL;
    except
    end;
  end;
end;

procedure TfSelecaoEmpresa.Timer1Timer(Sender: TObject);
begin
  if ParamStr(1) <> '' then
  begin
    Timer1.Enabled := False;
    dbSelecao.OnDblClick(Self);
  end;
end;

end.
