unit uFuncCustom;
//SQL.SaveToFile( ExtractFilePath(Application.ExeName) + fMain.usuario + 'MC.sql');

interface

Uses
  Forms,SysUtils,DB,dbtables,dialogs,buttons,Graphics, Windows, Messages, Classes, Controls,
  StdCtrls, DBCtrls, Mask, ExtCtrls, Registry, ComCtrls, RXSlider, DBGrids, DateUtils, Printers,
  MapiControl, DbgridEh, ppClass, daDataView, daQueryDataView, daDBBDE, ppModule,
  daDataModule, ppBands, ppCtrls, ppReport, ppStrtch, ppSubRpt, ppPrnabl, RXDBCtrl,
  ppCache, ppComm, ppRelatv, ppProd, daSQl, ppEndUsr, ppVar,  DBCtrlsEh, RxLookup,
  raCodMod, ppRegion, PrViewEh,PrnDbgeh, DBGridEhImpExp, DBLookupEh, JvDBRadioPanel,
  ShellAPI, CheckLst, SqlExpr, Variants, JvExControls, JvComponent, JvDBLookup, JvDBCombobox, JvDBControls,
  JvValidateEdit, JvExStdCtrls,

 
  ToolWin, ImgList, Grids,
  RXCtrls, ppDB, ppDBPipe, ppTxPipe, RXSplit, formula, ppDBBDE,  ppPDFDevice,
  ppParameter, JvSpeedButton, JvExMask, JvToolEdit, LbCipher, LbClass,
  ppTypes, TXComp, DBSumLst, Menus, JvExExtCtrls, JvSplit, ToolEdit,
  GridsEh, JvEdit, JvExComCtrls, JvMonthCalendar, JvMemoryDataset, JvExtComponent,
  JvRichEdit;
  Const
    //constantes de referência ao HELP
    HelpFiltro          : String = 'VisaoFiltro';
    HelpBemVindo        : String = 'Welcome';
    HelpConfigColunas   : String = 'ConfigColunas';
    HelpGeradora        : String = 'Geradoras';
    HelpCaminhoes       : String = 'Caminhões';
    HelpContrato        : String = 'Contratos';
    HelpNoticia         : String = 'Noticia';
    HelpEnquete         : String = 'Enquete';
    HelpCEP             : String = 'CEP';
    HelpAcesso          : String = 'Acesso';
    HelpPerfil          : String = 'Perfil';
    HelpUsuario         : String = 'Usuários';
    HelpMov             : String = 'MovContrato';
    HelpModoServer      : String = 'ModoServer';
    HelpPortaria        : String = 'ControlePortaria';
    HelpBalanca         : String = 'ControleBalanca';
    HelpPesagem         : String = 'Pesagem';
    HelpArquivo         : String = 'ImpRetorno';
    HelpEstorno         : String = 'Estorna';
    HelpIntegracao      : String = 'RMNucleus';
    HelpVerificaMov     : String = 'VerificaMov';
    HelpJuncaoContrato  : String = 'JuncaoContrato';
    HelpGerador         : String = 'Gerador';
    HelpCadEnderecoCli  : String = 'CadEnderecoCli';
    HelpTransportadora  : String = 'Trasportadora';
    HelpValorFrete      : String = 'VlFrete';

  function FormAtivo( pForm : TForm ) : Boolean;
  function Dia( dData : TDate ) : String;
  function Ano( dData : TDate ) : String;
  function MesExt( dData : TDate ) : String;
  function EspacosDir( S:String;tam:Integer ) : String;
  function EspacosEsq( S:String;tam:Integer ) : String;
  function ZerosEsq( S:String;tam:Integer ) : String;
  function DiadaSemana( Data : TDateTime ; lReduzido : Boolean ) : String;
  function StrZero( nNum, nTam : Integer ) : String;
  function StrTran( cStr, cProc, cMuda : String ) : String;
  function TxtFindKey( Texto : TStrings; cProcura : String; nColI, nTamanho : Integer ) : Integer;
  function FloatToStrF2( nValor : Real; nTam, nDec : Integer ): String;
  function FloatToStrF3( nValor : Real; nTam, nDec : Integer ): String;
  function StrPict( cStr, cPict : String ) : String;
  function replicate ( cStr : String; nNum : Integer ) : String;
  function InverteData( cStr : String ) : String;
  function DateAdd( cTip : String ; nAdd : Integer; dData : TDate ) : TDate;
  function DataDiff( cTip : String ; dDataIni, dDataFim : TDate ) : Integer;
  function ifs(Expressao: Boolean; CasoVerdadeiro, CasoFalso: String): String;
  function MiniExtenso (trio: string): string;
  function extenso (valor: real): string;
  function iif( lExp : Boolean; vTrue, vFalse : Variant ) : Variant;
  function right( cStr : String; nPos : Integer ) : String;
  function EditaQuery(pQuery:TQuery):Boolean;
  function cpf(num: string): boolean;
  function Cnpj(xCNPJ: String):Boolean;
  function tbFormataCPF(const cpf: string): string;
  function tbFormataCNPJ(const cpf: string): string;
  procedure GeraExtrato( nId : Integer ; dComp : TDateTime );
  procedure GeraExtratoCheque( nId : Integer ; dComp : TDateTime; ccaixa : string );
  procedure CarregaGrid ( dbGrid : TDbGridEh );
  procedure CarregaGridj ( dbGrid : TDBGrid );
  procedure CarregaGridNormal ( dbGrid : TDbGrid );
  procedure SalvaGrid ( dbGrid : TDbGridEh; lSomenteTamColuna : Boolean; flag : integer );
  procedure SalvaGridj ( dbGrid : TDbGrid; lSomenteTamColuna : Boolean; flag : integer );
  function GetDataField( qTab : TQuery ; TypeData : Integer ) : TStrings;
  function RTrim( S: String ) : String;
  function LTrim( S: String ) : String;
  function AllTrim( S: String ) : String;
  function IsTaskbarAutoHideOn : boolean;
  function VerificaAponta(codcustom, cnpj : string): integer;
  function getcomputer : string;
  function VerificaControle(codempresa : integer; computername, codsistema, username : string): integer;
  function VerificaEmpresa(codempresa : integer): integer;
  procedure GeraCompl( cTabela, cChave, cVlrChave : String) ;
  function ColigadaCliente(const codcof: string): string;
  function valorAutomatico(codautoinc, aplicacao : string; Atualiza: Boolean = True) : integer;
  function valorAutomaticoAlias2(codautoinc, aplicacao : string) : integer;
  function NomeCampo(Nome, tabela: string): string;
  Procedure NomeCampoForm(NomeForm : TForm; query : TQuery; aux, hint : string);
  procedure Imprimir(Orientacao: integer ; dbgrid : TDBGridEh ; print : TPrintDBGridEh );
  function IsInteger(TestaString: String) : boolean;
  function RecortaCampoAntesBarra(Nome: string): string;
  function RetiraCaracter(texto : string) : string;
  procedure InsertMov(Tabela : string; sCampos : String; sValores : Variant; MostraMsg: Boolean = True);
  procedure InsertMovAlias2(Tabela : string; sCampos : String; sValores : Variant );
//  function CheckCode39(sinpara:string) : boolean;
//  procedure Mail(remetentenome: string; remetentemail : string; destinatario : String; assunto : string; Corpo: string);
  function GetSQLObject(aReport: TppCustomReport; var aSQL: TdaSQL): Boolean;
  function DataExtenso( dData : TDate ) : String;
  function extensoNaoMonetario (valor: real): string;
  procedure VerificaLocal (idprd : integer);
  procedure AumentaEstoque (idmov : integer; codloc : string; qVisaoMovimento : TQuery);
  procedure BaixaEstoque (idmov : integer; codloc : string; qVisaoMovimento : TQuery);
  procedure GeraLancamento(idmovimento, filial, pagrec : integer; codpag, codcfo, numedoroc, codtdo, codcxa, codcusto : string; valorliq, valorbruto, valortributo : real; dataemissao : TDateTime);
  Function DifDias(DataVenc:TDateTime; DataAtual:TDateTime): String;
  Function AddDay(Data : TDateTime; Dias : Extended) : TDateTime;
  function EspacoDireito( S:String;tam:Integer ) : String;
  procedure VerificaSQLRel(SQL : String);
  procedure VerificaLancamentos(Tipo : Integer);
  Function CMC7Ok(CMC7 : String) : boolean;
  function FormatSecsToHMS(Secs: LongInt): string;
  Function DecimalHoras( cValor : real): real;
  procedure Ajustatela(Form : TForm);
  procedure AjustatelaMain;
  Function RemoveAcento(Str:String): String;
  procedure AchaComponente (Form : TForm);
  function OrdemGrid ( dbGrid : TDbGridEh ) : String;
  function iifi (lExp : Boolean; vTrue, vFalse : Variant ) : Integer;
  Function DifHora(Inicio,Fim : String):String;
  procedure ColocaFooterValores(Grid : TDbGridEh; sCampos : String );
  function valorAutomaticoEmpresa(codautoinc, aux : string; empresa : integer) : integer;
  function VerificaHorario(usuario: String):Boolean;
  function Decimal( valor: real ): string;
  function FormataFloatSQL( valor: real ): string;
  procedure MovimentaEstoque(idmov : integer);
  procedure verificaCliente( cpf: string; NOrdem: String = ''; ExibeMsg : Boolean = True );
  procedure InsertMovIB(Tabela : string; sCampos : String; sValores : Variant );
  procedure geraImposto( idmov :integer );
  procedure geraTRbNucleus( idmov: integer );
  function ValorInter( codautoinc: String ): integer;
  procedure verificaPedido( idmov: integer; idmovNucleus: Integer );
  procedure verificaNotaFiscalSGA( idmov, IDMOVNUCLEUS: integer; MostraMsg : Boolean = True );
  procedure verificaItemNotaFiscalSGA( idmov, IDMOVNUCLEUS: integer; MostraMsg : Boolean = True );
  function Dias_N_Uteis(DataI, DataF:TDateTime):Integer;
  procedure geraFinanceiro( idmov : integer; codtmv: string; NotaFiscal: Boolean = False );
  function PegaCodidoTransportadora(Codigo: String): String;
  function enviabasefora( usuario: string; dataenvio: TDatetime ):String;
  procedure acertaParcela( idmov, codcoligada:integer );
  procedure CancelaPedidoDelphi(Pedidos: String);
  procedure geratxtClientes;
  procedure geratxtMovimentos;
  procedure geratxtProdutos;
  procedure geratxtVeiculo;
  procedure geratxtRelacionamento;
  procedure geratxtMotorista;
  procedure geratxtTTRA;
  procedure geratxtPesagem;
  procedure geratxtMovimentoCRM;
  procedure geratxtCRMTransportadora;
  procedure geratxtVeiculoTransportadora;
  procedure EnviaArquivo(CaminhoArquivo: String; NomeArquivo: String; Apaga: Boolean = True) ;
  procedure RenomeiaArquivos(Extensao: String);
  procedure receberArquivo(Extensao : String);
  function VerificaCampoSQLNulo(ValorCampo: String; Quoted : Boolean): String;
  function ExisteArquivoFTP(Extensao: String): Boolean;
  function TamanhoArquivo(Arquivo: string): Real;
  function ExisteArquivoFTPEspecifico(NomeArquivo : String): Boolean;
  function QtdArquivosFTP(Extensao : String): Integer;
  procedure ApagaArquivoFTPEspecifico(NomeArquivo : String);
  function IntegrandoFiliais: Boolean;
  function PedidoVencido(Id: Integer): Boolean;
  function RetornaDataComDiaFixo(DataAtual: TDate; CodCPG: String; NumeroParcela: Integer): TDate;
  function RetornaDataVencimentoUnico(DataBase: TDate; CodCPG: String): TDate;
  function RetornaMascaraMovimento(CodTMV: String): String;
  procedure CorrigeNotaPulada(CodAutoInc: String; CodSistema: String; Mascara: String; SerieNota: String);
  function RetornaAliquotaProduto(Coligada: Integer; IdPrd: Integer; Campo: String): Real;
  function RetornaCampoAliquotaProduto(Coligada: Integer; IdPrd: Integer; Campo: String): String;
  function TipoMovimentoCategoriaVendas(Coligada: Integer; CodTMV: String): Boolean;
  procedure GeraArquivosSeguranca;
  function NomeComputador : string;
  function LetrasENumeros(Texto: string):boolean;
  function RetornaIdMovRM(IdMovCRM: Integer; Coligada: Integer): Integer;
  function RetornaTipoContribuinteCliente(CodigoCFO: String; Coligada: Integer): Integer;
  function RetornaNomeProduto(IdentificadorPrd: Integer; Coligada: Integer): String;
  procedure LimpaArquivosRecebidosIntegracao(Mensagem: Boolean = True);
type
  TFieldDesc = record
  FName, FValue : String;
  FNomeArquivo: String;
  end;
  TAccessLevel = (alBasic, alAdvanced, alAdministrator);
  TActionForm = (afNovo, afAbrir);
  TPostRecordType = (prPostCancel, prPostClose, prPostNew, prPostEdit);
  TChkFiltro  = (FLT_CHECKED = 1, FLT_UNCHECKED = -1, FLT_ALL = 0);
  TShowMode = (smInsert,smEdit);


implementation

Uses uMain, uDM, udmEmbracal, Math, uVisaoIntegracaoEmbracal,
  uVisaoMovimento, udmSeguranca;

var
  Acelerador : Integer;
const
  { Captions }
  mbcWarning      = 'Aviso!';
  mbcInformation  = 'Informação';
  mbcError        = 'Erro!';
  mbcConfirmation = 'Confirmação';

 Unidades: array[1..9] of string = ('Um', 'Dois', 'Tres', 'Quatro', 'Cinco',
                                    'Seis', 'Sete', 'Oito', 'Nove');
                                    
 Dez: array[1..9] of string = ('Onze', 'Doze', 'Treze', 'Quatorze', 'Quinze',
                               'Dezesseis', 'Dezessete', 'Dezoito', 'Dezenove');

 Dezenas: array[1..9] of string = ('Dez', 'Vinte', 'Trinta', 'Quarenta',
                                   'Cinquenta', 'Sessenta', 'Setenta',
                                   'Oitenta', 'Noventa');

 Centenas: array[1..9] of string = ('Cento', 'Duzentos', 'Trezentos',
                                    'Quatrocentos', 'Quinhentos', 'Seiscentos',
                                    'Setecentos', 'Oitocentos', 'Novecentos');

 Meses : array[1..12] of String = ( 'Janeiro', 'Fevereiro', 'Março', 'Abril', 'Maio', 'Junho',
                                    'Julho', 'Agosto', 'Setembro', 'Outubro', 'Novembro', 'Dezembro' );

 diasemana: array[1..7] of String = ('Domingo', 'Segunda-Feira', 'Terça-Feira', 'Quarta-Feira', 'Quinta-Feira',
                                     'Sexta-Feira', 'Sábado');

//*******************************
//Rotina que verifica se determinado form já foi criado ou não.
function valorAutomaticoEmpresa(codautoinc, aux : string; empresa : integer) : integer;
var qUpdate, qUltReg : TQuery;
begin

    qUpdate := TQuery.Create( nil );
    qUpdate.DatabaseName := DM.CRM.DatabaseName;

    qUltReg := TQuery.Create( nil );
    qUltReg.DatabaseName := DM.CRM.DatabaseName;

    qUltReg.Close;
    qUltReg.SQL.Clear;
    qUltReg.SQL.Add( ' SELECT VALAUTOINC FROM GAUTOINC WHERE CODCOLIGADA = ' );
    qUltReg.SQL.Add( IntToStr ( empresa ) + ' AND CODAUTOINC = ' + QuotedStr( codautoinc ) );
    qUltReg.Open;

    qUpdate.Close;
    qUpdate.SQL.Clear;
    qUpdate.SQL.Add( ' UPDATE GAUTOINC SET VALAUTOINC = ' + IntToStr ( qUltReg.FieldByName ('VALAUTOINC').AsInteger + 1 ) + ' WHERE ' );
    qUpdate.SQL.Add( ' CODAUTOINC = ' + QuotedStr ( codautoinc ) + ' AND CODCOLIGADA = ' + IntToStr (  Empresa ) );
    qUpdate.ExecSQL;

    Result := qUltReg.FieldByName ('VALAUTOINC').AsInteger + 1;
end;

function FormAtivo( pForm : TForm ) : Boolean;
var Ativo: Boolean;
    X    : Integer;
begin
  Ativo := False;
  for X := 0 to Screen.FormCount -1 do
      begin
      if Screen.Forms[X] = pForm then
        Ativo := True;
      end;
  if Ativo then
     begin
     Result := True
     end
  else
     begin
     Result := False;
     end;
end;

function Decimal( valor: real ): string;
begin
  result:= StringReplace( StringReplace( FloatToStr( valor ), '.','',[rfReplaceAll,rfIgnoreCase] ), ',','.', [rfReplaceAll] );
end;

function FormataFloatSQL( valor: real ): string;
begin
//  Result:= StringReplace( StringReplace(  FormatFloat( '###0.0000', valor ), '.','',[rfReplaceAll,rfIgnoreCase] ), ',','.', [rfIgnoreCase, rfReplaceAll] );
  Result:= StringReplace( FormatFloat( '###0.0000', valor ), ',','.', [rfIgnoreCase, rfReplaceAll] );
end;

function EditaQuery(pQuery:TQuery):Boolean;
var i: integer;
begin
  Result := false;
  With pQuery do
  begin
     Repeat
     I:=0;
     Try
     begin
        Edit;
     end;
     Except
     on EDataBaseError do
     Begin
       Result := true;
       i:=1;
       if MessageDlg('[00008] - Aviso: Registro em Uso, Aguardar Assistente ?', mtWarning, [mbOK,mbCancel], 0) = mrCancel then
       //if Application.MessageBox('Registro em Uso, Aguardar','Assistente',MB_YESNO) = IdNo then
            Begin
                Break;
            End;
            Sleep(500);
     End;
     end;
     Until i = 0;
  end;
end;

//Validando o CPF
//Implementation
//uses SysUtils;
function cpf(num: string): boolean;
var
    n1,n2,n3,n4,n5,n6,n7,n8,n9: integer;
   d1,d2: integer;
   digitado, calculado: string;
begin
   n1:=StrToInt(num[1]);
   n2:=StrToInt(num[2]);
   n3:=StrToInt(num[3]);
   n4:=StrToInt(num[4]);
   n5:=StrToInt(num[5]);
   n6:=StrToInt(num[6]);
   n7:=StrToInt(num[7]);
   n8:=StrToInt(num[8]);
   n9:=StrToInt(num[9]);
   d1:=n9*2+n8*3+n7*4+n6*5+n5*6+n4*7+n3*8+n2*9+n1*10;
   d1:=11-(d1 mod 11);
   if d1>=10 then
      d1:=0;
      d2:=d1*2+n9*3+n8*4+n7*5+n6*6+n5*7+n4*8+n3*9+n2*10+n1*11;
      d2:=11-(d2 mod 11);
      if d2>=10 then
         d2:=0;
         calculado:=inttostr(d1)+inttostr(d2);
         digitado:=num[10]+num[11];
         if calculado=digitado then
                  cpf:=true
            else
                  cpf:=false;
end;


//Verificando se um CNPJ é válido.
//Passe o valor do CNPJ em questão para a função abaixo (em forma de string), caso seja retornado o valor de FALSE o CNPJ não é válido.

function VerificaHorario(usuario: String):Boolean;
VAR AGORA : TTime;
begin
  AGORA := Now;

  dm.QAux.Close;
  dm.QAux.SQL.Clear;
  dm.QAux.SQL.Add( ' SELECT * FROM CRMUSUARIO ' );
  dm.QAux.SQL.Add( ' WHERE CODUSUARIO = ' + QuotedStr( usuario ) );
  dm.QAux.SQL.Add( ' AND ' + QuotedStr( TimeToStr( AGORA ) ) + ' BETWEEN HORAINI AND HORAFIM ' );
  DM.QAux.Open;

  IF ( DM.QAux.IsEmpty ) and ( UpperCase( usuario ) <> 'GERENCIAL' ) THEN
     Result := False
  ELSE
     Result := True;


end;
function Cnpj(xCNPJ: String):Boolean;
Var
  d1,d4,xx,nCount,fator,resto,digito1,digito2 : Integer;
   Check : String;
begin
d1 := 0;
d4 := 0;
xx := 1;
for nCount := 1 to Length( xCNPJ )-2 do
    begin
    if Pos( Copy( xCNPJ, nCount, 1 ), '/-.' ) = 0 then
    begin
    if xx < 5 then
    begin
    fator := 6 - xx;
    end
    else
   begin
   fator := 14 - xx;
   end;
   d1 := d1 + StrToInt( Copy( xCNPJ, nCount, 1 ) ) * fator;
   if xx < 6 then
    begin
    fator := 7 - xx;
   end
   else
   begin
   fator := 15 - xx;    end;
   d4 := d4 + StrToInt( Copy( xCNPJ, nCount, 1 ) ) * fator;
   xx := xx+1;
   end;
   end;
   resto := (d1 mod 11);
   if resto < 2 then
   begin
   digito1 := 0;
   end
   else
   begin
   digito1 := 11 - resto;
   end;
   d4 := d4 + 2 * digito1;
   resto := (d4 mod 11);
   if resto < 2 then
    begin
    digito2 := 0;
   end
   else
    begin
    digito2 := 11 - resto;
   end;
    Check := IntToStr(Digito1) + IntToStr(Digito2);
   if Check <> copy(xCNPJ,succ(length(xCNPJ)-2),2) then
    begin
    Result := False;
   end
   else
    begin
    Result := True;
   end;
 end;

function Dia( dData : TDate ) : String;
var cRet : String;
    Year, Month, Day : Word;
begin
   DecodeDate( dData, Year, Month, Day);
   cRet := StrZero( Day, 2 );
   Dia := cRet;
end;

function Ano( dData : TDate ) : String;
var cRet : String;
    Year, Month, Day : Word;
begin
   DecodeDate( dData, Year, Month, Day);
   cRet := StrZero( Year, 4 );
   Ano := cRet;
end;



function MesExt( dData : TDate ) : String;   
var cRet : String;
    Year, Month, Day : Word;
begin
   DecodeDate( dData, Year, Month, Day);
   cRet := Meses[Month];
   MesExt := cRet;
end;

function EspacosDir;
var i:integer;
begin
  if tam>length(S)
  then  for i:=1 to tam-length(S)
        do S:=S+' '
  else delete(S,tam,length(S)-tam);
  result:= S
end;

function EspacosEsq;
var i:integer;
begin
  if tam>length(S)
  then  for i:=1 to tam-length(S)
        do S:=' '+S
  else delete(S,tam,length(S)-tam);
  result:= S
end;

function ZerosEsq;
var i:integer;
begin
  if tam>length(S)
  then  for i:=1 to tam-length(S)
        do S:='0'+S
  else delete(S,tam,length(S)-tam);
  result:= S
end;

function DiadaSemana( Data : TDateTime ; lReduzido : Boolean ) : String;
var
  days: array[1..7] of string;
begin

  if lReduzido then
  begin
      days[1] := 'Dom';
      days[2] := 'Seg';
      days[3] := 'Ter';
      days[4] := 'Qua';
      days[5] := 'Qui';
      days[6] := 'Sex';
      days[7] := 'Sáb';
  end
  else
  begin
      days[1] := 'Domingo';
      days[2] := 'Segunda';
      days[3] := 'Terça';
      days[4] := 'Quarta';
      days[5] := 'Quinta';
      days[6] := 'Sexta';
      days[7] := 'Sábado';
  end;

  DiadaSemana := days[ DayOfWeek(Data) ];

end;

function RTrim( S: String ) : String;
var i : integer; cRet : String;
begin
   cRet := '';
   for i := 1 to Length( s ) do
       if Copy( s, i, 1 ) <> ' ' then break;
   cRet := Copy( s, i, ( Length( s ) - ( i - 1 ) ) );
   RTrim := cRet;
end;

function LTrim( S: String ) : String;
var i : integer; cRet : String;
begin
   cRet := '';
   for i := Length( s ) downto 1 do
       if Copy( s, i, 1 ) <> ' ' then break;
   cRet := Copy( s, 1, i );
   LTrim := cRet;
end;

function AllTrim( S: String ) : String;
begin
    AllTrim := LTrim( RTrim( s ) );
end;

function StrZero( nNum, nTam : Integer ) : String;
var i : Integer; cNum,cRet : String;
begin
  cNum := IntToStr( nNum );
  cRet := cNum;
  for i := Length( cNum ) to nTam - 1 do
      cRet := '0'+cRet;
  StrZero := cRet;
end;

function StrTran( cStr, cProc, cMuda : String ) : String;
var i : Integer; cRet : String;
begin
   for i := 1 to Length( cStr ) do
       if Copy( cStr, i, 1 ) <> cProc then
          cRet := cRet + Copy( cStr, i, 1 );
   StrTran := cRet;
end;

{procedure CarregacxGrid ( dbGrid : TcxGridDBTableView );
var qSql, qQuery : TQuery;
    i : Integer;
    lVisivel, lTag : Boolean;
    cColOrd : String;
    mArq : TStringList;
    cTagOK : String;
    ColFixa : integer;
begin
  dbGrid.DataController.BeginFullUpdate;

  qSql   := TQuery.Create( nil );
  qQuery := TQuery.Create( nil );
  qSql.DataBasename   := DM.CRM.DatabaseName;
  qQuery.DataBasename := DM.CRM.DatabaseName;

  qSQL.SQL.Clear;
  qSQL.SQL.Add( ' SELECT * FROM CRMCONFIGCOL' );
  qSQL.SQL.Add( ' WHERE CODUSUARIO = '+quotedstr( fMain.usuario ) );
  qSQL.SQL.Add( ' AND TAGGRID = '+IntToStr( dbGrid.Tag ) );
  qSQL.SQL.Add( ' AND CODCOLIGADA = '+IntToStr( fMain.Empresa ) );
  qSQL.SQL.Add( ' ORDER BY SEQ' );
  qSQL.Open;

  if qSQL.Eof then
  begin
     For i := 0 to dbGrid.ColumnCount - 1 do
     begin
         try
           lTag := dbGrid.DataController.DataSet.FieldByName(dbGrid.Columns[i].DataBinding.FieldName).Tag <> 0;
         except
           lTag := True;
         end;

         if lTag then
         begin
             if dbGrid.Columns[i].Visible then
             begin

                 qSQL.SQL.Clear;
                 qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ, VISIBLE ) VALUES (' );
                 qSQL.SQL.Add( IntToStr ( fMain.Empresa ) + ', ' );
                 qSQL.SQL.Add( quotedstr( fMain.usuario )+', '+IntToStr( dbGrid.Tag )+', ' );
                 qSQL.SQL.Add( quotedstr( dbGrid.Columns[i].DataBinding.FieldName )+', ' );
                 qSQL.SQL.Add( IntToStr( dbGrid.Columns[i].Width )+' , ' );
                 qSQL.SQL.Add( IntToStr( i )+ ' , ' );
                 qSQL.SQL.Add( IntToStr( 1 )+ ' ) ' );
                 qSQL.ExecSQL;

             end
             else
             begin
                 qSQL.SQL.Clear;
                 qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ, VISIBLE ) VALUES (' );
                 qSQL.SQL.Add( IntToStr ( fMain.Empresa ) + ', ' );
                 qSQL.SQL.Add( quotedstr( fMain.usuario )+', '+IntToStr( dbGrid.Tag )+', ' );
                 qSQL.SQL.Add( quotedstr( dbGrid.Columns[i].DataBinding.FieldName )+', ' );
                 qSQL.SQL.Add( IntToStr( dbGrid.Columns[i].Width )+' , ' );
                 qSQL.SQL.Add( IntToStr( i )+ ' , ' );
                 qSQL.SQL.Add( IntToStr( 0 )+ ' ) ' );
                 qSQL.ExecSQL;
             end;
         end
         else
         begin
             qSQL.SQL.Clear;
             qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ, VISIBLE ) VALUES (' );
             qSQL.SQL.Add( IntToStr ( fMain.Empresa ) + ', ' );
             qSQL.SQL.Add( quotedstr( fMain.usuario )+', '+IntToStr( dbGrid.Tag )+', ' );
             qSQL.SQL.Add( quotedstr( dbGrid.Columns[i].DataBinding.FieldName )+', ' );
             qSQL.SQL.Add( IntToStr( dbGrid.Columns[i].Width )+' , ' );
             qSQL.SQL.Add( IntToStr( i )+ ' , ' );
             qSQL.SQL.Add( IntToStr( 0 )+ ' ) ' );
             qSQL.ExecSQL;

             dbGrid.Columns[i].Visible := False;
         end;


     end;

  end
  else
  begin

     dbGrid.ClearItems;

     qSQL.First;
     while not qSQL.Eof do
     begin

       dbGrid.CreateColumn;
       dbGrid.Columns[dbGrid.ColumnCount - 1].DataBinding.FieldName := qSql.FieldByName( 'COLUNA' ).AsString;
       dbGrid.Columns[dbGrid.ColumnCount - 1].Width := qSql.FieldByName( 'TAMANHO' ).AsInteger;

       if qSql.FieldByName( 'VISIBLE' ).AsInteger = 0 then
          dbGrid.Columns[dbGrid.ColumnCount - 1].Visible := FALSE
       ELSE
          dbGrid.Columns[dbGrid.ColumnCount - 1].Visible := TRUE;

       qSQL.Next;

     end;

  end;
  dbGrid.DataController.EndFullUpdate;
end; }


function TxtFindKey( Texto : TStrings; cProcura : String; nColI, nTamanho : Integer ) : Integer;
var i, nRet : Integer;
begin
   nRet := 0;
   for i := 0 to Texto.Count - 1 do
   begin
       if Copy( Texto[i], nColI, nTamanho ) = cProcura then
       begin
          nRet := i;
          break;
       end;
   end;
   TxtFindKey := nRet;
end;

function FloatToStrF2( nValor : Real; nTam, nDec : Integer ): String;
var cAux, cAuxInt, cAuxDec : String;
begin

   DecimalSeparator := '.';
   cAux := EspacosEsq( FloatToStrF( nValor, ffNumber, nTam, nDec ), nTam );
   cAuxInt := Copy( cAux, 1, nTam-nDec-1 );
   cAuxDec := Copy( cAux, nTam-nDec+1, nDec );
   cAuxInt := StrTran( cAuxInt, '.', '' );
   cAux := ZerosEsq( AllTrim( cAuxInt+'.'+cAuxDec ), nTam );

   FloatToStrF2 := cAux;
end;

function FloatToStrF3( nValor : Real; nTam, nDec : Integer ): String;
var cAux, cAuxInt, cAuxDec : String;
begin

   DecimalSeparator := '.';
   cAux := EspacosEsq( FloatToStrF( nValor, ffNumber, nTam, nDec ), nTam );
   cAuxInt := Copy( cAux, 1, nTam-nDec-1 );
   cAuxDec := Copy( cAux, nTam-nDec+1, nDec );
   cAuxInt := StrTran( cAuxInt, '.', '' );
   cAux := EspacosEsq( AllTrim( cAuxInt+'.'+cAuxDec ), nTam );

   FloatToStrF3 := cAux;
end;

function StrPict( cStr, cPict : String ) : String;
var cRet, cRest : String; i : Integer;
begin

   cRet := '';
   cRest := cStr;

   for i := 1 to Length( cPict ) do
   begin

      if Pos( Copy( cPict, i, 1 ), '#9' ) > 0 then
      begin

         if cRest <> '' then
         begin
             cRet := cRet + Copy( cRest, 1, 1 );
             cRest := Copy( cRest, 2, Length( cRest ) );
         end
         else cRet := cRet + ' ';

      end
      else cRet := cRet + Copy( cPict, i, 1 );

   end;

   StrPict := cRet;

end;

function replicate ( cStr : String; nNum : Integer ) : String;
var cRet : String; i : Integer;
begin

   cRet := '';
   for i := 1 to nNum do
   begin
       cRet := cRet + cStr;
   end;

   replicate := cRet;

end;



function InverteData( cStr : String ) : String;
var cRet : String;
begin

   cRet := Copy( cStr, 4, 3 )+Copy( cStr, 1, 3 )+Copy( cStr, 7, 4 );
   InverteData := cRet;

end;

function DateAdd( cTip : String ; nAdd : Integer; dData : TDate ) : TDate;
var dRet : TDate; Ano, Mes, Dia : Word;
begin

   dRet := 0;
   DecodeDate(dData, Ano, Mes, Dia );

   if UpperCase( cTip ) = 'A' then
   begin

      Ano := Ano + 1;
      dRet := StrToDate( StrZero( Dia, 2 )+'/'+StrZero( Mes, 2)+'/'+StrZero( Ano, 4 ) );

   end;

   DateAdd := dRet;
   
end;

function DataDiff( cTip : String ; dDataIni, dDataFim : TDate ) : Integer;
var
  dAux : TDate;
  Ano1, Ano2, Mes1, Mes2, Dia1, Dia2 : Word;
  nRet : Integer;
begin

  nRet := 0;

  DecodeDate(dDataIni, Ano1, Mes1, Dia1);
  DecodeDate(dDataFim, Ano2, Mes2, Dia2);

  if dDataFim < dDataIni then nRet := 0
  else if UpperCase( cTip ) = 'A' then
  begin

     if Ano2 > Ano1 then
     begin

        if Mes2 >= Mes1 then
        begin
           if Dia2 >= Dia1 then nRet := Ano2 - Ano1
           else nRet := Ano2 - Ano1 - 1;
        end
        else nRet := Ano2 - Ano1 - 1;

     end
     else nRet := 0;

     //nAnos := nRet;

  end
  else if UpperCase( cTip ) = 'M' then
  begin

     dAux := dDataIni; nRet := 0;
     while dAux <= dDataFim do
     begin
        nRet := nRet + 1;
        dAux := IncMonth( dAux, 1);
     end;

  end;

  DataDiff := nRet;

end;

function ifs(Expressao: Boolean; CasoVerdadeiro, CasoFalso: String): String;
begin
 if Expressao
  then Result:=CasoVerdadeiro
  else Result:=CasoFalso;
end;

function MiniExtenso (trio: string): string;
var
Unidade, Dezena, Centena: string;
begin
Unidade:='';
Dezena:='';
Centena:='';
if (trio[2]='1') and (trio[3]<>'0') then
 begin
  Unidade:=Dez[strtoint(trio[3])];
  Dezena:='';
 end
else
 begin
  if trio[2]<>'0' then Dezena:=Dezenas[strtoint(trio[2])];
  if trio[3]<>'0' then Unidade:=Unidades[strtoint(trio[3])];
 end;
if (trio[1]='1') and (Unidade='') and (Dezena='')
 then Centena:='cem'
else
 if trio[1]<>'0'
  then Centena:=Centenas[strtoint(trio[1])]
  else Centena:='';
 Result:= Centena + ifs((Centena<>'') and ((Dezena<>'') or (Unidade<>'')), ' e ', '')
          + Dezena + ifs((Dezena<>'') and (Unidade<>''),' e ', '') + Unidade;
end;


function extenso (valor: real): string;
var
 Centavos, Centena, Milhar, Texto : string;
begin
if (valor>999999.99) or (valor<0) then
 begin
  {
  msg:='O valor está fora do intervalo permitido.';
  msg:=msg+'O número deve ser maior ou igual a zero e menor que 999.999,99.';
  msg:=msg+' Se não for corrigido o número não será escrito por extenso.';
  showmessage(msg);
  }
  Result:='';
  exit;
 end;
if valor=0 then
 begin
  Result:='';
  Exit;
 end;
Texto:=formatfloat('000000.00',valor);
Milhar:=MiniExtenso(Copy(Texto,1,3));
Centena:=MiniExtenso(Copy(Texto,4,3));
Centavos:=MiniExtenso('0'+Copy(Texto,8,2));
Result:=Milhar;
if Milhar<>'' then
  if copy(texto,4,3)='000' then
   Result:=Result+' Mil Reais'
  else
   Result:=Result+' Mil, ';
if (((copy(texto,4,2)='00') and (Milhar<>'')
    and (copy(texto,6,1)<>'0')) and (centavos=''))
    and (Centena<>'') then Result:=Result+' e ';
if (Milhar+Centena <>'') then Result:=Result+Centena;
if (Milhar='') and (copy(texto,4,3)='001') then
  Result:=Result+' Real'
 else
  if (copy(texto,4,3)<>'000') then Result:=Result+' Reais';
if Centavos='' then
 begin
  Result:=Result+'.';
  Exit;
 end
else
 begin
  if Milhar+Centena='' then
    Result:=Centavos
   else
    Result:=Result+', e '+Centavos;
if (copy(texto,8,2)='01') and (Centavos<>'') then
  Result:=Result+' Centavo.'
 else
  Result:=Result+' Centavos.';
end;
end;

function iifi (lExp : Boolean; vTrue, vFalse : Variant ) : Integer;
var vRet : Variant;
begin
  if lExp then vRet := vTrue
  else vRet := vFalse;
  iifi := vRet;
end;

function iif( lExp : Boolean; vTrue, vFalse : Variant ) : Variant;
var vRet : Variant;
begin
  if lExp then vRet := vTrue
  else vRet := vFalse;
  iif := vRet;
end;

function right( cStr : String; nPos : Integer ) : String;
var cRet : String;
begin

   cRet := Copy( cStr, Length( cStr ) - nPos + 1, nPos );

   right := cRet;

end;

function tbFormataCPF(const cpf: string): string;
var
I: integer;
begin
  Result := '';
  for I := 1 to Length(cpf) do
  if cpf[I] in ['0'..'9'] then
     Result := Result + cpf[I]
  else if cpf[I] in [' '] then
     Result := Result + '0';
  if Length(Result) <> 11 then
  raise Exception.Create('CPF inválido.')
  else

end;

function tbFormataCNPJ(const cpf: string): string;
var
I: integer;
begin
  Result := '';
  for I := 1 to Length(cpf) do
  if cpf[I] in ['0'..'9'] then
     Result := Result + cpf[I]
  else if cpf[I] in [' '] then
     Result := Result + '0';
  if Length(Result) <> 14 then
  raise Exception.Create('CNPJ inválido.')
  else

end;

procedure GeraExtrato( nId : Integer ; dComp : TDateTime );
var qCon, qUlt, qSql, qUpdateIDX : TQuery;
    nIdEx, status : Integer;
    cDec : Char;
begin

   if ( dComp = 0 )  then
      status := 0
   else
    status := 1;

   cDec := DecimalSeparator;
   DecimalSeparator := '.';

   qSql := TQuery.Create( nil );
   qCon := TQuery.Create( nil );
   qUlt := TQuery.Create( nil );
   qUpdateIDX := TQuery.Create( nil );

   qSql.DataBaseName := 'BD';
   qCon.DataBaseName := 'BD';
   qUlt.DataBaseName := 'BD';
   qUpdateIDX.DataBaseName := 'BD';

   qSql.SQL.Clear;
   qCon.SQL.Clear;
   qUlt.SQL.Clear;
   qUpdateIDX.SQL.Clear;

   qUlt.SQL.Add( 'SELECT MAX ( ISNULL ( IDXCX,0 ) ) ULT FROM FXCX ' );
   qUlt.Open;

   nIdEx := qUlt.FieldByName( 'ULT' ).AsInteger + 1;
   qUlt.Close;

   qUpdateIDX.SQL.Add( 'UPDATE FLAN SET IDXCX = ' + IntToStr ( nIdEx ) + ' WHERE IDLAN = ' + IntToStr ( nId ) );
   qUpdateIDX.ExecSQL;


   qCon.SQL.Add( 'SELECT * FROM FLAN ' );
   qCon.SQL.Add( ' WHERE IDLAN = ' + IntToStr( nId ) );
   qCon.Open;



   qSql.SQL.Add( ' INSERT INTO FXCX ( CODEMPRESA, IDXCX, PAGREC, STATUSFXCX, CODCXA, DATA, DATACOMPENSACAO, NUMERODOCUMENTO, VALORLIQUIDO, HIST ) ' );
   qSql.SQL.Add( ' VALUES ( ' + IntToStr ( fMain.Empresa ) + ' , ' );
   qSql.SQL.Add( IntToStr( nIdEx ) + ' , ' );
   qSql.SQL.Add( qCon.FieldByName( 'PAGREC' ).AsString + ', ' );
   qSql.SQL.Add( IntToStr ( status ) + ', ' );
   qSql.SQL.Add( QuotedStr( qCon.FieldByName( 'CODCXA' ).AsString ) + ' , ' );
   qSql.SQL.Add( QuotedStr( FormatDateTime( 'mm/dd/yyyy', Trunc(Now) ) ) + ' , ' );
   if Trunc( dComp ) > 0 then qSql.SQL.Add( QuotedStr( FormatDateTime( 'mm/dd/yyyy', dComp ) ) + ' , ' )
   else qSql.SQL.Add( 'null , ' );
   qSql.SQL.Add( QuotedStr( qCon.FieldByName( 'NUMERODOCUMENTO' ).AsString ) + ' , ' );
   qSql.SQL.Add( FloatToStrF( qCon.FieldByName( 'VALORBAIXADO' ).AsFloat, ffGeneral, 15, 2) + ' , ' );
   qSql.SQL.Add( 'null ) ' );
   qSql.ExecSql;
   qCon.Close;

   DecimalSeparator := cDec;

end;

procedure GeraExtratoCheque( nId : Integer ; dComp : TDateTime; ccaixa : string );
var qCon, qUlt, qSql, qUpdateIDX : TQuery;
    nIdEx, status : Integer;
    cDec : Char;
begin

   if ( dComp = 0 )  then
      status := 0
   else
    status := 1;

   cDec := DecimalSeparator;
   DecimalSeparator := '.';

   qSql := TQuery.Create( nil );
   qCon := TQuery.Create( nil );
   qUlt := TQuery.Create( nil );
   qUpdateIDX := TQuery.Create( nil );

   qSql.DataBaseName := DM.CRM.DatabaseName;
   qCon.DataBaseName := DM.CRM.DatabaseName;
   qUlt.DataBaseName := DM.CRM.DatabaseName;
   qUpdateIDX.DataBaseName := DM.CRM.DatabaseName;

   qSql.SQL.Clear;
   qCon.SQL.Clear;
   qUlt.SQL.Clear;
   qUpdateIDX.SQL.Clear;

   qUlt.SQL.Add( 'SELECT MAX ( ISNULL ( IDXCX,0 ) ) ULT FROM FXCX ' );
   qUlt.Open;

   nIdEx := qUlt.FieldByName( 'ULT' ).AsInteger + 1;
   qUlt.Close;

   qUpdateIDX.SQL.Add( 'UPDATE FLAN SET IDXCX = ' + IntToStr ( nIdEx ) + ' WHERE IDLAN = ' + IntToStr ( nId ) );
   qUpdateIDX.ExecSQL;


   qCon.SQL.Add( 'SELECT * FROM FLAN ' );
   qCon.SQL.Add( ' WHERE IDLAN = ' + IntToStr( nId ) );
   qCon.Open;



   qSql.SQL.Add( ' INSERT INTO FXCX ( CODEMPRESA, IDXCX, PAGREC, STATUSFXCX, CODCXA, DATA, DATACOMPENSACAO, NUMERODOCUMENTO, VALORLIQUIDO, HIST) ' );
   qSql.SQL.Add( ' VALUES ( ' + IntToStr ( fMain.Empresa ) + ', ' );
   qSql.SQL.Add( IntToStr( nIdEx ) + ' , ' );
   qSql.SQL.Add( qCon.FieldByName( 'PAGREC' ).AsString + ', ' );
   qSql.SQL.Add( IntToStr ( status ) + ', ' );
   qSql.SQL.Add( QuotedStr( qCon.FieldByName( 'CODCXA' ).AsString ) + ' , ' );
   qSql.SQL.Add( QuotedStr( FormatDateTime( 'mm/dd/yyyy', date ) ) + ' , ' );
   if dComp > 0 then qSql.SQL.Add( QuotedStr( FormatDateTime( 'mm/dd/yyyy', dComp ) ) + ' , ' )
   else qSql.SQL.Add( 'null , ' );
   qSql.SQL.Add( QuotedStr( qCon.FieldByName( 'NUMERODOCUMENTO' ).AsString ) + ' , ' );
   qSql.SQL.Add( FloatToStrF( qCon.FieldByName( 'VALORBAIXADO' ).AsFloat, ffGeneral, 15, 2) + ' , ' );
   qSql.SQL.Add( 'null ) ' );
   qSql.ExecSql;
   qCon.Close;

   DecimalSeparator := cDec;

end;


procedure CarregaGrid ( dbGrid : TDbGridEh );
var qSql, qQuery : TQuery;
    i : Integer;
    lVisivel, lTag : Boolean;
    cColOrd : String;
    mArq : TStringList;
    cTagOK : String;
    ColFixa : integer;
begin
  ColFixa           := dbgrid.FrozenCols;
  dbGrid.FrozenCols := 0;

  qSql   := TQuery.Create( nil );
  qQuery := TQuery.Create( nil );
  qSql.DataBasename   := DM.CRM.DatabaseName;
  qQuery.DataBasename := DM.CRM.DatabaseName;

  qSQL.SQL.Clear;
  qSQL.SQL.Add( ' SELECT * FROM CRMCONFIGCOL' );
  qSQL.SQL.Add( ' WHERE CODUSUARIO = '+quotedstr( fMain.usuario ) );
  qSQL.SQL.Add( ' AND TAGGRID = '+IntToStr( dbGrid.Tag ) );
  qSQL.SQL.Add( ' AND CODCOLIGADA = '+IntToStr( fMain.Empresa ) );
  qSQL.SQL.Add( ' ORDER BY SEQ' );
  qSQL.Open;

  if qSQL.Eof then
  begin
     For i := 0 to dbGrid.Columns.Count - 1 do
     begin
         try
           lTag := dbGrid.DataSource.DataSet.FieldByName(dbGrid.Columns[i].FieldName).Tag <> 0;
         except
           lTag := True;
         end;

         if lTag then
         begin
             if dbGrid.Columns[i].Visible then
             begin

                 qSQL.SQL.Clear;
                 qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ, ORDINDICE ) VALUES (' );
                 qSQL.SQL.Add( IntToStr ( fMain.Empresa ) + ', ' );
                 qSQL.SQL.Add( quotedstr( fMain.usuario )+', '+IntToStr( dbGrid.Tag )+', ' );
                 qSQL.SQL.Add( quotedstr( dbGrid.Columns[i].FieldName )+', ' );
                 qSQL.SQL.Add( IntToStr( dbGrid.Columns[i].Width )+' , ' );
                 qSQL.SQL.Add( IntToStr( i )+ ' , ' );

                 // caso for o indice corrente
                 if dbGrid.Columns[i].Title.Font.Color = clRed then
                    qSQL.SQL.Add( '1' )
                 else qSQL.SQL.Add( '0' );

                 qSQL.SQL.Add( ' ) ' );

                 qSQL.ExecSQL;

             end;
         end
         else
         begin
             dbGrid.Columns[i].Visible := False;
         end;


     end;

  end
  else
  begin

     mArq := TStringList.Create;
     mArq.Clear;
     cTagOK := '';

     
     for i := 0 to dbGrid.Columns.Count - 1 do
     begin

         if dbGrid.Columns[i].Title.Font.Color = clRed then
            cColOrd := dbGrid.Columns[i].FieldName;

         lVisivel := False;
         lTag := False;
         qSQL.First;
         while not qSQL.Eof do
         begin

             if qSQL.FieldByName( 'COLUNA' ).AsString =
                dbGrid.Columns[i].FieldName then
             begin

               try
                  lTag := dbGrid.DataSource.DataSet.FieldByName(dbGrid.Columns[i].FieldName).Tag <> 0;
               except
                  lTag := True;
               end;
               if lTag then
               begin
                  lVisivel := True;
                  cTagOK := cTagOK + '.'+dbGrid.Columns[i].FieldName;
               end;
               break;

             end;
             qSQL.Next;

         end;

         if ( not lVisivel ) and ( not lTag ) then
            mArq.Add( EspacosDir( dbGrid.Columns[i].FieldName, 50 )+IntToStr( dbGrid.Columns[i].Width )  );

     end;

     dbGrid.Columns.Clear;

     qSQL.First;
     while not qSQL.Eof do
     begin

         if Pos( qSql.FieldByName( 'COLUNA' ).AsString, cTagOK ) > 0 then
         begin
             dbGrid.Columns.Add;
             dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].FieldName :=
                    qSql.FieldByName( 'COLUNA' ).AsString;
             dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Width :=
                    qSql.FieldByName( 'TAMANHO' ).AsInteger;

             if cColOrd = qSql.FieldByName( 'COLUNA' ).AsString then
                dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Title.Font.Color := clRed;
         end;

         qSQL.Next;

     end;

     // colunas que vão ficar invisivel
     For i := 0 to mArq.Count - 1 do
     begin

         dbGrid.Columns.Add;
         dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].FieldName :=
                    AllTrim( Copy( mArq[i],1,50 ) );
         dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Width :=
                StrToInt( AllTrim( Copy( mArq[i],51,5 ) ) );
         dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Visible := False;

     end;


  end;

  dbGrid.FrozenCols := ColFixa;
end;

procedure CarregaGridj ( dbGrid : TDbGrid );
var qSql, qQuery : TQuery;
    i : Integer;
    lVisivel, lTag : Boolean;
    cColOrd : String;
    mArq : TStringList;
    cTagOK : String;
    ColFixa : integer;
begin
//  ColFixa           := dbgrid.FrozenCols;
//  dbGrid.FrozenCols := 0;

  qSql   := TQuery.Create( nil );
  qQuery := TQuery.Create( nil );
  qSql.DataBasename   := DM.CRM.DatabaseName;
  qQuery.DataBasename := DM.CRM.DatabaseName;

  qSQL.SQL.Clear;
  qSQL.SQL.Add( ' SELECT * FROM CRMCONFIGCOL' );
  qSQL.SQL.Add( ' WHERE CODUSUARIO = '+quotedstr( fMain.usuario ) );
  qSQL.SQL.Add( ' AND TAGGRID = '+IntToStr( dbGrid.Tag ) );
  qSQL.SQL.Add( ' AND CODCOLIGADA = '+IntToStr( fMain.Empresa ) );
  qSQL.SQL.Add( ' ORDER BY SEQ' );
  qSQL.Open;

  if qSQL.Eof then
  begin
     For i := 0 to dbGrid.Columns.Count - 1 do
     begin
         try
           lTag := dbGrid.DataSource.DataSet.FieldByName(dbGrid.Columns[i].FieldName).Tag <> 0;
         except
           lTag := True;
         end;

         if lTag then
         begin
             if dbGrid.Columns[i].Visible then
             begin

                 qSQL.SQL.Clear;
                 qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ, ORDINDICE ) VALUES (' );
                 qSQL.SQL.Add( IntToStr ( fMain.Empresa ) + ', ' );
                 qSQL.SQL.Add( quotedstr( fMain.usuario )+', '+IntToStr( dbGrid.Tag )+', ' );
                 qSQL.SQL.Add( quotedstr( dbGrid.Columns[i].FieldName )+', ' );
                 qSQL.SQL.Add( IntToStr( dbGrid.Columns[i].Width )+' , ' );
                 qSQL.SQL.Add( IntToStr( i )+ ' , ' );

                 // caso for o indice corrente
                 if dbGrid.Columns[i].Title.Font.Color = clRed then
                    qSQL.SQL.Add( '1' )
                 else qSQL.SQL.Add( '0' );

                 qSQL.SQL.Add( ' ) ' );

                 qSQL.ExecSQL;

             end;
         end
         else
         begin
             dbGrid.Columns[i].Visible := False;
         end;


     end;

  end
  else
  begin

     mArq := TStringList.Create;
     mArq.Clear;
     cTagOK := '';

     
     for i := 0 to dbGrid.Columns.Count - 1 do
     begin

         if dbGrid.Columns[i].Title.Font.Color = clRed then
            cColOrd := dbGrid.Columns[i].FieldName;

         lVisivel := False;
         lTag := False;
         qSQL.First;
         while not qSQL.Eof do
         begin

             if qSQL.FieldByName( 'COLUNA' ).AsString =
                dbGrid.Columns[i].FieldName then
             begin

               try
                  lTag := dbGrid.DataSource.DataSet.FieldByName(dbGrid.Columns[i].FieldName).Tag <> 0;
               except
                  lTag := True;
               end;
               if lTag then
               begin
                  lVisivel := True;
                  cTagOK := cTagOK + '.'+dbGrid.Columns[i].FieldName;
               end;
               break;

             end;
             qSQL.Next;

         end;

         if ( not lVisivel ) and ( not lTag ) then
            mArq.Add( EspacosDir( dbGrid.Columns[i].FieldName, 50 )+IntToStr( dbGrid.Columns[i].Width )  );

     end;

     dbGrid.Columns.Clear;

     qSQL.First;
     while not qSQL.Eof do
     begin

         if Pos( qSql.FieldByName( 'COLUNA' ).AsString, cTagOK ) > 0 then
         begin
             dbGrid.Columns.Add;
             dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].FieldName :=
                    qSql.FieldByName( 'COLUNA' ).AsString;
             dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Width :=
                    qSql.FieldByName( 'TAMANHO' ).AsInteger;

             if cColOrd = qSql.FieldByName( 'COLUNA' ).AsString then
                dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Title.Font.Color := clRed;
         end;

         qSQL.Next;

     end;

     // colunas que vão ficar invisivel
     For i := 0 to mArq.Count - 1 do
     begin

         dbGrid.Columns.Add;
         dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].FieldName :=
                    AllTrim( Copy( mArq[i],1,50 ) );
         dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Width :=
                StrToInt( AllTrim( Copy( mArq[i],51,5 ) ) );
         dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Visible := False;

     end;


  end;

//  dbGrid.FrozenCols := ColFixa;
end;


procedure CarregaGridNormal ( dbGrid : TDbGrid );
var qSql, qQuery : TQuery;
    i : Integer;
    lVisivel, lTag : Boolean;
    cColOrd : String;
    mArq : TStringList;
    cTagOK : String;
begin


  qSql   := TQuery.Create( nil );
  qQuery := TQuery.Create( nil );
  qSql.DataBasename   := DM.CRM.DatabaseName;
  qQuery.DataBasename := DM.CRM.DatabaseName;

  qSQL.SQL.Clear;
  qSQL.SQL.Add( ' SELECT * FROM MCCONFIGCOL' );
  qSQL.SQL.Add( ' WHERE CODUSUARIO = '+quotedstr( fMain.Usuario ) );
  qSQL.SQL.Add( ' AND TAGGRID = '+IntToStr( dbGrid.Tag ) );
  qSQL.SQL.Add( ' AND CODCOLIGADA = '+IntToStr( fMain.Empresa ) );
  qSQL.SQL.Add( ' ORDER BY SEQ' );
  qSQL.Open;

  if qSQL.Eof then
  begin
     For i := 0 to dbGrid.Columns.Count - 1 do
     begin
         try
           lTag := dbGrid.DataSource.DataSet.FieldByName(dbGrid.Columns[i].FieldName).Tag <> 0;
         except
           lTag := True;
         end;

         if lTag then
         begin
             if dbGrid.Columns[i].Visible then
             begin

                 qSQL.SQL.Clear;
                 qSQL.SQL.Add( 'INSERT INTO MCCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ, ORDINDICE ) VALUES (' );
                 qSQL.SQL.Add( IntToStr( fMain.Empresa ) + ', ' + quotedstr( fMain.Usuario )+', '+IntToStr( dbGrid.Tag )+', ' );
                 qSQL.SQL.Add( quotedstr( dbGrid.Columns[i].FieldName )+', ' );
                 qSQL.SQL.Add( IntToStr( dbGrid.Columns[i].Width )+' , ' );
                 qSQL.SQL.Add( IntToStr( i )+ ' , ' );

                 // caso for o indice corrente
                 if dbGrid.Columns[i].Title.Font.Color = clRed then
                    qSQL.SQL.Add( '1' )
                 else qSQL.SQL.Add( '0' );

                 qSQL.SQL.Add( ' ) ' );

                 qSQL.ExecSQL;

             end;
         end
         else
         begin
             dbGrid.Columns[i].Visible := False;
         end;


     end;

  end
  else
  begin

     mArq := TStringList.Create;
     mArq.Clear;
     cTagOK := '';


     for i := 0 to dbGrid.Columns.Count - 1 do
     begin

         if dbGrid.Columns[i].Title.Font.Color = clRed then
            cColOrd := dbGrid.Columns[i].FieldName;

         lVisivel := False;
         lTag := False;
         qSQL.First;
         while not qSQL.Eof do
         begin

             if qSQL.FieldByName( 'COLUNA' ).AsString =
                dbGrid.Columns[i].FieldName then
             begin

               try
                  lTag := dbGrid.DataSource.DataSet.FieldByName(dbGrid.Columns[i].FieldName).Tag <> 0;
               except
                  lTag := True;
               end;
               if lTag then
               begin
                  lVisivel := True;
                  cTagOK := cTagOK + '.'+dbGrid.Columns[i].FieldName;
               end;
               break;

             end;
             qSQL.Next;

         end;

         if ( not lVisivel ) and ( not lTag ) then
            mArq.Add( EspacosDir( dbGrid.Columns[i].FieldName, 50 )+IntToStr( dbGrid.Columns[i].Width )  );

     end;

     dbGrid.Columns.Clear;

     qSQL.First;
     while not qSQL.Eof do
     begin

         if Pos( qSql.FieldByName( 'COLUNA' ).AsString, cTagOK ) > 0 then
         begin
             dbGrid.Columns.Add;
             dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].FieldName :=
                    qSql.FieldByName( 'COLUNA' ).AsString;
             dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Width :=
                    qSql.FieldByName( 'TAMANHO' ).AsInteger;

             if cColOrd = qSql.FieldByName( 'COLUNA' ).AsString then
                dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Title.Font.Color := clRed;
         end;

         qSQL.Next;

     end;

     // colunas que vão ficar invisivel
     For i := 0 to mArq.Count - 1 do
     begin

         dbGrid.Columns.Add;
         dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].FieldName :=
                AllTrim( Copy( mArq[i],1,50 ) );
         dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Width :=
                StrToInt( AllTrim( Copy( mArq[i],51,5 ) ) );
         dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Visible := False;

     end;


  end;


end;

function GetDataField( qTab : TQuery ; TypeData : Integer ) : TStrings;
var cCampos : TStrings; i : Integer;
begin

  cCampos := TStringList.create;

  for i := 0 to QTab.Fields.Count - 1 do
  begin

     If QTab.Fields[i].Tag = 1 then
     Begin

        if TypeData = 1 then cCampos.Add( QTab.Fields[i].FieldName )
        else if TypeData = 2 then cCampos.Add( QTab.Fields[i].DisplayLabel )
        else
        begin
           if ( QTab.Fields[i].DataType = ftDate ) or ( QTab.Fields[i].DataType = ftDateTime ) then
              cCampos.Add( 'DATA' )
           else cCampos.Add( 'OUTROS' );
        end;

     end;

  end;
  GetDataField := cCampos;

end;


procedure SalvaGrid ( dbGrid : TDbGridEh; lSomenteTamColuna : Boolean; flag : integer );
var qSql : TQuery;
    i, nSeq : Integer;
begin

  nSeq := 0;
  qSql := TQuery.Create( nil );
  qSql.DataBasename := DM.CRM.DatabaseName;

  if not lSomenteTamColuna then
  begin

      qSQL.SQL.Clear;
      qSQL.SQL.Add( ' DELETE FROM CRMCONFIGCOL' );
      qSQL.SQL.Add( ' WHERE CODUSUARIO = '+quotedstr( fMain.Usuario ) );
      qSQL.SQL.Add( ' AND TAGGRID = '+IntToStr( dbGrid.Tag ) );
      qSQL.SQL.Add( ' AND CODCOLIGADA = '+IntToStr( fMain.Empresa ) );
      qSQL.ExecSql;

       nSeq := 0;

       For i := 0 to dbGrid.Columns.Count - 1 do
       begin

           if dbGrid.Columns[i].Visible then
           begin
               nSeq := nSeq + 1;
               qSQL.SQL.Clear;
               qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ, ORDINDICE ) VALUES (' );
               qSQL.SQL.Add( IntToStr( fMain.Empresa ) + ', ' + quotedstr( fMain.Usuario )+', '+IntToStr( dbGrid.Tag )+', ' );
               qSQL.SQL.Add( quotedstr( dbGrid.Columns[i].FieldName )+', ' );
               qSQL.SQL.Add( IntToStr( dbGrid.Columns[i].Width )+' , ' );
               qSQL.SQL.Add( IntToStr( nSeq )+ ' , ' );

               // caso for o indice corrente
               if dbGrid.Columns[i].Title.Font.Color = clRed then
               begin
                 if flag = 0 then
                    qSQL.SQL.Add( '2' )
                 else
                    qSQL.SQL.Add( '1' )
               end
               else
                 qSQL.SQL.Add( '0' );

               qSQL.SQL.Add( ' ) ' );
               qSQL.ExecSQL;

           end;

       end;

  end
  else
  begin

       For i := 0 to dbGrid.Columns.Count - 1 do
       begin

           if dbGrid.Columns[i].Visible then
           begin
               nSeq := nSeq + 1;
               qSQL.SQL.Clear;
               qSQL.SQL.Add( 'UPDATE CRMCONFIGCOL SET TAMANHO = '+IntToStr( dbGrid.Columns[i].Width ) );

               // caso for o indice corrente
               if dbGrid.Columns[i].Title.Font.Color = clRed then
               begin
                 if flag = 0 then
                    qSQL.SQL.Add( ', ORDINDICE = 2' )
                 else
                    qSQL.SQL.Add( ', ORDINDICE = 1' );
               end
               else
                  qSQL.SQL.Add( ', ORDINDICE = 0' );

               qSQL.SQL.Add( ', SEQ = ' + IntToStr (nSeq) + ' WHERE CODUSUARIO = '+quotedstr( fMain.Usuario ) );
               qSQL.SQL.Add( 'AND TAGGRID = '+IntToStr( dbGrid.Tag ) );
               qSQL.SQL.Add( 'AND COLUNA = '+quotedstr( dbGrid.Columns[i].FieldName ) );
               qSQL.SQL.Add( 'AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
               qSQL.ExecSQL;

           end;

       end;

  end;
end;

procedure SalvaGridj ( dbGrid : TDbGrid; lSomenteTamColuna : Boolean; flag : integer );
var qSql : TQuery;
    i, nSeq : Integer;
begin

  nSeq := 0;
  qSql := TQuery.Create( nil );
  qSql.DataBasename := DM.CRM.DatabaseName;

  if not lSomenteTamColuna then
  begin

      qSQL.SQL.Clear;
      qSQL.SQL.Add( ' DELETE FROM CRMCONFIGCOL' );
      qSQL.SQL.Add( ' WHERE CODUSUARIO = '+quotedstr( fMain.Usuario ) );
      qSQL.SQL.Add( ' AND TAGGRID = '+IntToStr( dbGrid.Tag ) );
      qSQL.SQL.Add( ' AND CODCOLIGADA = '+IntToStr( fMain.Empresa ) );
      qSQL.ExecSql;

       nSeq := 0;

       For i := 0 to dbGrid.Columns.Count - 1 do
       begin

           if dbGrid.Columns[i].Visible then
           begin
               nSeq := nSeq + 1;
               qSQL.SQL.Clear;
               qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ, ORDINDICE ) VALUES (' );
               qSQL.SQL.Add( IntToStr( fMain.Empresa ) + ', ' + quotedstr( fMain.Usuario )+', '+IntToStr( dbGrid.Tag )+', ' );
               qSQL.SQL.Add( quotedstr( dbGrid.Columns[i].FieldName )+', ' );
               qSQL.SQL.Add( IntToStr( dbGrid.Columns[i].Width )+' , ' );
               qSQL.SQL.Add( IntToStr( nSeq )+ ' , ' );

               // caso for o indice corrente
               if dbGrid.Columns[i].Title.Font.Color = clRed then
               begin
                 if flag = 0 then
                    qSQL.SQL.Add( '2' )
                 else
                    qSQL.SQL.Add( '1' )
               end
               else
                 qSQL.SQL.Add( '0' );

               qSQL.SQL.Add( ' ) ' );
               qSQL.ExecSQL;

           end;

       end;

  end
  else
  begin

       For i := 0 to dbGrid.Columns.Count - 1 do
       begin

           if dbGrid.Columns[i].Visible then
           begin
               nSeq := nSeq + 1;
               qSQL.SQL.Clear;
               qSQL.SQL.Add( 'UPDATE CRMCONFIGCOL SET TAMANHO = '+IntToStr( dbGrid.Columns[i].Width ) );

               // caso for o indice corrente
               if dbGrid.Columns[i].Title.Font.Color = clRed then
               begin
                 if flag = 0 then
                    qSQL.SQL.Add( ', ORDINDICE = 2' )
                 else
                    qSQL.SQL.Add( ', ORDINDICE = 1' );
               end
               else
                  qSQL.SQL.Add( ', ORDINDICE = 0' );

               qSQL.SQL.Add( ', SEQ = ' + IntToStr (nSeq) + ' WHERE CODUSUARIO = '+quotedstr( fMain.Usuario ) );
               qSQL.SQL.Add( 'AND TAGGRID = '+IntToStr( dbGrid.Tag ) );
               qSQL.SQL.Add( 'AND COLUNA = '+quotedstr( dbGrid.Columns[i].FieldName ) );
               qSQL.SQL.Add( 'AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
               qSQL.ExecSQL;

           end;

       end;

  end;
end;


function VerificaAponta(codcustom, cnpj : string): integer;
var senha : TLbBlowfish;
    qVerifica, qUpdate : TQuery;
begin

  result := 0;

  senha := TLbBlowfish.Create( nil );
  senha.GenerateKey('Three can keep a secret, if two are dead.CUSTOM');

  qVerifica := TQuery.Create( nil );
  qVerifica.Close;
  qVerifica.SQL.Clear;
  qVerifica.SQL.Add( 'SELECT * FROM SYSDATAFILE2 WHERE CODCUSTOM = ''' + senha.EncryptString ( codcustom ) + '''' );
  try
  begin
    qVerifica.Open;
    if ( senha.DecryptString ( qVerifica.FieldByName( 'ATIVO' ).AsString ) = '2' )then
    begin
     Result := 2;
    end
    else if ( senha.DecryptString ( qVerifica.FieldByName( 'ATIVO' ).AsString ) = '1' )then
    begin
      if ( senha.DecryptString ( qVerifica.FieldByName('CNPJ').AsString )= CNPJ ) and
         ( senha.DecryptString ( qVerifica.FieldByName('CODCUSTOM').AsString )= codcustom )  then
      begin
        Result := 1;
      end
      else
      begin
        MessageDlg('[00009] - Aviso: Customização não autorizada para esta empresa !!!'+#13+#10+'Favor entrar em contato com a RM Limeira !!!', mtWarning, [mbOK], 0);
      end;
    end
    else
    begin
//      ShowMessage('Data Controle: '+ DateTimetoStr( CorporeRM.DataSistema ));
//      ShowMessage('Data Inicial: '+ ( senha.DecryptString ( qVerifica.FieldByName( 'DATAINICIAL' ).AsString ) ));

      if DateTimeToStr( TRUNC(NOW) ) < ( senha.DecryptString ( qVerifica.FieldByName( 'DATAINICIAL' ).AsString ) ) then
      begin
        MessageDlg('[00010] - Aviso: Customização não autorizada para esta empresa !!!'+#13+#10+'Favor entrar em contato com a RM Limeira !!!', mtWarning, [mbOK], 0);
        Result := 2;
      end
      else
      begin
        // Atualiza a Data de Controle
        qUpdate := TQuery.Create( nil );
        qUpdate.Close;
        qUpdate.SQL.Clear;
        qUpdate.SQL.Add('UPDATE SYSDATAFILE2 SET DATACONTROLE='+ QuotedStr( senha.EncryptString ( DateTimetoStr( Trunc(Now) )))+'');
        qUpdate.ExecSQL;

         if ( senha.DecryptString ( qVerifica.FieldByName( 'DATACONTROLE' ).AsString ) ) <= ( senha.DecryptString ( qVerifica.FieldByName( 'DATAEXPIRA' ).AsString ) ) then
         begin
           if ( senha.DecryptString ( qVerifica.FieldByName( 'DATACONTROLE' ).AsString ) ) >= ( senha.DecryptString ( qVerifica.FieldByName( 'DATAINICIAL' ).AsString ) ) then
           begin
              Result := 0;
           end;
         end
         else
         begin
           MessageDlg('[00011] - Aviso: Expirou a data de validade para Demonstração !!!'+#13+#10+'Favor entrar em contato com a RM Limeira !!!', mtWarning, [mbOK], 0);
           Result := 2;
         end;
      end;
    end;
  end;
  except
   begin
    ShowMessage('[00003] - Erro: Aponta Não Importado !!' + #13 + 'Favor Entrar em Contato com o Departamento de Customização !!');
    result := 3;
   end;
 end;

end;


function getcomputer : string;
var
registro : tregistry;
// see windows.pas and WIN32 Help for details
VersionInfo : TOSVersionInfo;

begin
  //  we _must_ set size field, or it won't work
  VersionInfo.dwOSVersionInfoSize := SizeOf(VersionInfo);
  if  GetVersionEx( VersionInfo ) then
  with VersionInfo do
  begin
    case dwPlatformID of
     //Windows 98 ou 95
     //------------------------
     VER_PLATFORM_WIN32_WINDOWS:
        begin
          registro:=tregistry.create;
          registro.RootKey:=HKEY_LOCAL_MACHINE;
          registro.openkey('System\CurrentControlSet\Services\VXD\VNETSUP',false);
          result:=registro.readstring('ComputerName');
        end;
     //Windows 2000
     //-------------------
     VER_PLATFORM_WIN32_NT     :
        begin
          registro:=tregistry.create;
          registro.RootKey:=HKEY_LOCAL_MACHINE;
          registro.openkey('System\CurrentControlSet\Control\ComputerName\ComputerName',false);
          result:=registro.readstring('ComputerName');
        end;
    end;
  end;
end;


function VerificaControle(codempresa : integer; computername, codsistema, username : string): integer;
var senha : TLbBlowfish;
    qVerifica, qLogin, qMaxLogin, qInsereLogin, qNroLogin : TQuery;
    vcontrole1, vcontrole2, vcontrole3, vcontrolecgc : integer;
begin

  senha := TLbBlowfish.Create( nil );
  senha.GenerateKey('Three can keep a secret, if two are dead.CUSTOM');

  qVerifica := TQuery.Create( nil );
  qVerifica.DatabaseName := DM.CRM.DatabaseName;
  qVerifica.Close;
  qVerifica.SQL.Clear;
  qVerifica.SQL.Add( 'SELECT * FROM GEMPRESAS' );
  qVerifica.SQL.Add( 'WHERE CODEMPRESA = 1 ');
//  qVerifica.SQL.SaveToFile('c:\empresa.sql');
  try
  begin
    qVerifica.Open;

    if qVerifica.FieldByName('TIPOEMPRESA').AsInteger = 1 then
      begin
        vcontrole1   := ( ( ( qVerifica.Fieldbyname('MAXACESSOS').AsInteger * 560 ) + ( ( 1200 - 240 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (-89) );
        vcontrole2   := ( ( ( qVerifica.Fieldbyname('CODEMPRESA').AsInteger * 890 ) + ( ( 1200 - 640 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (98) );
        vcontrole3   := ( ( ( strtoint ( copy ( qVerifica.Fieldbyname('CNPJ').AsString,17,2 ) ) * 60 ) + ( ( 1500 - 233 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (-75) );
        vcontrolecgc := ( ( ( strtoint ( copy ( qVerifica.Fieldbyname('CNPJ').AsString,8,3 ) ) * 45 ) + ( ( 1400 - 322 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (23) );
      end
     else
      begin
        vcontrole1   := ( ( ( qVerifica.Fieldbyname('MAXACESSOS').AsInteger * 560 ) + ( ( 1200 - 240 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (-89) );
        vcontrole2   := ( ( ( qVerifica.Fieldbyname('CODEMPRESA').AsInteger * 890 ) + ( ( 1200 - 640 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (98) );
        vcontrole3   := ( ( ( strtoint ( copy ( qVerifica.Fieldbyname('CNPJ').AsString,13,2 ) ) * 60 ) + ( ( 1500 - 233 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (-75) );
        vcontrolecgc := ( ( ( strtoint ( copy ( qVerifica.Fieldbyname('CNPJ').AsString,5,3 ) ) * 45 ) + ( ( 1400 - 322 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (23) );
      end;

    if (( qVerifica.FieldByName( 'CONTROLE1' ).AsInteger = vcontrole1 ) and
        ( qVerifica.FieldByName( 'CONTROLE2' ).AsInteger = vcontrole2 ) and
        ( qVerifica.FieldByName( 'CONTROLE3' ).AsInteger = vcontrole3 ) and
        ( qVerifica.FieldByName( 'CONTROLACGC' ).AsInteger = vcontrolecgc )) then
      begin

        qMaxLogin := TQuery.Create( nil );
        qMaxLogin.DatabaseName := DM.CRM.DatabaseName;
        qMaxLogin.Close;
        qMaxLogin.SQL.Clear;
        qMaxLogin.SQL.Add( 'SELECT COUNT(*) MAXACESSOS FROM SYSLOGIN' );
        qMaxLogin.Open;

        if qMaxLogin.Fieldbyname('MAXACESSOS').AsInteger < qVerifica.Fieldbyname('MAXACESSOS').AsInteger then
          begin
            qLogin := TQuery.Create( nil );
            qLogin.DatabaseName := DM.CRM.DatabaseName;
            qLogin.Close;
            qLogin.SQL.Clear;
            qLogin.SQL.Add( 'SELECT * FROM SYSLOGIN' );
            qLogin.SQL.Add( 'WHERE COMPUTERNAME = ' + quotedstr(computername) );
            qLogin.SQL.Add( 'AND CODSISTEMA = ' + quotedstr(codsistema) );
            qLogin.Open;

            if qLogin.RecordCount > 0 then
              begin
               ShowMessage('[00004] - Aviso: Este Computador ja Esta com Uma Estação' + #13 + ' Deste Aplicativo em Uso !!');
               Result := 2;
              end
             else
              begin
                qNroLogin := TQuery.Create( nil );
                qNroLogin.DatabaseName := DM.CRM.DatabaseName;
                qNroLogin.Close;
                qNroLogin.SQL.Clear;
                qNroLogin.SQL.Add( 'SELECT (ISNULL(MAX(LOGINID),0) + 1) AS IDLOGIN FROM SYSLOGIN' );
                qNroLogin.Open;

                qInsereLogin := TQuery.Create( nil );
                qInsereLogin.DatabaseName := DM.CRM.DatabaseName;
                qInsereLogin.Close;
                qInsereLogin.SQL.Clear;
                qInsereLogin.SQL.Add( 'INSERT INTO SYSLOGIN (LOGINID,USERNAME,COMPUTERNAME,CODSISTEMA,LOGINTIME)' );
                qInsereLogin.SQL.Add( 'VALUES (' + qNroLogin.Fieldbyname('IDLOGIN').AsString + ',' + quotedstr(username) + ',' + quotedstr(getcomputer) + ',' + QuotedStr ( codsistema ) + ',' + 'getdate()' + ')' );
//                qInsereLogin.SQL.SaveToFile( 'C:\tgeste.sql' );
                qInsereLogin.ExecSQL;

                Result := 1;
              end;
          end
         else
          begin
            ShowMessage('[00005] - Erro: Exedeu o Número de Acessos Simultaneos !!');
            Result := 2;
          end;
      end
     else
      begin
        MessageDlg('[00012] - Erro: Parametros Globais Inválidos !!', mtError, [mbOK], 0);
        Result := 2;
      end;
   end;
  except
   begin
    ShowMessage('[00006] - Erro: Aponta Não Importado !!' + #13 + 'Favor Entrar em Contato com o Departamento de Informática !!');
    Result := 2;
   end;
 end;

end;


function VerificaEmpresa(codempresa : integer): integer;
var qVerifica : TQuery;
    vcontrole1, vcontrole2, vcontrole3, vcontrolecgc : integer;
begin

  qVerifica := TQuery.Create( nil );
  qVerifica.DatabaseName := DM.CRM.DatabaseName;
  qVerifica.Close;
  qVerifica.SQL.Clear;
  qVerifica.SQL.Add( 'SELECT * FROM GEMPRESAS' );
  qVerifica.SQL.Add( 'WHERE CODEMPRESA = ' + inttostr(codempresa) );
  try
  begin
    qVerifica.Open;

    if qVerifica.FieldByName('TIPOEMPRESA').AsInteger = 1 then
      begin
        vcontrole1   := ( ( ( qVerifica.Fieldbyname('MAXACESSOS').AsInteger * 560 ) + ( ( 1200 - 240 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (-89) );
        vcontrole2   := ( ( ( qVerifica.Fieldbyname('CODEMPRESA').AsInteger * 890 ) + ( ( 1200 - 640 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (98) );
        vcontrole3   := ( ( ( strtoint ( copy ( qVerifica.Fieldbyname('CNPJ').AsString,17,2 ) ) * 60 ) + ( ( 1500 - 233 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (-75) );
        vcontrolecgc := ( ( ( strtoint ( copy ( qVerifica.Fieldbyname('CNPJ').AsString,8,3 ) ) * 45 ) + ( ( 1400 - 322 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (23) );
      end
     else
      begin
        vcontrole1   := ( ( ( qVerifica.Fieldbyname('MAXACESSOS').AsInteger * 560 ) + ( ( 1200 - 240 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (-89) );
        vcontrole2   := ( ( ( qVerifica.Fieldbyname('CODEMPRESA').AsInteger * 890 ) + ( ( 1200 - 640 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (98) );
        vcontrole3   := ( ( ( strtoint ( copy ( qVerifica.Fieldbyname('CNPJ').AsString,13,2 ) ) * 60 ) + ( ( 1500 - 233 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (-75) );
        vcontrolecgc := ( ( ( strtoint ( copy ( qVerifica.Fieldbyname('CNPJ').AsString,5,3 ) ) * 45 ) + ( ( 1400 - 322 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (23) );
      end;

    if (( qVerifica.FieldByName( 'CONTROLE1' ).AsInteger = vcontrole1 ) and
        ( qVerifica.FieldByName( 'CONTROLE2' ).AsInteger = vcontrole2 ) and
        ( qVerifica.FieldByName( 'CONTROLE3' ).AsInteger = vcontrole3 ) and
        ( qVerifica.FieldByName( 'CONTROLACGC' ).AsInteger = vcontrolecgc )) then
      begin
        Result := 1;
      end
     else
      begin
        MessageDlg('[00013] - Erro: Parametros Globais Inválidos !!', mtError, [mbOK], 0);
        Result := 2;
      end;
   end;
  except
   begin
    ShowMessage('[00007] - Erro: Aponta Não Importado !!' + #13 + 'Favor Entrar em Contato com o Departamento de Informática !!');
    Result := 2;
   end;
 end;

end;

procedure GeraCompl( cTabela, cChave, cVlrChave : String) ;
var qDados, qAux, qAux2 : TQuery; cDec : Char;
begin
   //try
   begin
     cDec := DecimalSeparator;
     DecimalSeparator := '.';

     qAux   := Tquery.Create( nil );
     qAux2  := Tquery.Create( nil );
     qDados := Tquery.Create( nil );

     qAux.DataBaseName   := dm.CRM.DataBaseName;
     qAux2.DataBaseName  := dm.CRM.DataBaseName;
     qDados.DataBaseName := dm.CRM.DataBaseName;

     qAux2.Close;
     qAux2.SQL.Clear;
     qAux2.SQL.Add( 'INSERT INTO '+cTabela+' ( ' + cChave );
     qAux2.SQL.Add( ' ) VALUES ( '+cVlrChave );
     qAux2.SQL.Add( ' ) ' );
     //qAux2.SQL.SaveToFile( 'c:\teste.sql');
     qAux2.ExecSql;

     DecimalSeparator := cDec;


     qAux := nil;
     qAux.Free;

     qAux2 := nil;
     qAux2.Free;

     qDados.Close;
     qDados := nil;
     qDados.Free;
   end
//   Except
//   begin

//   end
//   end;
end;

function ColigadaCliente(const codcof: string): string;
var qSelect : TQuery;
begin

  Result := '';

  qSelect := TQuery.Create( nil );
  qSelect.DatabaseName := DM.CRM.DatabaseName;
  qSelect.Close;
  qSelect.SQL.Clear;
  qSelect.SQL.Add( ' SELECT CODCOLIGADA FROM FCFO WHERE CODCFO = ' + QuotedStr ( codcof ) );
  qSelect.Open;

  Result := qSelect.FieldByName ( 'CODCOLIGADA' ).AsString;

end;

function valorAutomatico(codautoinc, aplicacao : string; Atualiza: Boolean = True) : integer;
var qUpdate, qUltReg : TQuery;
begin
  qUpdate := TQuery.Create( nil );
  qUpdate.DatabaseName := DM.CRM.DatabaseName;

  qUltReg := TQuery.Create( nil );
  qUltReg.DatabaseName := DM.CRM.DatabaseName;

  qUltReg.Close;
  qUltReg.SQL.Clear;
  qUltReg.SQL.Add( ' SELECT VALAUTOINC, CODCOLIGADA FROM GAUTOINC WHERE CODSISTEMA = ' + QuotedStr ( aplicacao ) );
  qUltReg.SQL.Add( ' AND CODAUTOINC = ' + QuotedStr( codautoinc ) + ' AND CODCOLIGADA = 0' );
  qUltReg.Open;

  if qUltReg.RecordCount > 0 then
  begin
    qUpdate.Close;
    qUpdate.SQL.Clear;
    qUpdate.SQL.Add( ' UPDATE GAUTOINC SET VALAUTOINC = ' + IntToStr ( qUltReg.FieldByName ('VALAUTOINC').AsInteger + 1 ) + ' WHERE ' );
    qUpdate.SQL.Add( ' CODAUTOINC = ' + QuotedStr ( codautoinc ) + ' AND CODCOLIGADA = 0' );
    qUpdate.SQL.Add( ' AND CODSISTEMA = ' + QuotedStr(aplicacao) );

    if Atualiza then
      qUpdate.ExecSQL;

    Result := qUltReg.FieldByName ('VALAUTOINC').AsInteger + 1;
  end
  else
  begin
    qUltReg.Close;
    qUltReg.SQL.Clear;
    qUltReg.SQL.Add( ' SELECT VALAUTOINC FROM GAUTOINC WHERE CODSISTEMA = ' + QuotedStr ( aplicacao ) );
    qUltReg.SQL.Add( ' AND CODAUTOINC = ' + QuotedStr( codautoinc ) + ' AND CODCOLIGADA = ' + IntToStr (fmain.Empresa) );
    qUltReg.Open;

    qUpdate.Close;
    qUpdate.SQL.Clear;
    qUpdate.SQL.Add( ' UPDATE GAUTOINC SET VALAUTOINC = ' + IntToStr ( qUltReg.FieldByName ('VALAUTOINC').AsInteger + 1 ) + ' WHERE ' );
    qUpdate.SQL.Add( ' CODAUTOINC = ' + QuotedStr ( codautoinc ) + ' AND CODCOLIGADA = ' + IntToStr ( fMain.Empresa ) );
    qUpdate.SQL.Add( ' AND CODSISTEMA = ' + QuotedStr(aplicacao) );

    if Atualiza then
      qUpdate.ExecSQL;

    Result := qUltReg.FieldByName ('VALAUTOINC').AsInteger + 1;
  end;

  qUpdate.Free;
  qUltReg.Free;
end;

function valorAutomaticoAlias2(codautoinc, aplicacao : string) : integer;
var qUpdate, qUltReg : TQuery;
begin
  qUpdate := TQuery.Create( nil );
  qUpdate.DatabaseName := DM.CRMGerencial.DatabaseName;

  qUltReg := TQuery.Create( nil );
  qUltReg.DatabaseName := DM.CRMGerencial.DatabaseName;

  qUltReg.Close;
  qUltReg.SQL.Clear;
  qUltReg.SQL.Add( ' SELECT VALAUTOINC, CODCOLIGADA FROM GAUTOINC WHERE CODSISTEMA = ' + QuotedStr ( aplicacao ) );
  qUltReg.SQL.Add( ' AND CODAUTOINC = ' + QuotedStr( codautoinc ) + ' AND CODCOLIGADA = 0' );
  qUltReg.Open;

  if qUltReg.RecordCount > 0 then
  begin
    qUpdate.Close;
    qUpdate.SQL.Clear;
    qUpdate.SQL.Add( ' UPDATE GAUTOINC SET VALAUTOINC = ' + IntToStr ( qUltReg.FieldByName ('VALAUTOINC').AsInteger + 1 ) + ' WHERE ' );
    qUpdate.SQL.Add( ' CODAUTOINC = ' + QuotedStr ( codautoinc ) + ' AND CODCOLIGADA = 0' );
    qUpdate.SQL.Add( ' AND CODSISTEMA = ' + QuotedStr(aplicacao) );
    qUpdate.ExecSQL;

    Result := qUltReg.FieldByName ('VALAUTOINC').AsInteger + 1;
  end
  else
  begin
    qUltReg.Close;
    qUltReg.SQL.Clear;
    qUltReg.SQL.Add( ' SELECT VALAUTOINC FROM GAUTOINC WHERE CODSISTEMA = ' + QuotedStr ( aplicacao ) );
    qUltReg.SQL.Add( ' AND CODAUTOINC = ' + QuotedStr( codautoinc ) + ' AND CODCOLIGADA = ' + IntToStr (fmain.Empresa) );
    qUltReg.Open;

    qUpdate.Close;
    qUpdate.SQL.Clear;
    qUpdate.SQL.Add( ' UPDATE GAUTOINC SET VALAUTOINC = ' + IntToStr ( qUltReg.FieldByName ('VALAUTOINC').AsInteger + 1 ) + ' WHERE ' );
    qUpdate.SQL.Add( ' CODAUTOINC = ' + QuotedStr ( codautoinc ) + ' AND CODCOLIGADA = ' + IntToStr ( fMain.Empresa ) );
    qUpdate.SQL.Add( ' AND CODSISTEMA = ' + QuotedStr(aplicacao) );
    qUpdate.ExecSQL;

    Result := qUltReg.FieldByName ('VALAUTOINC').AsInteger + 1;
  end;

  qUpdate.Free;
  qUltReg.Free;
end;

function NomeCampo(Nome, tabela: string): string;
var aux, NomeTabela : string;
    Aux1 : integer;
begin

    aux1 := Pos ('FROM', UpperCase ( Tabela ) );

    NomeTabela := Copy( Tabela, aux1 + 5, 30 );

    aux1 := Pos ('WHERE', UpperCase ( NomeTabela ) );

    if aux1 > 0 then
       NomeTabela := Copy( NomeTabela, 0, Aux1 - 1 );

    aux1 := Pos (#13, UpperCase ( NomeTabela ) );

    if aux1 > 0 then
       NomeTabela := Copy( NomeTabela, 0, Aux1 - 1 );

    aux := UpperCase ( AllTrim ( NomeTabela ) ) + '.' + Nome;

    result := aux;
end;

Procedure NomeCampoForm(NomeForm : TForm; query : TQuery; aux, hint : string);
var i : integer;

begin
  for i := 0 to NomeForm.ComponentCount -1 do
  begin
    if NomeForm.Components[i] is TDBEdit then
    begin
       if aux = NomeForm.Components[i].Name then
          fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TDBEdit(NomeForm.Components[i]).DataField, query.Text ) ) );
    end
    else if NomeForm.Components[i] is TDBText then
    begin
         if aux = NomeForm.Components[i].Name then
            fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TDBText(NomeForm.Components[i]).DataField, query.Text )  ) );
    end
    else if NomeForm.Components[i] is TDBImage then
    begin
         if aux = NomeForm.Components[i].Name then
            fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TDBImage(NomeForm.Components[i]).DataField, query.Text )  ) );
    end
    else if NomeForm.Components[i] is TDBDateEdit then
    begin
         if aux = NomeForm.Components[i].Name then
            fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TDBDateEdit(NomeForm.Components[i]).DataField, query.Text )  ) );
    end
    else if NomeForm.Components[i] is TDBComboBoxEh then
    begin
         if aux = NomeForm.Components[i].Name then
            fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TDBComboBoxEh(NomeForm.Components[i]).DataField, query.Text )  ) );
    end
    else if NomeForm.Components[i] is TDBMemo then
    begin
         if aux = NomeForm.Components[i].Name then
            fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TDBMemo(NomeForm.Components[i]).DataField, query.Text )  ) );
    end
    else if NomeForm.Components[i] is TDBCheckBox then
    begin
         if aux = NomeForm.Components[i].Name then
            fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TDBCheckBox(NomeForm.Components[i]).DataField, query.Text )  ) );
    end
    else if NomeForm.Components[i] is TRxDBLookupCombo then
    begin
         if aux = NomeForm.Components[i].Name then
            fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TRxDBLookupCombo(NomeForm.Components[i]).DataField, query.Text )  ) );
    end
    else if NomeForm.Components[i] is TJvDBLookupCombo then
    begin
         if aux = NomeForm.Components[i].Name then
            fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TJvDBLookupCombo(NomeForm.Components[i]).DataField, query.Text )  ) );
    end
    else if NomeForm.Components[i] is TDBRichEdit then
    begin
         if aux = NomeForm.Components[i].Name then
            fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TDBRichEdit(NomeForm.Components[i]).DataField, query.Text )  ) );
    end
    else if NomeForm.Components[i] is TJvDBComboBox then
    begin
         if aux = NomeForm.Components[i].Name then
            fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TJvDBComboBox(NomeForm.Components[i]).DataField, query.Text )  ) );
    end
    else if NomeForm.Components[i] is TJvDBDateEdit then
    begin
         if aux = NomeForm.Components[i].Name then
            fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TJvDBDateEdit(NomeForm.Components[i]).DataField, query.Text )  ) );
    end
    else if NomeForm.Components[i] is TDBLookupComboboxEh then
    begin
       if aux = NomeForm.Components[i].Name then
          fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TDBLookupComboboxEh(NomeForm.Components[i]).DataField, query.Text ) ) );
    end;
  end;
end;

procedure Imprimir(Orientacao: integer ; dbgrid : TDBGridEh ; print : TPrintDBGridEh );
var qColigada : TQuery;
begin

    qColigada := TQuery.Create( nil );

    with qColigada do
    begin
      Close;
      DatabaseName := DM.CRM.DatabaseName;
      SQL.Clear;
      SQL.Text := 'Select * from GCOLIGADA WHERE CODCOLIGADA = ' + '''' + IntToStr(fMain.Empresa) + '''';
      Open;

      With Print.PageHeader.LeftText do
      begin
        Clear;
        Add(FieldByName('NOMEFANTASIA').AsString + ' - C.N.P.J.:' + FieldByName('CGC').AsString + ' - I.E.:' + FieldByName('INSCRICAOESTADUAL').AsString);
        Add(FieldByName('RUA').AsString + ', ' + FieldByName('NUMERO').AsString + ' - ' + FieldByName('COMPLEMENTO').AsString + '  ' + FieldByName('BAIRRO').AsString + ' - CEP ' + FieldByName('CEP').AsString);
        Add(FieldByName('CIDADE').AsString + ' / ' + FieldByName('ESTADO').AsString + ' - ' + 'FONE/FAX ' + FieldByName('TELEFONE').AsString + ' / ' + FieldByName('FAX').AsString);
        Add('');
    end;
  end;

  If Orientacao = 0 then
     PrinterPreview.Orientation := poLandscape
  Else
     PrinterPreview.Orientation := poPortrait;

  Print.Preview;
end;

function IsInteger(TestaString: String) : boolean;
begin
  try
    result := true;
    StrToInt(TestaString);
  except
    On EConvertError do
       result := False;
    else
       result := True;
    end;
end;

function RecortaCampoAntesBarra(Nome: string): string;
var Campo : string;
    Aux1 : integer;
begin

    aux1 := Pos ('/', UpperCase ( nome ) );

    Campo := Copy( nome, 1, aux1 - 1 );

    result := Campo;
end;

//retira caracteres específicos de uma string...
function RetiraCaracter(texto : string) : string;
var i: integer;
    s: string;
begin
  s := '';
  for i := 1 To Length(texto) Do
  begin
    if not (texto[I] in ['-', '.', '/']) then
    begin
      S := S + Copy(texto, I, 1);
    end;
  end;
  result := S;
end;

procedure geraImposto( idmov:integer );
var qConsultaTTMV, qConsultaMOV, qConsultaITMMOV, qConsultaPrd, qConsultaTrb: TQuery;
    FATORREDUCAO : DOUBLE;
    tributo, MODALIDADE: string;
begin
  FATORREDUCAO := 0;

  tributo := '';

  qConsultaMOV := TQuery.Create(nil);
  qConsultaMOV.DatabaseName := DM.CRM.DatabaseName;

  qConsultaTrb:= TQuery.Create(nil);
  qConsultaTrb.DatabaseName := DM.CRM.DatabaseName;

  qConsultaITMMOV := TQuery.Create(nil);
  qConsultaITMMOV.DatabaseName := DM.CRM.DatabaseName;

  qConsultaPrd := TQuery.Create(nil);
  qConsultaPrd.DatabaseName := DM.CRM.DatabaseName;

  qConsultaTTMV := TQuery.Create(nil);
  qConsultaTTMV.DatabaseName := DM.CRM.DatabaseName;

  qConsultaMOV.Close;
  qConsultaMOV.SQL.Clear;

  qConsultaMOV.SQL.Add( ' SELECT * FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qConsultaMOV.SQL.Add( ' AND IDMOV =  ' + IntToStr( idmov ) );
  qConsultaMOV.Open;

  qConsultaITMMOV.Close;
  qConsultaITMMOV.SQL.Clear;

  qConsultaITMMOV.SQL.Add( ' SELECT * FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qConsultaITMMOV.SQL.Add( ' AND IDMOV =  ' + IntToStr( idmov ) );
  qConsultaITMMOV.Open;


  while not qConsultaITMMOV.Eof do
  begin

    qConsultaTTMV.Close;
    qConsultaTTMV.SQL.Clear;
    qConsultaTTMV.SQL.Add( ' SELECT * FROM TTRBTMV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qConsultaTTMV.SQL.Add( ' AND CODTMV = ' + QuotedStr( DM.qParTotal.FieldByName( 'CODTMVMAE' ).AsString ) );
    qConsultaTTMV.Open;

    while not qConsultaTTMV.Eof do
    begin
      if tributo <> '' then tributo := tributo + ',';

      tributo := tributo + QuotedStr( qConsultaTTMV.FieldByName( 'CODTRB' ).AsString );

      if qConsultaTTMV.FieldByName( 'ACHARALIQUOTA' ).AsString = 'P' then
      begin

        qConsultaPrd.Close;

        qConsultaPrd.SQL.Clear;
        qConsultaPrd.SQL.Add( ' SELECT * FROM TTRBPRD WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
        qConsultaPrd.SQL.Add( ' AND IDPRD = ' + IntToStr( qConsultaITMMOV.FieldByName( 'IDPRD' ).AsInteger ) );
        qConsultaPrd.SQL.Add( ' AND CODTRB = ' + QuotedStr( qConsultaTTMV.FieldByName( 'CODTRB' ).AsString ) );
        qConsultaPrd.Open;

        if not qConsultaPrd.IsEmpty then
        begin
          qConsultaTrb.Close;
          qConsultaTrb.SQL.Clear;
          qConsultaTrb.SQL.Add( ' SELECT * FROM CRMTTRBMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
          qConsultaTrb.SQL.Add( ' AND IDMOV =  '+ IntToStr( idmov ) );
          qConsultaTrb.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr( qConsultaITMMOV.FieldByName( 'NSEQITMMOV' ).AsInteger ) );
          qConsultaTrb.SQL.Add( ' AND CODTRB = ' + QuotedStr( qConsultaTTMV.FieldByName( 'CODTRB' ).AsString ) );
          qConsultaTrb.Open;

          IF qConsultaTrb.IsEmpty THEN
          BEGIN

            InsertMov( 'CRMTTRBMOV', 'CODCOLIGADA;IDMOV;NSEQITMMOV;CODTRB;BASEDECALCULO;ALIQUOTA;VALOR;BASEDECALCULOCALCULADA;EDITADO;VLRISENTO;CODRETENCAO;TIPORECOLHIMENTO;' +
                                     'CODTRBBASE;SITTRIBUTARIA;RECMODIFIEDBY;RECMODIFIEDON',
                                   VarArrayOf( [ fMain.Empresa, idmov, qConsultaITMMOV.FieldByName( 'NSEQITMMOV' ).AsInteger, qConsultaTTMV.FieldByName( 'CODTRB' ).AsString,
                                                 FormataFloatSQL( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat ) ,
                                                 FormataFloatSQL( qConsultaPrd.FieldByName( 'ALIQUOTA' ).AsFloat ),
                                                 FormataFloatSQL( ( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat  ) * ( qConsultaPrd.FieldByName( 'ALIQUOTA' ).AsFloat /100 ) ),
                                                 FormataFloatSQL( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat ) ,
                                                 0, 0, qConsultaTTMV.FieldByName( 'CODRETENCAO' ).AsString, qConsultaTTMV.FieldByName( 'TIPORECOLHIMENTO' ).AsString,
                                                 qConsultaTTMV.FieldByName( 'CODTRBBASE' ).AsString, qConsultaTTMV.FieldByName( 'SITTRIBUTARIA' ).AsString,
                                                 fMain.Usuario, FormatDateTime( 'MM/DD/YYYY', TRUNC( NOW ) )

                                   ] )
            );
          END
          ELSE
          BEGIN
            qConsultaTrb.Close;
            qConsultaTrb.SQL.Clear;
            qConsultaTrb.SQL.Add( ' UPDATE CRMTTRBMOV SET BASEDECALCULO = ' + FormataFloatSQL( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat ) );
            qConsultaTrb.SQL.Add( ' , ALIQUOTA = ' +  FormataFloatSQL( qConsultaPrd.FieldByName( 'ALIQUOTA' ).AsFloat ) );
            qConsultaTrb.SQL.Add( ' , VALOR = ' + FormataFloatSQL( ( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat  ) * ( qConsultaPrd.FieldByName( 'ALIQUOTA' ).AsFloat /100 ) ) );
            qConsultaTrb.SQL.Add( ' , BASEDECALCULOCALCULADA = ' + FormataFloatSQL( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat ) );
            qConsultaTrb.SQL.Add( ' , EDITADO = 0 ,  CODRETENCAO = ' + QuotedStr( qConsultaTTMV.FieldByName( 'CODRETENCAO' ).AsString ) );
            qConsultaTrb.SQL.Add( ' , TIPORECOLHIMENTO = ' + QuotedStr( qConsultaTTMV.FieldByName( 'TIPORECOLHIMENTO' ).AsString ) );
//            qConsultaTrb.SQL.Add( ' , CODTRBBASE = ' +  QuotedStr(qConsultaTTMV.FieldByName( 'CODTRBBASE' ).AsString) );
            qConsultaTrb.SQL.Add( ' , SITTRIBUTARIA = ' +  QuotedStr( qConsultaTTMV.FieldByName( 'SITTRIBUTARIA' ).AsString ) );
            qConsultaTrb.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
            qConsultaTrb.SQL.Add( ' AND IDMOV =  '+ IntToStr( idmov ) );
            qConsultaTrb.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr( qConsultaITMMOV.FieldByName( 'NSEQITMMOV' ).AsInteger ) );
            qConsultaTrb.SQL.Add( ' AND CODTRB = ' + QuotedStr( qConsultaTTMV.FieldByName( 'CODTRB' ).AsString ) );
            qConsultaTrb.ExecSQL;
          END;

        end;
      end;

      if qConsultaTTMV.FieldByName( 'ACHARALIQUOTA' ).AsString = 'N' then
      begin

        IF qConsultaTTMV.FieldByName( 'CODTRB' ).AsString = 'ICMS' THEN
           MODALIDADE := '3'
        ELSE
           MODALIDADE := '';


        qConsultaPrd.Close;
        qConsultaPrd.SQL.Clear;
        qConsultaPrd.SQL.Add( ' SELECT * FROM DNATUREZA WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
        qConsultaPrd.SQL.Add( ' AND IDNAT = ' + IntToStr( qConsultaITMMOV.FieldByName( 'IDNAT' ).AsInteger ) );
        qConsultaPrd.Open;

        if ( qConsultaPrd.FieldByName( 'FATORICMS' ).AsFloat > 0 ) then
            FATORREDUCAO := qConsultaPrd.FieldByName( 'FATORICMS' ).AsFloat /100
        else
            FATORREDUCAO := 1;        

        if not qConsultaPrd.IsEmpty then
        begin
          qConsultaTrb.Close;
          qConsultaTrb.SQL.Clear;
          qConsultaTrb.SQL.Add( ' SELECT * FROM CRMTTRBMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
          qConsultaTrb.SQL.Add( ' AND IDMOV =  '+ IntToStr( idmov ) );
          qConsultaTrb.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr( qConsultaITMMOV.FieldByName( 'NSEQITMMOV' ).AsInteger ) );
          qConsultaTrb.SQL.Add( ' AND CODTRB = ' + QuotedStr( qConsultaTTMV.FieldByName( 'CODTRB' ).AsString ) );
          qConsultaTrb.Open;

          IF qConsultaTrb.IsEmpty THEN
          BEGIN
            InsertMov( 'CRMTTRBMOV', 'CODCOLIGADA;IDMOV;NSEQITMMOV;CODTRB;BASEDECALCULO;ALIQUOTA;VALOR;BASEDECALCULOCALCULADA;EDITADO;VLRISENTO;CODRETENCAO;TIPORECOLHIMENTO;' +
                                     'CODTRBBASE;SITTRIBUTARIA;RECMODIFIEDBY;RECMODIFIEDON;MODALIDADEBC',
                                   VarArrayOf( [ fMain.Empresa, idmov, qConsultaITMMOV.FieldByName( 'NSEQITMMOV' ).AsInteger, qConsultaTTMV.FieldByName( 'CODTRB' ).AsString,
                                                 FormataFloatSQL( ( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat ) * ( 1 - FATORREDUCAO ) ) ,
                                                 FormataFloatSQL( qConsultaPrd.FieldByName( 'ALIQICMS' ).AsFloat ),
                                                 FormataFloatSQL( ( ( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat  ) * ( 1 - FATORREDUCAO ) )* ( qConsultaPrd.FieldByName( 'ALIQICMS' ).AsFloat /100 ) ),
                                                 FormataFloatSQL( ( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat ) * ( 1 - FATORREDUCAO ) ),
                                                 0, 0, qConsultaTTMV.FieldByName( 'CODRETENCAO' ).AsString, qConsultaTTMV.FieldByName( 'TIPORECOLHIMENTO' ).AsString,
                                                 qConsultaTTMV.FieldByName( 'CODTRBBASE' ).AsString, qConsultaTTMV.FieldByName( 'SITTRIBUTARIA' ).AsString,
                                                 fMain.Usuario, FormatDateTime( 'MM/DD/YYYY', TRUNC( NOW ) ), MODALIDADE

                                   ] )
             );
          END
          ELSE
          BEGIN
            qConsultaTrb.Close;
            qConsultaTrb.SQL.Clear;
            qConsultaTrb.SQL.Add( ' UPDATE CRMTTRBMOV SET BASEDECALCULO = ' + FormataFloatSQL( ( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat ) * ( 1 - FATORREDUCAO ) ) );
            qConsultaTrb.SQL.Add( ' , ALIQUOTA = ' +  FormataFloatSQL( qConsultaPrd.FieldByName( 'ALIQICMS' ).AsFloat ) );
            qConsultaTrb.SQL.Add( ' , VALOR = ' + FormataFloatSQL( ( ( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat  ) * ( 1 - FATORREDUCAO ) ) * ( qConsultaPrd.FieldByName( 'ALIQICMS' ).AsFloat /100 ) ) );
            qConsultaTrb.SQL.Add( ' , BASEDECALCULOCALCULADA = ' + FormataFloatSQL( ( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat )* ( 1 - FATORREDUCAO ) ) );
            qConsultaTrb.SQL.Add( ' , EDITADO = 0 ,  CODRETENCAO = ' + QuotedStr( qConsultaTTMV.FieldByName( 'CODRETENCAO' ).AsString ) );
            qConsultaTrb.SQL.Add( ' , TIPORECOLHIMENTO = ' + QuotedStr( qConsultaTTMV.FieldByName( 'TIPORECOLHIMENTO' ).AsString ) );
//            qConsultaTrb.SQL.Add( ' , CODTRBBASE = ' +  QuotedStr(qConsultaTTMV.FieldByName( 'CODTRBBASE' ).AsString) );
            qConsultaTrb.SQL.Add( ' , SITTRIBUTARIA = ' +  QuotedStr( qConsultaTTMV.FieldByName( 'SITTRIBUTARIA' ).AsString ) );
            qConsultaTrb.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
            qConsultaTrb.SQL.Add( ' AND IDMOV =  '+ IntToStr( idmov ) );
            qConsultaTrb.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr( qConsultaITMMOV.FieldByName( 'NSEQITMMOV' ).AsInteger ) );
            qConsultaTrb.SQL.Add( ' AND CODTRB = ' + QuotedStr( qConsultaTTMV.FieldByName( 'CODTRB' ).AsString ) );
            qConsultaTrb.ExecSQL;
          END;

        end;
      end;

      qConsultaTTMV.Next;

    end;
    qConsultaTrb.Close;
    qConsultaTrb.SQL.Clear;
    qConsultaTrb.SQL.Add( ' DELETE TTRBMOV ' );
    qConsultaTrb.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qConsultaTrb.SQL.Add( ' AND IDMOV =  '+ IntToStr( idmov ) );
    qConsultaTrb.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr( qConsultaITMMOV.FieldByName( 'NSEQITMMOV' ).AsInteger ) );
    qConsultaTrb.SQL.Add( ' AND CODTRB NOT IN ( ' + tributo + ' ) ' );
    qConsultaTrb.ExecSQL;    


    qConsultaITMMOV.Next;

  end;

  qConsultaMOV.Close;
  qConsultaMOV.Free;

  qConsultaTrb.Close;
  qConsultaTrb.Free;

  qConsultaTTMV.Close;
  qConsultaTTMV.Free;

  qConsultaITMMOV.Close;
  qConsultaITMMOV.Free;

  qConsultaPrd.Close;
  qConsultaPrd.Free;

end;

procedure InsertMov(Tabela : string; sCampos : String; sValores : Variant; MostraMsg: Boolean = True );
var qInsere : TQuery;
    aux : string;
    i, j, maxTam : Integer;
    FDesc : Array[0..1000] of TFieldDesc;
begin

    DecimalSeparator  := '.';
    ThousandSeparator := ',';

    //FDesc := Nil;
    if sCampos <> '' then maxTam := 1 else maxTam := 0;
    for i := 1 to Length(sCampos) do if sCampos[i] = ';' then inc(maxTam);

    for i := 0  to maxTam - 1 do begin
      if pos(';',sCampos) > 0 then
        j := pos(';',sCampos) - 1
      else
        j := Length(sCampos);

      FDesc[i].FName := Copy(sCampos,1,j);
      Delete(sCampos,1,j+1);
      if VarIsArray(sValores) then FDesc[i].FValue := QuotedStr(sValores[i]);
    end;

    qInsere := TQuery.Create( nil );
    qInsere.DatabaseName := DM.crm.DatabaseName;
    qInsere.SQL.Text := 'INSERT INTO ' + Tabela +' ( ';

    for i:=0 to maxTam - 1 do
    begin
      if i = 0 then
         qInsere.SQL.Text := qInsere.SQL.Text + FDesc[i].FName
      else
         qInsere.SQL.Text := qInsere.SQL.Text + ', ' + FDesc[i].FName;
    end;

    qInsere.SQL.Text := qInsere.SQL.Text + ') VALUES ( ';

    for i:=0 to maxTam - 1 do
    begin
     if i = 0 then
     begin
        aux := iif( FDesc[i].FValue='''''','NULL',iif( FDesc[i].FValue='''','NULL',FDesc[i].FValue));
        if (pos('TO_CHAR', aux) > 0 ) or (pos('TO_DATE', aux) > 0) then
           qInsere.SQL.Text := qInsere.SQL.Text + StringReplace ( copy (aux, 2, length(aux) -2), '''''', '''', [rfReplaceAll, rfIgnoreCase] )
        else
           qInsere.SQL.Text := qInsere.SQL.Text + aux;
            //qInsere.SQL.Text := qInsere.SQL.Text + iif( FDesc[i].FValue='''''','NULL',iif( FDesc[i].FValue='''','NULL',FDesc[i].FValue))
     end
     else
     begin
        aux := iif( FDesc[i].FValue='''''','NULL',iif( FDesc[i].FValue='''','NULL',FDesc[i].FValue));
        if (pos('TO_CHAR', aux) > 0 ) or (pos('TO_DATE', aux) > 0) then
           qInsere.SQL.Text := qInsere.SQL.Text + ', ' + StringReplace ( copy (aux, 2, length(aux) -2), '''''', '''', [rfReplaceAll, rfIgnoreCase] )
        else
           qInsere.SQL.Text := qInsere.SQL.Text + ', ' + aux;
     //      qInsere.SQL.Text := qInsere.SQL.Text + ', ' + iif( FDesc[i].FValue='''''','NULL',iif( FDesc[i].FValue='''','NULL',FDesc[i].FValue))
      end;
    end;

    qInsere.SQL.Text := qInsere.SQL.Text + ')';
    qInsere.SQL.SaveToFile( ExtractFilePath(Application.ExeName) + fMain.usuario + 'CRMi.sql');

    if MostraMsg then
      qInsere.ExecSQL
    else
      try
        qInsere.ExecSQL
      except
      end;

    DecimalSeparator  := ',';
    ThousandSeparator := '.';

    qInsere.Close;
    qInsere.Free;

{    //FDesc := Nil;
    if sCampos <> '' then maxTam := 1 else maxTam := 0;
    for i := 1 to Length(sCampos) do if sCampos[i] = ';' then inc(maxTam);

    for i := 0  to maxTam - 1 do begin
      if pos(';',sCampos) > 0 then
        j := pos(';',sCampos) - 1
      else
        j := Length(sCampos);

      FDesc[i].FName := Copy(sCampos,1,j);
      Delete(sCampos,1,j+1);
      if VarIsArray(sValores) then FDesc[i].FValue := QuotedStr(sValores[i]);
    end;

    qInsere := TQuery.Create( nil );
    qInsere.DatabaseName := DM.virux.DatabaseName;
    qInsere.SQL.Text := 'INSERT INTO ' + Tabela +' ( ';

    for i:=0 to maxTam - 1 do
    begin
      if i = 0 then
         qInsere.SQL.Text := qInsere.SQL.Text + FDesc[i].FName
      else
         qInsere.SQL.Text := qInsere.SQL.Text + ', ' + FDesc[i].FName;
    end;

    qInsere.SQL.Text := qInsere.SQL.Text + ') VALUES ( ';

    for i:=0 to maxTam - 1 do
    begin
     if i = 0 then
        qInsere.SQL.Text := qInsere.SQL.Text + FDesc[i].FValue
     else
        qInsere.SQL.Text := qInsere.SQL.Text + ', ' + FDesc[i].FValue
    end;

    qInsere.SQL.Text := qInsere.SQL.Text + ')';

    qInsere.ExecSQL;
}
end;

procedure InsertMovAlias2(Tabela : string; sCampos : String; sValores : Variant );
var qInsere : TQuery;
    aux : string;
    i, j, maxTam : Integer;
    FDesc : Array[0..1000] of TFieldDesc;
begin

    DecimalSeparator  := '.';
    ThousandSeparator := ',';

    //FDesc := Nil;
    if sCampos <> '' then maxTam := 1 else maxTam := 0;
    for i := 1 to Length(sCampos) do if sCampos[i] = ';' then inc(maxTam);

    for i := 0  to maxTam - 1 do begin
      if pos(';',sCampos) > 0 then
        j := pos(';',sCampos) - 1
      else
        j := Length(sCampos);

      FDesc[i].FName := Copy(sCampos,1,j);
      Delete(sCampos,1,j+1);
      if VarIsArray(sValores) then FDesc[i].FValue := QuotedStr(sValores[i]);
    end;

    qInsere := TQuery.Create( nil );
    qInsere.DatabaseName := DM.CRMGerencial.DatabaseName;
    qInsere.SQL.Text := 'INSERT INTO ' + Tabela +' ( ';

    for i:=0 to maxTam - 1 do
    begin
      if i = 0 then
         qInsere.SQL.Text := qInsere.SQL.Text + FDesc[i].FName
      else
         qInsere.SQL.Text := qInsere.SQL.Text + ', ' + FDesc[i].FName;
    end;

    qInsere.SQL.Text := qInsere.SQL.Text + ') VALUES ( ';

    for i:=0 to maxTam - 1 do
    begin
     if i = 0 then
     begin
        aux := iif( FDesc[i].FValue='''''','NULL',iif( FDesc[i].FValue='''','NULL',FDesc[i].FValue));
        if (pos('TO_CHAR', aux) > 0 ) or (pos('TO_DATE', aux) > 0) then
           qInsere.SQL.Text := qInsere.SQL.Text + StringReplace ( copy (aux, 2, length(aux) -2), '''''', '''', [rfReplaceAll, rfIgnoreCase] )
        else
           qInsere.SQL.Text := qInsere.SQL.Text + aux;
            //qInsere.SQL.Text := qInsere.SQL.Text + iif( FDesc[i].FValue='''''','NULL',iif( FDesc[i].FValue='''','NULL',FDesc[i].FValue))
     end
     else
     begin
        aux := iif( FDesc[i].FValue='''''','NULL',iif( FDesc[i].FValue='''','NULL',FDesc[i].FValue));
        if (pos('TO_CHAR', aux) > 0 ) or (pos('TO_DATE', aux) > 0) then
           qInsere.SQL.Text := qInsere.SQL.Text + ', ' + StringReplace ( copy (aux, 2, length(aux) -2), '''''', '''', [rfReplaceAll, rfIgnoreCase] )
        else
           qInsere.SQL.Text := qInsere.SQL.Text + ', ' + aux;
     //      qInsere.SQL.Text := qInsere.SQL.Text + ', ' + iif( FDesc[i].FValue='''''','NULL',iif( FDesc[i].FValue='''','NULL',FDesc[i].FValue))
      end;
    end;

    qInsere.SQL.Text := qInsere.SQL.Text + ')';
    qInsere.SQL.SaveToFile( ExtractFilePath(Application.ExeName) + fMain.usuario + 'CRMi.sql');
    qInsere.ExecSQL;

    DecimalSeparator  := ',';
    ThousandSeparator := '.';

    qInsere.Close;
    qInsere.Free;

{    //FDesc := Nil;
    if sCampos <> '' then maxTam := 1 else maxTam := 0;
    for i := 1 to Length(sCampos) do if sCampos[i] = ';' then inc(maxTam);

    for i := 0  to maxTam - 1 do begin
      if pos(';',sCampos) > 0 then
        j := pos(';',sCampos) - 1
      else
        j := Length(sCampos);

      FDesc[i].FName := Copy(sCampos,1,j);
      Delete(sCampos,1,j+1);
      if VarIsArray(sValores) then FDesc[i].FValue := QuotedStr(sValores[i]);
    end;

    qInsere := TQuery.Create( nil );
    qInsere.DatabaseName := DM.virux.DatabaseName;
    qInsere.SQL.Text := 'INSERT INTO ' + Tabela +' ( ';

    for i:=0 to maxTam - 1 do
    begin
      if i = 0 then
         qInsere.SQL.Text := qInsere.SQL.Text + FDesc[i].FName
      else
         qInsere.SQL.Text := qInsere.SQL.Text + ', ' + FDesc[i].FName;
    end;

    qInsere.SQL.Text := qInsere.SQL.Text + ') VALUES ( ';

    for i:=0 to maxTam - 1 do
    begin
     if i = 0 then
        qInsere.SQL.Text := qInsere.SQL.Text + FDesc[i].FValue
     else
        qInsere.SQL.Text := qInsere.SQL.Text + ', ' + FDesc[i].FValue
    end;

    qInsere.SQL.Text := qInsere.SQL.Text + ')';

    qInsere.ExecSQL;
}
end;

procedure AjustatelaMain;
var BarraIniciar, Janela: HWND; {Barra Iniciar}
    tmAltura, tmFixo: Integer;
    tmRect: TRect;
begin
  //localiza o Handle da janela iniciar
  BarraIniciar := FindWindow('Shell_TrayWnd', nil);
  //Pega o "retângulo" que envolve a barra e sua altura
  GetWindowRect(BarraIniciar, tmRect);

  tmAltura := tmRect.Bottom - tmRect.Top;

  fmain.Height := fmain.Height - tmAltura;
end;


Function RemoveAcento(Str:String): String;
Const
  ComAcento = 'àâêôûãõáéíóúçüÀÂÊÔÛÃÕÁÉÍÓÚÇÜ';
  SemAcento = 'aaeouaoaeioucuAAEOUAOAEIOUCU';
Var x : Integer;
Begin
  For x := 1 to Length(Str) do
  begin
    if Pos(Str[x],ComAcento)<>0 Then
       Str[x] := SemAcento[Pos(Str[x],ComAcento)];
  end;
Result := Str;
end;

procedure AchaComponente (Form : TForm);
var i : integer;
    Comp : TJvDBLookupCombo;
begin
 for i := 0 to Form.ComponentCount -1 do
    if Form.Components[i] is TJvDBLookupCombo then
    begin
      if (TJvDBLookupCombo(Form.Components[i]).Focused) and (TJvDBLookupCombo(Form.Components[i]).IsDropDown) then
      begin
         Fmain.flag_comp_Enter := true;
         fMain.flag_comp       := true;
         exit;
      end
      else
      if (TJvDBLookupCombo(Form.Components[i]).Focused) and (TJvDBLookupCombo(Form.Components[i]).Text = '') then
      begin
         Fmain.flag_comp := false;
         exit;
      end
      else
      if (TJvDBLookupCombo(Form.Components[i]).Focused) or (TJvDBLookupCombo(Form.Components[i]).IsDropDown) then
      begin
         Fmain.flag_comp := true;
         exit;
      end;
    end
    else
    if Form.Components[i] is TJvDBDateEdit then
    begin
      if (TJvDBDateEdit(Form.Components[i]).Focused) and (TJvDBDateEdit(Form.Components[i]).PopupVisible) then
      begin
         Fmain.flag_comp_Enter := true;
         fMain.flag_comp       := true;
         exit;
      end;
    end
    else
    if Form.Components[i] is TJvDateEdit then
    begin
      if (TJvDBDateEdit(Form.Components[i]).Focused) and (TJvDBDateEdit(Form.Components[i]).PopupVisible) then
      begin
         Fmain.flag_comp_Enter := true;
         fMain.flag_comp       := true;
         exit;
      end;
    end;
end;

function OrdemGrid ( dbGrid : TDbGridEh ) : String;
var qSql: TQuery;
    cOrdem : String;
    aux : integer;
begin

  qSql := TQuery.Create( nil );
  qSql.DataBasename := DM.CRM.DatabaseName;

  qSQL.SQL.Clear;
  qSQL.SQL.Add( ' SELECT * FROM CRMCONFIGCOL ' );
  qSQL.SQL.Add( ' WHERE CODUSUARIO = '+quotedstr( fMain.Usuario ) );
  qSQL.SQL.Add( ' AND TAGGRID = '+IntToStr( dbGrid.Tag ) );
  qSQL.SQL.Add( ' AND ORDINDICE > 0' );
  qSQL.SQL.Add( ' ORDER BY ORDINDICE' );
  qSQL.Open;

  cOrdem := '';
  while not qSQL.Eof do
  begin

     if cOrdem <> '' then cOrdem := cOrdem + ',';
     cOrdem := cOrdem + qSQL.FieldByName( 'COLUNA' ).AsString;

     qSQL.Next;

  end;


  for aux := 0 to TQuery(dbGrid.DataSource.DataSet).FieldCount - 1 do
  begin
     if cOrdem = TQuery(dbGrid.DataSource.DataSet).Fields[aux].FieldName then
        fMain.indice_campo := aux;
  end;

  if qSql.FieldByName('ORDINDICE').AsInteger = 1 then
     OrdemGrid := cOrdem + ' DESC '
  else
     OrdemGrid := cOrdem;

  qSQL.Close;
  qSQL.Free;
end;

function GetSQLObject(aReport: TppCustomReport; var aSQL: TdaSQL): Boolean;
var
  liIndex: Integer;
  lDataModule: TdaDataModule;
  lDataView: TdaDataView;
  
begin

  aSQL := nil;

  {get the datamodule}
  lDataModule := daGetDataModule(aReport.MainReport);

  if (lDataModule <> nil) then
    begin

      liIndex := 0;

      while (liIndex < lDatamodule.DataViewCount) and (aSQL = nil) do
        begin

          lDataView := lDataModule.DataViews[liIndex];

          if (lDataView <> nil) and (lDataView is TdaQueryDataView) and (aReport.Datapipeline <> nil) and (aReport.DataPipeline.Dataview = lDataview) then
            aSQL := TdaQueryDataView(lDataView).SQL;

          Inc(liIndex);

        end;

    end;

  Result := ( aSQL <> nil);

end;

function DataExtenso( dData : TDate ) : String;
var dia, mes, ano : Word;
    semana : integer;
begin
   DecodeDate( dData, ano, mes, dia);
   semana := DayOfWeek(dData);
   DataExtenso := diasemana[semana] + ', ' + FloatToStr(dia) + ' de ' + meses[mes] + ' de ' + FloatToStr(ano);
end;

function extensoNaoMonetario (valor: real): string;
var
 Centavos, Centena, Milhar, Texto : string;
begin
if (valor>999999.99) or (valor<0) then
 begin
  {
  msg:='O valor está fora do intervalo permitido.';
  msg:=msg+'O número deve ser maior ou igual a zero e menor que 999.999,99.';
  msg:=msg+' Se não for corrigido o número não será escrito por extenso.';
  showmessage(msg);
  }
  Result:='';
  exit;
 end;
if valor=0 then
 begin
  Result:='';
  Exit;
 end;
Texto:=formatfloat('000000.00',valor);
Milhar:=MiniExtenso(Copy(Texto,1,3));
Centena:=MiniExtenso(Copy(Texto,4,3));
Centavos:=MiniExtenso('0'+Copy(Texto,8,2));
Result:=Milhar;
if Milhar<>'' then
  if copy(texto,4,3)='000' then
   Result:=Result+' Mil '
  else
   Result:=Result+' Mil, ';
if (((copy(texto,4,2)='00') and (Milhar<>'')
    and (copy(texto,6,1)<>'0')) and (centavos=''))
    and (Centena<>'') then Result:=Result+' e ';
if (Milhar+Centena <>'') then Result:=Result+Centena;
if (Milhar='') and (copy(texto,4,3)='001') then
  Result:=Result
 else
  if (copy(texto,4,3)<>'000') then Result:=Result;
if Centavos='' then
 begin
  Result:=Result+'.';
  Exit;
 end
else
 begin
  if Milhar+Centena='' then
    Result:=Centavos
   else
    Result:=Result+', e '+Centavos;
if (copy(texto,8,2)='01') and (Centavos<>'') then
  Result:=Result
 else
  Result:=Result;
end;
end;

procedure VerificaLocal (idprd : integer);
var qLocal, qSelect, qUpdate : TQuery;
begin

   qLocal  := TQuery.Create( nil );
   qSelect := TQuery.Create( nil );
   qUpdate := TQuery.Create( nil );

   qLocal.DatabaseName  := DM.CRM.DatabaseName;
   qSelect.DatabaseName := DM.CRM.DatabaseName;
   qUpdate.DatabaseName := DM.CRM.DatabaseName;

   qLocal.Close;
   qLocal.SQL.Add( ' SELECT CODLOC FROM TLOCALESTOQUE WHERE CODEMPRESA = ' + IntToStr(fMain.Empresa) );
   qLocal.Open;

   while not qLocal.Eof do
   begin

     qSelect.Close;
     qSelect.SQL.Clear;
     qSelect.SQL.Add( ' SELECT * FROM TPRDLOC WHERE CODEMPRESA = ' + IntToStr(fMain.Empresa) );
     qSelect.SQL.Add( ' AND IDPRD = ' + IntToStr(idprd) );
     qSelect.SQL.Add( ' AND CODLOC = ' + QuotedStr( qLocal.FieldByName('CODLOC').AsString) );
     qSelect.Open;

     if qSelect.IsEmpty then
     begin
        InsertMov('TPRDLOC', 'CODEMPRESA;IDPRD;CODLOC;SALDOFISICO',
                  VarArrayOf( [fMain.Empresa, idprd, qLocal.FieldByName('CODLOC').AsString, 0 ]) );
     end;

     qLocal.Next;
   end;
end;


procedure AumentaEstoque (idmov : integer; codloc : string; qVisaoMovimento : TQuery);
var qUpdate, qSelect : TQuery;
begin

  DecimalSeparator := '.';

  qUpdate := TQuery.Create( nil );
  qUpdate.DatabaseName := DM.CRM.DatabaseName;

  qSelect := TQuery.Create( nil );
  qSelect.DatabaseName := DM.CRM.DatabaseName;
  qSelect.SQL.Clear;
  qSelect.SQL.Add( ' SELECT * FROM TITMMOV WHERE CODEMPRESA  = ' + IntToStr(fMain.Empresa) );
  qSelect.SQL.Add( ' AND IDMOV = ' + IntToStr(idmov) );
  qSelect.Open;

  while not qSelect.Eof do
  begin
     qUpdate.SQL.Clear;
     qUpdate.SQL.Add( ' UPDATE TPRDLOC SET SALDOFISICO = SALDOFISICO + ' + FloatToStr(qSelect.FieldByName('QUANTIDADE').AsFloat) );
     qUpdate.SQL.Add( ' WHERE CODEMPRESA = ' + IntToStr(fMain.Empresa));
     qUpdate.SQL.Add( ' AND IDPRD = ' + IntToStr(qSelect.FieldByName('IDPRD').AsInteger) );
     qUpdate.SQL.Add( ' AND CODLOC = ' + QuotedStr(qVisaoMovimento.FieldByName('CODLOC').AsString) );
     //qUpdate.SQL.SaveToFile( 'c:\update.sql' );
     qUpdate.ExecSQL;

     qSelect.Next;
  end;

  DecimalSeparator := ',';
end;

procedure BaixaEstoque (idmov : integer; codloc : string; qVisaoMovimento: TQuery);
var qUpdate, qSelect : TQuery;
begin
  DecimalSeparator := '.';

  qUpdate := TQuery.Create( nil );
  qUpdate.DatabaseName := DM.CRM.DatabaseName;

  qSelect := TQuery.Create( nil );
  qSelect.DatabaseName := DM.CRM.DatabaseName;
  qSelect.SQL.Clear;
  qSelect.SQL.Add( ' SELECT * FROM TITMMOV WHERE CODEMPRESA  = ' + IntToStr(fMain.Empresa) );
  qSelect.SQL.Add( ' AND IDMOV = ' + IntToStr(idmov) );
  qSelect.Open;

  while not qSelect.Eof do
  begin
     qUpdate.SQL.Clear;
     qUpdate.SQL.Add( ' UPDATE TPRDLOC SET SALDOFISICO = SALDOFISICO - ' + FloatToStr(qSelect.FieldByName('QUANTIDADE').AsFloat) );
     qUpdate.SQL.Add( ' WHERE CODEMPRESA = ' + IntToStr(fMain.Empresa));
     qUpdate.SQL.Add( ' AND IDPRD = ' + IntToStr(qSelect.FieldByName('IDPRD').AsInteger) );
     qUpdate.SQL.Add( ' AND CODLOC = ' + QuotedStr(qVisaoMovimento.FieldByName('CODLOC').AsString) );
     //qUpdate.SQL.SaveToFile( 'c:\update.sql' );
     qUpdate.ExecSQL;

     qSelect.Next;
  end;

  DecimalSeparator := ',';
end;

procedure MovimentaEstoque(idmov : integer);
var qSelMov, qSelTtmv, qselItens, qUpdate, qSelLoc : Tquery;
    flag : boolean;
    total, s1, s2, s3, s4, s5, s6, s7, s8, s9, s10 : real;
begin
  qSelMov := TQuery.Create( nil );
  qSelMov.DatabaseName := dm.CRM.DatabaseName;

  qSelTtmv := TQuery.Create( nil );
  qSelTtmv.DatabaseName := dm.CRM.DatabaseName;

  qselItens := TQuery.Create( nil );
  qselItens.DatabaseName := dm.CRM.DatabaseName;

  qUpdate := TQuery.Create( nil );
  qUpdate.DatabaseName := dm.CRM.DatabaseName;

  qSelLoc := TQuery.Create( nil );
  qSelLoc.DatabaseName := dm.CRM.DatabaseName;

  flag := false;

  qSelMov.Close;
  qSelMov.SQL.Clear;
  qSelMov.SQL.Add( ' SELECT * FROM TMOV WHERE CODCOLIGADA = ' + IntToStr(fmain.Empresa) );
  qSelMov.SQL.Add( ' AND IDMOV = ' + IntToStr(idmov) );
  qSelMov.Open;

  qSelTtmv.Close;
  qSelTtmv.SQL.Clear;
  qSelTtmv.SQL.Add( ' SELECT TTMV.*, A.EFEITOSALDOA1, A.EFEITOSALDOA2, A.EFEITOSALDOA3, A.EFEITOSALDOA4, A.EFEITOSALDOA5, A.EFEITOSALDOA6, A.EFEITOSALDOA7, A.EFEITOSALDOA8, A.EFEITOSALDOA9, A.EFEITOSALDOA10, A.EFEITOSALDOB2 ');
  qSelTtmv.SQL.Add( ' FROM TTMV LEFT OUTER JOIN TITMTMV A ON (TTMV.CODCOLIGADA = A.CODCOLIGADA AND TTMV.CODTMV = A.CODTMV) WHERE TTMV.CODCOLIGADA = '  + IntToStr(fmain.Empresa) );
  qSelTtmv.SQL.Add( ' AND TTMV.CODTMV = ' + QuotedStr(qSelMov.FieldByName('CODTMV').AsString) );
  qSelTtmv.Open;

  qselItens.Close;
  qselItens.SQL.Clear;
  qselItens.SQL.Add( ' SELECT * ');
  qselItens.SQL.Add( ' FROM TITMMOV WHERE CODCOLIGADA = '  + IntToStr(fmain.Empresa) );
  qselItens.SQL.Add( ' AND IDMOV = ' + IntToStr(idmov) );
  qselItens.Open;


  while not qselItens.Eof do
  begin

    s1 := 0;
    s2 := 0;
    s3 := 0;
    s4 := 0;
    s5 := 0;
    s6 := 0;
    s7 := 0;
    s8 := 0;
    s9 := 0;
    s10 := 0;

    qSelLoc.SQL.Clear;
    qSelLoc.SQL.Add( ' SELECT * FROM TPRDLOC WHERE CODCOLIGADA = ' + IntToStr(fmain.Empresa) );
    qSelLoc.SQL.Add( ' AND IDPRD = ' + IntToStr(qselItens.FieldByName('IDPRD').AsInteger) );
    qSelLoc.SQL.Add( ' AND CODFILIAL = ' + IntToStr(qSelMov.FieldByName('CODFILIAL').AsInteger) );
    qSelLoc.SQL.Add( ' AND CODLOC = ' +  QuotedStr(qSelMov.FieldByName('CODLOC').AsString) );
    qSelLoc.Open;

    IF not qSelLoc.IsEmpty then
    begin

      qUpdate.Close;
      qUpdate.SQL.Clear;
      qUpdate.SQL.Add( ' UPDATE TPRDLOC SET ');

      //Saldo 1
      if qSelTtmv.FieldByName('EFEITOSALDOA1').AsString = 'D' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO1 = SALDOFISICO1 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO1 = SALDOFISICO1 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA1').AsString = 'A' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO1 = SALDOFISICO1 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO1 = SALDOFISICO1 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end;

      //Saldo 2
      if qSelTtmv.FieldByName('EFEITOSALDOA2').AsString = 'D' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO2 = SALDOFISICO2 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO2 = SALDOFISICO2 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA2').AsString = 'A' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO2 = SALDOFISICO2 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO2 = SALDOFISICO2 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end;

      //Saldo 3
      if qSelTtmv.FieldByName('EFEITOSALDOA3').AsString = 'D' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO3 = SALDOFISICO3 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO3 = SALDOFISICO3 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA3').AsString = 'A' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO3 = SALDOFISICO3 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO3 = SALDOFISICO3 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end;

      //Saldo 4
      if qSelTtmv.FieldByName('EFEITOSALDOA4').AsString = 'D' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO4 = SALDOFISICO4 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO4 = SALDOFISICO4 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA4').AsString = 'A' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO4 = SALDOFISICO4 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO4 = SALDOFISICO4 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end;

      //Saldo 5
      if qSelTtmv.FieldByName('EFEITOSALDOA5').AsString = 'D' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO5 = SALDOFISICO5 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO5 = SALDOFISICO5 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA5').AsString = 'A' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO5 = SALDOFISICO5 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO5 = SALDOFISICO5 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end;

      //Saldo 6
      if qSelTtmv.FieldByName('EFEITOSALDOA6').AsString = 'D' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO6 = SALDOFISICO6 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO6 = SALDOFISICO6 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA6').AsString = 'A' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO6 = SALDOFISICO6 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO6 = SALDOFISICO6 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end;

      //Saldo 7
      if qSelTtmv.FieldByName('EFEITOSALDOA7').AsString = 'D' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO7 = SALDOFISICO7 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO7 = SALDOFISICO7 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA7').AsString = 'A' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO7 = SALDOFISICO7 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO7 = SALDOFISICO7 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end;

      //Saldo 8
      if qSelTtmv.FieldByName('EFEITOSALDOA8').AsString = 'D' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO8 = SALDOFISICO8 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO8 = SALDOFISICO8 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA8').AsString = 'A' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO8 = SALDOFISICO8 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO8 = SALDOFISICO8 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end;

      //Saldo 9
      if qSelTtmv.FieldByName('EFEITOSALDOA9').AsString = 'D' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO9 = SALDOFISICO9 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO9 = SALDOFISICO9 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA9').AsString = 'A' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO9 = SALDOFISICO9 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO9 = SALDOFISICO9 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end;

      //Saldo 10
      if qSelTtmv.FieldByName('EFEITOSALDOA10').AsString = 'D' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO10 = SALDOFISICO10 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO10 = SALDOFISICO10 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA10').AsString = 'A' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO10 = SALDOFISICO10 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO10 = SALDOFISICO10 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end;

      qUpdate.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr(fmain.Empresa));
      qUpdate.SQL.Add( ' AND IDPRD = ' + IntToStr(qselItens.FieldByName('IDPRD').AsInteger) );
      qUpdate.SQL.Add( ' AND CODFILIAL = ' + IntToStr(qSelMov.FieldByName('CODFILIAL').AsInteger) );
      qUpdate.SQL.Add( ' AND CODLOC = ' +  QuotedStr(qSelMov.FieldByName('CODLOC').AsString) );
//      qUpdate.SQL.SaveToFile('c:\teste.sql');
      qUpdate.ExecSQL;
    end
    else
    begin
      //Saldo 1
      if qSelTtmv.FieldByName('EFEITOSALDOA1').AsString = 'D' then
         s1 := qselItens.FieldByName('QUANTIDADE').AsFloat * (-1)
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA1').AsString = 'A' then
         s1 := qselItens.FieldByName('QUANTIDADE').AsFloat;

      //Saldo 2
      if qSelTtmv.FieldByName('EFEITOSALDOA2').AsString = 'D' then
         s2 := qselItens.FieldByName('QUANTIDADE').AsFloat * (-1)
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA2').AsString = 'A' then
         s2 := qselItens.FieldByName('QUANTIDADE').AsFloat;

      //Saldo 3
      if qSelTtmv.FieldByName('EFEITOSALDOA3').AsString = 'D' then
         s3 := qselItens.FieldByName('QUANTIDADE').AsFloat * (-1)
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA3').AsString = 'A' then
         s3 := qselItens.FieldByName('QUANTIDADE').AsFloat;

      //Saldo 4
      if qSelTtmv.FieldByName('EFEITOSALDOA4').AsString = 'D' then
         s4 := qselItens.FieldByName('QUANTIDADE').AsFloat * (-1)
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA4').AsString = 'A' then
         s4 := qselItens.FieldByName('QUANTIDADE').AsFloat;

      //Saldo 5
      if qSelTtmv.FieldByName('EFEITOSALDOA5').AsString = 'D' then
         s5 := qselItens.FieldByName('QUANTIDADE').AsFloat * (-1)
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA5').AsString = 'A' then
         s5 := qselItens.FieldByName('QUANTIDADE').AsFloat;

      //Saldo 6
      if qSelTtmv.FieldByName('EFEITOSALDOA6').AsString = 'D' then
         s6 := qselItens.FieldByName('QUANTIDADE').AsFloat * (-1)
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA6').AsString = 'A' then
         s6 := qselItens.FieldByName('QUANTIDADE').AsFloat;

      //Saldo 7
      if qSelTtmv.FieldByName('EFEITOSALDOA7').AsString = 'D' then
         s7 := qselItens.FieldByName('QUANTIDADE').AsFloat * (-1)
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA7').AsString = 'A' then
         s7 := qselItens.FieldByName('QUANTIDADE').AsFloat;

      //Saldo 8
      if qSelTtmv.FieldByName('EFEITOSALDOA8').AsString = 'D' then
         s8 := qselItens.FieldByName('QUANTIDADE').AsFloat * (-1)
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA8').AsString = 'A' then
         s8 := qselItens.FieldByName('QUANTIDADE').AsFloat;

      //Saldo 9
      if qSelTtmv.FieldByName('EFEITOSALDOA9').AsString = 'D' then
         s9 := qselItens.FieldByName('QUANTIDADE').AsFloat * (-1)
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA9').AsString = 'A' then
         s9 := qselItens.FieldByName('QUANTIDADE').AsFloat;

      //Saldo 10
      if qSelTtmv.FieldByName('EFEITOSALDOA10').AsString = 'D' then
         s10 := qselItens.FieldByName('QUANTIDADE').AsFloat * (-1)
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA10').AsString = 'A' then
         s10 := qselItens.FieldByName('QUANTIDADE').AsFloat;

      InsertMov('TPRDLOC', 'CODCOLIGADA;CODFILIAL;CODLOC;IDPRD;SALDOFISICO1;SALDOFISICO2;SALDOFISICO3;SALDOFISICO4;' +
                           'SALDOFISICO5;SALDOFISICO6;SALDOFISICO7;SALDOFISICO8;SALDOFISICO9;SALDOFISICO10',
                           VarArrayOf( [ fmain.Empresa, qSelMov.FieldByName('CODFILIAL').AsInteger,
                                         qSelMov.FieldByName('CODLOC').AsString, qselItens.FieldByName('IDPRD').AsInteger,
                                         StringReplace(StringReplace(FloatToStr(s1), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                         StringReplace(StringReplace(FloatToStr(s2), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                         StringReplace(StringReplace(FloatToStr(s3), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                         StringReplace(StringReplace(FloatToStr(s4), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                         StringReplace(StringReplace(FloatToStr(s5), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                         StringReplace(StringReplace(FloatToStr(s6), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                         StringReplace(StringReplace(FloatToStr(s7), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                         StringReplace(StringReplace(FloatToStr(s8), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                         StringReplace(StringReplace(FloatToStr(s9), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                         StringReplace(StringReplace(FloatToStr(s10), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase])
                                         ] ));

    end;

    qUpdate.Close;
    qUpdate.SQL.Clear;
    qUpdate.SQL.Add( ' SELECT SUM(SALDOFISICO2) TOTAL FROM TPRDLOC WHERE CODCOLIGADA = ' + IntToStr(fmain.Empresa));
    qUpdate.SQL.Add( ' AND IDPRD = ' + IntToStr(qselItens.FieldByName('IDPRD').AsInteger) );
    qUpdate.SQL.Add( ' AND CODLOC = ' +  QuotedStr(qSelMov.FieldByName('CODLOC').AsString) );
    qUpdate.Open;

    total := qUpdate.FieldByName('TOTAL').AsFloat;

    qUpdate.Close;
    qUpdate.SQL.Clear;
    qUpdate.SQL.Add( ' UPDATE TPRD SET SALDOGERALFISICO = ' + StringReplace(StringReplace(FloatToStr(Total), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
    qUpdate.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr(fmain.Empresa));
    qUpdate.SQL.Add( ' AND IDPRD = ' + IntToStr(qselItens.FieldByName('IDPRD').AsInteger) );
    qUpdate.ExecSQL;

    qselItens.Next;

    flag := false;
  end;
end;


procedure GeraLancamento(idmovimento, filial, pagrec : integer; codpag, codcfo, numedoroc, codtdo, codcxa, codcusto : string; valorliq, valorbruto, valortributo : real; dataemissao : TDateTime);
var qSelcpg, qUpdate : TQuery;
    idlan, i : integer;
    dataaux : TDateTime;
begin

  qSelcpg := TQuery.Create( nil );
  qSelcpg.DatabaseName := DM.CRM.DatabaseName;
  qSelcpg.SQL.Clear;
  qSelcpg.SQL.Add( ' SELECT DIASPARCELA1, QUANTASVEZES, PERIODOEMDIAS FROM TCPG WHERE CODEMPRESA = ' + IntToStr(fMain.Empresa) );
  qSelcpg.SQL.Add( ' AND CODCPG = ' + QuotedStr(codpag) );
  qSelcpg.Open;

  idlan := valorAutomatico('IDLAN', 'F' );

  if qSelcpg.FieldByName('QUANTASVEZES').AsInteger = 1 then
  begin

     dataaux := AddDay(dataemissao, qSelcpg.FieldByName('DIASPARCELA1').AsVariant);

     InsertMov('FLAN', 'CODEMPRESA;CODFILIAL;IDLAN;PAGREC;STATUSLAN;CODCFO;NUMERODOCUMENTO;CODTDO;DATAEMISSAO;DATAVENCIMENTO;VALORLIQUIDO;VALORORIGINAL;VALORTRIBUTOS;IDMOV;CODCXA;CODCUSTO;CODAPLICACAO',
               VarArrayOf( [ fMain.Empresa, filial, idlan, pagrec, 0, codcfo, numedoroc, codtdo,
                             FormatDateTime('MM/DD/YYYY', dataaux), FormatDateTime('MM/DD/YYYY', dataaux), valorbruto, valorbruto, valortributo, idmovimento, codcxa, codcusto, 'T' ] ));

     InsertMov('FLANCOMPL', 'CODCOLIGADA;IDLAN',
                       VarArrayOf( [ fMain.Empresa, idLan ] ) );
  end
  else
  if qSelcpg.FieldByName('QUANTASVEZES').AsInteger > 1 then
  begin
     for i := 0 to qSelcpg.FieldByName('QUANTASVEZES').AsInteger - 2 do
     begin

       dataaux := AddDay(dataemissao, qSelcpg.FieldByName('DIASPARCELA1').AsVariant);

       InsertMov('FLAN', 'CODEMPRESA;CODFILIAL;IDLAN;PAGREC;STATUSLAN;CODCFO;NUMERODOCUMENTO;CODTDO;DATAEMISSAO;DATAVENCIMENTO;VALORLIQUIDO;VALORORIGINAL;VALORTRIBUTOS;IDMOV;CODCXA;CODCUSTO;CODAPLICACAO',
                 VarArrayOf( [ fMain.Empresa, filial, idlan, pagrec, 0, codcfo, numedoroc, codtdo,
                               FormatDateTime('MM/DD/YYYY', dataaux), FormatDateTime('MM/DD/YYYY', dataaux), valorbruto, valorbruto, valortributo, idmovimento, codcxa, codcusto, 'T' ] ));

       InsertMov('FLANCOMPL', 'CODCOLIGADA;IDLAN',
                         VarArrayOf( [ fMain.Empresa, idLan ] ) );
    end;
  end;
  qUpdate := TQuery.Create( nil );
  qUpdate.DatabaseName := DM.CRM.DatabaseName;
  qUpdate.SQL.Clear;
  qUpdate.SQL.Add( ' UPDATE TMOV SET FINANCEIROGERADO = 1 WHERE CODEMPRESA = ' + IntToStr(fMain.Empresa) );
  qUpdate.SQL.Add( ' AND IDMOV = ' + IntToStr(idmovimento) );
  qUpdate.ExecSQL;

end;

Function DifDias(DataVenc:TDateTime; DataAtual:TDateTime): String;
Var Data: TDateTime;
dia, mes, ano: Word;
begin
  if DataAtual < DataVenc then
  begin
    Result := '[00024] - Erro: A data data atual não pode ser menor que a data inicial';
  end
  else
  begin
    Data := DataAtual - DataVenc;
    DecodeDate( Data, ano, mes, dia);
    Result := FloatToStr(Data);
 end;
end;

Function AddDay(Data : TDateTime; Dias : Extended) : TDateTime;
begin
   Result := Data + Dias;
end;

function EspacoDireito;
var i:integer;
begin
  if tam>length(S)
  then  for i:=1 to tam-length(S)
        do S:=S + ' '
  else delete(S,tam,length(S)-tam);
  result:= S
end;

procedure VerificaSQLRel(SQL : String);
begin
   while pos('SET ', SQL) > 0 do
   begin
      fMain.flag_verRel := true;
      exit;
   end;
end;

procedure VerificaLancamentos(Tipo : Integer);
var qDelete : TQuery;
begin

  qDelete := TQuery.Create( nil );
  qDelete.Close;
  qDelete.DatabaseName := DM.CRM.DatabaseName;

  if tipo = 0 then
  begin
   qDelete.SQL.Clear;
   qDelete.SQL.Add( ' DELETE FROM MCRECEBIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ' );
   qDelete.SQL.Add( ' IDLAN IN (SELECT IDLAN FROM FLAN WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND PAGREC = 1) ' );
   qDelete.ExecSQL;
  end
  else
  begin
   qDelete.SQL.Clear;
   qDelete.SQL.Add( ' DELETE FROM MCPAGAMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ' );
   qDelete.SQL.Add( ' IDLAN IN (SELECT IDLAN FROM FLAN WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND PAGREC = 2) ' );
   qDelete.ExecSQL;
  end;

  qDelete.Close;
  qDelete.Free;
end;

Function CMC7Ok(CMC7 : String) : boolean;
var I: Integer;
    vVal1, vVal2, vVal3, vVal4, vSoma, vPeso :Real;
    vCampo, vDv1, vDv2, vDv3 : string;
    vExt1 : extended;
    vRetorno : boolean;
begin

// contador: 1234 5678 9. 123 456789 . 1 2 3456789.12 3 4
// conteudo: <745 0030 2< 018 000379 5 > 7 0030079144 9 :
// --- ---- - --- ------ - - ---------- -
// | | | | | | | | |
// | | | | | | | | -> digito verificador 3
// | ; | | | | | | -------> conta corrente
// | | | | | | --------------> digito verificador 1
// | | | | | ------------------> Tipificação ( 5 padrao/normal, 8 ch tributário, 9 administrativo )
// | | | | ----------------------> cheque
// | | | ----------------------------> compe ( camara de comp ensação )
// | | --------------------------------> digito verificador 2
// | -----------------------------------> agência
// ----------------------------------------> banco

// calculo do digito (2)

  vRetorno:=False;
  vcampo:=copy(CMC7,11,3)+copy(CMC7,14,6)+copy(CMC7,20,1);
  vSoma:=0;
  for I:=1 to Length(vcampo) do
  begin
    if (i div 2 = i/2) then
      vPeso:=2
    else
      vPeso:=1;

    if vcampo[I] in ['0'..'9'] then
    begin
      vVal1:=StrToFloat(vcampo[I])*vPeso;
      if (vVal1>9) then
          vVal2:=StrToFloat(copy(formatFloat('0',vVal1),1,1))+ StrToFloat(copy(formatFloat('0',vVal1),length(formatFloat('0',vVal1)),1))
      else
          vVal2:=vVal1;

      vSoma:=vSoma+vVal2;
    end;
  end;

  vVal3:=round((10-(vSoma/10))*100)/100;
  vExt1:=vVal3;
  vVal4:=Int(vExt1);

  if frac(vVal3)<>0 then
     vDv2:=copy(formatFloat('0.0',frac(vVal3)),3,1)
  else
     vDv2:=copy(formatFloat('0',vVal4),length(formatFloat('0',vVal4)),1);

  if vDv2=copy(CMC7,9,1) then
     vRetorno:= true;

  // calculo do digito (1)
  if vRetorno then
  begin
    vRetorno:=False;
    vcampo:=copy(CMC7,2,7);
    vSoma:=0;
    for I:=1 to Length(vcampo) do
    begin
      if (i div 2 = i/2) then
         vPeso:=1
      else
         vPeso:=2;

    if vcampo[I] in ['0'..'9'] then
    begin
      vVal1:=StrToFloat(vcampo[I])*vPeso;
      if (vVal1>9) then
        vVal2:=StrToFloat(copy(formatFloat('0',vVal1),1,1))+ StrToFloat(copy(formatFloat('0',vVal1),length(formatFloat('0',vVal1)),1))
     else
       vVal2:=vVal1;

     vSoma:=vSoma+vVal2;
    end;
  end;

  vVal3:=round((10-(vSoma/10))*100)/100;
  vExt1:=vVal3;
  vVal4:=Int(vExt1);

  if frac(vVal3)<>0 then
     vDv1:=copy(formatFloat('0.0',frac(vVal3)),3,1)
  else
     vDv1:=copy(formatFloat('0',vVal4),length(formatFloat('0',vVal4)),1);

  if vDv1=copy(CMC7,22,1) then
     vRetorno:= true;
  end;

  // calculo do digito (3)
  if vRetorno then
  begin
    vRetorno:=False;
    vcampo:=copy(CMC7,23,10);
    vSoma:=0;
    for I:=1 to Length(vcampo) do
    begin
    if (i div 2 = i/2) then
      vPeso:=2
    else
      vPeso:=1;

    if vcampo[I] in ['0'..'9'] then
    begin
      vVal1:=StrToFloat(vcampo[I])*vPeso;
      if (vVal1>9) then
        vVal2:=StrToFloat(copy(formatFloat('0',vVal1),1,1))+ StrToFloat(copy(formatFloat('0',vVal1),length(formatFloat('0',vVal1)),1))
      else
        vVal2:=vVal1;

    vSoma:=vSoma+vVal2;
    end;
  end;
  vVal3:=round((10-(vSoma/10))*100)/100;
  vExt1:=vVal3;
  vVal4:=Int(vExt1);

  if frac(vVal3)<>0 then
    vDv3:=copy(formatFloat('0.0',frac(vVal3)),3,1)
  else
    vDv3:=copy(formatFloat('0',vVal4),length(formatFloat('0',vVal4)),1);

  if vDv3=copy(CMC7,33,1) then
     vRetorno:= true;
  end;

  result := vRetorno;

end;

function FormatSecsToHMS(Secs: LongInt): string;
var Hrs, Min: Word;
begin

  Hrs := Secs div 3600;

  Secs := Secs mod 3600;

  Min := Secs div 60;

  Secs := Secs mod 60;

  Result := Format('%d:%d:%d', [Hrs, Min, Secs]);

end;

Function DecimalHoras( cValor : real): real;
begin
ShowMessage(FormatDateTime('HH:MM', FloatToDateTime((1000 + (cValor/1.666666)))));
result := (1000 + (cValor/1.666666));
end;

function IsTaskbarAutoHideOn : boolean;
var ABData : TAppBarData;
begin
  ABData.cbSize := sizeof(ABData);
  Result := (SHAppBarMessage(ABM_GETSTATE, ABData) and ABS_AUTOHIDE) > 0;
end;

procedure Ajustatela(Form : TForm);
var BarraIniciar, Janela: HWND; {Barra Iniciar}
    tmAltura, tmFixo: Integer;
    tmRect: TRect;
begin
  fmain.nomeForm := Form;
  //localiza o Handle da janela iniciar
  BarraIniciar := FindWindow('Shell_TrayWnd', nil);
  //Pega o "retângulo" que envolve a barra e sua altura
  GetWindowRect(BarraIniciar, tmRect);

  IF IsTaskbarAutoHideOn THEN
     tmAltura := 0
  ELSE
     tmAltura := tmRect.Bottom - tmRect.Top;

  tmFixo := fMain.AdvToolBarPager1.Height + fMain.stb.Height + fMain.AdvToolBarPager1.Caption.Height - 16;

  Form.Top := 0;
  Form.Left := 0;

  Form.Height := Screen.Height - (tmAltura + tmFixo);
  Form.Width  := Screen.Width - 4;

{
  If (Screen.Width = 1280) and (Screen.Height = 800) then
  begin
    Form.Height := 672;
    Form.Width  := 1276;
  end
  else
  If (Screen.Width = 1600) and (Screen.Height = 900) then
  begin
    //Form.Height := 776;
    //Form.Width  := 1596;

    Form.Height := Screen.Height - (tmAltura + tmFixo);
    Form.Width  := Screen.Width - 4;

  end
  else
  If (Screen.Width = 1280) and (Screen.Height = 768) then
  begin
    Form.Height := 640;
    Form.Width  := 1276;
  end
  else
  If (Screen.Width = 1280) and (Screen.Height = 720) then
  begin
    Form.Height := 595;
    Form.Width  := 1276;
  end
  else If (Screen.Width = 1024) and (Screen.Height = 768) then
  begin
    Form.Height := 640;
    Form.Width  := 1020;
  end
  else If (Screen.Width = 1440) and (Screen.Height = 900) then
  begin
    Form.Height := 772;
    Form.Width  := 1436;
  end
  Else If (Screen.Width = 1152) and (Screen.Height = 864) then
  begin
    Form.Height := 736;
    Form.Width  := 1148;
  end
  else
  begin
    Form.Height := 472;
    Form.Width  := 796;
  end;
}
end;



Function DifHora(Inicio,Fim : String):String;
{Retorna a diferença entre duas horas}
var
  FIni,FFim : TDateTime;
begin
  Fini := StrTotime(Inicio);
  FFim := StrToTime(Fim);
  If (Inicio > Fim) then
    begin
    Result := TimeToStr((StrTotime('23:59:59')-Fini)+FFim)
    end
  else
  begin
    Result := TimeToStr(FFim-Fini);
  end;
end;

procedure ColocaFooterValores(Grid : TDbGridEh; sCampos : String );
var qInsere : TQuery;
    aux : string;
    i, j, maxTam : Integer;
begin
  Grid.FooterRowCount := 1;
  Grid.FooterColor := clBtnFace;

  For i := 0 to Grid.Columns.Count - 1 do
  begin

     Grid.Columns[i].Footer.Font.Style := [fsBold];
     Grid.Columns[i].Footer.Font.Color := clBlack;
     Grid.Columns[i].Footer.Font.Name := 'Arial';
     Grid.Columns[i].Footer.Color := clBtnFace;

     if Pos(Grid.Columns[i].FieldName, sCampos) > 0 then
        Grid.Columns[i].Footer.ValueType := fvtSum
     else
        Grid.Columns[i].Footer.ValueType := fvtNon;
  end;
end;

procedure InsertMovIB(Tabela : string; sCampos : String; sValores : Variant );
var qInsere : TQuery;
    aux : string;
    i, j, maxTam : Integer;
    FDesc : Array[0..1000] of TFieldDesc;
begin
  with dmEmbracal do
  begin
//    if not dbIB.Connected then
    begin
      try
        dbIB.Close;
        dbIB.Open;
      except
      end;
    end;
  end;

    DecimalSeparator  := '.';
    ThousandSeparator := ',';

    //FDesc := Nil;
    if sCampos <> '' then maxTam := 1 else maxTam := 0;
    for i := 1 to Length(sCampos) do if sCampos[i] = ';' then inc(maxTam);

    for i := 0  to maxTam - 1 do begin
      if pos(';',sCampos) > 0 then
        j := pos(';',sCampos) - 1
      else
        j := Length(sCampos);

      FDesc[i].FName := Copy(sCampos,1,j);
      Delete(sCampos,1,j+1);
      if VarIsArray(sValores) then FDesc[i].FValue := QuotedStr(sValores[i]);
    end;

    qInsere := TQuery.Create( nil );
    qInsere.DatabaseName := dmEmbracal.dbIB.DatabaseName;

    qInsere.SQL.Text := 'INSERT INTO ' + Tabela +' ( ';

    for i:=0 to maxTam - 1 do
    begin
      if i = 0 then
         qInsere.SQL.Text := qInsere.SQL.Text + FDesc[i].FName
      else
         qInsere.SQL.Text := qInsere.SQL.Text + ', ' + FDesc[i].FName;
    end;

    qInsere.SQL.Text := qInsere.SQL.Text + ') VALUES ( ';

    for i:=0 to maxTam - 1 do
    begin
     if i = 0 then
     begin
        aux := iif( FDesc[i].FValue='''''','NULL',iif( FDesc[i].FValue='''','NULL',FDesc[i].FValue));
        if (pos('TO_CHAR', aux) > 0 ) or (pos('TO_DATE', aux)> 0) or (pos('CAST(', aux) > 0) then
           qInsere.SQL.Text := qInsere.SQL.Text + StringReplace ( copy (aux, 2, length(aux) -2), '''''', '''', [rfReplaceAll, rfIgnoreCase] )
        else
           qInsere.SQL.Text := qInsere.SQL.Text + aux;
            //qInsere.SQL.Text := qInsere.SQL.Text + iif( FDesc[i].FValue='''''','NULL',iif( FDesc[i].FValue='''','NULL',FDesc[i].FValue))
     end
     else
     begin
        aux := iif( FDesc[i].FValue='''''','NULL',iif( FDesc[i].FValue='''','NULL',FDesc[i].FValue));
        if (pos('TO_CHAR', aux) > 0 ) or (pos('TO_DATE', aux)> 0) or (pos('CAST(', aux) > 0) then
           qInsere.SQL.Text := qInsere.SQL.Text + ', ' + StringReplace ( copy (aux, 2, length(aux) -2), '''''', '''', [rfReplaceAll, rfIgnoreCase] )
        else
           qInsere.SQL.Text := qInsere.SQL.Text + ', ' + aux;
     //      qInsere.SQL.Text := qInsere.SQL.Text + ', ' + iif( FDesc[i].FValue='''''','NULL',iif( FDesc[i].FValue='''','NULL',FDesc[i].FValue))
      end;
    end;

    qInsere.SQL.Text := qInsere.SQL.Text + ')';
    qInsere.SQL.SaveToFile( ExtractFilePath(Application.ExeName) + fMain.usuario + 'CRM.sql');

    try
      qInsere.ExecSQL;
    except on e: exception do
      Application.MessageBox(PChar('Atenção! Erro ao integrar registro!' + #13 + 'Tabela - ' + Tabela + #13 + 'Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
    end;

    try
      qInsere.Close;
      qInsere.SQL.Clear;
      qInsere.SQL.Add('COMMIT');
      qInsere.ExecSQL;
    except on e: exception do
      Application.MessageBox(PChar('Atenção! Erro ao commitar registro!' + #13 + 'Tabela - ' + Tabela + #13 + 'Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
    end;

    DecimalSeparator  := ',';
    ThousandSeparator := '.';
end;

function ValorInter( codautoinc: String ): integer;
var qUltimo: Tquery;
begin
    qUltimo := TQuery.Create(nil);
    qUltimo.DatabaseName := dmEmbracal.dbIB.DatabaseName;

    qUltimo.SQL.Clear;
    qUltimo.SQL.Add( ' SELECT CHAVE FROM PROXIMACHAVE( ' + QuotedStr( codautoinc ) + ' )'  );
    qUltimo.Open;

    Result := qUltimo.FIELDBYNAME( 'CHAVE' ).AsInteger;

    qUltimo.Free;

end;


procedure verificaCliente( cpf: string; NOrdem: String = ''; ExibeMsg : Boolean = True );
var qverifica, qConsulta, qConsultaCompl, qUltimo, qryConsultaIb: Tquery;
    idcliente, idcleintend, CIDADE: integer;
    CODETD, CODMUNICIPIO, CIDCODIBGE : String;
begin
  qverifica := TQuery.Create(nil);
  qverifica.DatabaseName := dmEmbracal.dbIB.DatabaseName;

  qryConsultaIb := TQuery.Create(nil);
  qryConsultaIb.DatabaseName := dmEmbracal.dbIB.DatabaseName;

  try
    qverifica.SQL.Clear;
    qverifica.SQL.Add( ' SELECT * FROM CLIENTE WHERE CLICNPJCPF = ' + QuotedStr( cpf ) );
    qverifica.Open;

    if qverifica.IsEmpty then
    begin
      qConsulta := TQuery.Create(nil);
      qConsulta.DatabaseName := DM.CRM.DatabaseName;

      qConsultaCompl := TQuery.Create(nil);
      qConsultaCompl.DatabaseName := DM.CRM.DatabaseName;

      qConsulta.SQL.Clear;
      qConsulta.SQL.Add( ' SELECT * FROM FCFO WHERE CGCCFO = ' + QuotedStr( cpf ) );
      qConsulta.Open;

      CODETD := qConsulta.FieldByName('CODETD').AsString;
      CODMUNICIPIO := qConsulta.FieldByName('CODMUNICIPIO').AsString;

      qConsulta.SQL.Clear;
      qConsulta.SQL.Add(' SELECT B.CIDCODIBGE ' +
                        '   FROM FCFO A, ' +
                        '        CRMMUNICIPIO B ' +
                        '   WHERE A.CODMUNICIPIO = B.CODMUNICIPIO ' +
                        '     AND A.CODETD = B.CODETD ' +
                        '     AND A.CODETD = ' + QuotedStr(CODETD) +
                        '     AND A.CODMUNICIPIO = ' + QuotedStr(CODMUNICIPIO));
      qConsulta.Open;

      CIDCODIBGE := qConsulta.FieldByName('CIDCODIBGE').AsString;

      qConsulta.Close;
      qConsulta.SQL.Clear;
      qConsulta.SQL.Add( ' SELECT * FROM FCFO WHERE CGCCFO = ' + QuotedStr( cpf ) );
      qConsulta.Open;

      qConsultaCompl.Close;
      qConsultaCompl.SQL.Clear;
      qConsultaCompl.SQL.Add( ' SELECT * FROM FCFOCOMPL WHERE CODCFO = ' + QuotedStr( qConsulta.FieldByName('CODCFO').AsString ) + ' AND CODCOLIGADA = ' + IntToStr(qConsulta.FieldByName('CODCOLIGADA').AsInteger));
      qConsultaCompl.Open;

      qryConsultaIb.SQL.Clear;
      qryConsultaIb.SQL.Add( ' SELECT * FROM CIDADE WHERE CIDCODIBGE = ' + QuotedStr(CIDCODIBGE) );
      qryConsultaIb.Open;

      if qryConsultaIb.IsEmpty then
      begin
        qryConsultaIb.Close;
        qryConsultaIb.SQL.Clear;
        qryConsultaIb.SQL.Add( ' SELECT * FROM CIDADE WHERE UPPER( CIDNOME ) = UPPER( ' + QuotedStr( qConsulta.FieldByName( 'CIDADE' ).AsString) + ' ) ' );
        qryConsultaIb.Open;
      end;

      idcliente := ValorInter( 'CLICOD' );

//      CLIREP	=CRMMOVIMENTO.NORDEM (na transmissao do pedido) ou FCFODEF.CODRPR (relacionada com a tabela FCFO)

      try
        InsertMovIB( 'CLIENTE', 'CLICOD;CLICEP;CLICIDADE;CLICOBENDERECO;'+   //4
                                'CLICOBBAIRRO;CLICOBCEP;CLICOBCIDADE;CLICNPJCPF;'+    //4
                                'CLIIEPR;CLITELEFONE;CLIFAX;CLIPGTOTIPO;'+   //4
                                'CLIBLOQVENDA;CLIBLOQTOTAL;CLIPGTONPARC;CLICOBBANCO;CLICLC;CLICOBTIPO;CLILIMCRED;CLICOBINST;CLICOBPRAZOINST;CLISALDO;CLICODCONT;'+ //11
                                'CLICODCONTFOR;CLIREP;CLISEGC;CLICLICONT;CLIULTCONSFUNRESP;CLIULTCONSVALID;CLICLCA;CLICOMISSAOPERC;CLIPGTOFOBCIF;CLIPORTOORIG;CLIPORTODEST;'+   //11
                                'CLIENDERECONUM;CLIFUNRESP;CLICENTCHAVE;CLICENTSTATUS;'+   //4
                                'CLINOME;CLINOMEFANT;CLIENDERECO;'+   //3
                                'CLIBAIRRO;CLIFECFATURAMENTO;'+  //2
                                'CLICOMISSAOFLAG;CLIQUANTMEDIA;CLIFRCOBTIPO;CLIFRCOBBANCO;CLIFRPGTONPARC;CLIFRPGTOPRAZOST;CLIFRPGTOTIPO;CLIOUTCOBTIPO;CLIOUTCOBBANCO;'+  //9
                                'CLIOUTPGTONPARC;CLIOUTPGTOTIPO;CLICOBIMPPROP;CLIEMAILNFE;'+  //4
                                'CLITITULO;CLIIUS;CLIEMAILNFETIPO;CLIEMAIL;CLIDATACAD;CLICLC',
                                VarArrayOf( [ idcliente, StringReplace(qConsulta.FieldByName( 'CEP' ).AsString, '-', '', [rfReplaceAll,rfIgnoreCase]), qryConsultaIb.FieldByName( 'CIDCOD' ).AsInteger, Copy(qConsulta.FieldByName( 'RUA' ).AsString, 1, 40),    //4
                                              copy( qConsulta.FieldByName('BAIRRO').AsString, 0 , 20 ), StringReplace( StringReplace(qConsulta.FieldByName( 'CEP' ).AsString, '-', '', [rfReplaceAll,rfIgnoreCase]), '.', '', [rfReplaceAll,rfIgnoreCase]), qryConsultaIb.FieldByName( 'CIDCOD' ).AsInteger, cpf,  //4
                                              qConsulta.FieldByName( 'INSCRESTADUAL' ).AsString, qConsulta.FieldByName( 'TELEFONE' ).AsString, qConsulta.FieldByName( 'FAXPGTO' ).AsString, 0, //4
                                              'N', 'N', 0, 0, 0, 2, 0, 0, 0, 0, qConsulta.FieldByName('CODCFO').AsString, //11
                                              0, NOrdem, 0, 0, 0, 0, 3, 0, 0, 0, 0,//11
                                              0, 0, 0, 2,   //4
                                              qConsulta.FieldByName('NOME').AsString, qConsulta.FieldByName('NOMEFANTASIA').AsString, Copy(qConsulta.FieldByName( 'RUA' ).AsString, 1, 40),//3
                                              qConsulta.FieldByName('BAIRRO').AsString, 0, //2
                                              'N', 0, 0, 0, 0, 0, 0, 0, 0,  //9
                                              0, 0, 0, qConsulta.FieldByName('EMAIL').AsString,   //4
                                              qConsulta.FieldByName('NOME').AsString, 0, 0, qConsulta.FieldByName('EMAIL').AsString, 'CAST( ' + QuotedStr( FormatDateTime( 'DD.MM.YYYY' , qConsulta.FieldByName( 'DATACRIACAO' ).AsDateTime ) ) + ' AS DATE )  ', qConsultaCompl.FieldByName('CLICLC').AsString  ] ) );

        idcleintend := ValorInter( 'ECLICOD' );

        InsertMovIB( 'ENDERECOCLIENTE','ECLICOD;ECLICLI;ECLIENDERECO;ECLIENDERECONUM;ECLIBAIRRO;ECLICEP;ECLICIDADE;ECLITELEFONE;'+
                                       'ECLISEQ;ECLICENTCHAVE;ECLICENTSTATUS',
                                VarArrayOf( [ idcleintend, idcliente, qConsulta.FieldByName( 'RUA' ).AsString, 0,
                                              qConsulta.FieldByName('BAIRRO').AsString, StringReplace(qConsulta.FieldByName( 'CEP' ).AsString, '-', '', [rfReplaceAll]), qryConsultaIb.FieldByName( 'CIDCOD' ).AsInteger,
                                              qConsulta.FieldByName( 'TELEFONE' ).AsString,
                                              1, 0, 2
                                ] )
                                 );
      except
        if DM.IntegraDelphi and ExibeMsg then
          Application.MessageBox('Atenção! Cliente não sincronizado no SGA. Pedido e/ou Nota não será gerado!', 'CRMi', MB_ICONERROR);
      end;
    end
    else
    begin
      qryConsultaIb.Close;
      qryConsultaIb.SQL.Clear;
      qryConsultaIb.SQL.Add( ' UPDATE CLIENTE SET CLICENTSTATUS = 2 WHERE CLICNPJCPF = ' + QuotedStr( cpf ) );
      qryConsultaIb.ExecSQL;
    end;
  except
    if DM.IntegraDelphi and ExibeMsg then
      Application.MessageBox('Atenção! Cliente não sincronizado no SGA. Pedido e/ou Nota não será gerado!', 'CRMi', MB_ICONERROR);
  end;

  qverifica.Free;
  qryConsultaIb.Free;
end;

procedure geraTRbNucleus( idmov: integer );
var qConsultaTTMV, qConsultaMOV, qConsultaITMMOV, qConsultaPrd, qConsultaTrb, qConsultaPrdFiscal: TQuery;
    FATORREDUCAO : DOUBLE;
    tributo, MODALIDADE, SituacaoTributaria: string;
begin
  FATORREDUCAO := 0;

  tributo := '';
  SituacaoTributaria := '';

  qConsultaMOV := TQuery.Create(nil);
  qConsultaMOV.DatabaseName := DM.CRM.DatabaseName;

  qConsultaTrb:= TQuery.Create(nil);
  qConsultaTrb.DatabaseName := DM.CRM.DatabaseName;

  qConsultaITMMOV := TQuery.Create(nil);
  qConsultaITMMOV.DatabaseName := DM.CRM.DatabaseName;

  qConsultaPrd := TQuery.Create(nil);
  qConsultaPrd.DatabaseName := DM.CRM.DatabaseName;

  qConsultaTTMV := TQuery.Create(nil);
  qConsultaTTMV.DatabaseName := DM.CRM.DatabaseName;

  qConsultaPrdFiscal := TQuery.Create(nil);
  qConsultaPrdFiscal.DatabaseName := DM.CRM.DatabaseName;

  qConsultaMOV.Close;
  qConsultaMOV.SQL.Clear;
  qConsultaMOV.SQL.Add( ' SELECT * FROM TMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qConsultaMOV.SQL.Add( ' AND IDMOV =  ' + IntToStr( idmov ) );
  qConsultaMOV.Open;

  qConsultaITMMOV.Close;
  qConsultaITMMOV.SQL.Clear;
  qConsultaITMMOV.SQL.Add( ' SELECT * FROM TITMMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qConsultaITMMOV.SQL.Add( ' AND IDMOV =  ' + IntToStr( idmov ) );
  qConsultaITMMOV.Open;


  while not qConsultaITMMOV.Eof do
  begin

    qConsultaTTMV.Close;
    qConsultaTTMV.SQL.Clear;
    qConsultaTTMV.SQL.Add( ' SELECT * FROM TTRBTMV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qConsultaTTMV.SQL.Add( ' AND CODTMV = ' + QuotedStr( qConsultaMOV.FieldByName( 'CODTMV' ).AsString ) );
    qConsultaTTMV.Open;

    while not qConsultaTTMV.Eof do
    begin
      if tributo <> '' then tributo := tributo + ',';

      tributo := tributo + QuotedStr( qConsultaTTMV.FieldByName( 'CODTRB' ).AsString );

      if qConsultaTTMV.FieldByName( 'ACHARALIQUOTA' ).AsString = 'P' then
      begin
        qConsultaPrd.Close;
        qConsultaPrd.SQL.Clear;
        qConsultaPrd.SQL.Add( ' SELECT * FROM TTRBPRD WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
        qConsultaPrd.SQL.Add( ' AND IDPRD = ' + IntToStr( qConsultaITMMOV.FieldByName( 'IDPRD' ).AsInteger ) );
        qConsultaPrd.SQL.add( ' AND CODTRB = ' + QuotedStr( qConsultaTTMV.FieldByName( 'CODTRB' ).AsString ) );
        qConsultaPrd.Open;

        if not qConsultaPrd.IsEmpty then
        begin
          qConsultaPrdFiscal.Close;
          qConsultaPrdFiscal.SQL.Clear;
          qConsultaPrdFiscal.SQL.Add( ' SELECT * FROM TPRDFISCAL WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
          qConsultaPrdFiscal.SQL.Add( ' AND IDPRD = ' + IntToStr( qConsultaITMMOV.FieldByName( 'IDPRD' ).AsInteger ) );
          qConsultaPrdFiscal.Open;

          if qConsultaTTMV.FieldByName( 'CODTRB' ).AsString = 'PIS' then
            SituacaoTributaria := qConsultaPrdFiscal.FieldByName('SITTRIBUTARIAPIS').AsString
          else
            SituacaoTributaria := qConsultaPrdFiscal.FieldByName('SITTRIBUTARIACOFINS').AsString;

          qConsultaTrb.Close;
          qConsultaTrb.SQL.Clear;
          qConsultaTrb.SQL.Add( ' SELECT * FROM TTRBMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
          qConsultaTrb.SQL.Add( ' AND IDMOV =  '+ IntToStr( idmov ) );
          qConsultaTrb.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr( qConsultaITMMOV.FieldByName( 'NSEQITMMOV' ).AsInteger ) );
          qConsultaTrb.SQL.Add( ' AND CODTRB = ' + QuotedStr( qConsultaPrd.FieldByName( 'CODTRB' ).AsString ) );
          qConsultaTrb.Open;

          IF qConsultaTrb.IsEmpty THEN
          BEGIN

            InsertMov( 'TTRBMOV', 'CODCOLIGADA;IDMOV;NSEQITMMOV;CODTRB;BASEDECALCULO;ALIQUOTA;VALOR;BASEDECALCULOCALCULADA;EDITADO;VLRISENTO;CODRETENCAO;TIPORECOLHIMENTO;' +
                                     'CODTRBBASE;SITTRIBUTARIA;RECMODIFIEDBY;RECMODIFIEDON;RECCREATEDBY;RECCREATEDON',
                                   VarArrayOf( [ fMain.Empresa, idmov, qConsultaITMMOV.FieldByName( 'NSEQITMMOV' ).AsInteger, qConsultaTTMV.FieldByName( 'CODTRB' ).AsString,
                                                 FormataFloatSQL( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat ) ,
                                                 FormataFloatSQL( qConsultaPrd.FieldByName( 'ALIQUOTA' ).AsFloat ),
                                                 FormataFloatSQL( ( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat  ) * ( qConsultaPrd.FieldByName( 'ALIQUOTA' ).AsFloat /100 ) ),
                                                 FormataFloatSQL( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat ) ,
                                                 0, 0, qConsultaTTMV.FieldByName( 'CODRETENCAO' ).AsString, qConsultaTTMV.FieldByName( 'TIPORECOLHIMENTO' ).AsString,
                                                 qConsultaTTMV.FieldByName( 'CODTRBBASE' ).AsString, SituacaoTributaria{qConsultaTTMV.FieldByName( 'SITTRIBUTARIA' ).AsString},
                                                 fMain.Usuario, FormatDateTime( 'MM/DD/YYYY', TRUNC( NOW ) ),
                                                 fMain.Usuario, FormatDateTime( 'MM/DD/YYYY', TRUNC( NOW ) )

                                   ] )
            );
          END
          ELSE
          BEGIN
            qConsultaTrb.Close;
            qConsultaTrb.SQL.Clear;
            qConsultaTrb.SQL.Add( ' UPDATE TTRBMOV SET BASEDECALCULO = ' + FormataFloatSQL( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat ) );
            qConsultaTrb.SQL.Add( ' , ALIQUOTA = ' +  FormataFloatSQL( qConsultaPrd.FieldByName( 'ALIQUOTA' ).AsFloat ) );
            qConsultaTrb.SQL.Add( ' , VALOR = ' + FormataFloatSQL( ( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat  ) * ( qConsultaPrd.FieldByName( 'ALIQUOTA' ).AsFloat /100 ) ) );
            qConsultaTrb.SQL.Add( ' , BASEDECALCULOCALCULADA = ' + FormataFloatSQL( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat ) );
            qConsultaTrb.SQL.Add( ' , EDITADO = 0 ,  CODRETENCAO = ' + QuotedStr( qConsultaTTMV.FieldByName( 'CODRETENCAO' ).AsString ) );
            qConsultaTrb.SQL.Add( ' , TIPORECOLHIMENTO = ' + QuotedStr( qConsultaTTMV.FieldByName( 'TIPORECOLHIMENTO' ).AsString ) );
            qConsultaTrb.SQL.Add( ' , RECMODIFIEDBY = ' +  QuotedStr( fMain.Usuario ) );
            qConsultaTrb.SQL.Add( ' , RECMODIFIEDON = ' +  QuotedStr( FormatDateTime( 'MM/DD/YYYY', TRUNC( NOW ) ) ) );
            qConsultaTrb.SQL.Add( ' , SITTRIBUTARIA = ' +  QuotedStr( qConsultaTTMV.FieldByName( 'SITTRIBUTARIA' ).AsString ) );
            qConsultaTrb.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
            qConsultaTrb.SQL.Add( ' AND IDMOV =  '+ IntToStr( idmov ) );
            qConsultaTrb.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr( qConsultaITMMOV.FieldByName( 'NSEQITMMOV' ).AsInteger ) );
            qConsultaTrb.SQL.Add( ' AND CODTRB = ' + QuotedStr( qConsultaPrd.FieldByName( 'CODTRB' ).AsString ) );
            qConsultaTrb.ExecSQL;
          END;

        end;
      end;

      if qConsultaTTMV.FieldByName( 'ACHARALIQUOTA' ).AsString = 'N' then
      begin
        IF qConsultaTTMV.FieldByName( 'CODTRB' ).AsString = 'ICMS' THEN
           MODALIDADE := '3'
        ELSE
           MODALIDADE := '';

        qConsultaPrd.Close;
        qConsultaPrd.SQL.Clear;
        qConsultaPrd.SQL.Add( ' SELECT * FROM DNATUREZA WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
        qConsultaPrd.SQL.Add( ' AND IDNAT = ' + IntToStr( qConsultaITMMOV.FieldByName( 'IDNAT' ).AsInteger ) );
        qConsultaPrd.Open;

        if ( qConsultaPrd.FieldByName( 'FATORICMS' ).AsFloat > 0 ) then
            FATORREDUCAO := 1- ( qConsultaPrd.FieldByName( 'FATORICMS' ).AsFloat /100 )
        else
            FATORREDUCAO := 1;

        if not qConsultaPrd.IsEmpty then
        begin
          qConsultaTrb.Close;
          qConsultaTrb.SQL.Clear;
          qConsultaTrb.SQL.Add( ' SELECT * FROM TTRBMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
          qConsultaTrb.SQL.Add( ' AND IDMOV =  '+ IntToStr( idmov ) );
          qConsultaTrb.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr( qConsultaITMMOV.FieldByName( 'NSEQITMMOV' ).AsInteger ) );
          qConsultaTrb.SQL.Add( ' AND CODTRB = ' + QuotedStr( qConsultaTTMV.FieldByName( 'CODTRB' ).AsString ) );
          qConsultaTrb.Open;

          IF qConsultaTrb.IsEmpty THEN
          BEGIN
            InsertMov( 'TTRBMOV', 'CODCOLIGADA;IDMOV;NSEQITMMOV;CODTRB;BASEDECALCULO;ALIQUOTA;VALOR;BASEDECALCULOCALCULADA;EDITADO;VLRISENTO;CODRETENCAO;TIPORECOLHIMENTO;' +
                                     'CODTRBBASE;SITTRIBUTARIA;RECMODIFIEDBY;RECMODIFIEDON;MODALIDADEBC;FATORREDUCAO;FATORSUBSTTRIB;RECCREATEDBY;RECCREATEDON',
                                   VarArrayOf( [ fMain.Empresa, idmov, qConsultaITMMOV.FieldByName( 'NSEQITMMOV' ).AsInteger, qConsultaTTMV.FieldByName( 'CODTRB' ).AsString,
                                                 FormataFloatSQL( ( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat ) * ( FATORREDUCAO ) ),
                                                 FormataFloatSQL( qConsultaPrd.FieldByName( 'ALIQICMS' ).AsFloat ),
                                                 FormataFloatSQL( ( ( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat ) * ( FATORREDUCAO ) ) * ( qConsultaPrd.FieldByName( 'ALIQICMS' ).AsFloat /100 ) ),
                                                 FormataFloatSQL( ( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat  ) * ( FATORREDUCAO ) ),
                                                 0, 0, qConsultaTTMV.FieldByName( 'CODRETENCAO' ).AsString, qConsultaTTMV.FieldByName( 'TIPORECOLHIMENTO' ).AsString,
                                                 qConsultaTTMV.FieldByName( 'CODTRBBASE' ).AsString, qConsultaTTMV.FieldByName( 'SITTRIBUTARIA' ).AsString,
                                                 fMain.Usuario, FormatDateTime( 'MM/DD/YYYY', TRUNC( NOW ) ), MODALIDADE,
                                                 FormataFloatSQL( qConsultaPrd.FieldByName( 'FATORICMS' ).AsFloat ), FormataFloatSQL( qConsultaPrd.FieldByName( 'FATORSUBST' ).AsFloat ),
                                                 fMain.Usuario, FormatDateTime( 'MM/DD/YYYY', TRUNC( NOW ) )
                                   ] )
             );
          END
          ELSE
          BEGIN
            qConsultaTrb.Close;
            qConsultaTrb.SQL.Clear;
            qConsultaTrb.SQL.Add( ' UPDATE TTRBMOV SET BASEDECALCULO = ' + FormataFloatSQL( ( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat ) * ( FATORREDUCAO ) ) );
            qConsultaTrb.SQL.Add( ' , ALIQUOTA = ' +  FormataFloatSQL( qConsultaPrd.FieldByName( 'ALIQICMS' ).AsFloat ) );
            qConsultaTrb.SQL.Add( ' , VALOR = ' + FormataFloatSQL( ( ( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat ) * ( FATORREDUCAO ) ) * ( qConsultaPrd.FieldByName( 'ALIQICMS' ).AsFloat /100 ) ) );
            qConsultaTrb.SQL.Add( ' , BASEDECALCULOCALCULADA = ' + FormataFloatSQL( ( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat ) * ( FATORREDUCAO ) ) );
            qConsultaTrb.SQL.Add( ' , EDITADO = 0 ,  CODRETENCAO = ' + QuotedStr( qConsultaTTMV.FieldByName( 'CODRETENCAO' ).AsString ) );
            qConsultaTrb.SQL.Add( ' , TIPORECOLHIMENTO = ' + QuotedStr( qConsultaTTMV.FieldByName( 'TIPORECOLHIMENTO' ).AsString ) );
            qConsultaTrb.SQL.Add( ' , FATORREDUCAO = ' +  FormataFloatSQL( qConsultaPrd.FieldByName( 'FATORICMS' ).AsFloat ) );
            qConsultaTrb.SQL.Add( ' , FATORSUBSTTRIB = ' +  FormataFloatSQL( qConsultaPrd.FieldByName( 'FATORSUBST' ).AsFloat ) );
            qConsultaTrb.SQL.Add( ' , SITTRIBUTARIA = ' +  QuotedStr( qConsultaTTMV.FieldByName( 'SITTRIBUTARIA' ).AsString ) );
            qConsultaTrb.SQL.Add( ' , RECMODIFIEDBY = ' +  QuotedStr( fMain.Usuario ) );
            qConsultaTrb.SQL.Add( ' , RECMODIFIEDON = ' +  QuotedStr( FormatDateTime( 'MM/DD/YYYY', TRUNC( NOW ) ) ) );
            qConsultaTrb.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
            qConsultaTrb.SQL.Add( ' AND IDMOV =  '+ IntToStr( idmov ) );
            qConsultaTrb.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr( qConsultaITMMOV.FieldByName( 'NSEQITMMOV' ).AsInteger ) );
            qConsultaTrb.SQL.Add( ' AND CODTRB = ' + QuotedStr( qConsultaTTMV.FieldByName( 'CODTRB' ).AsString ) );
            qConsultaTrb.ExecSQL;
          END;

        end;
      end;

      qConsultaTTMV.Next;

    end;

    if tributo <> '' then
    begin

      qConsultaTrb.Close;
      qConsultaTrb.SQL.Clear;
      qConsultaTrb.SQL.Add( ' DELETE TTRBMOV ' );
      qConsultaTrb.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
      qConsultaTrb.SQL.Add( ' AND IDMOV =  '+ IntToStr( idmov ) );
      qConsultaTrb.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr( qConsultaITMMOV.FieldByName( 'NSEQITMMOV' ).AsInteger ) );
      qConsultaTrb.SQL.Add( ' AND CODTRB NOT IN ( ' + tributo + ' ) ' );
      qConsultaTrb.ExecSQL;
    end;


    qConsultaITMMOV.Next;

  end;

  qConsultaMOV.Close;
  qConsultaMOV.Free;

  qConsultaTrb.Close;
  qConsultaTrb.Free;

  qConsultaITMMOV.Close;
  qConsultaITMMOV.Free;

  qConsultaPrd.Close;
  qConsultaPrd.Free;

  qConsultaTTMV.Close;
  qConsultaTTMV.Free;

  qConsultaPrdFiscal.Close;
  qConsultaPrdFiscal.Free;
end;

procedure verificaPedido( idmov: integer; idmovNucleus: Integer );
var qryConsultaIb, qryConsulta, qryConsulta2, qryUpdate, qryItmPedido, qlanc, qTipoPlano: TQuery;
    ID, ENDERECO, idCliente, nPedido, idRepresentante, idRepresentanteMaster, seqPedCliente, idPrd, IDPEDIDO, varPEDCOBTIPO, varPEDPGTONPARC, varPEDPGTOTIPO, varPEDNOP, IDNAT: integer;
    valorfrete, PorcentagemComissao : Real;
    varPEDPGTOPRAZOST, bancoCob, Serie: String;
begin
  qryConsulta := TQuery.Create(nil);
  qryConsulta.DatabaseName :=  DM.CRM.DatabaseName;

  qryConsulta2 := TQuery.Create(nil);
  qryConsulta2.DatabaseName :=  DM.CRM.DatabaseName;

  qryUpdate := TQuery.Create(nil);
  qryUpdate.DatabaseName := DM.CRM.DatabaseName;

  qryConsultaIb := TQuery.Create(nil);
  qryConsultaIb.DatabaseName := dmEmbracal.dbIB.DatabaseName;

  qryItmPedido := TQuery.Create(nil);
  qryItmPedido.DatabaseName := DM.CRM.DatabaseName;

  qlanc := TQuery.Create(nil);
  qlanc.DatabaseName := DM.CRM.DatabaseName;

  qTipoPlano := TQuery.Create(nil);
  qTipoPlano.DatabaseName := DM.CRM.DatabaseName;

  { Verifica se existe relação entre a CRMMOVIMENTO (CRM) e a PEDIDO (Delphi) }
  qryConsulta.Close;
  qryConsulta.SQL.Clear;
  qryConsulta.SQL.Add( 'SELECT * FROM CRMRELMOVIMENTODELPHI WHERE CODCOLIGADA = ' +IntToStr( fMain.Empresa )  );
  qryConsulta.SQL.Add( ' AND IDMOV = ' + IntToStr( idmov ) );
  qryConsulta.SQL.Add( ' AND NOTAFISCAL IS NULL ' );
  qryConsulta.Open;

  if not qryConsulta.IsEmpty then
  begin
    qryConsulta.Close;
    qryConsulta.Free;

    qryConsulta2.Close;
    qryConsulta2.Free;

    qryUpdate.Close;
    qryUpdate.Free;

    qryConsultaIb.Close;
    qryConsultaIb.Free;

    qryItmPedido.Close;
    qryItmPedido.Free;

    Exit;
  end;

  { Verifico se é Produto que vai para a Embracal (Calcário) }
  qryConsulta.Close;
  qryConsulta.SQL.Clear;
  qryConsulta.SQL.Add( '  SELECT B.CODIGOPRD ' +
                       '  FROM CRMITMMOVIMENTO A, TPRODUTO B ' +
                       ' WHERE A.CODCOLIGADA = B.CODCOLPRD ' +
                       '  AND A.IDPRD = B.IDPRD ' +
                       '   AND B.CODIGOPRD IN (''01.00001'') ' +
                       '   AND A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                       '   AND A.IDMOV = ' + IntToStr(idmov) );
  qryConsulta.Open;

  if qryConsulta.IsEmpty then
  begin
    qryConsulta.Close;
    qryConsulta.Free;

    qryConsulta2.Close;
    qryConsulta2.Free;

    qryUpdate.Close;
    qryUpdate.Free;

    qryConsultaIb.Close;
    qryConsultaIb.Free;

    qryItmPedido.Close;
    qryItmPedido.Free;

    Exit;
  end;

  { COMENTADO POIS O PEDIDO DE ENTREGA TAMBÉM TEM QUE SER INTEGRADO NO DELPHI, CONFORME LEVANTAMENTO CONSULTOR LUNARDI }
  qryConsulta.Close;
  qryConsulta.SQL.Clear;
  qryConsulta.SQL.Add( ' SELECT * FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryConsulta.SQL.Add( ' AND IDMOV = ' + IntToStr( idmov ) );
  qryConsulta.Open;

(*  if qryConsulta.FieldByName('IDTIPONF').AsString = DM.qParTotal.FieldByName('CODTMVSIMPLESREMESSAENTERC').AsString then
    Exit; *)

  if qryConsulta.FieldByName('CODFILIAL').AsString = '2' then
    DM.EmpresaDelphi := '15'
  else //if qryConsulta.FieldByName('CODFILIAL').AsString = '1' then
    DM.EmpresaDelphi := '14';

  { Pego o Último PEDNUM na tabela PEDIDO (Delphi) }
  qryConsultaIb.SQL.Clear;
  qryConsultaIb.SQL.Add( ' SELECT MAX( PEDNUM ) ULTIMO FROM PEDIDO WHERE PEDNUM LIKE ''%' + DM.EmpresaDelphi + ''' '  );
  qryConsultaIb.Open;

  nPedido := StrToInt( Copy( qryConsultaIb.FieldByName( 'ULTIMO' ).AsString, 1, Length( qryConsultaIb.FieldByName( 'ULTIMO' ).AsString ) - 2 ) ) + 1;

  { Busco o Valor de Frete na CRMMOVIMENTO }
  try
    valorfrete := 0;

    qryConsulta.SQL.Clear;
    qryConsulta.SQL.Add( ' SELECT * FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qryConsulta.SQL.Add( ' AND IDMOV = ' + IntToStr( idmov ) );
    qryConsulta.Open;

    if qryConsulta.FieldByName('CODFILIAL').AsString = '2' then
      DM.EmpresaDelphi := '15'
    else //if qryConsulta.FieldByName('CODFILIAL').AsString = '1' then
      DM.EmpresaDelphi := '14';

    valorfrete := qryConsulta.FieldByName('VALORFRETE2').AsFloat;
  except
    valorfrete := 0;
  end;

  try
    qryConsulta2.Close;
    qryConsulta2.SQL.Clear;
    qryConsulta2.SQL.Add( ' SELECT B.CODFILIAL, B.NOMEFANTASIA NOME, A.SERIE ' +
                          ' FROM CRMSERIECALCFILIAL A ' +
                          ' RIGHT  JOIN GFILIAL B ON B.CODCOLIGADA = A.CODCOLIGADA AND A.CODFILIAL = B.CODFILIAL ' +
                          ' WHERE B.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) +
                          '   AND B.CODFILIAL = ' + qryConsulta.FieldByName('CODFILIAL').AsString );
    qryConsulta2.Open;

    Serie := qryConsulta2.FieldByName('SERIE').AsString;

    if Serie = '' then
      Serie := '6';
  except
    Serie := '6';
  end;

  { Pego as informaçòes de Pagamento e Data Vencimento }
  qlanc.SQL.Clear;
  qlanc.SQL.Add( ' SELECT * FROM CRMPLANODELPHIRM WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa )  );
  qlanc.SQL.Add( ' AND CODCPG = ' + QuotedStr( qryConsulta.FieldByName('CODCPG').AsString )  );
  qlanc.Open;

  if not qlanc.isEmpty then
  begin
    varPEDPGTOTIPO := qlanc.FieldByName('PEDPGTOTIPO').AsInteger;
    varPEDPGTONPARC := qlanc.FieldByName('PEDPGTONPARC').AsInteger;
    varPEDCOBTIPO := 1;//qlanc.FieldByName('PEDCOBTIPO').AsInteger;
    varPEDPGTOPRAZOST := qlanc.FieldByName('PEDPGTOPRAZOST').AsString;
  end
  else
  begin
    varPEDPGTOTIPO := 0;
    varPEDPGTONPARC := 0;
    varPEDCOBTIPO := 1;
    varPEDPGTOPRAZOST := '';
  end;

  qlanc.SQL.Clear;
  qlanc.SQL.Add( ' SELECT DATAVENCIMENTO FROM CRMLANCAMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa )  );
  qlanc.SQL.Add( ' AND IDMOV = ' + IntToStr( idmov )  );
  qlanc.SQL.Add( ' ORDER BY DATAVENCIMENTO ' );
  qlanc.Open;

  try
    if qryConsulta.FieldByName('CODCPG').AsString = '001' then
    begin
       bancoCob := '0';
       varPEDCOBTIPO := 1;
    end
    else
    begin
      bancoCob := '0';
      varPEDCOBTIPO := 3;
    end;
  except
    bancoCob := '0';
    varPEDCOBTIPO := 1;
  end;

  qryConsultaIb.Close;
  qryConsultaIb.SQL.Clear;
  qryConsultaIb.SQL.Add( ' SELECT * FROM PEDIDO WHERE PEDNUMFORM = ' +  qryConsulta.FieldByName( 'NUMPROCESSO' ).AsString  );
  qryConsultaIb.Open;

//  if (not qryConsultaIb.IsEmpty) and (qryConsulta.FieldByName('FLAGOPERACAOTERCEIRO').AsString <> 'S') then
    if (not qryConsultaIb.IsEmpty) then
    Exit;
    
  qryItmPedido.Close;
  qryItmPedido.SQL.Clear;
  qryItmPedido.SQL.Add( ' SELECT B.CODIGOPRD, A.* FROM CRMITMMOVIMENTO A, TPRD B WHERE A.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryItmPedido.SQL.Add( ' AND A.IDMOV = ' + IntToStr( qryConsulta.FieldByName( 'IDMOV' ).AsInteger ) );
  qryItmPedido.SQL.Add( ' AND A.IDPRD = B.IDPRD AND A.CODCOLIGADA = B.CODCOLIGADA ' );
  qryItmPedido.SQL.Add( ' AND A.SERIE = ''' + Serie + ''' ' );
  qryItmPedido.Open;

  if (qryItmPedido.IsEmpty) and (Trim(qryItmPedido.FieldByName('SERIE').AsString) <> '') and (fVisaoMovimento <> Nil) then
  begin
    Application.MessageBox('Atenção! Pedido não gerado, ausência de Item(ns)!', 'CRMi', MB_ICONERROR);
    Exit;
  end;

  { Verifica se o cliente já está cadastrado na Base DELPHI }
  qryUpdate.Close;
  qryUpdate.SQL.Clear;
  qryUpdate.SQL.Add( ' SELECT CGCCFO FROM FCFO WHERE ( CODCOLIGADA = 0 OR CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryUpdate.SQL.Add( ' ) AND CODCFO = ' + QuotedStr( qryConsulta.FieldByName( 'CODCFO' ).AsString ) );
  qryUpdate.Open;

  idRepresentante:= StrToInt( qryConsulta.FieldByName( 'NORDEM' ).AsString );

  verificaCliente( qryUpdate.FieldByName( 'CGCCFO' ).AsString, IntToStr(IdRepresentante) );

  qryConsultaIb.Close;
  qryConsultaIb.SQL.Clear;
  qryConsultaIb.SQL.Add( ' SELECT CLICOD FROM CLIENTE WHERE CLICNPJCPF = ' + QuotedStr( qryUpdate.FieldByName( 'CGCCFO' ).AsString ) );
  qryConsultaIb.Open;

  idCliente := qryConsultaIb.FieldByName( 'CLICOD' ).AsInteger;

  qryConsultaIb.Close;
  qryConsultaIb.SQL.Clear;
  qryConsultaIb.SQL.Add( ' SELECT MAX( PEDCLISEC ) + 1 ULTIMO FROM PEDIDO WHERE PEDCLI = ' + IntToStr( idCliente ) );
  qryConsultaIb.Open;

  seqPedCliente := qryConsultaIb.FieldByName( 'ULTIMO' ).AsInteger;

  try
    qryConsultaIb.Close;
    qryConsultaIb.SQL.Clear;
    qryConsultaIb.SQL.Add( ' SELECT REPCOMISSAOPERC, REPREPREF FROM REPRESENTANTE WHERE REPCOD = ' + QuotedStr( IntToStr( idRepresentante ) ) );
    qryConsultaIb.Open;

    PorcentagemComissao := qryConsultaIb.FieldByName( 'REPCOMISSAOPERC' ).AsFloat;
    idRepresentanteMaster := qryConsultaIb.FieldByName( 'REPREPREF' ).AsInteger;
  except
    PorcentagemComissao := 0;
    idRepresentanteMaster := 0;
  end;

//  - Campos que devem conter o cód. 14 no final após numero sequencial (NFCOD, INFNFCOD, INFNUM, NFPED, INFPED, PEDNUM, IPEDNUM, IPEDPED).

{- Campos com valores iguais:
  * INFNFCOD = NFCOD
  * INFPED = NFPED = PEDNUM    INFEMP, PEDEMP
  * IPEDPED = PEDNUM
  * NFDATAORDEM = NFDATA
 }

  DM.QAux2.Close;
  DM.QAux2.SQL.Clear;
  DM.QAux2.SQL.Add( ' SELECT IDTIPONF, CODCPG, ISNULL(FLAGOPERACAOTERCEIRO, ''N'') FLAGOPERACAOTERCEIRO FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux2.SQL.Add( ' AND IDMOV =  ' + IntToStr( idmov ) );
  DM.QAux2.Open;

  if DM.QAux2.FieldByName('IDTIPONF').AsString = '2' then
    varPEDNOP := 1301
  else if DM.QAux2.FieldByName('IDTIPONF').AsString = '3' then
  begin
    if DM.QAux2.FieldByName('FLAGOPERACAOTERCEIRO').AsString = 'S' then
      varPEDNOP := 6001
    else
      varPEDNOP := 701;
  end
  else if (DM.QAux2.FieldByName('IDTIPONF').AsString = '1') and (DM.QAux2.FieldByName('CODCPG').AsString <> '001') then
    varPEDNOP := 101
  else //if (DM.QAux2.FieldByName('IDTIPONF').AsString = '1') and (DM.QAux2.FieldByName('CODCPG').AsString = '001') then
    varPEDNOP := 5001;

  InsertMovIB( 'PEDIDO', 'PEDNUM;PEDCLI;PEDREP;PEDDATA;PEDCLICONV;PEDCOMISSAOPERC;'+
                         'PEDNUMFORM;'+
                         'PEDNFREF;'+
//                         'PEDNOP;PEDNFREF;'+
                         'PEDCOMISSAOTIPO;PEDCOMISSAOPERC;'+
                         'PEDFATCOOP;'+
                         'PEDPGTOTIPO;PEDPGTONPARC;PEDPGTOVENC;PEDCOBTIPO;PEDCOBBANCO;' +
                         'PEDTOTAL;PEDFRETETN;PEDIMPINFONF;PEDSIT;PEDCOMISSAOABATTN;PEDCIDADE;PEDFRETEDATN;PEDOUTRASDATN;'+
                         'PEDPGTOPRAZOST;PEDRESPFRETE;PEDSNFREF;PEDADIANTVALOR;PEDADIANTDESP;PEDFRETEPG;'+
                         'PEDFRETEPGTN;PEDCLCA;PEDMOE;PEDPRAZOENT;PEDPGTOFOBCIF;'+
                         'PEDEMP;PEDFIL;PEDDATABASE;' +
                         'PEDFINANCDATN;PEDFINANCDATIT;PEDCENTEMP;PEDCENTFIL;PEDCENTCHAVE;' +
                         'PEDCENTSTATUS;PEDECLI;PEDECLICOB;PEDQUANTTIT;PEDCULT;PEDAGFRETEOPCAO;PEDAGFRETEVALOR;'+
                         'PEDAGFRETEPEND;PEDAGFRETECOMPERC;' +
                         'PEDREP2_OLD;PEDCOMISSAOPERC2_OLD;PEDCOMISSAOAUTO;PEDCOMISSAOPERCREC;'+
                         'PEDFRCOBTIPO;PEDFRCOBBANCO;PEDFRPGTOTIPO;'+
                         'PEDFRPGTONPARC;PEDOUTCOBTIPO;'+
                         'PEDOUTCOBBANCO;PEDOUTPGTOTIPO;PEDOUTPGTONPARC;PEDTIPO;'+
                         'PEDCLISEC;PEDTOTALFR;' +
                         'PEDREQFRETE;PEDREQFRETEVALOR;PEDTOTALBRUTO;PEDFRETEPGEXP;'+
                         'PEDIUS;PEDBLOQ;PEDTIPOFRETE_OLD;'+
                         'PEDUFPLACA_OLD;PEDMOT_OLD;PEDCERT;PEDTRANOUTROS;PEDPEDFRETE;' +
                         'PEDOBS;PEDCOMENTARIO;PEDOBSFINAL;PEDIDENT',
                         VarArrayOf( [ IntToStr( nPedido ) + DM.EmpresaDelphi , idCliente, idRepresentante, 'CAST( ' + QuotedStr( FormatDateTime( 'DD.MM.YYYY' , qryConsulta.FieldByName( 'DATAEMISSAO' ).AsDateTime ) ) + ' AS DATE )  ', 0, PorcentagemComissao,
                                        //NUMFORM
                                        qryConsulta.FieldByName( 'NUMPROCESSO' ).AsString,
                                        //NOP
//                                        varPEDNOP, 0,
                                        0,
                                        //COMISSAO
                                        1, 0,
                                        //FATCOOP
                                        'N',
                                        //PAGTO
                                        varPEDPGTOTIPO, varPEDPGTONPARC, 'CAST( ' + QuotedStr( FormatDateTime( 'DD.MM.YYYY' , qlanc.FieldByName( 'DATAVENCIMENTO' ).AsDateTime ) ) + ' AS DATE )  ', varPEDCOBTIPO, bancoCob,
                                        //PEDTOTAL
                                        FormataFloatSQL( qryConsulta.FieldByName( 'VALORBRUTO' ).AsFloat ), 0, 'N', 0, 0, 0, 0, 0,
                                        //PEDPGTOPRAZOST
                                        varPEDPGTOPRAZOST, 1, 0, 0, 0, 'N', 0,
                                        //PEDCLCA
                                        0, 0, 0, 0,
                                        //PEDEMP
                                        DM.EmpresaDelphi, 0, 'CAST( ' + QuotedStr( FormatDateTime( 'DD.MM.YYYY' , qryConsulta.FieldByName( 'DATAEMISSAO' ).AsDateTime ) ) + ' AS DATE )  ',
                                        //PEDFINANCDATN
                                        0, 0, DM.EmpresaDelphi, 0, 0,
                                        //PEDCENTSTATUS
                                        2,
                                        //PEDECLI
                                        0, 0, 0, qryConsulta.FieldByName( 'CULTURA' ).AsString, 'N', 0,
                                        //PEDAGFRETEPEND
                                        0,0,
                                        //PEDREP2_OLD
                                        0, 0, 'S', 0,
                                        //PEDFRCOBTIPO
                                        0, 0, 0,
                                        0, 0,
                                        //PEDOUTCOBBANCO
                                        0, 0, 0, 0,
                                        //PEDCLISEQ
                                        seqPedCliente, 0,
                                        //PEDREQFRETE
                                        'N', 0, FormataFloatSQL( qryConsulta.FieldByName( 'VALORBRUTO' ).AsFloat ), 'N',
                                        //PEDIUS
                                        0, 'N', 0,
                                        // PEDUFPLACA_OLD
                                        0, 0, 0, 'N', 0,
                                        '', '', '', ''

                                    ] )

                         );

  try
    qryConsultaIb.Close;
    qryConsultaIb.SQL.Clear;
    qryConsultaIb.SQL.Add( ' UPDATE PEDIDO SET PEDCOMISSAOPERC = ' + FormataFloatSQL(PorcentagemComissao) + ' WHERE PEDNUM = ' + QuotedStr( IntToStr(nPedido) + DM.EmpresaDelphi ) );
    qryConsultaIb.ExecSQL;
  except 
  end;

  if idRepresentanteMaster <> 0 then
  begin
    qryConsultaIb.Close;
    qryConsultaIb.SQL.Clear;
    qryConsultaIb.SQL.Add( ' SELECT REPCOMISSAOPERC, REPREPREF FROM REPRESENTANTE WHERE REPCOD = ' + QuotedStr( IntToStr( idRepresentanteMaster ) ) );
    qryConsultaIb.Open;

    InsertMovIB( 'REPPEDIDO',
                 'RPEDPED;RPEDREP;RPEDCOMISSAOPERC',
                 VarArrayOf( [ IntToStr( nPedido ) + DM.EmpresaDelphi , idRepresentanteMaster, qryConsultaIb.FieldByName('REPCOMISSAOPERC').AsFloat ] ));
  end;

  qryItmPedido.Close;
  qryItmPedido.SQL.Clear;
  qryItmPedido.SQL.Add( ' SELECT B.CODIGOPRD, A.* FROM CRMITMMOVIMENTO A, TPRD B WHERE A.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryItmPedido.SQL.Add( ' AND A.IDMOV = ' + IntToStr( qryConsulta.FieldByName( 'IDMOV' ).AsInteger ) );
  qryItmPedido.SQL.Add( ' AND A.IDPRD = B.IDPRD AND A.CODCOLIGADA = B.CODCOLIGADA ' );
  qryItmPedido.Open;

  while not qryItmPedido.Eof do
  begin
    qryConsultaIb.Close;
    qryConsultaIb.SQL.Clear;
    qryConsultaIb.SQL.Add( 'SELECT MAX( IPEDNUM ) ULTIMO FROM ITEMPEDIDO WHERE IPEDNUM LIKE ''%' + DM.EmpresaDelphi + ''' '  );
    qryConsultaIb.Open;

    IDPEDIDO := StrToInt( Copy( qryConsultaIb.FieldByName( 'ULTIMO' ).AsString, 1, Length( qryConsultaIb.FieldByName( 'ULTIMO' ).AsString ) - 2 ) ) + 1;

    qryConsultaIb.Close;
    qryConsultaIb.SQL.Clear;
    qryConsultaIb.SQL.Add( ' SELECT ESTQCOD FROM ESTOQUE WHERE ESTQCODCONT = 1 ' );
    qryConsultaIb.Open;

    qryConsulta.Close;
    qryConsulta.SQL.Clear;
    qryConsulta.SQL.Add( ' SELECT * FROM CRMTTRBMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qryConsulta.SQL.Add( ' AND IDMOV = ' + IntToStr( idmov ) );
    qryConsulta.SQL.Add( ' AND CODTRB = ''ICMS'' ' );
    qryConsulta.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr( qryItmPedido.FieldByName( 'NSEQITMMOV' ).AsInteger ) );     
    qryConsulta.Open;

    InsertMovIB( 'ITEMPEDIDO', 'IPEDPED;IPEDNUM;IPEDEMB;IPEDQUANT;'+ //4 -- ok
                               'IPEDUNIT;IPEDTOTAL;'+   //2    --  ok
                               'IPEDQUANTDESP;IPEDQUANTEXCESSO;IPEDQUANTDESPCF;IPEDFRETEDATN;IPEDOUTRASDATN;IPEDNCRITPMIN;' +  //6  --    ok
                               'IPEDLOC;IPEDUNITCOMP;IPEDQUANTITENS;IPEDPERCPESO;IPEDFINANCDATN;IPEDCUSTOUNIT;IPEDCUSTOTOTAL;IPEDUNITORDEM;IPEDUNITFRETE;' +  //9  --  ok
                               'IPEDESTQ;IPEDUNITOUTROS;IPEDNAOAMPQUANT;'+   //3 -- ok
                               'IPEDICMSBASE;IPEDICMSALIQRED;'+   //2 -- ok
                               'IPEDICMSALIQ;IPEDICMSVALOR;'+    //2 --   ok
                               'IPEDICMSFRBASE;IPEDICMSFRALIQRED;'+          //2  -- ok
                               'IPEDICMSFRALIQ;IPEDICMSFRVALOR;IPEDICMSSTBASE;IPEDICMSSTALIQRED;IPEDICMSSTALIQ;IPEDICMSSTLUCRO;IPEDICMSSTVALOR;'+  //7 -- ok
                               'IPEDIPIBASE;IPEDIPIALIQRED;'+   //2  --  ok
                               'IPEDIPIALIQ;IPEDIPIVALOR;'+    //2 --  ok
                               'IPEDICMSSTBASEBR;IPEDQUANTFAT;IPEDQUANTBAIXA;IPEDQUANTDESP;IPEDUNITFR;IPEDTOTALFR;IPEDDESCPISCOFINS;IPEDUNITBASE;IPEDDESCPERC;IPEDDESCUNIT;'+ //10 --  ok
                               'IPEDIDENT', //2 --  ok
//                               'IPEDIDENT;IPEDNOP', //2 --  ok
                               VarArrayOf( [  IntToStr( nPedido ) + DM.EmpresaDelphi, IntToStr( IDPEDIDO ) + DM.EmpresaDelphi, 0 , FormataFloatSQL( qryItmPedido.FieldByName( 'QUANTIDADE' ).AsFloat ),   //4  --  ok
                                              //IPEDUNIT
                                              FormataFloatSQL( (qryItmPedido.FieldByName( 'PRECOUNITARIO' ).AsFloat ) ), FormataFloatSQL(  (qryItmPedido.FieldByName( 'PRECOUNITARIO' ).AsFloat ) * qryItmPedido.FieldByName( 'QUANTIDADE' ).AsFloat ),     //2  --   ok
                                              0, 0, 0, 0, 0, 'N',      //6 --  ok
                                              //IPEDLOC
                                              0, 0, 0, 0, 0, 0, 0, 0, valorfrete,  //9  --  ok
                                              //IPEDESTQ
                                              QryConsultaIb.FieldByName( 'ESTQCOD' ).AsInteger, 0, 'N', //3 -- ok
                                              //IPEDICMSBASE
                                              FormataFloatSQL( qryConsulta.FieldByName( 'BASEDECALCULO' ).AsFloat ), FormataFloatSQL( qryConsulta.FieldByName( 'ALIQUOTA' ).AsFloat ),   //2 --   ok
                                              FormataFloatSQL( qryConsulta.FieldByName( 'ALIQUOTA' ).AsFloat ), FormataFloatSQL( qryConsulta.FieldByName( 'BASEDECALCULO' ).AsFloat * ( qryConsulta.FieldByName( 'ALIQUOTA' ).AsFloat / 100 ) ),//2 -- ok
                                              0, 0, //  2 ok
                                              0, 0, 0, 0, 0, 0, 0,  //7 -- ok
                                              //IPEDIPIBASE
                                              0, 0,   //2 --  ok
                                              //IPEDIPIALIQ
                                              0, 0, //2 --  ok
                                              //IPEDICMSSTBASEBR

                                              0, 0, 0, 0, 0, 0, 'N', 0, 0, 0,//10 --   ok
                                              //IPEDIDENT
//                                              '', 0 //2 --  ok
                                              '' //2 --  ok
                               ] )

    );


    qryItmPedido.Next;

  end;

  InsertMov( 'CRMRELMOVIMENTODELPHI', 'CODCOLIGADA;IDRELACIONAMENTO;IDMOV;NPEDIDO;TMOVIDMOV', VarArrayOf( [ fMain.Empresa, valorAutomatico( 'IDRELACIONAMENTO', 'Z' ), idmov, nPedido, idmov ] ) );

  qryConsulta.Close;
  qryConsulta.Free;

  qryConsulta2.Close;
  qryConsulta2.Free;

  qryUpdate.Close;
  qryUpdate.Free;

  qryConsultaIb.Close;
  qryConsultaIb.Free;

  qryItmPedido.Close;
  qryItmPedido.Free;

  qlanc.Close;
  qlanc.Free;
                                                                                                                      
  qTipoPlano.Close;
  qTipoPlano.Free;
end;

procedure verificaNotaFiscalSGA( idmov, IDMOVNUCLEUS: integer; MostraMsg: Boolean = True );
var qryConsultaIb, qryConsulta, qryConsulta2, qryConsulta3, qryUpdate, qryItmPedido, qryUpdateIB, qLanc, qTipoPlano: TQuery;
    ID, ENDERECO, idCliente, nPedido, idRepresentante, seqPedCliente, idPrd, IDPEDIDO, nfcof, IDNAT, NOPCOD, idnfnumero, varPEDPGTONPARC, varPEDCOBTIPO, varPEDPGTOTIPO: integer;
    sqlPlaca, Placa, estado, NFNOP, IDNF, CodTra, CodTMV, varPEDPGTOPRAZOST, bancoCob, NumeroProcesso, varNFTOTALFIN, varNFPGTOVENC, NFNFREFDATA, varCODTMV, Serie, NFNFREF : STRING;
    TARA, valorfrete, Quantidade, VALORFRETETOTAL, VALORLIQUIDOTOTAL : REAL;
    dataemissao, datavencimento, datafixavencimento: TDateTime;
    AtualizaQuantidade : Boolean;
begin
  with dmEmbracal do
  begin
//    if not dbIB.Connected then
    begin
      try
        dbIB.Close;
        dbIB.Open;
      except
      end;
    end;
  end;

  if not dmEmbracal.dbIB.Connected then
    Exit;

  DM.qParTotal.Close;
  DM.qParTotal.Open;

  idnfnumero := 0;
  varNFTOTALFIN := '';
  CodTra := '0';

  qryConsulta := TQuery.Create(nil);
  qryConsulta.DatabaseName :=  DM.CRM.DatabaseName;

  qryConsulta2 := TQuery.Create(nil);
  qryConsulta2.DatabaseName :=  DM.CRM.DatabaseName;

  qryConsulta3 := TQuery.Create(nil);
  qryConsulta3.DatabaseName :=  DM.CRM.DatabaseName;

  qryUpdate := TQuery.Create(nil);
  qryUpdate.DatabaseName := DM.CRM.DatabaseName;

  qryConsultaIb := TQuery.Create(nil);
  qryConsultaIb.DatabaseName := dmEmbracal.dbIB.DatabaseName;

  qryUpdateIB := TQuery.Create(nil);
  qryUpdateIB.DatabaseName := dmEmbracal.dbIB.DatabaseName;

  qryItmPedido := TQuery.Create(nil);
  qryItmPedido.DatabaseName := DM.CRM.DatabaseName;

  { Verifico se é Produto que vai para a Embracal (Calcário) }
  qryConsulta.Close;
  qryConsulta.SQL.Clear;
  qryConsulta.SQL.Add( '  SELECT B.CODIGOPRD ' +
                       '  FROM CRMITMMOVIMENTO A, TPRODUTO B ' +
                       ' WHERE A.CODCOLIGADA = B.CODCOLPRD ' +
                       '  AND A.IDPRD = B.IDPRD ' +
                       '   AND B.CODIGOPRD IN (''01.00001'') ' +
                       '   AND A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                       '   AND A.IDMOV = ' + IntToStr(idmov) );
  qryConsulta.Open;

  IF qryConsulta.IsEmpty THEN
  BEGIN

    qryConsulta.Close;
    qryConsulta.Free;

    qryConsulta2.Close;
    qryConsulta2.Free;

    qryConsulta3.Close;
    qryConsulta3.Free;

    qryUpdate.Close;
    qryUpdate.Free;

    qryConsultaIb.Close;
    qryConsultaIb.Free;

    qryItmPedido.Close;
    qryItmPedido.Free;

    Exit;
  END;

  qlanc := TQuery.Create(nil);
  qlanc.DatabaseName := DM.CRM.DatabaseName;

  qTipoPlano := TQuery.Create(nil);
  qTipoPlano.DatabaseName := DM.CRM.DatabaseName;

  try
    qryConsulta.Close;
    qryConsulta.SQL.Clear;
    qryConsulta.SQL.Add( ' SELECT * FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qryConsulta.SQL.Add( ' AND IDMOV = ' + IntToStr(IdMov) );
    qryConsulta.Open;

    try
      idRepresentante:= StrToInt( qryConsulta.FieldByName( 'NORDEM' ).AsString );
    except
      idRepresentante:= 201401;
    end;

    datafixavencimento := qryConsulta.FieldByName('DATAVENCIMENTO').AsDateTime;

    qryConsulta2.Close;
    qryConsulta2.SQL.Clear;
    qryConsulta2.SQL.Add( ' SELECT B.CODFILIAL, B.NOMEFANTASIA NOME, A.SERIE ' +
                          ' FROM CRMSERIECALCFILIAL A ' +
                          ' RIGHT  JOIN GFILIAL B ON B.CODCOLIGADA = A.CODCOLIGADA AND A.CODFILIAL = B.CODFILIAL ' +
                          ' WHERE B.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) +
                          '   AND B.CODFILIAL = ' + qryConsulta.FieldByName('CODFILIAL').AsString );
    qryConsulta2.Open;

    Serie := qryConsulta2.FieldByName('SERIE').AsString;

    if Serie = '' then
      Serie := '6';
  except
    Serie := '6';
  end;

  DM.QAux2.Close;
  DM.QAux2.SQL.Clear;
  DM.QAux2.SQL.Add( ' SELECT IDMOV, NUMEROMOV, IDNAT, DATAEMISSAO, ISNULL(CODTRA, ''000026'') CODTRA, CODTMV FROM TMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux2.SQL.Add( ' AND IDMOV =  ' + IntToStr( IDMOVNUCLEUS ) );
//  DM.QAux2.SQL.Add( ' AND IDMOV IN ( SELECT IDMOVDESTINO FROM CRMRELAC WHERE CODCOLORIGEM = ' + IntToStr( fMain.Empresa ) );
//  DM.QAux2.SQL.Add( ' AND IDMOVORIGEM = ' + IntToStr( idmov ) + ' ) ' );
  DM.QAux2.SQL.Add( ' AND CODTMV IN ( ''2.2.10'', ''2.2.12'', ''2.2.20'', ''2.2.21'', ''2.2.22'', ''2.2.30'' ) ' );
  DM.QAux2.SQL.Add( ' AND SERIE = ''' + Serie + ''' ' );
  DM.QAux2.Open;

  IF DM.QAux2.IsEmpty THEN
    eXIT;

  CodTMV := DM.QAux2.FieldByName('CODTMV').AsString;

  valorfrete := 0;

  {ALTERAÇÃO COOPERCITRUS - COMENTADO BLOQUEIO PARA INTEGRAÇÃO NOTAS DO TIPO DE SIMPLES REMESSA COM ENTREGA DE TERCEIROS }
//  qryConsulta.SQL.Clear;
//  qryConsulta.SQL.Add( ' SELECT * FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
//  qryConsulta.SQL.Add( ' AND IDMOV = ( SELECT IDMOVORIGEM FROM CRMRELAC WHERE IDMOVDESTINO = ' + IntToStr( DM.QAux2.FieldByName( 'IDMOV' ).ASINTEGER ) + ' AND CODCOLORIGEM = ' + IntToStr( fMain.Empresa ) + ' ) ' );
//  qryConsulta.Open;

//  if qryConsulta.FieldByName('IDTIPONF').AsString = DM.qParTotal.FieldByName('CODTMVSIMPLESREMESSAENTERC').AsString then
//    Exit;

  if qryConsulta.FieldByName('CODFILIAL').AsString = '2' then
    DM.EmpresaDelphi := '15'
  else //if qryConsulta.FieldByName('CODFILIAL').AsString = '1' then
    DM.EmpresaDelphi := '14';

  valorfrete := qryConsulta.FieldByName('VALORFRETE2').AsFloat;
  CodTra := qryConsulta.FieldByName('CODTRA').AsString;

  IF ((fMain.TipoMov = '2') and (DM.qMovimentoIDTIPONF.Value <> 4)) or (fVisaoIntegracaoEmbracal <> Nil) THEN
    try
//      verificaPedido( qryConsulta.FieldByName('IDMOV').AsInteger, qryConsulta.FieldByName('IDMOVGERADO').AsInteger );
    except
      if DM.IntegraDelphi and MostraMsg then
        Application.MessageBox( ' Erro: Pedido não gerado no SGA! ', 'Erro', MB_OK or MB_ICONHAND );
    end;

  qlanc.SQL.Clear;
  qlanc.SQL.Add( ' SELECT * FROM CRMPLANODELPHIRM WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa )  );
  qlanc.SQL.Add( ' AND CODCPG = ' + QuotedStr( qryConsulta.FieldByName('CODCPG').AsString )  );
  qlanc.Open;

  if not qlanc.isEmpty then
  begin
    varPEDPGTOTIPO := qlanc.FieldByName('PEDPGTOTIPO').AsInteger;
    varPEDPGTONPARC := qlanc.FieldByName('PEDPGTONPARC').AsInteger;
//    varPEDCOBTIPO := qlanc.FieldByName('PEDCOBTIPO').AsInteger;
    varPEDPGTOPRAZOST := qlanc.FieldByName('PEDPGTOPRAZOST').AsString;
  end
  else
  begin
    varPEDPGTOTIPO := 0;
    varPEDPGTONPARC := 0;
//    varPEDCOBTIPO := 0;
    varPEDPGTOPRAZOST := '';
  end;

  qryItmPedido.Close;
  qryItmPedido.SQL.Clear;
  qryItmPedido.SQL.Add( ' SELECT B.CODIGOPRD, A.* FROM CRMITMMOVIMENTO A, TPRD B WHERE A.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryItmPedido.SQL.Add( ' AND A.IDMOV = ' + IntToStr( qryConsulta.FieldByName( 'IDMOV' ).AsInteger ) );
  qryItmPedido.SQL.Add( ' AND A.IDPRD = B.IDPRD AND A.CODCOLIGADA = B.CODCOLIGADA ' );
  qryItmPedido.SQL.Add( ' AND A.SERIE = ''' + Serie + ''' ' );
  qryItmPedido.Open;

  DM.QAux2.Close;
  DM.QAux2.SQL.Clear;
  DM.QAux2.SQL.Add( ' SELECT CODTMVVENDAORDEM FROM CRMPARAMETROS WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND CODTMVVENDAORDEM = ' + QuotedStr(CodTMV) );
  DM.QAux2.Open;

  if DM.QAux2.IsEmpty THEN
    AtualizaQuantidade := True
  else
    AtualizaQuantidade := False;

//  IF qryItmPedido.IsEmpty THEN
//     Exit;

  try
    qryConsultaIb.Close;
    qryConsultaIb.SQL.Clear;
    qryConsultaIb.SQL.Add( 'SELECT PEDNUM PEDNUM FROM PEDIDO WHERE PEDNUMFORM = ' + QuotedStr( qryConsulta.FieldByName( 'NUMPROCESSO' ).AsString ) );
    qryConsultaIb.Open;

    nPedido := qryConsultaIb.FieldByName( 'PEDNUM' ).Value ;
    IntToStr(nPedido);
  except
    nPedido := 0;
  end;

  try
    qryConsultaIb.Close;
    qryConsultaIb.SQL.Clear;
    qryConsultaIb.SQL.Add(' SELECT B.NFNUM, ' +
                          '        B.NFDATA ' +
                          '   FROM NOTAFISCAL A, ' +
                          '        NOTAFISCAL B ' +
                          '  WHERE A.NFCOD = B.NFCOD ' +
                          '    AND B.NFNOP = 1301 ' +
                          '    AND B.NFEMP = 14 ' +
                          '    AND B.NFSIT = 1 ' +
                          '    AND A.NFPED = ' + IntToStr(nPedido));
    qryConsultaIb.Open;

    NFNFREF := qryConsultaIb.FieldByName('NFNUM').AsString;
    NFNFREFDATA :=  FormatDateTime( 'DD.MM.YYYY', qryConsultaIb.FieldByName('NFDATA').AsDateTime);
  except
  end;

  { Verifica se o cliente já está cadastrado na Base DELPHI }

  qryUpdate.Close;
  qryUpdate.SQL.Clear;
  qryUpdate.SQL.Add( ' SELECT CGCCFO FROM FCFO WHERE ( CODCOLIGADA = 0 OR CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryUpdate.SQL.Add( ' ) AND CODCFO = ' + QuotedStr( qryConsulta.FieldByName( 'CODCFO' ).AsString ) );
  qryUpdate.Open;

  verificaCliente( qryUpdate.FieldByName( 'CGCCFO' ).AsString, '', MostraMsg );

  qryConsultaIb.Close;
  qryConsultaIb.SQL.Clear;
  qryConsultaIb.SQL.Add( ' SELECT CLICOD FROM CLIENTE WHERE CLICNPJCPF = ' + QuotedStr( qryUpdate.FieldByName( 'CGCCFO' ).AsString ) );
  qryConsultaIb.Open;

  idCliente := qryConsultaIb.FieldByName( 'CLICOD' ).AsInteger;

  qryConsultaIb.Close;
  qryConsultaIb.SQL.Clear;
  qryConsultaIb.SQL.Add( ' SELECT MAX( PEDCLISEC ) + 1 ULTIMO FROM PEDIDO WHERE PEDCLI = ' + IntToStr( idCliente ) );
  qryConsultaIb.Open;

  NumeroProcesso := qryConsulta.FieldByName('NUMPROCESSO').AsString;

  qryConsulta.Close;
  qryConsulta.SQL.Clear;
  qryConsulta.SQL.Add( 'SELECT * FROM CRMRELMOVIMENTODELPHI WHERE CODCOLIGADA = ' +IntToStr( fMain.Empresa )  );
//  qryConsulta.SQL.Add( ' AND IDMOV = ' + IntToStr( idmov )  );
  qryConsulta.SQL.Add( ' AND TMOVIDMOV = ' + IntToStr( idmovNUCLEUS )  );
  qryConsulta.SQL.Add( ' AND NOTAFISCAL = 1 ' );
  qryConsulta.Open;

  if not qryConsulta.IsEmpty then
     Exit;

  sqlPlaca := ' SELECT DISTINCT REPLACE( B.PLACA, ''-'', '''' ) PLACA, B.CODETD, B.TARA ';
  sqlPlaca := sqlPlaca + ' FROM CRMPESAGEM A, CRMVEICULO B, CRMITMMOVIMENTO C ';
  sqlPlaca := sqlPlaca + ' WHERE A.CODCOLIGADA = B.CODCOLIGADA ';
  sqlPlaca := sqlPlaca + ' AND A.IDVEICULO = B.IDVEICULO ';
  sqlPlaca := sqlPlaca + ' AND A.IDPESAGEM = C.IDPESAGEM ';
  sqlPlaca := sqlPlaca + ' AND A.CODCOLIGADA = C.CODCOLIGADA ' ;
  sqlPlaca := sqlPlaca + ' AND C.IDMOV = ' + IntToStr( idmov ) ;

  DM.qAux3.Close;
  DM.QAux3.SQL.Clear;
  DM.QAux3.SQL.Add( sqlPlaca );
  DM.QAux3.Open;

  Placa := DM.QAux3.FieldByName( 'PLACA' ).AsString;

  ESTADO := DM.QAux3.FieldByName( 'CODETD' ).AsString;

  TARA :=  DM.QAux3.FieldByName( 'TARA' ).AsFloat;

  nfcof := ValorInter( 'NFCOD' ) ;

  seqPedCliente := qryConsultaIb.FieldByName( 'ULTIMO' ).AsInteger;

  qryUpdate.Close;
  qryUpdate.SQL.Clear;
  qryUpdate.SQL.Add( ' SELECT VALORFRETE, VALORLIQUIDO FROM TMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryUpdate.SQL.Add( ' AND IDMOV = ' + IntToStr( IDMOVNUCLEUS ) );
  qryUpdate.Open;

  VALORFRETETOTAL := qryUpdate.FieldByName('VALORFRETE').AsFloat;
  VALORLIQUIDOTOTAL := qryUpdate.FieldByName('VALORLIQUIDO').AsFloat;

  qryUpdate.Close;
  qryUpdate.SQL.Clear;
  qryUpdate.SQL.Add( ' SELECT SUM( QUANTIDADE )  BRUTO, SUM( ( QUANTIDADE ) * PRECOUNITARIO ) TOTAL FROM TITMMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryUpdate.SQL.Add( ' AND IDMOV = ' + IntToStr( IDMOVNUCLEUS ) );
  qryUpdate.Open;

  DM.QAux2.Close;
  DM.QAux2.SQL.Clear;
  DM.QAux2.SQL.Add( ' SELECT NUMEROMOV, IDNAT, DATACRIACAO, CODCPG, CODTMV FROM TMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux2.SQL.Add( ' AND IDMOV =  ' + IntToStr( IDMOVNUCLEUS ) );
//  DM.QAux2.SQL.Add( ' AND IDMOV IN ( SELECT IDMOVDESTINO FROM CRMRELAC WHERE CODCOLORIGEM = ' + IntToStr( fMain.Empresa ) );
//  DM.QAux2.SQL.Add( ' AND IDMOVORIGEM = ' + IntToStr( idmov ) + ' ) ' );
  DM.QAux2.SQL.Add( ' AND CODTMV IN ( ''2.2.10'', ''2.2.12'', ''2.2.20'', ''2.2.21'', ''2.2.22'', ''2.2.30'' ) ' );
  DM.QAux2.Open;

  IF DM.QAux2.IsEmpty THEN
     eXIT;

  varCODTMV := DM.QAux2.FieldByName('CODTMV').AsString;

  if (varCODTMV = '2.2.21') or (varCODTMV = '2.2.30') then
  begin
//    varPEDPGTOPRAZOST := '';
    varNFTOTALFIN := '';
  end
  else
    varNFTOTALFIN := FormataFloatSQL( RoundTo(qryUpdate.FieldByName( 'TOTAL' ).AsFloat, -2) );

  IDNF  :=  DM.QAux2.FieldByName( 'NUMEROMOV' ).AsString ;
  IDNAT :=  DM.QAux2.FieldByName( 'IDNAT' ).AsInteger;
  dataemissao := DM.QAux2.FieldByName( 'DATACRIACAO' ).AsDateTime;

  if DM.QAux2.FieldByName('CODCPG').AsString = '001' then
  begin
     bancoCob := '0';
     varPEDCOBTIPO := 1;
  end
  else
  begin
    bancoCob := '341';
    varPEDCOBTIPO := 3;
  end;

  qryConsultaIb.Close;
  qryConsultaIb.SQL.Clear;
  qryConsultaIb.SQL.Add( ' SELECT * FROM NOTAFISCAL WHERE NFNUM = ' + IDNF );
  qryConsultaIb.SQL.Add( ' AND NFSNF = 5 ' );
  qryConsultaIb.Open;

  IF not ( qryConsultaIb.IsEmpty ) THEN
    Exit;

  DM.QAux2.Close;
  DM.QAux2.SQL.Clear;
  DM.QAux2.SQL.Add( ' SELECT NOPCOD FROM CRMCFOPDELPHI WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux2.SQL.Add( ' AND IDNAT = ' + IntToStr( IDNAT ) );
  DM.QAux2.Open;

  NFNOP := DM.QAux2.FieldByName( 'NOPCOD' ).AsString;

  qryConsultaIB.Close;
  qryConsultaIB.SQL.Clear;
  qryConsultaIB.SQL.Add( 'SELECT NOPNUM3 FROM NATUREZAOPERACAO WHERE NOPCOD = ' + IntToStr( DM.QAux2.FieldByName( 'NOPCOD' ).AsInteger ) );
  qryConsultaIB.Open;

  NOPCOD :=  DM.QAux2.FieldByName( 'NOPCOD' ).AsInteger;

  {qTipoPlano.Close;
  qTipoPlano.SQL.Clear;
  qTipoPlano.SQL.Add( ' SELECT IDTIPOCOB FROM CRMPLANOSDELPHI WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qTipoPlano.SQL.Add( ' AND CODCPG = ' + QuotedStr( DM.QAux2.FieldByName('CODCPG').AsString ) );
  qTipoPlano.Open; }


  //  - Campos que devem conter o cód. 14 no final após numero sequencial (NFCOD - OK, INFNFCOD, INFNUM, NFPED - OK, INFPED).

{- Campos com valores iguais:
  * INFNFCOD = NFCOD
  * INFPED = NFPED = PEDNUM     NFEMP,
  * IPEDPED = PEDNUM
  * NFDATAORDEM = NFDATA
 }
  qryConsulta.Close;
  qryConsulta.SQL.Clear;
  qryConsulta.SQL.Add( ' SELECT * FROM CRMLANCAMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryConsulta.SQL.Add( ' AND IDMOV = ' + IntToStr( IDMOVNUCLEUS ) + ' ORDER BY DATAVENCIMENTO');
  qryConsulta.Open;

  datavencimento := qryConsulta.FieldByName('DATAVENCIMENTO').AsDateTime;

  if (varCODTMV = '2.2.21') or (varCODTMV = '2.2.30') then
    varNFPGTOVENC := '30.12.1899'
  else
  begin
    try
      qryConsulta3.Close;
      qryConsulta3.SQL.Clear;
      qryConsulta3.SQL.Add( ' SELECT CODCPG FROM TMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
      qryConsulta3.SQL.Add( ' AND IDMOV = ' + IntToStr( IDMOVNUCLEUS ));
      qryConsulta3.Open;

      if (not qryConsulta3.IsEmpty) and (qryConsulta3.FieldByName('CODCPG').AsString = DM.qParTotal.FieldByName('CODTCPGDATAFIXA').AsString) then
        varNFPGTOVENC := FormatDateTime( 'DD.MM.YYYY', datafixavencimento )
      else
        varNFPGTOVENC := FormatDateTime( 'DD.MM.YYYY', datavencimento );
    except
      varNFPGTOVENC := FormatDateTime( 'DD.MM.YYYY', datavencimento );
    end;
  end;

  qryConsulta.Close;
  qryConsulta.SQL.Clear;
  qryConsulta.SQL.Add( ' SELECT * FROM CRMLANCAMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryConsulta.SQL.Add( ' AND IDMOV = ' + IntToStr( IDMOVNUCLEUS ) + ' ORDER BY DATAVENCIMENTO');
  qryConsulta.Open;

  InsertMovIB( 'NOTAFISCAL', 'NFDATA;NFCLI;NFNOP;NFNFREF;NFPED;NFPEDEXCESSO;NFCLICOOP;NFPEDCOOP;NFPGTOTIPO;NFPGTONPARC;'+ //10
                             'NFCOBTIPO;NFCOBBANCO;NFPGTOICMSFR;NFTIPOTRANSP;NFTIPOFRETE;NFRESPFRETE;NFTRAN;NFPLACA;NFUFPLACA;NFMOTOR;' + //10
                             'NFBALTARA;NFBALBRUTO;NFQUANT;' + {NFTARA;} 'NFBRUTO;NFPESOEMB;NFDAFRETE;NFDASEGURO;NFDAOUTRAS;NFFRETE;NFTOTPRO;' +  //11
                             'NFDESC;NFICMSBASE;NFICMSVALOR;NFICMSFRVALOR;NFICMSDCONV;NFIPIBASE;NFIPIVALOR;NFTOTAL;NFTOTALFIN;' +  //9
                             'NFIPIRED;NFSIT;NFTICKET;NFESTDEST;NFREP;NFSELOIEF;'+   //7
                             'NFCIDADE;NFCERT;NFSITAA;NFICMSSTBASE;NFICMSSTRED;NFICMSSTVALOR;' +  //6
                             'NFSNF;NFNUM;NFCAR;NFDATAORDEM;NFFUNAUTOR;NFCLCA;NFMOE;NFCOTMOE;NFDAFRETEMOE;NFDASEGUROMOE;'+   //10
                             'NFDAOUTRASMOE;NFTOTALMOE;NFPGTOFOBCIF;NFEMP;NFFIL;NFCOD;NFDESCMOE;NFSNFREF;NFCUBAGEM1;NFCUBAGEM2;'+  //10
                             'NFCUBAGEM3;NFQUANTCONT;NFCFOP;NFDAFINANC;NFDAFINANCMOE;NFFORTERM;NFPISCOFINSBASE;NFPISVALOR;NFCOFINSVALOR;' + //9
                             'NFELETRONICA;NFEST;NFTOTALFRETE;NFINSSBASE;NFINSSVALOR;NFTOTALOUTROS;NFECLI;NFECLICOB;NFDIFTARA;' +  //9
                             'NFCENTSTATUS;NFICMSSTBASEBR;NFMOT;NFCLISEC;'+    //4
                             'NFTOLDIFPESO;NFPESOTOT;NFPISDESC;NFCOFINSDESC;NFICMSDESC;NFIPIDESC;'+     //6
                             'NFISSBASE;NFISSVALOR;NFISSDESC;NFIRRFBASE;NFIRRFVALOR;NFSESTSENATBASE;NFSESTSENATVALOR;'+ //7
                             'NFTOTSERV;NFICMSFRNOP;NFELETTIPOEMISSAO;NFCODMANUAL;NFIIBASE;NFIIVALOR;NFIOFBASE;' +  //8
                             'NFIOFVALOR;NFPGTOVENC;NFPGTOPRAZOST;NFNFREFDATA',  //1
                         VarArrayOf( [  //NFDATA
                                        'CAST( ' + QuotedStr( FormatDateTime( 'DD.MM.YYYY HH:NN:SS',  dataemissao ) ) + ' AS TIMESTAMP )', idCliente, NFNOP, NFNFREF, nPedido, 0, 0, 0, varPEDPGTOTIPO, varPEDPGTONPARC, //10
                                        //NFCOBTIPO
                                        varPEDCOBTIPO, bancoCob , 0, 0, 2, 1, PegaCodidoTransportadora(CodTra),  Placa, 2, 0,    //10
                                        //NFBALTARA
//                                        0, 0, 0, {FormataFloatSQL( TARA ),} FormataFloatSQL( qryUpdate.FieldByName( 'BRUTO' ).AsFloat ), FormataFloatSQL( qryUpdate.FieldByName( 'BRUTO' ).AsFloat + TARA ), 0, 0 ,0 ,VALORFRETETOTAL ,FormataFloatSQL( RoundTo(qryUpdate.FieldByName( 'TOTAL' ).AsFloat, -2) ), //11
                                        0, 0, 0, {FormataFloatSQL( TARA ),} FormataFloatSQL( RoundTo(qryUpdate.FieldByName( 'BRUTO' ).AsFloat, -2) ), FormataFloatSQL( RoundTo(qryUpdate.FieldByName( 'BRUTO' ).AsFloat + TARA, -2) ), 0, 0 ,0 ,RoundTo(VALORFRETETOTAL, -2) , RoundTo(VALORLIQUIDOTOTAL, -2), //11
                                        //NFDESC
//                                        0, 0, 0, 0, 0, 0, 0, FormataFloatSQL( RoundTo(qryUpdate.FieldByName( 'TOTAL' ).AsFloat, -2) ), varNFTOTALFIN,  //9
                                        0, 0, 0, 0, 0, 0, 0, RoundTo(VALORLIQUIDOTOTAL, -2), RoundTo(VALORLIQUIDOTOTAL, -2),  //9
                                        //NFIPIRED
                                        0, 1, 0, 0, idRepresentante, 0,  //7
                                        //NFCIDADE
                                        0, 0, 0, 0, 0, 0,  //6
                                        //NFSNF
                                        5, IDNF, 0,  'CAST( ' + QuotedStr( FormatDateTime( 'DD.MM.YYYY', TRUNC( dataemissao ) ) )+ ' AS DATE )', 0, 0, 0, 0, 0, 0, //10
                                        //NFDAOUTRASMOE
                                        0, 0, 0, DM.EmpresaDelphi, 0, IntToStr( nfcof ) + DM.EmpresaDelphi, 0, 0, 0, 0,     //10
                                        //NFCUBAGEM3
                                        0, 0, NOPCOD, 0, 0, 0,  FormataFloatSQL( RoundTo(qryUpdate.FieldByName( 'TOTAL' ).AsFloat, -2) ), FormataFloatSQL( qryUpdate.FieldByName( 'TOTAL' ).AsFloat *( 0.65 / 100 ) ), FormataFloatSQL( qryUpdate.FieldByName( 'TOTAL' ).AsFloat *( 3 /100 ) ),   //9
                                        //NFELETRONICA
                                        'S', 2, 0, 0, 0, 0, 0, 0, 0, //9
                                        //NFCENTSTATUS
                                        2, 0, 0, seqPedCliente,   //4
                                        //NFTOLDIFPESO
                                        0, FormataFloatSQL( RoundTo(qryUpdate.FieldByName( 'BRUTO' ).AsFloat, -2) ), 0, 0, 0, 0,  //6
                                        //NFISSBASE
                                        0, 0, 0, 0, 0, 0, 0,   //7
                                        //NFTOTSERV
                                        0, 0, 1, 0, 0, 0, 0, //8
                                        //NFIOFVALOR
                                        0, 'CAST( ' + QuotedStr( varNFPGTOVENC ) + ' AS DATE )' , varPEDPGTOPRAZOST, 'CAST( ' + QuotedStr( NFNFREFDATA ) + ' AS DATE )'        //1
                                    ] )

                         );

  qryItmPedido.Close;
  qryItmPedido.SQL.Clear;
  qryItmPedido.SQL.Add( ' SELECT B.CODIGOPRD, A.* FROM TITMMOV A, TPRD B WHERE A.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryItmPedido.SQL.Add( ' AND A.IDMOV = ' + IntToStr( IDMOVNUCLEUS ) );
  qryItmPedido.SQL.Add( ' AND A.IDPRD = B.IDPRD AND A.CODCOLIGADA = B.CODCOLIGADA ' );
  qryItmPedido.Open;

  while not qryItmPedido.Eof do
  begin
    qryConsultaIb.Close;
    qryConsultaIb.SQL.Clear;
    qryConsultaIb.SQL.Add( 'SELECT MAX( IPEDNUM ) + 1 ULTIMO FROM ITEMPEDIDO'  );
    qryConsultaIb.Open;

    IDPEDIDO := qryConsultaIb.FieldByName( 'ULTIMO' ).AsInteger;

    qryUpdateIB.Close;
    qryUpdateIB.SQL.Clear;

    if AtualizaQuantidade then
    begin
      qryUpdateIB.SQL.Add( ' UPDATE ITEMPEDIDO SET  IPEDQUANTFAT = IPEDQUANTFAT + ' +  FormataFloatSQL( qryUpdate.FieldByName( 'BRUTO' ).AsFloat ) );
      qryUpdateIB.SQL.Add( ' , IPEDQUANTBAIXA = IPEDQUANTBAIXA + ' + FormataFloatSQL(qryUpdate.FieldByName( 'BRUTO' ).AsFloat ) );
      qryUpdateIB.SQL.Add( ' , IPEDQUANTDESP = IPEDQUANTDESP + ' + FormataFloatSQL( qryUpdate.FieldByName( 'BRUTO' ).AsFloat ) );
      qryUpdateIB.SQL.Add( ' WHERE IPEDPED = ' + QuotedStr( IntToStr(nPedido) ));
      TRY
        qryUpdateIB.ExecSQL;
      EXCEPT
      END;

      qryUpdateIB.Close;
      qryUpdateIB.SQL.Clear;
      qryUpdateIB.SQL.Add( ' SELECT IPEDQUANTDESP, IPEDQUANT FROM ITEMPEDIDO WHERE IPEDPED = ' + QuotedStr( IntToStr(nPedido) ));
      qryUpdateIB.Open;

      if qryUpdateIB.FieldByName('IPEDQUANTDESP').AsFloat > qryUpdateIB.FieldByName('IPEDQUANT').AsFloat then
      begin
        Quantidade := qryUpdateIB.FieldByName( 'IPEDQUANTDESP' ).AsFloat;

        qryUpdateIB.Close;
        qryUpdateIB.SQL.Clear;
        qryUpdateIB.SQL.Add( ' UPDATE ITEMPEDIDO SET  IPEDQUANT = ' + FormataFloatSQL(Quantidade) );
        qryUpdateIB.SQL.Add( ' WHERE IPEDPED = ' + QuotedStr( IntToStr(nPedido) ));

        TRY
          qryUpdateIB.ExecSQL;
        EXCEPT
        END;
      end;
    end;

    qryUpdateIB.Close;
    qryUpdateIB.SQL.Clear;
    qryUpdateIB.SQL.Add( ' UPDATE PEDIDO SET  PEDCENTSTATUS = 2  '  );
    qryUpdateIB.SQL.Add( ' WHERE PEDNUM = ' + QuotedStr( IntToStr(nPedido) ) );
//    qryUpdateIB.SQL.Add( ' WHERE PEDNUMFORM = ' + QuotedStr( NumeroProcesso ) );

    TRY
      qryUpdateIB.ExecSQL;
    EXCEPT
    END;

    qryConsultaIb.Close;
    qryConsultaIb.SQL.Clear;
    qryConsultaIb.SQL.Add( ' SELECT ESTQCOD FROM ESTOQUE WHERE ESTQCODCONT = 1 ' );
    qryConsultaIb.Open;

    qryConsulta.Close;
    qryConsulta.SQL.Clear;
    qryConsulta.SQL.Add( ' SELECT * FROM TTRBMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qryConsulta.SQL.Add( ' AND IDMOV = ' + IntToStr( IDMOVNUCLEUS ) );
    qryConsulta.SQL.Add( ' AND CODTRB = ''ICMS'' ' );
    qryConsulta.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr( qryItmPedido.FieldByName( 'NSEQITMMOV' ).AsInteger ) );
    qryConsulta.Open;

    qryUpdateIB.SQL.Clear;
    qryUpdateIB.SQL.Add( ' SELECT MAX( INFNUM ) ULTIMO FROM ITEMNOTAFISCAL WHERE INFNUM LIKE ''%' + DM.EmpresaDelphi + ''' '  );
    qryUpdateIB.OPEN;

    idnfnumero := StrToInt( Copy( qryUpdateIB.FieldByName( 'ULTIMO' ).AsString, 1, Length( qryUpdateIB.FieldByName( 'ULTIMO' ).AsString ) - 2 ) ) + 1;

    InsertMovIB( 'ITEMNOTAFISCAL', 'INFNUM;INFTIPO;INFEMB;INFPESOEMB;INFQUANT;INFPESO;INFUNIT;INFTOTAL;'+ // 8
                                   'INFQUANTDESP;INFCLF;INFICMSBASE;'+  //3
                                   'INFICMSALIQRED;INFICMSALIQ;INFICMSVALOR;'+  //3
                                   'INFICMSDCONV;INFICMSFRBASE;INFICMSFRALIQRED;INFICMSFRRED;'+  //4
                                   'INFICMSFRALIQ;INFICMSFRVALOR;INFIPIBASE;INFIPIALIQRED;INFIPIRED;INFIPIALIQ;INFIPIVALOR;INFDESCUNIT;'+   //8
                                   'INFUNITORIG;INFLOC;INFICMSDISPTOTAL;INFICMSDISPALIQ;INFICMSDISPRED;INFICMSDISPBASE;INFICMSDISPVALOR;'+   //7
                                   'INFQUANTEMB;INFICMSSTBASE;INFICMSSTALIQRED;INFICMSSTRED;INFICMSSTALIQ;INFICMSSTVALOR;INFICMSSTLUCRO;INFIPISIT;INFSNF;'+ //9
                                   'INFNF;INFFRETEVALOR;INFFRETECLF;INFFRETEICMSALIQ;INFFRETEICMSALIQRED;INFFRETEICMSBASE;'+  //6
                                   'INFFRETEICMSVALOR;INFUNITMOE;INFDESCUNITMOE;INFTOTALMOE;INFEMP;INFFIL;INFNFCOD;INFUNITMOEBASE;'+  //8
                                   'INFQUANTITENS;INFPED;INFPISCOFINSBASE;INFPISALIQ;INFPISVALOR;INFCOFINSALIQ;INFCOFINSVALOR;'+   //7
                                   'INFUNITFRETE;INFTOTALFRETE;INFESTQ;INFPRO_OLD;INFINSSBASE;INFINSSALIQ;INFINSSVALOR;INFUNITOUTROS;'+  //8
                                   'INFTOTALOUTROS;INFICMSSTBASEBR;INFICMSSTPAUTA;INFICMSPRALIQ;INFICMSPRALIQRED;INFICMSPRRED;INFICMSPRBASE;INFICMSPRVALOR;' +  //8
                                   'INFNOP;INFCFOP;INFICMSSNBASE;INFICMSSNALIQRED;INFICMSSNRED;INFICMSSNALIQ;INFICMSSNVALOR;'+   //7
                                   'INFDESCPISCOFINS;INFICMSDESCOPCAO;INFIPIDESCOPCAO;INFDAFRETE;INFDAFRETEMOE;INFDASEGURO;INFDASEGUROMOE;'+  //7
                                   'INFDAOUTRAS;INFDAOUTRASMOE;INFDAFINANC;INFDAFINANCMOE;INFDESC;INFDESCMOE;INFICMSDESC;INFICMSDESCREF;'+ //8
                                   'INFISSBASE;INFISSALIQ;INFISSVALOR;INFISSDESCOPCAO;INFIRRFBASE;INFIRRFALIQ;INFIRRFVALOR;INFSESTSENATBASE;'+  //8
                                   'INFSESTSENATALIQ;INFSESTSENATVALOR;INFPISCST;INFCOFINSCST;INFICMSRED;INFFRETEICMSRED;INFSALDOATUAL;'+  //7
                                   'INFDESCPISCOFINSBASE;INFDESCPISALIQ;INFDESCPISVALOR;INFDESCCOFINSALIQ;INFDESCCOFINSVALOR',  //5
                               VarArrayOf( [  //IDNFNUM
                                              IntToStr( idnfnumero ) + DM.EmpresaDelphi, 0, 0 , 0,  FormataFloatSQL( RoundTo(qryUpdate.FieldByName( 'BRUTO' ).AsFloat, -2) ), 1000, FormataFloatSQL( RoundTo(qryItmPedido.FieldByName( 'PRECOUNITARIO' ).AsFloat, -2) ), FormataFloatSQL( RoundTo((qryItmPedido.FieldByName( 'PRECOUNITARIO' ).AsFloat * ( qryUpdate.FieldByName( 'BRUTO' ).AsFloat )), -2) ), //8
                                              //INFQUANTDESP
                                              0, 5, FormataFloatSQL( qryConsulta.FieldByName( 'BASEDECALCULO' ).AsFloat ), //3
                                              //INFICMSALIQRED
                                              FormataFloatSQL( qryConsulta.FieldByName( 'FATORREDUCAO' ).AsFloat ), FormataFloatSQL( qryConsulta.FieldByName( 'ALIQUOTA' ).AsFloat ), FormataFloatSQL( qryConsulta.FieldByName( 'BASEDECALCULO' ).AsFloat * ( qryConsulta.FieldByName( 'ALIQUOTA' ).AsFloat / 100 ) ), //3
                                              //INFICMSDCONV
                                              0, 0, 0, 0, //4
                                              //INFICMSFRALIQ
                                              0, 0, 0, 0, 0, 0, 0, 0, //8
                                              //INFUNITORIG
                                              FormataFloatSQL( RoundTo(qryItmPedido.FieldByName( 'PRECOUNITARIO' ).AsFloat, -2) ), 0, 0, 0, 0, 0, 0,   //7
                                              //INFQUANTEMB
                                              0, 0, 0, 0, 0, 0, 0, 0, 5,  //9
                                              //INFNF
                                              IDNF, 0, 0, 0, 0, 0,//6
                                              // INFFRETEICMSVALOR
                                              0, 0, 0, 0, DM.EmpresaDelphi, 0,  IntToStr(nfcof)+ DM.EmpresaDelphi, 0,  //8
                                              //INFQUANTITENS
                                              0, nPedido, 0, 0.65 , 3, 0, 0, //7
                                              //INFUNITFRETE
                                              valorfrete, FormataFloatSQL( RoundTo(qryUpdate.FieldByName( 'BRUTO' ).AsFloat * valorfrete, -2)), QryConsultaIb.FieldByName( 'ESTQCOD' ).AsInteger, 0, 0, 0, 0, 0, //8
                                              //INFTOTALOUTROS
                                              0, 0, 0, 0, 0, 0, 0, 0, //8
                                              //INFNOP
                                              NFNOP,  NOPCOD, 0, 0, 0, 0, 0, //7
                                              //INFDESCPISCOFINS
                                              'N', 'N', 'N', 0, 0, 0, 0,  //7
                                              //INFDAOUTRAS
                                              0, 0, 0, 0, 0, 0, 0, 'N', //8
                                              //INFISSBASE
                                              0, 0, 0, 'N', 0, 0, 0, 0,  //8
                                              //INFSESTSENATALIQ
                                              0, 0, 6, 6, 0, 0, 0, //7
                                              //INFDESCPISCOFINSBASE
                                              0, 0, 0, 0, 0  //5
                               ] )
    );

    qryItmPedido.Next;
  end;

  InsertMov( 'CRMRELMOVIMENTODELPHI', 'CODCOLIGADA;IDRELACIONAMENTO;IDMOV;NPEDIDO;TMOVIDMOV;NOTAFISCAL', VarArrayOf( [ fMain.Empresa, valorAutomatico( 'IDRELACIONAMENTO', 'Z' ), idmov, nPedido, IDMOVNUCLEUS, 1 ] ) );

//  qryConsulta.Close;
//  qryConsulta.SQL.Clear;
//  qryConsulta.SQL.Add( ' UPDATE CRMRELMOVIMENTODELPHI SET NOTAFISCAL = 1 WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
//  qryConsulta.SQL.Add( ' AND IDMOV = ' + IntToStr( idmov ) );
//  qryConsulta.SQL.Add( ' AND TMOVIDMOV = ' + IntToStr( IDMOVNUCLEUS ) );
//  qryConsulta.Open;

  qryConsulta.Close;
  qryConsulta.Free;

  qryConsulta2.Close;
  qryConsulta2.Free;

  qryUpdate.Close;
  qryUpdate.Free;

  qryConsultaIb.Close;
  qryConsultaIb.Free;

  qryItmPedido.Close;
  qryItmPedido.Free;
end;

procedure verificaItemNotaFiscalSGA( idmov, IDMOVNUCLEUS: integer; MostraMsg: Boolean = True );
var qryConsultaIb, qryConsulta, qryConsulta2, qryUpdate, qryItmPedido, qryUpdateIB, qLanc, qTipoPlano: TQuery;
    ID, ENDERECO, idCliente, nPedido, idRepresentante, seqPedCliente, idPrd, IDPEDIDO, nfcof, IDNAT, NOPCOD, idnfnumero, varPEDPGTONPARC, varPEDCOBTIPO, varPEDPGTOTIPO: integer;
    sqlPlaca, Placa, estado, NFNOP, IDNF, CodTra, CodTMV, varPEDPGTOPRAZOST, bancoCob, NumeroProcesso, varNFTOTALFIN, varNFPGTOVENC, NFNFREFDATA, varCODTMV, Serie, NFNFREF : STRING;
    TARA, valorfrete, Quantidade, VALORFRETETOTAL, VALORLIQUIDOTOTAL : REAL;
    dataemissao, datavencimento: TDateTime;
    AtualizaQuantidade : Boolean;
begin
  with dmEmbracal do
  begin
    try
      dbIB.Close;
      dbIB.Open;
    except
    end;

//    if not dbIB.Connected then
//      Exit;
  end;

  DM.qParTotal.Close;
  DM.qParTotal.Open;

  idnfnumero := 0;
  varNFTOTALFIN := '';
  CodTra := '0';

  qryConsulta := TQuery.Create(nil);
  qryConsulta.DatabaseName :=  DM.CRM.DatabaseName;

  qryConsulta2 := TQuery.Create(nil);
  qryConsulta2.DatabaseName :=  DM.CRM.DatabaseName;

  qryUpdate := TQuery.Create(nil);
  qryUpdate.DatabaseName := DM.CRM.DatabaseName;

  qryConsultaIb := TQuery.Create(nil);
  qryConsultaIb.DatabaseName := dmEmbracal.dbIB.DatabaseName;

  qryUpdateIB := TQuery.Create(nil);
  qryUpdateIB.DatabaseName := dmEmbracal.dbIB.DatabaseName;

  qryItmPedido := TQuery.Create(nil);
  qryItmPedido.DatabaseName := DM.CRM.DatabaseName;

  { Verifico se é Produto que vai para a Embracal (Calcário) }
  qryConsulta.Close;
  qryConsulta.SQL.Clear;
  qryConsulta.SQL.Add( '  SELECT B.CODIGOPRD ' +
                       '  FROM CRMITMMOVIMENTO A, TPRODUTO B ' +
                       ' WHERE A.CODCOLIGADA = B.CODCOLPRD ' +
                       '  AND A.IDPRD = B.IDPRD ' +
                       '   AND B.CODIGOPRD IN (''01.00001'') ' +
                       '   AND A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                       '   AND A.IDMOV = ' + IntToStr(idmov) );
  qryConsulta.Open;

  IF qryConsulta.IsEmpty THEN
  BEGIN
    qryConsulta.Close;
    qryConsulta.Free;

    qryConsulta2.Close;
    qryConsulta2.Free;

    qryUpdate.Close;
    qryUpdate.Free;

    qryConsultaIb.Close;
    qryConsultaIb.Free;

    qryItmPedido.Close;
    qryItmPedido.Free;

    Exit;
  END;

  qlanc := TQuery.Create(nil);
  qlanc.DatabaseName := DM.CRM.DatabaseName;

  qTipoPlano := TQuery.Create(nil);
  qTipoPlano.DatabaseName := DM.CRM.DatabaseName;

  try
    qryConsulta.Close;
    qryConsulta.SQL.Clear;
    qryConsulta.SQL.Add( ' SELECT * FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qryConsulta.SQL.Add( ' AND IDMOV = ' + IntToStr(IdMov) );
    qryConsulta.Open;

    try
      idRepresentante:= StrToInt( qryConsulta.FieldByName( 'NORDEM' ).AsString );
    except
      idRepresentante:= 201401;
    end;

    qryConsulta2.Close;
    qryConsulta2.SQL.Clear;
    qryConsulta2.SQL.Add( ' SELECT B.CODFILIAL, B.NOMEFANTASIA NOME, A.SERIE ' +
                          ' FROM CRMSERIECALCFILIAL A ' +
                          ' RIGHT  JOIN GFILIAL B ON B.CODCOLIGADA = A.CODCOLIGADA AND A.CODFILIAL = B.CODFILIAL ' +
                          ' WHERE B.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) +
                          '   AND B.CODFILIAL = ' + qryConsulta.FieldByName('CODFILIAL').AsString );
    qryConsulta2.Open;

    Serie := qryConsulta2.FieldByName('SERIE').AsString;

    if Serie = '' then
      Serie := '6';
  except
    Serie := '6';
  end;

  DM.QAux2.Close;
  DM.QAux2.SQL.Clear;
  DM.QAux2.SQL.Add( ' SELECT IDMOV, NUMEROMOV, IDNAT, DATAEMISSAO, ISNULL(CODTRA, ''000026'') CODTRA, CODTMV FROM TMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux2.SQL.Add( ' AND IDMOV =  ' + IntToStr( IDMOVNUCLEUS ) );
  DM.QAux2.SQL.Add( ' AND CODTMV IN ( ''2.2.10'', ''2.2.12'', ''2.2.20'', ''2.2.21'', ''2.2.22'', ''2.2.30'' ) ' );
  DM.QAux2.SQL.Add( ' AND SERIE = ''' + Serie + ''' ' );
  DM.QAux2.Open;

  IF DM.QAux2.IsEmpty THEN
    eXIT;

  CodTMV := DM.QAux2.FieldByName('CODTMV').AsString;

  valorfrete := 0;

  if qryConsulta.FieldByName('CODFILIAL').AsString = '2' then
    DM.EmpresaDelphi := '15'
  else 
    DM.EmpresaDelphi := '14';

  valorfrete := qryConsulta.FieldByName('VALORFRETE2').AsFloat;
  CodTra := qryConsulta.FieldByName('CODTRA').AsString;

  IF (fMain.TipoMov = '2') and (DM.qMovimentoIDTIPONF.Value <> 4) THEN
    try
//      verificaPedido( qryConsulta.FieldByName('IDMOV').AsInteger, qryConsulta.FieldByName('IDMOVGERADO').AsInteger );
    except
      if DM.IntegraDelphi and MostraMsg then
        Application.MessageBox( ' Erro: Pedido não gerado no SGA! ', 'Erro', MB_OK or MB_ICONHAND );
    end;

  qlanc.SQL.Clear;
  qlanc.SQL.Add( ' SELECT * FROM CRMPLANODELPHIRM WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa )  );
  qlanc.SQL.Add( ' AND CODCPG = ' + QuotedStr( qryConsulta.FieldByName('CODCPG').AsString )  );
  qlanc.Open;

  if not qlanc.isEmpty then
  begin
    varPEDPGTOTIPO := qlanc.FieldByName('PEDPGTOTIPO').AsInteger;
    varPEDPGTONPARC := qlanc.FieldByName('PEDPGTONPARC').AsInteger;
    varPEDPGTOPRAZOST := qlanc.FieldByName('PEDPGTOPRAZOST').AsString;
  end
  else
  begin
    varPEDPGTOTIPO := 0;
    varPEDPGTONPARC := 0;
    varPEDPGTOPRAZOST := '';
  end;

  qryItmPedido.Close;
  qryItmPedido.SQL.Clear;
  qryItmPedido.SQL.Add( ' SELECT B.CODIGOPRD, A.* FROM CRMITMMOVIMENTO A, TPRD B WHERE A.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryItmPedido.SQL.Add( ' AND A.IDMOV = ' + IntToStr( qryConsulta.FieldByName( 'IDMOV' ).AsInteger ) );
  qryItmPedido.SQL.Add( ' AND A.IDPRD = B.IDPRD AND A.CODCOLIGADA = B.CODCOLIGADA ' );
  qryItmPedido.SQL.Add( ' AND A.SERIE = ''' + Serie + ''' ' );
  qryItmPedido.Open;

  DM.QAux2.Close;
  DM.QAux2.SQL.Clear;
  DM.QAux2.SQL.Add( ' SELECT CODTMVVENDAORDEM FROM CRMPARAMETROS WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND CODTMVVENDAORDEM = ' + QuotedStr(CodTMV) );
  DM.QAux2.Open;

  if DM.QAux2.IsEmpty THEN
    AtualizaQuantidade := True
  else
    AtualizaQuantidade := False;

  try
    qryConsultaIb.Close;
    qryConsultaIb.SQL.Clear;
    qryConsultaIb.SQL.Add( 'SELECT PEDNUM PEDNUM FROM PEDIDO WHERE PEDNUMFORM = ' + QuotedStr( qryConsulta.FieldByName( 'NUMPROCESSO' ).AsString ) );
    qryConsultaIb.Open;

    nPedido := qryConsultaIb.FieldByName( 'PEDNUM' ).Value ;
    IntToStr(nPedido);
  except
    nPedido := 0;
  end;

  try
    qryConsultaIb.Close;
    qryConsultaIb.SQL.Clear;
    qryConsultaIb.SQL.Add(' SELECT B.NFNUM, ' +
                          '        B.NFDATA ' +
                          '   FROM NOTAFISCAL A, ' +
                          '        NOTAFISCAL B ' +
                          '  WHERE A.NFCOD = B.NFCOD ' +
                          '    AND B.NFNOP = 1301 ' +
                          '    AND B.NFEMP = 14 ' +
                          '    AND B.NFSIT = 1 ' +
                          '    AND A.NFPED = ' + IntToStr(nPedido));
    qryConsultaIb.Open;

    NFNFREF := qryConsultaIb.FieldByName('NFNUM').AsString;
    NFNFREFDATA :=  FormatDateTime( 'DD.MM.YYYY', qryConsultaIb.FieldByName('NFDATA').AsDateTime);
  except
  end;

  { Verifica se o cliente já está cadastrado na Base DELPHI }

  qryUpdate.Close;
  qryUpdate.SQL.Clear;
  qryUpdate.SQL.Add( ' SELECT CGCCFO FROM FCFO WHERE ( CODCOLIGADA = 0 OR CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryUpdate.SQL.Add( ' ) AND CODCFO = ' + QuotedStr( qryConsulta.FieldByName( 'CODCFO' ).AsString ) );
  qryUpdate.Open;

  verificaCliente( qryUpdate.FieldByName( 'CGCCFO' ).AsString, '', MostraMsg );

  qryConsultaIb.Close;
  qryConsultaIb.SQL.Clear;
  qryConsultaIb.SQL.Add( ' SELECT CLICOD FROM CLIENTE WHERE CLICNPJCPF = ' + QuotedStr( qryUpdate.FieldByName( 'CGCCFO' ).AsString ) );
  qryConsultaIb.Open;

  idCliente := qryConsultaIb.FieldByName( 'CLICOD' ).AsInteger;

  qryConsultaIb.Close;
  qryConsultaIb.SQL.Clear;
  qryConsultaIb.SQL.Add( ' SELECT MAX( PEDCLISEC ) + 1 ULTIMO FROM PEDIDO WHERE PEDCLI = ' + IntToStr( idCliente ) );
  qryConsultaIb.Open;

  NumeroProcesso := qryConsulta.FieldByName('NUMPROCESSO').AsString;

  sqlPlaca := ' SELECT DISTINCT REPLACE( B.PLACA, ''-'', '''' ) PLACA, B.CODETD, B.TARA ';
  sqlPlaca := sqlPlaca + ' FROM CRMPESAGEM A, CRMVEICULO B, CRMITMMOVIMENTO C ';
  sqlPlaca := sqlPlaca + ' WHERE A.CODCOLIGADA = B.CODCOLIGADA ';
  sqlPlaca := sqlPlaca + ' AND A.IDVEICULO = B.IDVEICULO ';
  sqlPlaca := sqlPlaca + ' AND A.IDPESAGEM = C.IDPESAGEM ';
  sqlPlaca := sqlPlaca + ' AND A.CODCOLIGADA = C.CODCOLIGADA ' ;
  sqlPlaca := sqlPlaca + ' AND C.IDMOV = ' + IntToStr( idmov ) ;

  DM.qAux3.Close;
  DM.QAux3.SQL.Clear;
  DM.QAux3.SQL.Add( sqlPlaca );
  DM.QAux3.Open;

  Placa := DM.QAux3.FieldByName( 'PLACA' ).AsString;

  ESTADO := DM.QAux3.FieldByName( 'CODETD' ).AsString;

  TARA :=  DM.QAux3.FieldByName( 'TARA' ).AsFloat;

  nfcof := ValorInter( 'NFCOD' ) ;

  seqPedCliente := qryConsultaIb.FieldByName( 'ULTIMO' ).AsInteger;

  qryUpdate.Close;
  qryUpdate.SQL.Clear;
  qryUpdate.SQL.Add( ' SELECT VALORFRETE, VALORLIQUIDO FROM TMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryUpdate.SQL.Add( ' AND IDMOV = ' + IntToStr( IDMOVNUCLEUS ) );
  qryUpdate.Open;

  VALORFRETETOTAL := qryUpdate.FieldByName('VALORFRETE').AsFloat;
  VALORLIQUIDOTOTAL := qryUpdate.FieldByName('VALORLIQUIDO').AsFloat;

  qryUpdate.Close;
  qryUpdate.SQL.Clear;
  qryUpdate.SQL.Add( ' SELECT SUM( QUANTIDADE )  BRUTO, SUM( ( QUANTIDADE ) * PRECOUNITARIO ) TOTAL FROM TITMMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryUpdate.SQL.Add( ' AND IDMOV = ' + IntToStr( IDMOVNUCLEUS ) );
  qryUpdate.Open;

  DM.QAux2.Close;
  DM.QAux2.SQL.Clear;
  DM.QAux2.SQL.Add( ' SELECT NUMEROMOV, IDNAT, DATACRIACAO, CODCPG, CODTMV FROM TMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux2.SQL.Add( ' AND IDMOV =  ' + IntToStr( IDMOVNUCLEUS ) );
  DM.QAux2.SQL.Add( ' AND CODTMV IN ( ''2.2.10'', ''2.2.12'', ''2.2.20'', ''2.2.21'', ''2.2.22'', ''2.2.30'' ) ' );
  DM.QAux2.Open;

  IF DM.QAux2.IsEmpty THEN
     eXIT;

  varCODTMV := DM.QAux2.FieldByName('CODTMV').AsString;

  if (varCODTMV = '2.2.21') or (varCODTMV = '2.2.30') then
    varNFTOTALFIN := ''
  else
    varNFTOTALFIN := FormataFloatSQL( RoundTo(qryUpdate.FieldByName( 'TOTAL' ).AsFloat, -2) );

  IDNF  :=  DM.QAux2.FieldByName( 'NUMEROMOV' ).AsString ;
  IDNAT :=  DM.QAux2.FieldByName( 'IDNAT' ).AsInteger;
  dataemissao := DM.QAux2.FieldByName( 'DATACRIACAO' ).AsDateTime;

  if DM.QAux2.FieldByName('CODCPG').AsString = '001' then
  begin
     bancoCob := '0';
     varPEDCOBTIPO := 1;
  end
  else
  begin
    bancoCob := '341';
    varPEDCOBTIPO := 3;
  end;

  qryConsultaIb.Close;
  qryConsultaIb.SQL.Clear;
  qryConsultaIb.SQL.Add( ' SELECT * FROM ITEMNOTAFISCAL WHERE INFNUM = ' + IDNF );
  qryConsultaIb.SQL.Add( ' AND INFSNF = 5 ' );
  qryConsultaIb.Open;

  IF not ( qryConsultaIb.IsEmpty ) THEN
    Exit;

  DM.QAux2.Close;
  DM.QAux2.SQL.Clear;
  DM.QAux2.SQL.Add( ' SELECT NOPCOD FROM CRMCFOPDELPHI WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux2.SQL.Add( ' AND IDNAT = ' + IntToStr( IDNAT ) );
  DM.QAux2.Open;

  NFNOP := DM.QAux2.FieldByName( 'NOPCOD' ).AsString;

  qryConsultaIB.Close;
  qryConsultaIB.SQL.Clear;
  qryConsultaIB.SQL.Add( 'SELECT NOPNUM3 FROM NATUREZAOPERACAO WHERE NOPCOD = ' + IntToStr( DM.QAux2.FieldByName( 'NOPCOD' ).AsInteger ) );
  qryConsultaIB.Open;

  NOPCOD :=  DM.QAux2.FieldByName( 'NOPCOD' ).AsInteger;

{- Campos com valores iguais:
  * INFNFCOD = NFCOD
  * INFPED = NFPED = PEDNUM     NFEMP,
  * IPEDPED = PEDNUM
  * NFDATAORDEM = NFDATA
 }
  qryConsulta.Close;
  qryConsulta.SQL.Clear;
  qryConsulta.SQL.Add( ' SELECT * FROM CRMLANCAMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryConsulta.SQL.Add( ' AND IDMOV = ' + IntToStr( IDMOVNUCLEUS ) + ' ORDER BY DATAVENCIMENTO');
  qryConsulta.Open;

  datavencimento := qryConsulta.FieldByName('DATAVENCIMENTO').AsDateTime;

  if (varCODTMV = '2.2.21') or (varCODTMV = '2.2.30') then
    varNFPGTOVENC := '30.12.1899'
  else
    varNFPGTOVENC := FormatDateTime( 'DD.MM.YYYY', datavencimento );

  { INSERE OS ITENS DA NOTA FISCAL }
  qryItmPedido.Close;
  qryItmPedido.SQL.Clear;
  qryItmPedido.SQL.Add( ' SELECT B.CODIGOPRD, A.* FROM TITMMOV A, TPRD B WHERE A.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryItmPedido.SQL.Add( ' AND A.IDMOV = ' + IntToStr( IDMOVNUCLEUS ) );
  qryItmPedido.SQL.Add( ' AND A.IDPRD = B.IDPRD AND A.CODCOLIGADA = B.CODCOLIGADA ' );
  qryItmPedido.Open;

  while not qryItmPedido.Eof do
  begin
    qryConsultaIb.Close;
    qryConsultaIb.SQL.Clear;
    qryConsultaIb.SQL.Add( 'SELECT MAX( IPEDNUM ) + 1 ULTIMO FROM ITEMPEDIDO'  );
    qryConsultaIb.Open;

    IDPEDIDO := qryConsultaIb.FieldByName( 'ULTIMO' ).AsInteger;

    qryUpdateIB.Close;
    qryUpdateIB.SQL.Clear;

    if AtualizaQuantidade then
    begin
      qryUpdateIB.SQL.Add( ' UPDATE ITEMPEDIDO SET  IPEDQUANTFAT = IPEDQUANTFAT + ' +  FormataFloatSQL( qryUpdate.FieldByName( 'BRUTO' ).AsFloat ) );
      qryUpdateIB.SQL.Add( ' , IPEDQUANTBAIXA = IPEDQUANTBAIXA + ' + FormataFloatSQL(qryUpdate.FieldByName( 'BRUTO' ).AsFloat ) );
      qryUpdateIB.SQL.Add( ' , IPEDQUANTDESP = IPEDQUANTDESP + ' + FormataFloatSQL( qryUpdate.FieldByName( 'BRUTO' ).AsFloat ) );
      qryUpdateIB.SQL.Add( ' WHERE IPEDPED = ' + QuotedStr( IntToStr(nPedido) ));
      TRY
        qryUpdateIB.ExecSQL;
      EXCEPT
      END;

      qryUpdateIB.Close;
      qryUpdateIB.SQL.Clear;
      qryUpdateIB.SQL.Add( ' SELECT IPEDQUANTDESP, IPEDQUANT FROM ITEMPEDIDO WHERE IPEDPED = ' + QuotedStr( IntToStr(nPedido) ));
      qryUpdateIB.Open;

      if qryUpdateIB.FieldByName('IPEDQUANTDESP').AsFloat > qryUpdateIB.FieldByName('IPEDQUANT').AsFloat then
      begin
        Quantidade := qryUpdateIB.FieldByName( 'IPEDQUANTDESP' ).AsFloat;

        qryUpdateIB.Close;
        qryUpdateIB.SQL.Clear;
        qryUpdateIB.SQL.Add( ' UPDATE ITEMPEDIDO SET  IPEDQUANT = ' + FormataFloatSQL(Quantidade) );
        qryUpdateIB.SQL.Add( ' WHERE IPEDPED = ' + QuotedStr( IntToStr(nPedido) ));

        TRY
          qryUpdateIB.ExecSQL;
        EXCEPT
        END;
      end;
    end;

    qryUpdateIB.Close;
    qryUpdateIB.SQL.Clear;
    qryUpdateIB.SQL.Add( ' UPDATE PEDIDO SET  PEDCENTSTATUS = 2  '  );
    qryUpdateIB.SQL.Add( ' WHERE PEDNUM = ' + QuotedStr( IntToStr(nPedido) ) );
//    qryUpdateIB.SQL.Add( ' WHERE PEDNUMFORM = ' + QuotedStr( NumeroProcesso ) );

    TRY
      qryUpdateIB.ExecSQL;
    EXCEPT
    END;

    qryConsultaIb.Close;
    qryConsultaIb.SQL.Clear;
    qryConsultaIb.SQL.Add( ' SELECT ESTQCOD FROM ESTOQUE WHERE ESTQCODCONT = 1 ' );
    qryConsultaIb.Open;

    qryConsulta.Close;
    qryConsulta.SQL.Clear;
    qryConsulta.SQL.Add( ' SELECT * FROM TTRBMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qryConsulta.SQL.Add( ' AND IDMOV = ' + IntToStr( IDMOVNUCLEUS ) );
    qryConsulta.SQL.Add( ' AND CODTRB = ''ICMS'' ' );
    qryConsulta.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr( qryItmPedido.FieldByName( 'NSEQITMMOV' ).AsInteger ) );
    qryConsulta.Open;

    qryUpdateIB.SQL.Clear;
    qryUpdateIB.SQL.Add( ' SELECT MAX( INFNUM ) ULTIMO FROM ITEMNOTAFISCAL WHERE INFNUM LIKE ''%' + DM.EmpresaDelphi + ''' '  );
    qryUpdateIB.OPEN;

    idnfnumero := StrToInt( Copy( qryUpdateIB.FieldByName( 'ULTIMO' ).AsString, 1, Length( qryUpdateIB.FieldByName( 'ULTIMO' ).AsString ) - 2 ) ) + 1;

    InsertMovIB( 'ITEMNOTAFISCAL', 'INFNUM;INFTIPO;INFEMB;INFPESOEMB;INFQUANT;INFPESO;INFUNIT;INFTOTAL;'+ // 8
                                   'INFQUANTDESP;INFCLF;INFICMSBASE;'+  //3
                                   'INFICMSALIQRED;INFICMSALIQ;INFICMSVALOR;'+  //3
                                   'INFICMSDCONV;INFICMSFRBASE;INFICMSFRALIQRED;INFICMSFRRED;'+  //4
                                   'INFICMSFRALIQ;INFICMSFRVALOR;INFIPIBASE;INFIPIALIQRED;INFIPIRED;INFIPIALIQ;INFIPIVALOR;INFDESCUNIT;'+   //8
                                   'INFUNITORIG;INFLOC;INFICMSDISPTOTAL;INFICMSDISPALIQ;INFICMSDISPRED;INFICMSDISPBASE;INFICMSDISPVALOR;'+   //7
                                   'INFQUANTEMB;INFICMSSTBASE;INFICMSSTALIQRED;INFICMSSTRED;INFICMSSTALIQ;INFICMSSTVALOR;INFICMSSTLUCRO;INFIPISIT;INFSNF;'+ //9
                                   'INFNF;INFFRETEVALOR;INFFRETECLF;INFFRETEICMSALIQ;INFFRETEICMSALIQRED;INFFRETEICMSBASE;'+  //6
                                   'INFFRETEICMSVALOR;INFUNITMOE;INFDESCUNITMOE;INFTOTALMOE;INFEMP;INFFIL;INFNFCOD;INFUNITMOEBASE;'+  //8
                                   'INFQUANTITENS;INFPED;INFPISCOFINSBASE;INFPISALIQ;INFPISVALOR;INFCOFINSALIQ;INFCOFINSVALOR;'+   //7
                                   'INFUNITFRETE;INFTOTALFRETE;INFESTQ;INFPRO_OLD;INFINSSBASE;INFINSSALIQ;INFINSSVALOR;INFUNITOUTROS;'+  //8
                                   'INFTOTALOUTROS;INFICMSSTBASEBR;INFICMSSTPAUTA;INFICMSPRALIQ;INFICMSPRALIQRED;INFICMSPRRED;INFICMSPRBASE;INFICMSPRVALOR;' +  //8
                                   'INFNOP;INFCFOP;INFICMSSNBASE;INFICMSSNALIQRED;INFICMSSNRED;INFICMSSNALIQ;INFICMSSNVALOR;'+   //7
                                   'INFDESCPISCOFINS;INFICMSDESCOPCAO;INFIPIDESCOPCAO;INFDAFRETE;INFDAFRETEMOE;INFDASEGURO;INFDASEGUROMOE;'+  //7
                                   'INFDAOUTRAS;INFDAOUTRASMOE;INFDAFINANC;INFDAFINANCMOE;INFDESC;INFDESCMOE;INFICMSDESC;INFICMSDESCREF;'+ //8
                                   'INFISSBASE;INFISSALIQ;INFISSVALOR;INFISSDESCOPCAO;INFIRRFBASE;INFIRRFALIQ;INFIRRFVALOR;INFSESTSENATBASE;'+  //8
                                   'INFSESTSENATALIQ;INFSESTSENATVALOR;INFPISCST;INFCOFINSCST;INFICMSRED;INFFRETEICMSRED;INFSALDOATUAL;'+  //7
                                   'INFDESCPISCOFINSBASE;INFDESCPISALIQ;INFDESCPISVALOR;INFDESCCOFINSALIQ;INFDESCCOFINSVALOR',  //5
                               VarArrayOf( [  //IDNFNUM
                                              IntToStr( idnfnumero ) + DM.EmpresaDelphi, 0, 0 , 0,  FormataFloatSQL( RoundTo(qryUpdate.FieldByName( 'BRUTO' ).AsFloat, -2) ), 1000, FormataFloatSQL( RoundTo(qryItmPedido.FieldByName( 'PRECOUNITARIO' ).AsFloat, -2) ), FormataFloatSQL( RoundTo((qryItmPedido.FieldByName( 'PRECOUNITARIO' ).AsFloat * ( qryUpdate.FieldByName( 'BRUTO' ).AsFloat )), -2) ), //8
                                              //INFQUANTDESP
                                              0, 5, FormataFloatSQL( qryConsulta.FieldByName( 'BASEDECALCULO' ).AsFloat ), //3
                                              //INFICMSALIQRED
                                              FormataFloatSQL( qryConsulta.FieldByName( 'FATORREDUCAO' ).AsFloat ), FormataFloatSQL( qryConsulta.FieldByName( 'ALIQUOTA' ).AsFloat ), FormataFloatSQL( qryConsulta.FieldByName( 'BASEDECALCULO' ).AsFloat * ( qryConsulta.FieldByName( 'ALIQUOTA' ).AsFloat / 100 ) ), //3
                                              //INFICMSDCONV
                                              0, 0, 0, 0, //4
                                              //INFICMSFRALIQ
                                              0, 0, 0, 0, 0, 0, 0, 0, //8
                                              //INFUNITORIG
                                              FormataFloatSQL( RoundTo(qryItmPedido.FieldByName( 'PRECOUNITARIO' ).AsFloat, -2) ), 0, 0, 0, 0, 0, 0,   //7
                                              //INFQUANTEMB
                                              0, 0, 0, 0, 0, 0, 0, 0, 5,  //9
                                              //INFNF
                                              IDNF, 0, 0, 0, 0, 0,//6
                                              // INFFRETEICMSVALOR
                                              0, 0, 0, 0, DM.EmpresaDelphi, 0,  IntToStr(nfcof)+ DM.EmpresaDelphi, 0,  //8
                                              //INFQUANTITENS
                                              0, nPedido, 0, 0.65 , 3, 0, 0, //7
                                              //INFUNITFRETE
                                              valorfrete, FormataFloatSQL( RoundTo(qryUpdate.FieldByName( 'BRUTO' ).AsFloat * valorfrete, -2)), QryConsultaIb.FieldByName( 'ESTQCOD' ).AsInteger, 0, 0, 0, 0, 0, //8
                                              //INFTOTALOUTROS
                                              0, 0, 0, 0, 0, 0, 0, 0, //8
                                              //INFNOP
                                              NFNOP,  NOPCOD, 0, 0, 0, 0, 0, //7
                                              //INFDESCPISCOFINS
                                              'N', 'N', 'N', 0, 0, 0, 0,  //7
                                              //INFDAOUTRAS
                                              0, 0, 0, 0, 0, 0, 0, 'N', //8
                                              //INFISSBASE
                                              0, 0, 0, 'N', 0, 0, 0, 0,  //8
                                              //INFSESTSENATALIQ
                                              0, 0, 6, 6, 0, 0, 0, //7
                                              //INFDESCPISCOFINSBASE
                                              0, 0, 0, 0, 0  //5
                               ] )
    );

    qryItmPedido.Next;
  end;

  InsertMov( 'CRMRELMOVIMENTODELPHI', 'CODCOLIGADA;IDRELACIONAMENTO;IDMOV;NPEDIDO;TMOVIDMOV;NOTAFISCAL', VarArrayOf( [ fMain.Empresa, valorAutomatico( 'IDRELACIONAMENTO', 'Z' ), idmov, nPedido, IDMOVNUCLEUS, 1 ] ) );

  qryConsulta.Close;
  qryConsulta.Free;

  qryConsulta2.Close;
  qryConsulta2.Free;

  qryUpdate.Close;
  qryUpdate.Free;

  qryConsultaIb.Close;
  qryConsultaIb.Free;

  qryItmPedido.Close;
  qryItmPedido.Free;
end;

function Dias_N_Uteis(DataI, DataF:TDateTime):Integer;
var contador:Integer;
begin
  if DataI > DataF then
  begin
    result  := 0;
    exit
  end;
  Contador := 0;
  while (DataI <= DataF) do
  begin
    if ((DayOfWeek(DataI) = 1) or (DayOfWeek(DataI) = 7)) then
       Inc(Contador);

    DataI := DataI + 1
  end;
  result := Contador;
end;

procedure geraFinanceiro( idmov : integer; codtmv: string; NotaFiscal: Boolean = False );
var qryMov, qryCPG, qryCPGDF, qryTMV, qryConsulta, qUpdate, qConsultaPar: TQuery;
    vrDesta, vrParcela, vrArredondado, vrLancamento: Real;
    diasAdd: Double;
    I, diaSemana, dia, mes, ano, diasnuteis, idlan: integer;
    dataBase, dataVencimento: TDateTime;
    diacorreto: boolean;
    varCODTB1FLX : String;
begin
  diacorreto := False;

  qryMov := TQuery.Create(NIL);
  qryMov.DatabaseName := DM.CRM.DatabaseName;

  qryConsulta := TQuery.Create(NIL);
  qryConsulta.DatabaseName := DM.CRM.DatabaseName;

  qryCPG := TQuery.Create(NIL);
  qryCPG.DatabaseName := DM.CRM.DatabaseName;

  qryCPGDF := TQuery.Create(NIL);
  qryCPGDF.DatabaseName := DM.CRM.DatabaseName;

  qryTMV := TQuery.Create(NIL);
  qryTMV.DatabaseName := DM.CRM.DatabaseName;

  qConsultaPar := TQuery.Create(NIL);
  qConsultaPar.DatabaseName := DM.CRM.DatabaseName;

  if NotaFiscal then
  begin
    qryConsulta.SQL.Clear;
    qryConsulta.SQL.Add( ' SELECT * FROM FLAN WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qryConsulta.SQL.Add( ' AND IDMOV = '  + IntToStr( idmov )  );
    qryConsulta.SQL.Add( ' AND IDFAT IS NOT NULL ');
    qryConsulta.Open;

    if not qryConsulta.IsEmpty then
    begin
      qryMov.Close;
      qryMov.Free;

      qryCPG.Close;
      qryCPG.Free;

      qryCPGDF.Close;
      qryCPGDF.Free;

      qryTMV.Close;
      qryTMV.Free;

      qConsultaPar.Close;
      qConsultaPar.Free;

      Exit;
    end;

    qryConsulta.SQL.Clear;
    qryConsulta.SQL.Add( ' DELETE TMOVLAN WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qryConsulta.SQL.Add( ' AND IDMOV = '  + IntToStr( idmov )  );
    qryConsulta.SQL.Add( ' AND IDLAN IN (SELECT IDLAN FROM FLAN WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) + ' AND IDMOV = '  + IntToStr( idmov )  + ')');
    qryConsulta.ExecSQL;

    qryConsulta.SQL.Clear;
    qryConsulta.SQL.Add( ' DELETE FLANCOMPL WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qryConsulta.SQL.Add( ' AND IDLAN IN (SELECT IDLAN FROM FLAN WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) + ' AND IDMOV = '  + IntToStr( idmov )  + ')');
    qryConsulta.ExecSQL;

    qryConsulta.SQL.Clear;
    qryConsulta.SQL.Add( ' DELETE FLAN WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qryConsulta.SQL.Add( ' AND IDMOV = '  + IntToStr( idmov )  );
    qryConsulta.ExecSQL;
  end
  else
  begin
    qryConsulta.SQL.Clear;
    qryConsulta.SQL.Add( ' DELETE CRMLANCAMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qryConsulta.SQL.Add( ' AND IDMOV = '  + IntToStr( idmov )  );
    qryConsulta.ExecSQL;
  end;

  qryConsulta.Free;

  qryTMV.SQL.Clear;
  qryTMV.SQL.Add( ' SELECT * FROM TTMV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryTMV.SQL.Add( ' AND CODTMV = '  +QuotedStr( codtmv )  );
  qryTMV.Open;

  vrDesta := 0;
  vrParcela := 0;
  vrArredondado := 0;

  diaSemana := 0;

  diasAdd := 0;

  diasnuteis := 0;

  if (fMain.NFouPed = 1) or (NotaFiscal) then
  begin
    qryMov.SQL.Clear;
    qryMov.SQL.Add( ' SELECT *, DATAEXTRA1 DATAVENCIMENTO FROM TMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qryMov.SQL.Add( ' AND IDMOV = ' + IntToStr( idmov ) );
    qryMov.Open;

    if qryMov.FieldByName('CODCPG').AsString = '001' then
      varCODTB1FLX := qryMov.FieldByName('CODTB1FLX').AsString
    else
      varCODTB1FLX := '';
  end
  else
  begin
    qryMov.SQL.Clear;
    qryMov.SQL.Add( ' SELECT *, idmov NUMEROMOV, '''' CODCCUSTO FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qryMov.SQL.Add( ' AND IDMOV = ' + IntToStr( idmov ) );
    qryMov.Open;
  end;

  qConsultaPar.SQL.Clear;

  qConsultaPar.SQL.Add( ' SELECT * FROM CRMPARAMETROS WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qConsultaPar.SQL.Add( ' AND CODTCPGDATAFIXA = ' + QuotedStr( qryMov.FieldByName( 'CODCPG' ).AsString ) );
  qConsultaPar.Open;

  if not qConsultaPar.IsEmpty then
  begin
    if NotaFiscal then
    begin
      idlan := valorAutomatico( 'IDLAN', 'F' );

      InsertMov('FLAN', 'CODCOLIGADA;CODFILIAL;IDLAN;NUMERODOCUMENTO;NFOUDUP;CLASSIFICACAO;PAGREC;STATUSLAN;CODCCUSTO;HISTORICO;DATACRIACAO;' +
                        'DATAVENCIMENTO;DATAEMISSAO;DATAPREVBAIXA;VALORORIGINAL;VALORBASEIRRF;CODCOLCFO;CODCFO;CODCOLCXA;CODCXA;' +
                        'CODTDO;SERIEDOCUMENTO;TIPOCONTABILLAN;CODMOEVALORORIGINAL;LIBAUTORIZADA;' +
                        'STATUSEXPORTACAO;STATUSEXTRATO;CNABACEITE;CNABSTATUS;REEMBOLSAVEL;USUARIO;BAIXAAUTORIZADA;TEMCHEQUEPARCIAL;' +
                        'NUMBLOQUEIOS;USUARIOCRIACAO;DATAALTERACAO;ALTERACAOBLOQUEADA;PERCENTBASEINSS;PERCBASEINSSEMPREGADO;' +
                        'IMPOSTOEDITADO;REUTILIZACAO;INSSEMOUTRAEMPRESA;VALORSERVICO;TAXASVENDOR;JUROSVENDOR;IDMOV;CODAPLICACAO;CODTB1FLX',
                        VarArrayOf( [ fMain.Empresa, qryMov.FieldByName( 'CODFILIAL' ).AsInteger , idlan, qryMov.FieldByName( 'NUMEROMOV' ).AsString+'-1',
                                      0, 0, 1, 0, qryMov.FieldByName( 'CODCCUSTO' ).AsString,
                                      'Parcela no. 1 ' , FormatDateTime('MM/DD/YYYY', trunc(now)),
                                      FormatDateTime('MM/DD/YYYY', RetornaDataComDiaFixo(trunc(qryMov.FieldByName( 'DATAVENCIMENTO' ).AsDateTime ), qryMov.FieldByName( 'CODCPG' ).AsString, 1) ) , //                                    FormatDateTime('MM/DD/YYYY', trunc(qryMov.FieldByName( 'DATAVENCIMENTO' ).AsDateTime ) ) ,
                                      FormatDateTime('MM/DD/YYYY', trunc(qryMov.FieldByName( 'DATAEMISSAO' ).AsDateTime)),
                                      FormatDateTime('MM/DD/YYYY', RetornaDataComDiaFixo(trunc(qryMov.FieldByName( 'DATAVENCIMENTO' ).AsDateTime ), qryMov.FieldByName( 'CODCPG' ).AsString, 1) ) , //                                    FormatDateTime('MM/DD/YYYY', TRUNC( qryMov.FieldByName( 'DATAVENCIMENTO' ).AsDateTime ) ),
                                      StringReplace(StringReplace(FloatToStr(qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                      StringReplace(StringReplace(FloatToStr(qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                      qryMov.FieldByName( 'CODCOLCFO' ).AsInteger, qryMov.FieldByName( 'CODCFO' ).AsString,
                                      qryTMV.FieldByName( 'CODCOLCXA' ).AsInteger, qryTMV.FieldByName( 'CODCXALAN' ).AsString,
                                      qryTMV.FieldByName( 'CODTDOLANDUP' ).AsString, '@@@', 2, 'R$', 0, 0, 0, 0, 0, 0, fMain.Usuario,
                                      1, 0, 0, fMain.Usuario, FormatDateTime('MM/DD/YYYY', trunc(now)), 0, 100, 100, 0, 0, 0,
                                      0, 0, 0, idmov, 'T', varCODTB1FLX
                                     ] ) );

      InsertMov('FLANCOMPL', 'CODCOLIGADA;IDLAN',
                        VarArrayOf( [ fMain.Empresa, idLan ] ) );

      InsertMov('TMOVLAN', 'CODCOLIGADA;IDLAN;IDMOV',
                        VarArrayOf( [ fMain.Empresa, idLan, idmov ] ) );
    end
    else
    begin
      idlan := valorAutomatico( 'IDLAN', 'Z' );

      InsertMov('CRMLANCAMENTO', 'CODCOLIGADA;CODFILIAL;IDLAN;NUMERODOCUMENTO;NFOUDUP;CLASSIFICACAO;PAGREC;STATUSLAN;CODCCUSTO;HISTORICO;DATACRIACAO;' +
                        'DATAVENCIMENTO;DATAEMISSAO;DATAPREVBAIXA;VALORORIGINAL;VALORBASEIRRF;CODCOLCFO;CODCFO;CODCOLCXA;CODCXA;' +
                        'CODTDO;SERIEDOCUMENTO;TIPOCONTABILLAN;CODMOEVALORORIGINAL;LIBAUTORIZADA;' +
                        'STATUSEXPORTACAO;STATUSEXTRATO;CNABACEITE;CNABSTATUS;REEMBOLSAVEL;USUARIO;BAIXAAUTORIZADA;TEMCHEQUEPARCIAL;' +
                        'NUMBLOQUEIOS;USUARIOCRIACAO;DATAALTERACAO;ALTERACAOBLOQUEADA;PERCENTBASEINSS;PERCBASEINSSEMPREGADO;' +
                        'IMPOSTOEDITADO;REUTILIZACAO;INSSEMOUTRAEMPRESA;VALORSERVICO;TAXASVENDOR;JUROSVENDOR;IDMOV',
                        VarArrayOf( [ fMain.Empresa, qryMov.FieldByName( 'CODFILIAL' ).AsInteger , idlan, qryMov.FieldByName( 'NUMEROMOV' ).AsString+'-1',
                                      0, 0, 1, 0, qryMov.FieldByName( 'CODCCUSTO' ).AsString,
                                      'Parcela no. 1 ' , FormatDateTime('MM/DD/YYYY', trunc(now)),
                                      FormatDateTime('MM/DD/YYYY', RetornaDataComDiaFixo(trunc(qryMov.FieldByName( 'DATAVENCIMENTO' ).AsDateTime ), qryMov.FieldByName( 'CODCPG' ).AsString, 1) ) , //                                    FormatDateTime('MM/DD/YYYY', trunc(qryMov.FieldByName( 'DATAVENCIMENTO' ).AsDateTime ) ) ,
                                      FormatDateTime('MM/DD/YYYY', trunc(qryMov.FieldByName( 'DATAEMISSAO' ).AsDateTime)),
                                      FormatDateTime('MM/DD/YYYY', RetornaDataComDiaFixo(trunc(qryMov.FieldByName( 'DATAVENCIMENTO' ).AsDateTime ), qryMov.FieldByName( 'CODCPG' ).AsString, 1) ) , //                                    FormatDateTime('MM/DD/YYYY', TRUNC( qryMov.FieldByName( 'DATAVENCIMENTO' ).AsDateTime ) ),
                                      StringReplace(StringReplace(FloatToStr(qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                      StringReplace(StringReplace(FloatToStr(qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                      qryMov.FieldByName( 'CODCOLCFO' ).AsInteger, qryMov.FieldByName( 'CODCFO' ).AsString,
                                      qryTMV.FieldByName( 'CODCOLCXA' ).AsInteger, qryTMV.FieldByName( 'CODCXALAN' ).AsString,
                                      qryTMV.FieldByName( 'CODTDOLANDUP' ).AsString, '@@@', 2, 'R$', 0, 0, 0, 0, 0, 0, fMain.Usuario,
                                      1, 0, 0, fMain.Usuario, FormatDateTime('MM/DD/YYYY', trunc(now)), 0, 100, 100, 0, 0, 0,
                                      0, 0, 0, idmov
                                     ] ) );
    end;
  end
  else
  begin
    dataBase := trunc( qryMov.FieldByName( 'DATAEMISSAO' ).AsDateTime );

    qryCPG.SQL.Clear;
    qryCPG.SQL.Add( ' SELECT * FROM TCPG WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qryCPG.SQL.Add( ' AND CODCPG = ' + QuotedStr( qryMov.FIELDBYNAME( 'CODCPG' ).AsString ) );
    qryCPG.Open;
  //  pagamento 1
    IF qryCPG.FieldByName( 'VALORPAGAMENTO1' ).AsFloat > 0 THEN
    BEGIN
      IF qryCPG.FieldByName( 'QUANTASVEZES1' ).AsInteger > 0 THEN
      BEGIN
      //arredondamento
        if qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString = 'D' THEN
           vrArredondado := RoundTo( ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO1' ).AsFloat / 100 ) ) / qryCPG.FieldByName( 'QUANTASVEZES1' ).AsInteger ), 0 )
        ELSE if qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString = 'C' THEN
           vrArredondado := RoundTo( ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO1' ).AsFloat / 100 ) ) / qryCPG.FieldByName( 'QUANTASVEZES1' ).AsInteger ), -2 )
        ELSE
           vrArredondado := 0;
        //arredondamento

        IF vrArredondado = 0 THEN
           vrParcela  := ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO1' ).AsFloat / 100 ) ) / qryCPG.FieldByName( 'QUANTASVEZES1' ).AsInteger )
        ELSE
           vrParcela  := ( ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO1' ).AsFloat / 100 ) ) - vrArredondado ) / ( qryCPG.FieldByName( 'QUANTASVEZES1' ).AsInteger -1 ) );
        //quantia de parcelas 1
        FOR I := 0 to qryCPG.FieldByName( 'QUANTASVEZES1' ).AsInteger -1 do
        begin

          if ( ( qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString <> 'N' ) and ( qryCPG.FieldByName( 'ARREDPRIMOUULT' ).AsString = 'P' ) and
               ( I = 0 ) ) then
               vrLancamento := vrArredondado
          else
          if ( ( qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString <> 'N' ) and ( qryCPG.FieldByName( 'ARREDPRIMOUULT' ).AsString = 'P' ) and
               ( I = qryCPG.FieldByName( 'QUANTASVEZES1' ).AsInteger -1 ) ) then
               vrLancamento := vrArredondado
          else
               vrLancamento := vrParcela;

          dia := StrToInt( FormatDateTime( 'DD' , dataBase ) );
          mes := StrToInt( FormatDateTime( 'MM' , dataBase ) );
          ano := StrToInt( FormatDateTime( 'YYYY' , dataBase ) );

          if mes = 12 then
          begin
            ano := ano + 1;
//            mes := 1;
          end;
          //verifica tipo1  quinzena, ano, mes, dezena
          case qryCPG.FieldByName( 'TIPO1' ).AsInteger OF
          1: diasAdd := 7 - DayOfWeek( dataBase );
          2:
          begin
            if mes = 12 then
              diasAdd :=  StrToDate( '01/' + IntToStr( 1 ) +  '/' + IntToStr( ano ) ) - dataBase
            else
              diasAdd :=  StrToDate( '01/' + IntToStr( mes + 1 ) +  '/' + IntToStr( ano ) ) - dataBase ;
          end;
          3: begin
             if ( dia >= 1 ) and ( dia <= 15 ) then
             begin
                if mes = 12 THEN
                  diasAdd :=  StrToDate( '15/' + IntToStr( mes ) +  '/' + IntToStr( ano - 1 ) ) - dataBase
                else
                  diasAdd :=  StrToDate( '15/' + IntToStr( mes ) +  '/' + IntToStr( ano ) ) - dataBase ;
             end
             else
             begin
               if Mes = 12 then
                diasAdd :=  StrToDate( '01/' + IntToStr( 1 ) +  '/' + IntToStr( ano ) ) - dataBase
               else
                diasAdd :=  StrToDate( '01/' + IntToStr( mes + 1 ) +  '/' + IntToStr( ano ) ) - dataBase ;
             end;

          end;
          4: begin
             if ( dia >= 1 ) and ( dia <= 10 ) then
             begin
                if mes = 12 THEN
                  diasAdd :=  StrToDate( '11/' + IntToStr( mes ) +  '/' + IntToStr( ano - 1 ) ) - dataBase
                else
                  diasAdd :=  StrToDate( '11/' + IntToStr( mes ) +  '/' + IntToStr( ano ) ) - dataBase ;
             end
             else
             if ( dia >= 11 ) and ( dia <= 20 ) then
             begin
                if mes = 12 THEN
                  diasAdd :=  StrToDate( '21/' + IntToStr( mes ) +  '/' + IntToStr( ano - 1 ) ) - dataBase
                else
                  diasAdd :=  StrToDate( '21/' + IntToStr( mes ) +  '/' + IntToStr( ano ) ) - dataBase ;
             end
             else
             begin
               if mes = 12 then
                diasAdd :=  StrToDate( '01/' + IntToStr( 1 ) +  '/' + IntToStr( ano ) ) - dataBase
               else
                diasAdd :=  StrToDate( '01/' + IntToStr( mes + 1 ) +  '/' + IntToStr( ano ) ) - dataBase ;

             end;

          end;
          5: begin
            if mes = 12 then
               diasAdd := StrToDate( '01/01/' + IntToStr( ano ) ) - dataBase
            else
               diasAdd := StrToDate( '01/01/' + IntToStr( ano +1 ) ) - dataBase;
          end;
          end;
          //tipo1
          //C - corridos U - úteis F - fixo P - Fixos com Prazo
          //acerta vencimentos
          if ( qryCPG.FieldByName( 'CONTAGEMDIAS1' ).AsString = 'C' ) then
          begin
            if I = 0 then
              dataVencimento := RetornaDataVencimentoUnico( database, qryCPG.FieldByName( 'CODCPG' ).AsString)
//               dataVencimento := ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO1' ).AsInteger )
            ELSE
               dataVencimento := ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO1' ).AsInteger ) + ( qryCPG.FieldByName( 'PERIODOEMDIAS1' ).AsInteger * ( I ) ) );
//               dataVencimento := ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO1' ).AsInteger ) * ( qryCPG.FieldByName( 'PERIODOEMDIAS1' ).AsInteger * ( I + 1 ) ) );

          end
          else
          if ( qryCPG.FieldByName( 'CONTAGEMDIAS1' ).AsString = 'U' ) then
          begin
            if I = 0 then
            begin
              dataVencimento := RetornaDataVencimentoUnico( database, qryCPG.FieldByName( 'CODCPG' ).AsString);
//               dataVencimento := ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO1' ).AsInteger );
               diasnuteis := Dias_N_Uteis( dataBase, dataVencimento );
               dataVencimento := dataVencimento + diasnuteis;
            end
            ELSE
            begin
               dataVencimento := ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO1' ).AsInteger ) + ( qryCPG.FieldByName( 'PERIODOEMDIAS1' ).AsInteger * ( I ) ) );
//               dataVencimento := ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO1' ).AsInteger ) * ( qryCPG.FieldByName( 'PERIODOEMDIAS1' ).AsInteger * ( I + 1 ) ) );
               diasnuteis := Dias_N_Uteis( dataBase, dataVencimento );
               dataVencimento := dataVencimento + diasnuteis;
            end;
          end
          else
          if ( qryCPG.FieldByName( 'CONTAGEMDIAS1' ).AsString = 'F' ) then
          begin
            qryCPGDF.Close;
            qryCPGDF.SQL.Clear;
            qryCPGDF.SQL.Add( ' SELECT DIA FROM TCPG WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
            qryCPGDF.SQL.Add( ' AND CODCPG = ' +  QuotedStr( qryCPG.FieldByName( 'CODCPG' ).AsString ) );
            qryCPGDF.Open;

            if I = 0 then
              dataVencimento := RetornaDataVencimentoUnico( database, qryCPG.FieldByName( 'CODCPG' ).AsString)
//               dataVencimento := StrToDate( qryCPGDF.FieldByName( 'DIA' ).AsString + '/' + FormatDateTime( 'MM/YYYY' , TRUNC( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO1' ).AsInteger ) ) ) )
            ELSE
//               dataVencimento := StrToDate( qryCPGDF.FieldByName( 'DIA' ).AsString + '/' + FormatDateTime( 'MM/YYYY' , TRUNC( ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO1' ).AsInteger ) * ( qryCPG.FieldByName( 'PERIODOEMDIAS1' ).AsInteger * ( I + 1 ) ) ) ) ) );
               dataVencimento := StrToDate( qryCPGDF.FieldByName( 'DIA' ).AsString + '/' + FormatDateTime( 'MM/YYYY' , TRUNC( ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO1' ).AsInteger ) + ( qryCPG.FieldByName( 'PERIODOEMDIAS1' ).AsInteger * ( I  ) ) ) ) ) );
          end
          else
          if ( qryCPG.FieldByName( 'CONTAGEMDIAS1' ).AsString = 'P' ) then
          begin
            if I = 0 then
              dataVencimento := RetornaDataVencimentoUnico( database, qryCPG.FieldByName( 'CODCPG' ).AsString)
//               dataVencimento := ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO1' ).AsInteger )
            ELSE
//               dataVencimento := ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO1' ).AsInteger ) * ( qryCPG.FieldByName( 'PERIODOEMDIAS1' ).AsInteger * ( I + 1 ) ) );
               dataVencimento := ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO1' ).AsInteger ) + ( qryCPG.FieldByName( 'PERIODOEMDIAS1' ).AsInteger * ( I ) ) );
          end;

          //CONTAGEMDIAS


          if ( qryCPG.FieldByName( 'DIASVENCSEMANA' ).AsInteger > 0 ) then
          BEGIN
            dataVencimento := RetornaDataVencimentoUnico( database, qryCPG.FieldByName( 'CODCPG' ).AsString);

(*            while not diacorreto do
            begin
              diaSemana := DayOfWeek( dataVencimento );

              if diaSemana = qryCPG.FieldByName( 'DIASVENCSEMANA' ).AsInteger then
                 diacorreto := true
              else
                 dataVencimento := dataVencimento + 1;
            end;  *)

          END;
          //vencimentos

          if NotaFiscal then
          begin
            idlan := valorAutomatico( 'IDLAN', 'F' );

            InsertMov('FLAN', 'CODCOLIGADA;CODFILIAL;IDLAN;NUMERODOCUMENTO;NFOUDUP;CLASSIFICACAO;PAGREC;STATUSLAN;CODCCUSTO;HISTORICO;DATACRIACAO;' +
                              'DATAVENCIMENTO;DATAEMISSAO;DATAPREVBAIXA;VALORORIGINAL;VALORBASEIRRF;CODCOLCFO;CODCFO;CODCOLCXA;CODCXA;' +
                              'CODTDO;SERIEDOCUMENTO;TIPOCONTABILLAN;CODMOEVALORORIGINAL;LIBAUTORIZADA;' +
                              'STATUSEXPORTACAO;STATUSEXTRATO;CNABACEITE;CNABSTATUS;REEMBOLSAVEL;USUARIO;BAIXAAUTORIZADA;TEMCHEQUEPARCIAL;' +
                              'NUMBLOQUEIOS;USUARIOCRIACAO;DATAALTERACAO;ALTERACAOBLOQUEADA;PERCENTBASEINSS;PERCBASEINSSEMPREGADO;' +
                              'IMPOSTOEDITADO;REUTILIZACAO;INSSEMOUTRAEMPRESA;VALORSERVICO;TAXASVENDOR;JUROSVENDOR;IDMOV;CODAPLICACAO;CODTB1FLX',
                              VarArrayOf( [ fMain.Empresa, qryMov.FieldByName( 'CODFILIAL' ).AsInteger , idlan, qryMov.FieldByName( 'NUMEROMOV' ).AsString+'-'+IntToStr(I + 1),
                                            0, 0, 1, 0, qryMov.FieldByName( 'CODCCUSTO' ).AsString,
                                            'Parcela no. ' + IntToStr(I + 1), FormatDateTime('MM/DD/YYYY', trunc(now)),
                                            FormatDateTime('MM/DD/YYYY', RetornaDataComDiaFixo(trunc(dataVencimento), qryMov.FieldByName( 'CODCPG' ).AsString, i + 1) ) , //  FormatDateTime('MM/DD/YYYY', TRUNC( dataVencimento )  ),
                                            FormatDateTime('MM/DD/YYYY', trunc(qryMov.FieldByName( 'DATAEMISSAO' ).AsDateTime)),
                                            FormatDateTime('MM/DD/YYYY', RetornaDataComDiaFixo(trunc(dataVencimento), qryMov.FieldByName( 'CODCPG' ).AsString, i + 1) ) , //  FormatDateTime('MM/DD/YYYY', TRUNC( dataVencimento )  ),
                                            StringReplace(StringReplace(FloatToStr(vrLancamento), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                            StringReplace(StringReplace(FloatToStr(vrLancamento), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                            qryMov.FieldByName( 'CODCOLCFO' ).AsInteger, qryMov.FieldByName( 'CODCFO' ).AsString,
                                            qryTMV.FieldByName( 'CODCOLCXA' ).AsInteger, qryTMV.FieldByName( 'CODCXALAN' ).AsString,
                                            qryTMV.FieldByName( 'CODTDOLANDUP' ).AsString, '@@@', 2, 'R$', 0, 0, 0, 0, 0, 0, fMain.Usuario,
                                            1, 0, 0, fMain.Usuario, FormatDateTime('MM/DD/YYYY', trunc(now)), 0, 100, 100, 0, 0, 0,
                                            0, 0, 0, idmov, 'T', varCODTB1FLX
                                           ] ) );

            InsertMov('FLANCOMPL', 'CODCOLIGADA;IDLAN',
                                   VarArrayOf( [ fMain.Empresa, idLan ] ) );

            InsertMov('TMOVLAN', 'CODCOLIGADA;IDLAN;IDMOV',
                                 VarArrayOf( [ fMain.Empresa, idLan, idmov ] ) );
          end
          else
          begin
            idlan := valorAutomatico( 'IDLAN', 'Z' );

            InsertMov('CRMLANCAMENTO', 'CODCOLIGADA;CODFILIAL;IDLAN;NUMERODOCUMENTO;NFOUDUP;CLASSIFICACAO;PAGREC;STATUSLAN;CODCCUSTO;HISTORICO;DATACRIACAO;' +
                              'DATAVENCIMENTO;DATAEMISSAO;DATAPREVBAIXA;VALORORIGINAL;VALORBASEIRRF;CODCOLCFO;CODCFO;CODCOLCXA;CODCXA;' +
                              'CODTDO;SERIEDOCUMENTO;TIPOCONTABILLAN;CODMOEVALORORIGINAL;LIBAUTORIZADA;' +
                              'STATUSEXPORTACAO;STATUSEXTRATO;CNABACEITE;CNABSTATUS;REEMBOLSAVEL;USUARIO;BAIXAAUTORIZADA;TEMCHEQUEPARCIAL;' +
                              'NUMBLOQUEIOS;USUARIOCRIACAO;DATAALTERACAO;ALTERACAOBLOQUEADA;PERCENTBASEINSS;PERCBASEINSSEMPREGADO;' +
                              'IMPOSTOEDITADO;REUTILIZACAO;INSSEMOUTRAEMPRESA;VALORSERVICO;TAXASVENDOR;JUROSVENDOR;IDMOV',
                              VarArrayOf( [ fMain.Empresa, qryMov.FieldByName( 'CODFILIAL' ).AsInteger , idlan, qryMov.FieldByName( 'NUMEROMOV' ).AsString+'-'+IntToStr(I + 1),
                                            0, 0, 1, 0, qryMov.FieldByName( 'CODCCUSTO' ).AsString,
                                            'Parcela no. ' + IntToStr(I + 1), FormatDateTime('MM/DD/YYYY', trunc(now)),
                                            FormatDateTime('MM/DD/YYYY', RetornaDataComDiaFixo(trunc(dataVencimento), qryMov.FieldByName( 'CODCPG' ).AsString, i + 1) ) , //  FormatDateTime('MM/DD/YYYY', TRUNC( dataVencimento )  ),
                                            FormatDateTime('MM/DD/YYYY', trunc(qryMov.FieldByName( 'DATAEMISSAO' ).AsDateTime)),
                                            FormatDateTime('MM/DD/YYYY', RetornaDataComDiaFixo(trunc(dataVencimento), qryMov.FieldByName( 'CODCPG' ).AsString, i + 1) ) , //  FormatDateTime('MM/DD/YYYY', TRUNC( dataVencimento )  ),
                                            StringReplace(StringReplace(FloatToStr(vrLancamento), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                            StringReplace(StringReplace(FloatToStr(vrLancamento), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                            qryMov.FieldByName( 'CODCOLCFO' ).AsInteger, qryMov.FieldByName( 'CODCFO' ).AsString,
                                            qryTMV.FieldByName( 'CODCOLCXA' ).AsInteger, qryTMV.FieldByName( 'CODCXALAN' ).AsString,
                                            qryTMV.FieldByName( 'CODTDOLANDUP' ).AsString, '@@@', 2, 'R$', 0, 0, 0, 0, 0, 0, fMain.Usuario,
                                            1, 0, 0, fMain.Usuario, FormatDateTime('MM/DD/YYYY', trunc(now)), 0, 100, 100, 0, 0, 0,
                                            0, 0, 0, idmov
                                           ] ) );
          end;
        end;
      END;
    END;
    //PAGAMENTO1

  //  pagamento 2
    IF qryCPG.FieldByName( 'VALORPAGAMENTO2' ).AsFloat > 0 THEN
    BEGIN
      IF qryCPG.FieldByName( 'QUANTASVEZES2' ).AsInteger > 0 THEN
      BEGIN
      //arredondamento
        if qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString = 'D' THEN
           vrArredondado := RoundTo( ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO2' ).AsFloat / 100 ) ) / qryCPG.FieldByName( 'QUANTASVEZES2' ).AsInteger ), 0 )
        ELSE if qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString = 'C' THEN
           vrArredondado := RoundTo( ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO2' ).AsFloat / 100 ) ) / qryCPG.FieldByName( 'QUANTASVEZES2' ).AsInteger ), -2 )
        ELSE
           vrArredondado := 0;
        //arredondamento

        IF vrArredondado = 0 THEN
           vrParcela  := ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO2' ).AsFloat / 100 ) ) / qryCPG.FieldByName( 'QUANTASVEZES2' ).AsInteger )
        ELSE
           vrParcela  := ( ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO2' ).AsFloat / 100 ) ) - vrArredondado ) / ( qryCPG.FieldByName( 'QUANTASVEZES2' ).AsInteger -1 ) );
        //quantia de parcelas 1
        FOR I := 0 to qryCPG.FieldByName( 'QUANTASVEZES2' ).AsInteger -1 do
        begin

          if ( ( qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString <> 'N' ) and ( qryCPG.FieldByName( 'ARREDPRIMOUULT' ).AsString = 'P' ) and
               ( I = 0 ) ) then
               vrLancamento := vrArredondado
          else
          if ( ( qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString <> 'N' ) and ( qryCPG.FieldByName( 'ARREDPRIMOUULT' ).AsString = 'P' ) and
               ( I = qryCPG.FieldByName( 'QUANTASVEZES2' ).AsInteger -1 ) ) then
               vrLancamento := vrArredondado
          else
               vrLancamento := vrParcela;

          dia := StrToInt( FormatDateTime( 'DD' , dataBase ) );
          mes := StrToInt( FormatDateTime( 'MM' , dataBase ) );
          ano := StrToInt( FormatDateTime( 'YYYY' , dataBase ) );

          if mes = 12 then
            ano := ano + 1;
          //verifica tipo1  quinzena, ano, mes, dezena
          case qryCPG.FieldByName( 'TIPO2' ).AsInteger OF
          1: diasAdd := 7 - DayOfWeek( dataBase );
          2: diasAdd :=  StrToDate( '01/' + IntToStr( mes + 1 ) +  '/' + IntToStr( ano ) ) - dataBase ;
          3: begin
             if ( dia >= 1 ) and ( dia <= 15 ) then
             begin
                if mes = 12 THEN
                  diasAdd :=  StrToDate( '15/' + IntToStr( mes ) +  '/' + IntToStr( ano - 1 ) ) - dataBase
                else
                  diasAdd :=  StrToDate( '15/' + IntToStr( mes ) +  '/' + IntToStr( ano ) ) - dataBase ;
             end
             else
             begin
               if Mes = 12 then
                diasAdd :=  StrToDate( '01/' + IntToStr( 1 ) +  '/' + IntToStr( ano ) ) - dataBase
               else
                diasAdd :=  StrToDate( '01/' + IntToStr( mes + 1 ) +  '/' + IntToStr( ano ) ) - dataBase ;
             end;

          end;
          4: begin
             if ( dia >= 1 ) and ( dia <= 10 ) then
             begin
                if mes = 12 THEN
                  diasAdd :=  StrToDate( '11/' + IntToStr( mes ) +  '/' + IntToStr( ano - 1 ) ) - dataBase
                else
                  diasAdd :=  StrToDate( '11/' + IntToStr( mes ) +  '/' + IntToStr( ano ) ) - dataBase ;
             end
             else
             if ( dia >= 11 ) and ( dia <= 20 ) then
             begin
                if mes = 12 THEN
                  diasAdd :=  StrToDate( '21/' + IntToStr( mes ) +  '/' + IntToStr( ano - 1 ) ) - dataBase
                else
                  diasAdd :=  StrToDate( '21/' + IntToStr( mes ) +  '/' + IntToStr( ano ) ) - dataBase ;
             end
             else
             begin
               if mes = 12 then
                diasAdd :=  StrToDate( '01/' + IntToStr( 1 ) +  '/' + IntToStr( ano ) ) - dataBase
               else
                diasAdd :=  StrToDate( '01/' + IntToStr( mes + 1 ) +  '/' + IntToStr( ano ) ) - dataBase ;
             end;

          end;
          5: begin
            if mes = 12 then
               diasAdd := StrToDate( '01/01/' + IntToStr( ano ) ) - dataBase
            else
               diasAdd := StrToDate( '01/01/' + IntToStr( ano +1 ) ) - dataBase;
          end;
          end;
          //tipo1
          //C - corridos U - úteis F - fixo P - Fixos com Prazo
          //acerta vencimentos
          if ( qryCPG.FieldByName( 'CONTAGEMDIAS2' ).AsString = 'C' ) then
          begin
            if I = 0 then
              dataVencimento := RetornaDataVencimentoUnico( database, qryCPG.FieldByName( 'CODCPG' ).AsString)
//               dataVencimento := ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO2' ).AsInteger )
            ELSE
               dataVencimento := ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO2' ).AsInteger ) + ( qryCPG.FieldByName( 'PERIODOEMDIAS2' ).AsInteger * ( I ) ) );

          end
          else
          if ( qryCPG.FieldByName( 'CONTAGEMDIAS2' ).AsString = 'U' ) then
          begin
            if I = 0 then
            begin
//               dataVencimento := ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO2' ).AsInteger );
               dataVencimento := RetornaDataVencimentoUnico( database, qryCPG.FieldByName( 'CODCPG' ).AsString);
               diasnuteis := Dias_N_Uteis( dataBase, dataVencimento );
               dataVencimento := dataVencimento + diasnuteis;
            end
            ELSE
            begin
               dataVencimento := ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO2' ).AsInteger ) + ( qryCPG.FieldByName( 'PERIODOEMDIAS2' ).AsInteger * ( I ) ) );
               diasnuteis := Dias_N_Uteis( dataBase, dataVencimento );
               dataVencimento := dataVencimento + diasnuteis;
            end;
          end
          else
          if ( qryCPG.FieldByName( 'CONTAGEMDIAS2' ).AsString = 'F' ) then
          begin
            qryCPGDF.Close;
            qryCPGDF.SQL.Clear;
            qryCPGDF.SQL.Add( ' SELECT DIA FROM TCPG WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
            qryCPGDF.SQL.Add( ' AND CODCPG = ' +  QuotedStr( qryCPG.FieldByName( 'CODCPG' ).AsString ) );
            qryCPGDF.Open;

            if I = 0 then
              dataVencimento := RetornaDataVencimentoUnico( database, qryCPG.FieldByName( 'CODCPG' ).AsString)
//               dataVencimento := StrToDate( qryCPGDF.FieldByName( 'DIA' ).AsString + '/' + FormatDateTime( 'MM/YYYY' , TRUNC( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO2' ).AsInteger ) ) ) )
            ELSE
               dataVencimento := StrToDate( qryCPGDF.FieldByName( 'DIA' ).AsString + '/' + FormatDateTime( 'MM/YYYY' , TRUNC( ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO2' ).AsInteger ) + ( qryCPG.FieldByName( 'PERIODOEMDIAS2' ).AsInteger * ( I  ) ) ) ) ) );
          end
          else
          if ( qryCPG.FieldByName( 'CONTAGEMDIAS2' ).AsString = 'P' ) then
          begin
            if I = 0 then
              dataVencimento := RetornaDataVencimentoUnico( database, qryCPG.FieldByName( 'CODCPG' ).AsString)
//               dataVencimento := ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO2' ).AsInteger )
            ELSE
               dataVencimento := ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO2' ).AsInteger ) + ( qryCPG.FieldByName( 'PERIODOEMDIAS2' ).AsInteger * ( I ) ) );
          end;

          //CONTAGEMDIAS


          if ( qryCPG.FieldByName( 'DIASVENCSEMANA' ).AsInteger > 0 ) then
          BEGIN
            dataVencimento := RetornaDataVencimentoUnico( database, qryCPG.FieldByName( 'CODCPG' ).AsString);

(*            while not diacorreto do
            begin
              diaSemana := DayOfWeek( dataVencimento );

              if diaSemana = qryCPG.FieldByName( 'DIASVENCSEMANA' ).AsInteger then
                 diacorreto := true
              else
                 dataVencimento := dataVencimento + 1;
            end;
                                                       *)
          END;
          //vencimentos

          if NotaFiscal then
          begin
            idlan := valorAutomatico( 'IDLAN', 'F' );

            InsertMov('FLAN', 'CODCOLIGADA;CODFILIAL;IDLAN;NUMERODOCUMENTO;NFOUDUP;CLASSIFICACAO;PAGREC;STATUSLAN;CODCCUSTO;HISTORICO;DATACRIACAO;' +
                              'DATAVENCIMENTO;DATAEMISSAO;DATAPREVBAIXA;VALORORIGINAL;VALORBASEIRRF;CODCOLCFO;CODCFO;CODCOLCXA;CODCXA;' +
                              'CODTDO;SERIEDOCUMENTO;TIPOCONTABILLAN;CODMOEVALORORIGINAL;LIBAUTORIZADA;' +
                              'STATUSEXPORTACAO;STATUSEXTRATO;CNABACEITE;CNABSTATUS;REEMBOLSAVEL;USUARIO;BAIXAAUTORIZADA;TEMCHEQUEPARCIAL;' +
                              'NUMBLOQUEIOS;USUARIOCRIACAO;DATAALTERACAO;ALTERACAOBLOQUEADA;PERCENTBASEINSS;PERCBASEINSSEMPREGADO;' +
                              'IMPOSTOEDITADO;REUTILIZACAO;INSSEMOUTRAEMPRESA;VALORSERVICO;TAXASVENDOR;JUROSVENDOR;IDMOV;CODAPLICACAO;CODTB1FLX',
                              VarArrayOf( [ fMain.Empresa, qryMov.FieldByName( 'CODFILIAL' ).AsInteger , idlan, qryMov.FieldByName( 'NUMEROMOV' ).AsString+'-2',
                                            0, 0, 1, 0, qryMov.FieldByName( 'CODCCUSTO' ).AsString,
                                            'Parcela no. 2', FormatDateTime('MM/DD/YYYY', trunc(now)),
                                            FormatDateTime('MM/DD/YYYY', RetornaDataComDiaFixo(trunc(dataVencimento), qryMov.FieldByName( 'CODCPG' ).AsString, 2) ) , //  FormatDateTime('MM/DD/YYYY', TRUNC( dataVencimento )  ),
                                            FormatDateTime('MM/DD/YYYY', trunc(qryMov.FieldByName( 'DATAEMISSAO' ).AsDateTime)),
                                            FormatDateTime('MM/DD/YYYY', RetornaDataComDiaFixo(trunc(dataVencimento), qryMov.FieldByName( 'CODCPG' ).AsString, 2) ) , //  FormatDateTime('MM/DD/YYYY', TRUNC( dataVencimento )  ),
                                            StringReplace(StringReplace(FloatToStr(vrLancamento), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                            StringReplace(StringReplace(FloatToStr(vrLancamento), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                            qryMov.FieldByName( 'CODCOLCFO' ).AsInteger, qryMov.FieldByName( 'CODCFO' ).AsString,
                                            qryTMV.FieldByName( 'CODCOLCXA' ).AsInteger, qryTMV.FieldByName( 'CODCXALAN' ).AsString,
                                            qryTMV.FieldByName( 'CODTDOLANDUP' ).AsString, '@@@', 2, 'R$', 0, 0, 0, 0, 0, 0, fMain.Usuario,
                                            1, 0, 0, fMain.Usuario, FormatDateTime('MM/DD/YYYY', trunc(now)), 0, 100, 100, 0, 0, 0,
                                            0, 0, 0, idmov, 'T', varCODTB1FLX
                                           ] ) );

            InsertMov('FLANCOMPL', 'CODCOLIGADA;IDLAN',
                                   VarArrayOf( [ fMain.Empresa, idLan ] ) );

            InsertMov('TMOVLAN', 'CODCOLIGADA;IDLAN;IDMOV',
                                 VarArrayOf( [ fMain.Empresa, idLan, idmov ] ) );
          end
          else
          begin
            idlan := valorAutomatico( 'IDLAN', 'Z' );

            InsertMov('CRMLANCAMENTO', 'CODCOLIGADA;CODFILIAL;IDLAN;NUMERODOCUMENTO;NFOUDUP;CLASSIFICACAO;PAGREC;STATUSLAN;CODCCUSTO;HISTORICO;DATACRIACAO;' +
                              'DATAVENCIMENTO;DATAEMISSAO;DATAPREVBAIXA;VALORORIGINAL;VALORBASEIRRF;CODCOLCFO;CODCFO;CODCOLCXA;CODCXA;' +
                              'CODTDO;SERIEDOCUMENTO;TIPOCONTABILLAN;CODMOEVALORORIGINAL;LIBAUTORIZADA;' +
                              'STATUSEXPORTACAO;STATUSEXTRATO;CNABACEITE;CNABSTATUS;REEMBOLSAVEL;USUARIO;BAIXAAUTORIZADA;TEMCHEQUEPARCIAL;' +
                              'NUMBLOQUEIOS;USUARIOCRIACAO;DATAALTERACAO;ALTERACAOBLOQUEADA;PERCENTBASEINSS;PERCBASEINSSEMPREGADO;' +
                              'IMPOSTOEDITADO;REUTILIZACAO;INSSEMOUTRAEMPRESA;VALORSERVICO;TAXASVENDOR;JUROSVENDOR;IDMOV',
                              VarArrayOf( [ fMain.Empresa, qryMov.FieldByName( 'CODFILIAL' ).AsInteger , idlan, qryMov.FieldByName( 'NUMEROMOV' ).AsString+'-2',
                                            0, 0, 1, 0, qryMov.FieldByName( 'CODCCUSTO' ).AsString,
                                            'Parcela no. 2', FormatDateTime('MM/DD/YYYY', trunc(now)),
                                            FormatDateTime('MM/DD/YYYY', RetornaDataComDiaFixo(trunc(dataVencimento), qryMov.FieldByName( 'CODCPG' ).AsString, 2) ) , //  FormatDateTime('MM/DD/YYYY', TRUNC( dataVencimento )  ),
                                            FormatDateTime('MM/DD/YYYY', trunc(qryMov.FieldByName( 'DATAEMISSAO' ).AsDateTime)),
                                            FormatDateTime('MM/DD/YYYY', RetornaDataComDiaFixo(trunc(dataVencimento), qryMov.FieldByName( 'CODCPG' ).AsString, 2) ) , //  FormatDateTime('MM/DD/YYYY', TRUNC( dataVencimento )  ),
                                            StringReplace(StringReplace(FloatToStr(vrLancamento), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                            StringReplace(StringReplace(FloatToStr(vrLancamento), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                            qryMov.FieldByName( 'CODCOLCFO' ).AsInteger, qryMov.FieldByName( 'CODCFO' ).AsString,
                                            qryTMV.FieldByName( 'CODCOLCXA' ).AsInteger, qryTMV.FieldByName( 'CODCXALAN' ).AsString,
                                            qryTMV.FieldByName( 'CODTDOLANDUP' ).AsString, '@@@', 2, 'R$', 0, 0, 0, 0, 0, 0, fMain.Usuario,
                                            1, 0, 0, fMain.Usuario, FormatDateTime('MM/DD/YYYY', trunc(now)), 0, 100, 100, 0, 0, 0,
                                            0, 0, 0, idmov
                                           ] ) );
          end;
        end;
      END;
    END;
    //PAGAMENTO2

  //  pagamento 3
    IF qryCPG.FieldByName( 'VALORPAGAMENTO3' ).AsFloat > 0 THEN
    BEGIN
      IF qryCPG.FieldByName( 'QUANTASVEZES3' ).AsInteger > 0 THEN
      BEGIN
      //arredondamento
        if qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString = 'D' THEN
           vrArredondado := RoundTo( ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO3' ).AsFloat / 100 ) ) / qryCPG.FieldByName( 'QUANTASVEZES3' ).AsInteger ), 0 )
        ELSE if qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString = 'C' THEN
           vrArredondado := RoundTo( ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO3' ).AsFloat / 100 ) ) / qryCPG.FieldByName( 'QUANTASVEZES3' ).AsInteger ), -2 )
        ELSE
           vrArredondado := 0;
        //arredondamento

        IF vrArredondado = 0 THEN
           vrParcela  := ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO3' ).AsFloat / 100 ) ) / qryCPG.FieldByName( 'QUANTASVEZES3' ).AsInteger )
        ELSE
           vrParcela  := ( ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO3' ).AsFloat / 100 ) ) - vrArredondado ) / ( qryCPG.FieldByName( 'QUANTASVEZES3' ).AsInteger -1 ) );
        //quantia de parcelas 1
        FOR I := 0 to qryCPG.FieldByName( 'QUANTASVEZES3' ).AsInteger -1 do
        begin

          if ( ( qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString <> 'N' ) and ( qryCPG.FieldByName( 'ARREDPRIMOUULT' ).AsString = 'P' ) and
               ( I = 0 ) ) then
               vrLancamento := vrArredondado
          else
          if ( ( qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString <> 'N' ) and ( qryCPG.FieldByName( 'ARREDPRIMOUULT' ).AsString = 'P' ) and
               ( I = qryCPG.FieldByName( 'QUANTASVEZES3' ).AsInteger -1 ) ) then
               vrLancamento := vrArredondado
          else
               vrLancamento := vrParcela;

          dia := StrToInt( FormatDateTime( 'DD' , dataBase ) );
          mes := StrToInt( FormatDateTime( 'MM' , dataBase ) );
          ano := StrToInt( FormatDateTime( 'YYYY' , dataBase ) );

          if mes = 12 then
            ano := ano + 1;
          //verifica tipo1  quinzena, ano, mes, dezena
          case qryCPG.FieldByName( 'TIPO3' ).AsInteger OF
          1: diasAdd := 7 - DayOfWeek( dataBase );
          2: diasAdd :=  StrToDate( '01/' + IntToStr( mes + 1 ) +  '/' + IntToStr( ano ) ) - dataBase ;
          3: begin
             if ( dia >= 1 ) and ( dia <= 15 ) then
             begin
                if mes = 12 THEN
                  diasAdd :=  StrToDate( '15/' + IntToStr( mes ) +  '/' + IntToStr( ano - 1 ) ) - dataBase
                else
                  diasAdd :=  StrToDate( '15/' + IntToStr( mes ) +  '/' + IntToStr( ano ) ) - dataBase ;
             end
             else
             begin
               if Mes = 12 then
                  diasAdd :=  StrToDate( '01/' + IntToStr( 1 ) +  '/' + IntToStr( ano ) ) - dataBase
               else
                  diasAdd :=  StrToDate( '01/' + IntToStr( mes + 1 ) +  '/' + IntToStr( ano ) ) - dataBase;
             end;

          end;
          4: begin
             if ( dia >= 1 ) and ( dia <= 10 ) then
             begin
                if mes = 12 THEN
                  diasAdd :=  StrToDate( '11/' + IntToStr( mes ) +  '/' + IntToStr( ano - 1 ) ) - dataBase
                else
                  diasAdd :=  StrToDate( '11/' + IntToStr( mes ) +  '/' + IntToStr( ano ) ) - dataBase ;
             end
             else
             if ( dia >= 11 ) and ( dia <= 20 ) then
             begin
                if mes = 12 THEN
                  diasAdd :=  StrToDate( '21/' + IntToStr( mes ) +  '/' + IntToStr( ano - 1 ) ) - dataBase
                else
                  diasAdd :=  StrToDate( '21/' + IntToStr( mes ) +  '/' + IntToStr( ano ) ) - dataBase ;
             end
             else
             begin
               if mes = 12 then
                diasAdd :=  StrToDate( '01/' + IntToStr( 1 ) +  '/' + IntToStr( ano ) ) - dataBase
               else
                diasAdd :=  StrToDate( '01/' + IntToStr( mes + 1 ) +  '/' + IntToStr( ano ) ) - dataBase ;
             end;

          end;
          5: begin
            if mes = 12 then
               diasAdd := StrToDate( '01/01/' + IntToStr( ano ) ) - dataBase
            else
               diasAdd := StrToDate( '01/01/' + IntToStr( ano +1 ) ) - dataBase;
          end;
          end;
          //tipo1
          //C - corridos U - úteis F - fixo P - Fixos com Prazo
          //acerta vencimentos
          if ( qryCPG.FieldByName( 'CONTAGEMDIAS3' ).AsString = 'C' ) then
          begin
            if I = 0 then
              dataVencimento := RetornaDataVencimentoUnico( database, qryCPG.FieldByName( 'CODCPG' ).AsString)
//               dataVencimento := ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO3' ).AsInteger )
            ELSE
               dataVencimento := ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO3' ).AsInteger ) + ( qryCPG.FieldByName( 'PERIODOEMDIAS3' ).AsInteger * ( I ) ) );

          end
          else
          if ( qryCPG.FieldByName( 'CONTAGEMDIAS3' ).AsString = 'U' ) then
          begin
            if I = 0 then
            begin
              dataVencimento := RetornaDataVencimentoUnico( database, qryCPG.FieldByName( 'CODCPG' ).AsString);
//               dataVencimento := ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO3' ).AsInteger );
               diasnuteis := Dias_N_Uteis( dataBase, dataVencimento );
               dataVencimento := dataVencimento + diasnuteis;
            end
            ELSE
            begin
               dataVencimento := ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO3' ).AsInteger ) + ( qryCPG.FieldByName( 'PERIODOEMDIAS3' ).AsInteger * ( I ) ) );
               diasnuteis := Dias_N_Uteis( dataBase, dataVencimento );
               dataVencimento := dataVencimento + diasnuteis;
            end;
          end
          else
          if ( qryCPG.FieldByName( 'CONTAGEMDIAS3' ).AsString = 'F' ) then
          begin
            qryCPGDF.Close;
            qryCPGDF.SQL.Clear;
            qryCPGDF.SQL.Add( ' SELECT DIA FROM TCPG WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
            qryCPGDF.SQL.Add( ' AND CODCPG = ' +  QuotedStr( qryCPG.FieldByName( 'CODCPG' ).AsString ) );
            qryCPGDF.Open;

            if I = 0 then
              dataVencimento := RetornaDataVencimentoUnico( database, qryCPG.FieldByName( 'CODCPG' ).AsString)
//               dataVencimento := StrToDate( qryCPGDF.FieldByName( 'DIA' ).AsString + '/' + FormatDateTime( 'MM/YYYY' , TRUNC( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO3' ).AsInteger ) ) ) )
            ELSE
               dataVencimento := StrToDate( qryCPGDF.FieldByName( 'DIA' ).AsString + '/' + FormatDateTime( 'MM/YYYY' , TRUNC( ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO3' ).AsInteger ) + ( qryCPG.FieldByName( 'PERIODOEMDIAS3' ).AsInteger * ( I ) ) ) ) ) );
          end
          else
          if ( qryCPG.FieldByName( 'CONTAGEMDIAS3' ).AsString = 'P' ) then
          begin
            if I = 0 then
              dataVencimento := RetornaDataVencimentoUnico( database, qryCPG.FieldByName( 'CODCPG' ).AsString)
//               dataVencimento := ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO3' ).AsInteger )
            ELSE
               dataVencimento := ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO3' ).AsInteger ) + ( qryCPG.FieldByName( 'PERIODOEMDIAS3' ).AsInteger * ( I ) ) );
          end;

          //CONTAGEMDIAS


          if ( qryCPG.FieldByName( 'DIASVENCSEMANA' ).AsInteger > 0 ) then
          BEGIN
            dataVencimento := RetornaDataVencimentoUnico( database, qryCPG.FieldByName( 'CODCPG' ).AsString);

(*            while not diacorreto do
            begin
              diaSemana := DayOfWeek( dataVencimento );

              if diaSemana = qryCPG.FieldByName( 'DIASVENCSEMANA' ).AsInteger then
                 diacorreto := true
              else
                 dataVencimento := dataVencimento + 1;
            end;
*)
          END;
          //vencimentos

          if NotaFiscal then
          begin
            idlan := valorAutomatico( 'IDLAN', 'F' );

            InsertMov('FLAN', 'CODCOLIGADA;CODFILIAL;IDLAN;NUMERODOCUMENTO;NFOUDUP;CLASSIFICACAO;PAGREC;STATUSLAN;CODCCUSTO;HISTORICO;DATACRIACAO;' +
                              'DATAVENCIMENTO;DATAEMISSAO;DATAPREVBAIXA;VALORORIGINAL;VALORBASEIRRF;CODCOLCFO;CODCFO;CODCOLCXA;CODCXA;' +
                              'CODTDO;SERIEDOCUMENTO;TIPOCONTABILLAN;CODMOEVALORORIGINAL;LIBAUTORIZADA;' +
                              'STATUSEXPORTACAO;STATUSEXTRATO;CNABACEITE;CNABSTATUS;REEMBOLSAVEL;USUARIO;BAIXAAUTORIZADA;TEMCHEQUEPARCIAL;' +
                              'NUMBLOQUEIOS;USUARIOCRIACAO;DATAALTERACAO;ALTERACAOBLOQUEADA;PERCENTBASEINSS;PERCBASEINSSEMPREGADO;' +
                              'IMPOSTOEDITADO;REUTILIZACAO;INSSEMOUTRAEMPRESA;VALORSERVICO;TAXASVENDOR;JUROSVENDOR;IDMOV;CODAPLICACAO;CODTB1FLX',
                              VarArrayOf( [ fMain.Empresa, qryMov.FieldByName( 'CODFILIAL' ).AsInteger , idlan, qryMov.FieldByName( 'NUMEROMOV' ).AsString+'-3',
                                            0, 0, 1, 0, qryMov.FieldByName( 'CODCCUSTO' ).AsString,
                                            'Parcela no. 3' , FormatDateTime('MM/DD/YYYY', trunc(now)),
                                            FormatDateTime('MM/DD/YYYY', RetornaDataComDiaFixo(trunc(dataVencimento), qryMov.FieldByName( 'CODCPG' ).AsString, 3) ) , //  FormatDateTime('MM/DD/YYYY', TRUNC( dataVencimento )  ),
                                            FormatDateTime('MM/DD/YYYY', trunc(qryMov.FieldByName( 'DATAEMISSAO' ).AsDateTime)),
                                            FormatDateTime('MM/DD/YYYY', RetornaDataComDiaFixo(trunc(dataVencimento), qryMov.FieldByName( 'CODCPG' ).AsString, 3) ) , //  FormatDateTime('MM/DD/YYYY', TRUNC( dataVencimento )  ),
                                            StringReplace(StringReplace(FloatToStr(vrLancamento), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                            StringReplace(StringReplace(FloatToStr(vrLancamento), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                            qryMov.FieldByName( 'CODCOLCFO' ).AsInteger, qryMov.FieldByName( 'CODCFO' ).AsString,
                                            qryTMV.FieldByName( 'CODCOLCXA' ).AsInteger, qryTMV.FieldByName( 'CODCXALAN' ).AsString,
                                            qryTMV.FieldByName( 'CODTDOLANDUP' ).AsString, '@@@', 2, 'R$', 0, 0, 0, 0, 0, 0, fMain.Usuario,
                                            1, 0, 0, fMain.Usuario, FormatDateTime('MM/DD/YYYY', trunc(now)), 0, 100, 100, 0, 0, 0,
                                            0, 0, 0, idmov, 'T', varCODTB1FLX
                                           ] ) );

            InsertMov('FLANCOMPL', 'CODCOLIGADA;IDLAN',
                                   VarArrayOf( [ fMain.Empresa, idLan ] ) );

            InsertMov('TMOVLAN', 'CODCOLIGADA;IDLAN;IDMOV',
                                 VarArrayOf( [ fMain.Empresa, idLan, idmov ] ) );
          end
          else
          begin
            idlan := valorAutomatico( 'IDLAN', 'Z' );

            InsertMov('CRMLANCAMENTO', 'CODCOLIGADA;CODFILIAL;IDLAN;NUMERODOCUMENTO;NFOUDUP;CLASSIFICACAO;PAGREC;STATUSLAN;CODCCUSTO;HISTORICO;DATACRIACAO;' +
                              'DATAVENCIMENTO;DATAEMISSAO;DATAPREVBAIXA;VALORORIGINAL;VALORBASEIRRF;CODCOLCFO;CODCFO;CODCOLCXA;CODCXA;' +
                              'CODTDO;SERIEDOCUMENTO;TIPOCONTABILLAN;CODMOEVALORORIGINAL;LIBAUTORIZADA;' +
                              'STATUSEXPORTACAO;STATUSEXTRATO;CNABACEITE;CNABSTATUS;REEMBOLSAVEL;USUARIO;BAIXAAUTORIZADA;TEMCHEQUEPARCIAL;' +
                              'NUMBLOQUEIOS;USUARIOCRIACAO;DATAALTERACAO;ALTERACAOBLOQUEADA;PERCENTBASEINSS;PERCBASEINSSEMPREGADO;' +
                              'IMPOSTOEDITADO;REUTILIZACAO;INSSEMOUTRAEMPRESA;VALORSERVICO;TAXASVENDOR;JUROSVENDOR;IDMOV',
                              VarArrayOf( [ fMain.Empresa, qryMov.FieldByName( 'CODFILIAL' ).AsInteger , idlan, qryMov.FieldByName( 'NUMEROMOV' ).AsString+'-3',
                                            0, 0, 1, 0, qryMov.FieldByName( 'CODCCUSTO' ).AsString,
                                            'Parcela no. 3' , FormatDateTime('MM/DD/YYYY', trunc(now)),
                                            FormatDateTime('MM/DD/YYYY', RetornaDataComDiaFixo(trunc(dataVencimento), qryMov.FieldByName( 'CODCPG' ).AsString, 3) ) , //  FormatDateTime('MM/DD/YYYY', TRUNC( dataVencimento )  ),
                                            FormatDateTime('MM/DD/YYYY', trunc(qryMov.FieldByName( 'DATAEMISSAO' ).AsDateTime)),
                                            FormatDateTime('MM/DD/YYYY', RetornaDataComDiaFixo(trunc(dataVencimento), qryMov.FieldByName( 'CODCPG' ).AsString, 3) ) , //  FormatDateTime('MM/DD/YYYY', TRUNC( dataVencimento )  ),
                                            StringReplace(StringReplace(FloatToStr(vrLancamento), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                            StringReplace(StringReplace(FloatToStr(vrLancamento), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                            qryMov.FieldByName( 'CODCOLCFO' ).AsInteger, qryMov.FieldByName( 'CODCFO' ).AsString,
                                            qryTMV.FieldByName( 'CODCOLCXA' ).AsInteger, qryTMV.FieldByName( 'CODCXALAN' ).AsString,
                                            qryTMV.FieldByName( 'CODTDOLANDUP' ).AsString, '@@@', 2, 'R$', 0, 0, 0, 0, 0, 0, fMain.Usuario,
                                            1, 0, 0, fMain.Usuario, FormatDateTime('MM/DD/YYYY', trunc(now)), 0, 100, 100, 0, 0, 0,
                                            0, 0, 0, idmov
                                           ] ) );
          end;
        end;
      END;
    END;
    //PAGAMENTO3

  //  pagamento 4
    IF qryCPG.FieldByName( 'VALORPAGAMENTO4' ).AsFloat > 0 THEN
    BEGIN
      IF qryCPG.FieldByName( 'QUANTASVEZES4' ).AsInteger > 0 THEN
      BEGIN
      //arredondamento
        if qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString = 'D' THEN
           vrArredondado := RoundTo( ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO4' ).AsFloat / 100 ) ) / qryCPG.FieldByName( 'QUANTASVEZES4' ).AsInteger ), 0 )
        ELSE if qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString = 'C' THEN
           vrArredondado := RoundTo( ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO4' ).AsFloat / 100 ) ) / qryCPG.FieldByName( 'QUANTASVEZES4' ).AsInteger ), -2 )
        ELSE
           vrArredondado := 0;
        //arredondamento

        IF vrArredondado = 0 THEN
           vrParcela  := ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO4' ).AsFloat / 100 ) ) / qryCPG.FieldByName( 'QUANTASVEZES4' ).AsInteger )
        ELSE
           vrParcela  := ( ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO4' ).AsFloat / 100 ) ) - vrArredondado ) / ( qryCPG.FieldByName( 'QUANTASVEZES4' ).AsInteger -1 ) );
        //quantia de parcelas 1
        FOR I := 0 to qryCPG.FieldByName( 'QUANTASVEZES4' ).AsInteger -1 do
        begin

          if ( ( qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString <> 'N' ) and ( qryCPG.FieldByName( 'ARREDPRIMOUULT' ).AsString = 'P' ) and
               ( I = 0 ) ) then
               vrLancamento := vrArredondado
          else
          if ( ( qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString <> 'N' ) and ( qryCPG.FieldByName( 'ARREDPRIMOUULT' ).AsString = 'P' ) and
               ( I = qryCPG.FieldByName( 'QUANTASVEZES4' ).AsInteger -1 ) ) then
               vrLancamento := vrArredondado
          else
               vrLancamento := vrParcela;

          dia := StrToInt( FormatDateTime( 'DD' , dataBase ) );
          mes := StrToInt( FormatDateTime( 'MM' , dataBase ) );
          ano := StrToInt( FormatDateTime( 'YYYY' , dataBase ) );

          if mes = 12 then
            ano := ano + 1;
          //verifica tipo1  quinzena, ano, mes, dezena
          case qryCPG.FieldByName( 'TIPO4' ).AsInteger OF
          1: diasAdd := 7 - DayOfWeek( dataBase );
          2: diasAdd :=  StrToDate( '01/' + IntToStr( mes + 1 ) +  '/' + IntToStr( ano ) ) - dataBase ;
          3: begin
             if ( dia >= 1 ) and ( dia <= 15 ) then
             begin
                if mes = 12 THEN
                  diasAdd :=  StrToDate( '15/' + IntToStr( mes ) +  '/' + IntToStr( ano - 1 ) ) - dataBase
                else
                  diasAdd :=  StrToDate( '15/' + IntToStr( mes ) +  '/' + IntToStr( ano ) ) - dataBase ;
             end
             else
             begin
               if mes = 12 then
                diasAdd :=  StrToDate( '01/' + IntToStr( 1 ) +  '/' + IntToStr( ano ) ) - dataBase
               else
                diasAdd :=  StrToDate( '01/' + IntToStr( mes + 1 ) +  '/' + IntToStr( ano ) ) - dataBase ;
             end;

          end;
          4: begin
             if ( dia >= 1 ) and ( dia <= 10 ) then
             begin
                if mes = 12 THEN
                  diasAdd :=  StrToDate( '11/' + IntToStr( mes ) +  '/' + IntToStr( ano - 1 ) ) - dataBase
                else
                  diasAdd :=  StrToDate( '11/' + IntToStr( mes ) +  '/' + IntToStr( ano ) ) - dataBase ;
             end
             else
             if ( dia >= 11 ) and ( dia <= 20 ) then
             begin
                if mes = 12 THEN
                  diasAdd :=  StrToDate( '21/' + IntToStr( mes ) +  '/' + IntToStr( ano - 1 ) ) - dataBase
                else
                  diasAdd :=  StrToDate( '21/' + IntToStr( mes ) +  '/' + IntToStr( ano ) ) - dataBase ;
             end
             else
             begin
               if mes = 12 then
                diasAdd :=  StrToDate( '01/' + IntToStr( 1 ) +  '/' + IntToStr( ano ) ) - dataBase
               else
                diasAdd :=  StrToDate( '01/' + IntToStr( mes + 1 ) +  '/' + IntToStr( ano ) ) - dataBase ;
             end;

          end;
          5: begin
            if mes = 12 then
               diasAdd := StrToDate( '01/01/' + IntToStr( ano ) ) - dataBase
            else
               diasAdd := StrToDate( '01/01/' + IntToStr( ano +1 ) ) - dataBase;
          end;
          end;
          //tipo1
          //C - corridos U - úteis F - fixo P - Fixos com Prazo
          //acerta vencimentos
          if ( qryCPG.FieldByName( 'CONTAGEMDIAS4' ).AsString = 'C' ) then
          begin
            if I = 0 then
              dataVencimento := RetornaDataVencimentoUnico( database, qryCPG.FieldByName( 'CODCPG' ).AsString)
//               dataVencimento := ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO4' ).AsInteger )
            ELSE
               dataVencimento := ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO4' ).AsInteger ) + ( qryCPG.FieldByName( 'PERIODOEMDIAS4' ).AsInteger * ( I ) ) );

          end
          else
          if ( qryCPG.FieldByName( 'CONTAGEMDIAS4' ).AsString = 'U' ) then
          begin
            if I = 0 then
            begin
              dataVencimento := RetornaDataVencimentoUnico( database, qryCPG.FieldByName( 'CODCPG' ).AsString);
//               dataVencimento := ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO4' ).AsInteger );
               diasnuteis := Dias_N_Uteis( dataBase, dataVencimento );
               dataVencimento := dataVencimento + diasnuteis;
            end
            ELSE
            begin
               dataVencimento := ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO4' ).AsInteger ) + ( qryCPG.FieldByName( 'PERIODOEMDIAS4' ).AsInteger * ( I ) ) );
               diasnuteis := Dias_N_Uteis( dataBase, dataVencimento );
               dataVencimento := dataVencimento + diasnuteis;
            end;
          end
          else
          if ( qryCPG.FieldByName( 'CONTAGEMDIAS4' ).AsString = 'F' ) then
          begin
            qryCPGDF.Close;
            qryCPGDF.SQL.Clear;
            qryCPGDF.SQL.Add( ' SELECT DIA FROM TCPG WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
            qryCPGDF.SQL.Add( ' AND CODCPG = ' +  QuotedStr( qryCPG.FieldByName( 'CODCPG' ).AsString ) );
            qryCPGDF.Open;

            if I = 0 then
              dataVencimento := RetornaDataVencimentoUnico( database, qryCPG.FieldByName( 'CODCPG' ).AsString)
//               dataVencimento := StrToDate( qryCPGDF.FieldByName( 'DIA' ).AsString + '/' + FormatDateTime( 'MM/YYYY' , TRUNC( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO4' ).AsInteger ) ) ) )
            ELSE
               dataVencimento := StrToDate( qryCPGDF.FieldByName( 'DIA' ).AsString + '/' + FormatDateTime( 'MM/YYYY' , TRUNC( ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO4' ).AsInteger ) + ( qryCPG.FieldByName( 'PERIODOEMDIAS4' ).AsInteger * ( I ) ) ) ) ) );
          end
          else
          if ( qryCPG.FieldByName( 'CONTAGEMDIAS4' ).AsString = 'P' ) then
          begin
            if I = 0 then
              dataVencimento := RetornaDataVencimentoUnico( database, qryCPG.FieldByName( 'CODCPG' ).AsString)
//               dataVencimento := ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO4' ).AsInteger )
            ELSE
               dataVencimento := ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO4' ).AsInteger ) + ( qryCPG.FieldByName( 'PERIODOEMDIAS4' ).AsInteger * ( I ) ) );
          end;

          //CONTAGEMDIAS


          if ( qryCPG.FieldByName( 'DIASVENCSEMANA' ).AsInteger > 0 ) then
          BEGIN
            dataVencimento := RetornaDataVencimentoUnico( database, qryCPG.FieldByName( 'CODCPG' ).AsString);

(*            while not diacorreto do
            begin
              diaSemana := DayOfWeek( dataVencimento );

              if diaSemana = qryCPG.FieldByName( 'DIASVENCSEMANA' ).AsInteger then
                 diacorreto := true
              else
                 dataVencimento := dataVencimento + 1;
            end;
*)
          END;
          //vencimentos

          if NotaFiscal then
          begin
            idlan := valorAutomatico( 'IDLAN', 'F' );

            InsertMov('FLAN', 'CODCOLIGADA;CODFILIAL;IDLAN;NUMERODOCUMENTO;NFOUDUP;CLASSIFICACAO;PAGREC;STATUSLAN;CODCCUSTO;HISTORICO;DATACRIACAO;' +
                              'DATAVENCIMENTO;DATAEMISSAO;DATAPREVBAIXA;VALORORIGINAL;VALORBASEIRRF;CODCOLCFO;CODCFO;CODCOLCXA;CODCXA;' +
                              'CODTDO;SERIEDOCUMENTO;TIPOCONTABILLAN;CODMOEVALORORIGINAL;LIBAUTORIZADA;' +
                              'STATUSEXPORTACAO;STATUSEXTRATO;CNABACEITE;CNABSTATUS;REEMBOLSAVEL;USUARIO;BAIXAAUTORIZADA;TEMCHEQUEPARCIAL;' +
                              'NUMBLOQUEIOS;USUARIOCRIACAO;DATAALTERACAO;ALTERACAOBLOQUEADA;PERCENTBASEINSS;PERCBASEINSSEMPREGADO;' +
                              'IMPOSTOEDITADO;REUTILIZACAO;INSSEMOUTRAEMPRESA;VALORSERVICO;TAXASVENDOR;JUROSVENDOR;IDMOV;CODAPLICACAO;CODTB1FLX',
                              VarArrayOf( [ fMain.Empresa, qryMov.FieldByName( 'CODFILIAL' ).AsInteger , idlan, qryMov.FieldByName( 'NUMEROMOV' ).AsString+'-4',
                                            0, 0, 1, 0, qryMov.FieldByName( 'CODCCUSTO' ).AsString,
                                            'Parcela no. 4', FormatDateTime('MM/DD/YYYY', trunc(now)),
                                            FormatDateTime('MM/DD/YYYY', RetornaDataComDiaFixo(trunc(dataVencimento), qryMov.FieldByName( 'CODCPG' ).AsString, 4) ) , //  FormatDateTime('MM/DD/YYYY', TRUNC( dataVencimento )  ),
                                            FormatDateTime('MM/DD/YYYY', trunc(qryMov.FieldByName( 'DATAEMISSAO' ).AsDateTime)),
                                            FormatDateTime('MM/DD/YYYY', RetornaDataComDiaFixo(trunc(dataVencimento), qryMov.FieldByName( 'CODCPG' ).AsString, 4) ) , //  FormatDateTime('MM/DD/YYYY', TRUNC( dataVencimento )  ),
                                            StringReplace(StringReplace(FloatToStr(vrLancamento), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                            StringReplace(StringReplace(FloatToStr(vrLancamento), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                            qryMov.FieldByName( 'CODCOLCFO' ).AsInteger, qryMov.FieldByName( 'CODCFO' ).AsString,
                                            qryTMV.FieldByName( 'CODCOLCXA' ).AsInteger, qryTMV.FieldByName( 'CODCXALAN' ).AsString,
                                            qryTMV.FieldByName( 'CODTDOLANDUP' ).AsString, '@@@', 2, 'R$', 0, 0, 0, 0, 0, 0, fMain.Usuario,
                                            1, 0, 0, fMain.Usuario, FormatDateTime('MM/DD/YYYY', trunc(now)), 0, 100, 100, 0, 0, 0,
                                            0, 0, 0, idmov, 'T', varCODTB1FLX
                                           ] ) );

            InsertMov('FLANCOMPL', 'CODCOLIGADA;IDLAN',
                                   VarArrayOf( [ fMain.Empresa, idLan ] ) );

            InsertMov('TMOVLAN', 'CODCOLIGADA;IDLAN;IDMOV',
                                 VarArrayOf( [ fMain.Empresa, idLan, idmov ] ) );
          end
          else
          begin
            idlan := valorAutomatico( 'IDLAN', 'Z' );

            InsertMov('CRMLANCAMENTO', 'CODCOLIGADA;CODFILIAL;IDLAN;NUMERODOCUMENTO;NFOUDUP;CLASSIFICACAO;PAGREC;STATUSLAN;CODCCUSTO;HISTORICO;DATACRIACAO;' +
                              'DATAVENCIMENTO;DATAEMISSAO;DATAPREVBAIXA;VALORORIGINAL;VALORBASEIRRF;CODCOLCFO;CODCFO;CODCOLCXA;CODCXA;' +
                              'CODTDO;SERIEDOCUMENTO;TIPOCONTABILLAN;CODMOEVALORORIGINAL;LIBAUTORIZADA;' +
                              'STATUSEXPORTACAO;STATUSEXTRATO;CNABACEITE;CNABSTATUS;REEMBOLSAVEL;USUARIO;BAIXAAUTORIZADA;TEMCHEQUEPARCIAL;' +
                              'NUMBLOQUEIOS;USUARIOCRIACAO;DATAALTERACAO;ALTERACAOBLOQUEADA;PERCENTBASEINSS;PERCBASEINSSEMPREGADO;' +
                              'IMPOSTOEDITADO;REUTILIZACAO;INSSEMOUTRAEMPRESA;VALORSERVICO;TAXASVENDOR;JUROSVENDOR;IDMOV',
                              VarArrayOf( [ fMain.Empresa, qryMov.FieldByName( 'CODFILIAL' ).AsInteger , idlan, qryMov.FieldByName( 'NUMEROMOV' ).AsString+'-4',
                                            0, 0, 1, 0, qryMov.FieldByName( 'CODCCUSTO' ).AsString,
                                            'Parcela no. 4', FormatDateTime('MM/DD/YYYY', trunc(now)),
                                            FormatDateTime('MM/DD/YYYY', RetornaDataComDiaFixo(trunc(dataVencimento), qryMov.FieldByName( 'CODCPG' ).AsString, 4) ) , //  FormatDateTime('MM/DD/YYYY', TRUNC( dataVencimento )  ),
                                            FormatDateTime('MM/DD/YYYY', trunc(qryMov.FieldByName( 'DATAEMISSAO' ).AsDateTime)),
                                            FormatDateTime('MM/DD/YYYY', RetornaDataComDiaFixo(trunc(dataVencimento), qryMov.FieldByName( 'CODCPG' ).AsString, 4) ) , //  FormatDateTime('MM/DD/YYYY', TRUNC( dataVencimento )  ),
                                            StringReplace(StringReplace(FloatToStr(vrLancamento), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                            StringReplace(StringReplace(FloatToStr(vrLancamento), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                            qryMov.FieldByName( 'CODCOLCFO' ).AsInteger, qryMov.FieldByName( 'CODCFO' ).AsString,
                                            qryTMV.FieldByName( 'CODCOLCXA' ).AsInteger, qryTMV.FieldByName( 'CODCXALAN' ).AsString,
                                            qryTMV.FieldByName( 'CODTDOLANDUP' ).AsString, '@@@', 2, 'R$', 0, 0, 0, 0, 0, 0, fMain.Usuario,
                                            1, 0, 0, fMain.Usuario, FormatDateTime('MM/DD/YYYY', trunc(now)), 0, 100, 100, 0, 0, 0,
                                            0, 0, 0, idmov
                                           ] ) );
          end;
        end;
      END;
    END;
    //PAGAMENTO4

    //  pagamento 5
    IF qryCPG.FieldByName( 'VALORPAGAMENTO5' ).AsFloat > 0 THEN
    BEGIN
      IF qryCPG.FieldByName( 'QUANTASVEZES5' ).AsInteger > 0 THEN
      BEGIN
      //arredondamento
        if qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString = 'D' THEN
           vrArredondado := RoundTo( ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO5' ).AsFloat / 100 ) ) / qryCPG.FieldByName( 'QUANTASVEZES5' ).AsInteger ), 0 )
        ELSE if qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString = 'C' THEN
           vrArredondado := RoundTo( ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO5' ).AsFloat / 100 ) ) / qryCPG.FieldByName( 'QUANTASVEZES5' ).AsInteger ), -2 )
        ELSE
           vrArredondado := 0;
        //arredondamento

        IF vrArredondado = 0 THEN
           vrParcela  := ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO5' ).AsFloat / 100 ) ) / qryCPG.FieldByName( 'QUANTASVEZES5' ).AsInteger )
        ELSE
           vrParcela  := ( ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO5' ).AsFloat / 100 ) ) - vrArredondado ) / ( qryCPG.FieldByName( 'QUANTASVEZES5' ).AsInteger -1 ) );
        //quantia de parcelas 1
        FOR I := 0 to qryCPG.FieldByName( 'QUANTASVEZES5' ).AsInteger -1 do
        begin

          if ( ( qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString <> 'N' ) and ( qryCPG.FieldByName( 'ARREDPRIMOUULT' ).AsString = 'P' ) and
               ( I = 0 ) ) then
               vrLancamento := vrArredondado
          else
          if ( ( qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString <> 'N' ) and ( qryCPG.FieldByName( 'ARREDPRIMOUULT' ).AsString = 'P' ) and
               ( I = qryCPG.FieldByName( 'QUANTASVEZES5' ).AsInteger -1 ) ) then
               vrLancamento := vrArredondado
          else
               vrLancamento := vrParcela;

          dia := StrToInt( FormatDateTime( 'DD' , dataBase ) );
          mes := StrToInt( FormatDateTime( 'MM' , dataBase ) );
          ano := StrToInt( FormatDateTime( 'YYYY' , dataBase ) );

          if mes = 12 then
            ano := ano + 1;
          //verifica tipo1  quinzena, ano, mes, dezena
          case qryCPG.FieldByName( 'TIPO5' ).AsInteger OF
          1: diasAdd := 7 - DayOfWeek( dataBase );
          2: diasAdd :=  StrToDate( '01/' + IntToStr( mes + 1 ) +  '/' + IntToStr( ano ) ) - dataBase ;
          3: begin
             if ( dia >= 1 ) and ( dia <= 15 ) then
             begin
                if mes = 12 THEN
                  diasAdd :=  StrToDate( '15/' + IntToStr( mes ) +  '/' + IntToStr( ano - 1 ) ) - dataBase
                else
                  diasAdd :=  StrToDate( '15/' + IntToStr( mes ) +  '/' + IntToStr( ano ) ) - dataBase ;
             end
             else
             begin
               if mes = 12 then
                diasAdd :=  StrToDate( '01/' + IntToStr( 1 ) +  '/' + IntToStr( ano ) ) - dataBase
               else
                diasAdd :=  StrToDate( '01/' + IntToStr( mes + 1 ) +  '/' + IntToStr( ano ) ) - dataBase ;
             end;

          end;
          4: begin
             if ( dia >= 1 ) and ( dia <= 10 ) then
             begin
                if mes = 12 THEN
                  diasAdd :=  StrToDate( '11/' + IntToStr( mes ) +  '/' + IntToStr( ano - 1 ) ) - dataBase
                else
                  diasAdd :=  StrToDate( '11/' + IntToStr( mes ) +  '/' + IntToStr( ano ) ) - dataBase ;
             end
             else
             if ( dia >= 11 ) and ( dia <= 20 ) then
             begin
                if mes = 12 THEN
                  diasAdd :=  StrToDate( '21/' + IntToStr( mes ) +  '/' + IntToStr( ano - 1 ) ) - dataBase
                else
                  diasAdd :=  StrToDate( '21/' + IntToStr( mes ) +  '/' + IntToStr( ano ) ) - dataBase ;
             end
             else
             begin
               if mes = 12 then
                diasAdd :=  StrToDate( '01/' + IntToStr( 1 ) +  '/' + IntToStr( ano ) ) - dataBase
               else
                diasAdd :=  StrToDate( '01/' + IntToStr( mes + 1 ) +  '/' + IntToStr( ano ) ) - dataBase ;
             end;

          end;
          5: begin
            if mes = 12 then
               diasAdd := StrToDate( '01/01/' + IntToStr( ano ) ) - dataBase
            else
               diasAdd := StrToDate( '01/01/' + IntToStr( ano +1 ) ) - dataBase;
          end;
          end;
          //tipo1
          //C - corridos U - úteis F - fixo P - Fixos com Prazo
          //acerta vencimentos
          if ( qryCPG.FieldByName( 'CONTAGEMDIAS5' ).AsString = 'C' ) then
          begin
            if I = 0 then
              dataVencimento := RetornaDataVencimentoUnico( database, qryCPG.FieldByName( 'CODCPG' ).AsString)
//               dataVencimento := ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO5' ).AsInteger )
            ELSE
               dataVencimento := ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO5' ).AsInteger ) + ( qryCPG.FieldByName( 'PERIODOEMDIAS5' ).AsInteger * ( I ) ) );

          end
          else
          if ( qryCPG.FieldByName( 'CONTAGEMDIAS5' ).AsString = 'U' ) then
          begin
            if I = 0 then
            begin
//               dataVencimento := ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO5' ).AsInteger );
               dataVencimento := RetornaDataVencimentoUnico( database, qryCPG.FieldByName( 'CODCPG' ).AsString);
               diasnuteis := Dias_N_Uteis( dataBase, dataVencimento );
               dataVencimento := dataVencimento + diasnuteis;
            end
            ELSE
            begin
               dataVencimento := ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO5' ).AsInteger ) + ( qryCPG.FieldByName( 'PERIODOEMDIAS5' ).AsInteger * ( I ) ) );
               diasnuteis := Dias_N_Uteis( dataBase, dataVencimento );
               dataVencimento := dataVencimento + diasnuteis;
            end;
          end
          else
          if ( qryCPG.FieldByName( 'CONTAGEMDIAS5' ).AsString = 'F' ) then
          begin
            qryCPGDF.Close;
            qryCPGDF.SQL.Clear;
            qryCPGDF.SQL.Add( ' SELECT DIA FROM TCPG WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
            qryCPGDF.SQL.Add( ' AND CODCPG = ' +  QuotedStr( qryCPG.FieldByName( 'CODCPG' ).AsString ) );
            qryCPGDF.Open;

            if I = 0 then
              dataVencimento := RetornaDataVencimentoUnico( database, qryCPG.FieldByName( 'CODCPG' ).AsString)
//               dataVencimento := StrToDate( qryCPGDF.FieldByName( 'DIA' ).AsString + '/' + FormatDateTime( 'MM/YYYY' , TRUNC( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO5' ).AsInteger ) ) ) )
            ELSE
               dataVencimento := StrToDate( qryCPGDF.FieldByName( 'DIA' ).AsString + '/' + FormatDateTime( 'MM/YYYY' , TRUNC( ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO5' ).AsInteger ) + ( qryCPG.FieldByName( 'PERIODOEMDIAS5' ).AsInteger * ( I ) ) ) ) ) );
          end
          else
          if ( qryCPG.FieldByName( 'CONTAGEMDIAS5' ).AsString = 'P' ) then
          begin
            if I = 0 then
              dataVencimento := RetornaDataVencimentoUnico( database, qryCPG.FieldByName( 'CODCPG' ).AsString)
//               dataVencimento := ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO5' ).AsInteger )
            ELSE
               dataVencimento := ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO5' ).AsInteger ) + ( qryCPG.FieldByName( 'PERIODOEMDIAS5' ).AsInteger * ( I ) ) );
          end;

          //CONTAGEMDIAS


          if ( qryCPG.FieldByName( 'DIASVENCSEMANA' ).AsInteger > 0 ) then
          BEGIN
            dataVencimento := RetornaDataVencimentoUnico( database, qryCPG.FieldByName( 'CODCPG' ).AsString);

(*            while not diacorreto do
            begin
              diaSemana := DayOfWeek( dataVencimento );

              if diaSemana = qryCPG.FieldByName( 'DIASVENCSEMANA' ).AsInteger then
                 diacorreto := true
              else
                 dataVencimento := dataVencimento + 1;
            end;
*)
          END;
          //vencimentos

          if NotaFiscal then
          begin
            idlan := valorAutomatico( 'IDLAN', 'F' );

            InsertMov('FLAN', 'CODCOLIGADA;CODFILIAL;IDLAN;NUMERODOCUMENTO;NFOUDUP;CLASSIFICACAO;PAGREC;STATUSLAN;CODCCUSTO;HISTORICO;DATACRIACAO;' +
                              'DATAVENCIMENTO;DATAEMISSAO;DATAPREVBAIXA;VALORORIGINAL;VALORBASEIRRF;CODCOLCFO;CODCFO;CODCOLCXA;CODCXA;' +
                              'CODTDO;SERIEDOCUMENTO;TIPOCONTABILLAN;CODMOEVALORORIGINAL;LIBAUTORIZADA;' +
                              'STATUSEXPORTACAO;STATUSEXTRATO;CNABACEITE;CNABSTATUS;REEMBOLSAVEL;USUARIO;BAIXAAUTORIZADA;TEMCHEQUEPARCIAL;' +
                              'NUMBLOQUEIOS;USUARIOCRIACAO;DATAALTERACAO;ALTERACAOBLOQUEADA;PERCENTBASEINSS;PERCBASEINSSEMPREGADO;' +
                              'IMPOSTOEDITADO;REUTILIZACAO;INSSEMOUTRAEMPRESA;VALORSERVICO;TAXASVENDOR;JUROSVENDOR;IDMOV;CODAPLICACAO;CODTB1FLX',
                              VarArrayOf( [ fMain.Empresa, qryMov.FieldByName( 'CODFILIAL' ).AsInteger , idlan, qryMov.FieldByName( 'NUMEROMOV' ).AsString+'-5',
                                            0, 0, 1, 0, qryMov.FieldByName( 'CODCCUSTO' ).AsString,
                                            'Parcela no. 5', FormatDateTime('MM/DD/YYYY', trunc(now)),
                                            FormatDateTime('MM/DD/YYYY', RetornaDataComDiaFixo(trunc(dataVencimento), qryMov.FieldByName( 'CODCPG' ).AsString, 5) ) , //  FormatDateTime('MM/DD/YYYY', TRUNC( dataVencimento )  ),
                                            FormatDateTime('MM/DD/YYYY', trunc(qryMov.FieldByName( 'DATAEMISSAO' ).AsDateTime)),
                                            FormatDateTime('MM/DD/YYYY', RetornaDataComDiaFixo(trunc(dataVencimento), qryMov.FieldByName( 'CODCPG' ).AsString, 5) ) , //  FormatDateTime('MM/DD/YYYY', TRUNC( dataVencimento )  ),
                                            StringReplace(StringReplace(FloatToStr(vrLancamento), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                            StringReplace(StringReplace(FloatToStr(vrLancamento), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                            qryMov.FieldByName( 'CODCOLCFO' ).AsInteger, qryMov.FieldByName( 'CODCFO' ).AsString,
                                            qryTMV.FieldByName( 'CODCOLCXA' ).AsInteger, qryTMV.FieldByName( 'CODCXALAN' ).AsString,
                                            qryTMV.FieldByName( 'CODTDOLANDUP' ).AsString, '@@@', 2, 'R$', 0, 0, 0, 0, 0, 0, fMain.Usuario,
                                            1, 0, 0, fMain.Usuario, FormatDateTime('MM/DD/YYYY', trunc(now)), 0, 100, 100, 0, 0, 0,
                                            0, 0, 0, idmov, 'T', varCODTB1FLX
                                           ] ) );

            InsertMov('FLANCOMPL', 'CODCOLIGADA;IDLAN',
                                   VarArrayOf( [ fMain.Empresa, idLan ] ) );

            InsertMov('TMOVLAN', 'CODCOLIGADA;IDLAN;IDMOV',
                                 VarArrayOf( [ fMain.Empresa, idLan, idmov ] ) );
          end
          else
          begin
            idlan := valorAutomatico( 'IDLAN', 'Z' );

            InsertMov('CRMLANCAMENTO', 'CODCOLIGADA;CODFILIAL;IDLAN;NUMERODOCUMENTO;NFOUDUP;CLASSIFICACAO;PAGREC;STATUSLAN;CODCCUSTO;HISTORICO;DATACRIACAO;' +
                              'DATAVENCIMENTO;DATAEMISSAO;DATAPREVBAIXA;VALORORIGINAL;VALORBASEIRRF;CODCOLCFO;CODCFO;CODCOLCXA;CODCXA;' +
                              'CODTDO;SERIEDOCUMENTO;TIPOCONTABILLAN;CODMOEVALORORIGINAL;LIBAUTORIZADA;' +
                              'STATUSEXPORTACAO;STATUSEXTRATO;CNABACEITE;CNABSTATUS;REEMBOLSAVEL;USUARIO;BAIXAAUTORIZADA;TEMCHEQUEPARCIAL;' +
                              'NUMBLOQUEIOS;USUARIOCRIACAO;DATAALTERACAO;ALTERACAOBLOQUEADA;PERCENTBASEINSS;PERCBASEINSSEMPREGADO;' +
                              'IMPOSTOEDITADO;REUTILIZACAO;INSSEMOUTRAEMPRESA;VALORSERVICO;TAXASVENDOR;JUROSVENDOR;IDMOV',
                              VarArrayOf( [ fMain.Empresa, qryMov.FieldByName( 'CODFILIAL' ).AsInteger , idlan, qryMov.FieldByName( 'NUMEROMOV' ).AsString+'-5',
                                            0, 0, 1, 0, qryMov.FieldByName( 'CODCCUSTO' ).AsString,
                                            'Parcela no. 5', FormatDateTime('MM/DD/YYYY', trunc(now)),
                                            FormatDateTime('MM/DD/YYYY', RetornaDataComDiaFixo(trunc(dataVencimento), qryMov.FieldByName( 'CODCPG' ).AsString, 5) ) , //  FormatDateTime('MM/DD/YYYY', TRUNC( dataVencimento )  ),
                                            FormatDateTime('MM/DD/YYYY', trunc(qryMov.FieldByName( 'DATAEMISSAO' ).AsDateTime)),
                                            FormatDateTime('MM/DD/YYYY', RetornaDataComDiaFixo(trunc(dataVencimento), qryMov.FieldByName( 'CODCPG' ).AsString, 5) ) , //  FormatDateTime('MM/DD/YYYY', TRUNC( dataVencimento )  ),
                                            StringReplace(StringReplace(FloatToStr(vrLancamento), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                            StringReplace(StringReplace(FloatToStr(vrLancamento), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                            qryMov.FieldByName( 'CODCOLCFO' ).AsInteger, qryMov.FieldByName( 'CODCFO' ).AsString,
                                            qryTMV.FieldByName( 'CODCOLCXA' ).AsInteger, qryTMV.FieldByName( 'CODCXALAN' ).AsString,
                                            qryTMV.FieldByName( 'CODTDOLANDUP' ).AsString, '@@@', 2, 'R$', 0, 0, 0, 0, 0, 0, fMain.Usuario,
                                            1, 0, 0, fMain.Usuario, FormatDateTime('MM/DD/YYYY', trunc(now)), 0, 100, 100, 0, 0, 0,
                                            0, 0, 0, idmov
                                           ] ) );
          end;
        end;
      END;
    END;
    //PAGAMENTO5
  END;

  qryMov.Close;
  qryMov.Free;

  qryCPG.Close;
  qryCPG.Free;

  qryCPGDF.Close;
  qryCPGDF.Free;

  qryTMV.Close;
  qryTMV.Free;

  qConsultaPar.Close;
  qConsultaPar.Free
end;

function PegaCodidoTransportadora(Codigo: String): String;
var qAuxiliar, qTransportadora : TQuery;
begin
  try
    qTransportadora := TQuery.Create(nil);
    qTransportadora.DatabaseName := dmEmbracal.dbIB.DatabaseName;

    qAuxiliar := TQuery.Create(nil);
    qAuxiliar.DatabaseName := DM.CRM.DatabaseName;

    with DM do
    begin
      Result := '0';

      if (Codigo = '000026') or (Codigo = '') then
        Result := '414'
      else
      begin
        qAuxiliar.Close;
        qAuxiliar.SQL.Clear;
//        qAuxiliar.SQL.Add(' SELECT CGC FROM TTRA WHERE CODTRA = ' + QuotedStr(Codigo) + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
        qAuxiliar.SQL.Add(' SELECT DISTINCT A.CGC FROM TTRA A, CRMTRANSPORTADORA B ' +
                          ' WHERE A.CODCOLIGADA = B.CODCOLIGADA AND A.CODTRA = B.CODTRA ' +
                          '   AND B.CODTRANSPORTADORA = ' + QuotedStr(Codigo) + ' AND B.CODCOLIGADA = ' + IntToStr(fMain.Empresa));
        qAuxiliar.Open;

        if not qAuxiliar.IsEmpty then
        begin
          qTransportadora.Close;
          qTransportadora.SQL.Clear;
          qTransportadora.SQL.Add(' SELECT TRANCOD FROM TRANSPORTADOR WHERE TRANCNPJ = ' + QuotedStr(qAuxiliar.FieldByName('CGC').AsString));
          qTransportadora.Open;

          if not qTransportadora.IsEmpty then
            Result := qTransportadora.FieldByName('TRANCOD').AsString
          else
            Result := '0';
        end
        else
          Result := '0';
      end;
    end;

    qTransportadora.Free;
    qAuxiliar.Free;
  except
    qTransportadora.Free;
    qAuxiliar.Free;
    Result := '0';
  end;
end;

function enviabasefora( usuario: string; dataenvio: TDatetime ):String;
var ArquivoNome: String;
    Crip: TLbBlowfish;
    SearchRec  : TSearchRec;
    intControl, i, j, qtdArquivos : integer;

  procedure SincronizaArquivo(Arquivo: String);
  var i, nLin, x : Integer;
      cLin, cCorpoEmail,auxtexto, arquivoTxt, exec, ArquivoNome : String;
      nErros,nErrosGraves : Integer;
      SQL, Aux : String;
  begin
    if Pos('xml2', Arquivo) <> 0 then
    begin
      if Pos('CRMPESAGEM', Arquivo) <> 0 then
      begin
        with dmSeguranca do
        begin
          RenameFile(ExtractFilePath(Application.ExeName) + 'FTP\' + Arquivo, ExtractFilePath(Application.ExeName) + 'FTP\' + PChar(Copy(Arquivo, 1, Length(Arquivo) - 1)));

          Sleep(1000);

          Application.ProcessMessages;

          cdsCRMPESAGEM.Close;
          cdsCRMPESAGEM.LoadFromFile(ExtractFilePath(Application.ExeName) + 'FTP\' + PChar(Copy(Arquivo, 1, Length(Arquivo) - 1)));

          while not cdsCRMPESAGEM.Eof do
          begin
            qAux.Close;
            qAux.SQL.Clear;
            qAux.SQL.Add(' DELETE FROM CRMPESAGEM WHERE CODCOLIGADA = ' + cdsCRMPESAGEM.FieldByName('CODCOLIGADA').AsString + ' AND IDPESAGEM = ' + cdsCRMPESAGEM.FieldByName('IDPESAGEM').AsString);
            qAux.ExecSQL;

            cdsCRMPESAGEM.Next;
          end;

          DeleteFile(PChar(ExtractFilePath(Application.ExeName) + 'FTP\' + PChar(Copy(Arquivo, 1, Length(Arquivo) - 1))));
        end;
      end;
    end
    else
    begin
      try
        fMain.mExport.Lines.LoadFromFile( ExtractFilePath(Application.ExeName) + 'FTP\' + Arquivo );
    //    fMain.mExport.Text := Crip.DecryptString( fMain.mExport.Text );

        SQL := '';
        Aux := '';

        for i := 0 to Pred(fMain.mExport.Lines.Count) do
        begin
          Aux := fMain.mExport.Lines[i];
          Application.ProcessMessages;

          if Trim(Aux) <> '*GO*' then
            SQL := SQL + Aux
          else
          begin
            if Trim(SQL) <> '' then
            begin
              fMain.qExec.Close;
              fMain.qExec.SQL.Clear;
              fMain.qExec.SQL.Add( SQL );

              try
                fMain.qExec.ExecSQL;
              except on e: exception do
    //            ShowMessage(e.message);
              end;
            end;

            SQL := '';
            Aux := '';
          end;
        end;

        MoveFile(PChar(ExtractFilePath(Application.ExeName) + 'FTP\' + Arquivo), PChar(ExtractFilePath(Application.ExeName) + 'FTP\Sincronizados\' + Arquivo));
      except
      end;
    end;
  end;
begin
  DM.qParTotal.Close;
  DM.qParTotal.Params[0].Value := fMain.Empresa;
  DM.qParTotal.Open;

  Crip := TLbBlowfish.Create(nil);
  Crip.GenerateKey( 'crm sistemas' );

  if DM.qParTotal.FieldByName('ENVIAARQUIVOSFTP').AsString = 'S' then
  begin
    receberArquivo('flr');
    receberArquivo('xml2');
  end;

  intControl := FindFirst( ExtractFilePath(Application.ExeName) + 'FTP\*.flr', faAnyFile, SearchRec );

  fMain.ListaFTP.Items.Clear;

  if intControl = 0 then
  begin
    while (intControl = 0) do
    begin
      fMain.ListaFTP.Items.Add( SearchRec.Name );

      intControl := FindNext( SearchRec );
    end;
  end;

  { ************ XML ******************** }
  intControl := FindFirst( ExtractFilePath(Application.ExeName) + 'FTP\*.xml2', faAnyFile, SearchRec );

  if intControl = 0 then
  begin
    while (intControl = 0) do
    begin
      fMain.ListaFTP.Items.Add( SearchRec.Name );

      intControl := FindNext( SearchRec );
    end;
  end;
  { *************** XML **************** }


  fMain.pnlProgresso.Visible := True;

  fMain.lbEtapa.Caption := 'Sincronizando arquivos . . .';

  fMain.pbSeguranca.Position := 0;
  fMain.pbSeguranca.Max := fMain.ListaFTP.Items.Count;

  for j := 0 to Pred(fMain.ListaFTP.Items.Count) do
  begin
    fMain.lbEtapa.Caption := 'Sincronizando ' + IntToStr(j + 1) + ' de ' + IntToStr(fMain.ListaFTP.Items.Count) + ' arquivo(s)';
    fMain.pbSeguranca.Position := fMain.pbSeguranca.Position + 1;
    Application.ProcessMessages;

    if TamanhoArquivo(ExtractFilePath(Application.ExeName) + 'FTP\' + fMain.ListaFTP.Items.Strings[j]) > 0 then
      SincronizaArquivo(fMain.ListaFTP.Items.Strings[j])
    else
      try
        DeleteFile(PChar(ExtractFilePath(Application.ExeName) + 'FTP\' + PChar(fMain.ListaFTP.Items.Strings[j])));
      except
      end;
  end;

  GeraArquivosSeguranca;

  try
    with fMain do
    begin
      if DM.qParTotal.FieldByName('ENVIAARQUIVOSFTP').AsString = 'S' then
      begin
        qtdArquivos := 0;

        intControl := FindFirst( ExtractFilePath(Application.ExeName) + '*.fls', faAnyFile, SearchRec );

        fMain.ListaFTP.Items.Clear;

        if intControl = 0 then
        begin
          while (intControl = 0) do
          begin
            fMain.ListaFTP.Items.Add( SearchRec.Name );
            Inc(qtdArquivos);

            intControl := FindNext( SearchRec );
          end;
        end;

        { ***************** XML ******************** }
        intControl := FindFirst( ExtractFilePath(Application.ExeName) + '*.XML', faAnyFile, SearchRec );

        if intControl = 0 then
        begin
          while (intControl = 0) do
          begin
            fMain.ListaFTP.Items.Add( SearchRec.Name );
            Inc(qtdArquivos);

            intControl := FindNext( SearchRec );
          end;
        end;
        { ***************** XML ******************** }

        fMain.pbSeguranca.Position := 0;
        fMain.pbSeguranca.Max := fMain.ListaFTP.Items.Count;

        for i := 0 to Pred(fMain.ListaFTP.Items.Count) do
        begin
          lbEtapa.Caption := 'Enviando ' + IntToStr(i + 1) + ' de ' + IntToStr(qtdArquivos) + ' arquivo(s)';
          fMain.pbSeguranca.Position := fMain.pbSeguranca.Position + 1;
          Application.ProcessMessages;

          if (Pos('FILIAL', fMain.ListaFTP.Items.Strings[i]) = 0) and (Pos('MATRIZ', fMain.ListaFTP.Items.Strings[i]) = 0) then 
            EnviaArquivo( ExtractFilePath( Application.ExeName ) + fMain.ListaFTP.Items.Strings[i], fMain.ListaFTP.Items.Strings[i] );
        end;

        if envia = 1 then
          EnviaArquivo( ExtractFilePath( Application.ExeName ) + 'FILIAL.fls', 'FILIAL.fls', false )
        else if recebe = 1 then
          EnviaArquivo( ExtractFilePath( Application.ExeName ) + 'MATRIZ.flr', 'MATRIZ.flr', false );

        fMain.pnlProgresso.Visible := false;
      end;

      if fMain.FTPEmb.Connected then
        fMain.FTPEmb.Disconnect;
    end;
  except on e: exception do
    begin
      fMain.mExport.Lines.SaveToFile( ExtractFilePath( Application.ExeName ) + usuario + FormatDateTime( 'ddmmyyyyhhmmss', Now ) + 'Erro.Log' );
      Sleep(1000);

      fMain.pnlProgresso.Visible := false;
    end;
  end;
end;

procedure geratxtMovimentos;
var aux: string;
    qConsulta, qConsultaCompl, qConsultaItm, qAuxiliar : TQuery;
    idIntegracao: integer;
    Crip: TLbBlowfish;
begin
  Crip := TLbBlowfish.Create(nil);
  Crip.GenerateKey( 'crm sistemas' );

  qConsulta := TQuery.Create(nil);
  qConsulta.DatabaseName := DM.CRM.DatabaseName;

  qAuxiliar := TQuery.Create(nil);
  qAuxiliar.DatabaseName := DM.CRM.DatabaseName;

  qConsultaCompl := TQuery.Create(nil);
  qConsultaCompl.DatabaseName := DM.CRM.DatabaseName;

  qConsultaItm := TQuery.Create(nil);
  qConsultaItm.DatabaseName := DM.CRM.DatabaseName;

  qConsulta.Close;
  qConsulta.SQL.Clear;
  qConsulta.SQL.Add( ' SELECT    A.CODCOLIGADA, ' +
                                'A.IDMOV, ' +
                                'A.IDINTEGRACAO, ' +
                                'A.STATUS, ' +
                                'A.CODFILIAL, ' +
                                'A.CODLOC, ' +
                                'A.CODLOCENTREGA, ' +
                                'A.CODLOCDESTINO, ' +
                                'A.CODCFO, ' +
                                'A.CODCFONATUREZA, ' +
                                'A.NUMEROMOV, ' +
                                'A.SERIE, ' +
                                'A.CODTMV, ' +
                                'A.TIPO, ' +
                                'A.MOVIMPRESSO, ' +
                                'A.DOCIMPRESSO, ' +
                                'A.FATIMPRESSA, ' +
                                'A.DATAEMISSAO, ' +
                                'A.DATASAIDA, ' +
                                'A.DATAEXTRA1, ' +
                                'A.DATAEXTRA2, ' +
                                'A.CODRPR, ' +
                                'A.COMISSAOREPRES, ' +
                                'A.NORDEM, ' +
                                'A.CODCPG, ' +
                                'A.NUMEROTRIBUTOS, ' +
                                'CAST(A.VALORBRUTO AS NUMERIC(15,2)) VALORBRUTO, ' +
                                'CAST(A.VALORLIQUIDO AS NUMERIC(15,2)) VALORLIQUIDO, ' +
                                'CAST(A.VALOROUTROS AS NUMERIC(15,2)) VALOROUTROS, ' +
                                'A.OBSERVACAO, ' +
                                'A.PERCENTUALFRETE, ' +
                                'CAST(A.VALORFRETE AS NUMERIC(15,2)) VALORFRETE, ' +
                                'A.PERCENTUALSEGURO, ' +
                                'CAST(A.VALORSEGURO AS NUMERIC(15,2)) VALORSEGURO, ' +
                                'A.PERCENTUALDESC, ' +
                                'CAST(A.VALORDESC AS NUMERIC(15,2)) VALORDESC, ' +
                                'A.PERCENTUALDESP, ' +
                                'CAST(A.VALORDESP AS NUMERIC(15,2)) VALORDESP, ' +
                                'A.PERCENTUALEXTRA1, ' +
                                'CAST(A.VALOREXTRA1 AS NUMERIC(15,2)) VALOREXTRA1, ' +
                                'A.PERCENTUALEXTRA2, ' +
                                'CAST(A.VALOREXTRA2 AS NUMERIC(15,2)) VALOREXTRA2, ' +
                                'A.PERCCOMISSAO, ' +
                                'A.CODMEN, ' +
                                'A.CODMEN2, ' +
                                'A.VIADETRANSPORTE, ' +
                                'A.PLACA, ' +
                                'A.CODETDPLACA, ' +
                                'CAST(A.PESOLIQUIDO AS NUMERIC(15,2)) PESOLIQUIDO, ' +
                                'CAST(A.PESOBRUTO AS NUMERIC(15,2)) PESOBRUTO, ' +
                                'A.MARCA, ' +
                                'A.NUMERO, ' +
                                'CAST(A.QUANTIDADE AS NUMERIC(15,2)) QUANTIDADE, ' +
                                'A.ESPECIE, ' +
                                'A.CODTB1FAT, ' +
                                'A.CODTB2FAT, ' +
                                'A.CODTB3FAT, ' +
                                'A.CODTB4FAT, ' +
                                'A.CODTB5FAT, ' +
                                'A.CODTB1FLX, ' +
                                'A.CODTB2FLX, ' +
                                'A.CODTB3FLX, ' +
                                'A.CODTB4FLX, ' +
                                'A.CODTB5FLX, ' +
                                'A.IDMOVRELAC, ' +
                                'A.IDMOVLCTFLUXUS, ' +
                                'A.IDMOVPEDDESDOBRADO, ' +
                                'A.CODMOEVALORLIQUIDO, ' +
                                'A.DATABASEMOV, ' +
                                'A.DATAMOVIMENTO, ' +
                                'A.NUMEROLCTGERADO, ' +
                                'A.GEROUFATURA, ' +
                                'A.NUMEROLCTABERTO, ' +
                                'A.FLAGEXPORTACAO, ' +
                                'A.EMITEBOLETA, ' +
                                'A.CODMENDESCONTO, ' +
                                'A.CODMENDESPESA, ' +
                                'A.CODMENFRETE, ' +
                                'A.FRETECIFOUFOB, ' +
                                'A.USADESPFINANC, ' +
                                'A.FLAGEXPORFISC, ' +
                                'A.FLAGEXPORFAZENDA, ' +
                                'CAST(A.VALORADIANTAMENTO AS NUMERIC(15,2)) VALORADIANTAMENTO, ' +
                                'A.CODTRA, ' +
                                'A.CODTRA2, ' +
                                'A.STATUSLIBERACAO, ' +
                                'A.CODCFOAUX, ' +
                                'A.IDLOT, ' +
                                'A.ITENSAGRUPADOS, ' +
                                'A.FLAGIMPRESSAOFAT, ' +
                                'A.DATACANCELAMENTOMOV, ' +
                                'CAST(A.VALORRECEBIDO AS NUMERIC(15,2)) VALORRECEBIDO, ' +
                                'A.SEGUNDONUMERO, ' +
                                'A.CODCCUSTO, ' +
                                'A.CODCXA, ' +
                                'A.CODVEN1, ' +
                                'A.CODVEN2, ' +
                                'A.CODVEN3, ' +
                                'A.CODVEN4, ' +
                                'A.PERCCOMISSAOVEN2, ' +
                                'A.CODCOLCFO, ' +
                                'A.CODCOLCFONATUREZA, ' +
                                'A.CODUSUARIO, ' +
                                'A.CODFILIALENTREGA, ' +
                                'A.CODFILIALDESTINO, ' +
                                'A.FLAGAGRUPADOFLUXUS, ' +
                                'A.CODCOLCXA, ' +
                                'A.GERADOPORLOTE, ' +
                                'A.CODDEPARTAMENTO, ' +
                                'A.CODCCUSTODESTINO, ' +
                                'A.CODEVENTO, ' +
                                'A.STATUSEXPORTCONT, ' +
                                'A.CODLOTE, ' +
                                'A.STATUSCHEQUE, ' +
                                'A.DATAENTREGA, ' +
                                'A.DATAPROGRAMACAO, ' +
                                'A.IDNAT, ' +
                                'A.IDNAT2, ' +
                                'A.CAMPOLIVRE1, ' +
                                'A.CAMPOLIVRE2, ' +
                                'A.CAMPOLIVRE3, ' +
                                'A.GEROUCONTATRABALHO, ' +
                                'A.GERADOPORCONTATRABALHO, ' +
                                'A.HORULTIMAALTERACAO, ' +
                                'A.CODLAF, ' +
                                'A.DATAFECHAMENTO, ' +
                                'A.NSEQDATAFECHAMENTO, ' +
                                'A.NUMERORECIBO, ' +
                                'A.IDLOTEPROCESSO, ' +
                                'A.IDOBJOF, ' +
                                'A.CODAGENDAMENTO, ' +
                                'A.CHAPARESP, ' +
                                'A.IDLOTEPROCESSOREFAT, ' +
                                'A.INDUSOOBJ, ' +
                                'A.SUBSERIE, ' +
                                'A.STSCOMPRAS, ' +
                                'A.CODLOCEXP, ' +
                                'A.IDCLASSMOV, ' +
                                'A.CODENTREGA, ' +
                                'A.CODFAIXAENTREGA, ' +
                                'A.DTHENTREGA, ' +
                                'A.CONTABILIZADOPORTOTAL, ' +
                                'A.CODLAFE, ' +
                                'A.IDPRJ, ' +
                                'A.NUMEROCUPOM, ' +
                                'A.NUMEROCAIXA, ' +
                                'A.FLAGEFEITOSALDO, ' +
                                'A.INTEGRADOBONUM, ' +
                                'A.CODMOELANCAMENTO, ' +
                                'A.NAONUMERADO, ' +
                                'A.FLAGPROCESSADO, ' +
                                'A.ABATIMENTOICMS, ' +
                                'A.TIPOCONSUMO, ' +
                                'A.HORARIOEMISSAO, ' +
                                'A.DATARETORNO, ' +
                                'A.USUARIOCRIACAO, ' +
                                'A.DATACRIACAO, ' +
                                'A.IDCONTATOENTREGA, ' +
                                'A.IDCONTATOCOBRANCA, ' +
                                'A.STATUSSEPARACAO, ' +
                                'A.STSEMAIL, ' +
                                'CAST(A.VALORFRETECTRC AS NUMERIC(15,2)) VALORFRETECTRC, ' +
                                'A.PONTOVENDA, ' +
                                'A.PRAZOENTREGA, ' +
                                'A.VALORBRUTOINTERNO, ' +
                                'A.IDAIDF, ' +
                                'A.IDSALDOESTOQUE, ' +
                                'A.VINCULADOESTOQUEFL, ' +
                                'A.IDREDUCAOZ, ' +
                                'A.HORASAIDA, ' +
                                'A.CODMUNSERVICO, ' +
                                'A.CODETDMUNSERV, ' +
                                'A.APROPRIADO, ' +
                                'A.CODIGOSERVICO, ' +
                                'A.DATADEDUCAO, ' +
                                'A.CODDIARIO, ' +
                                'A.SEQDIARIO, ' +
                                'A.SEQDIARIOESTORNO, ' +
                                'A.INSSEMOUTRAEMPRESA, ' +
                                'A.IDMOVCTRC, ' +
                                'A.DATAPROGRAMACAOANT, ' +
                                'A.CODTDO, ' +
                                'CAST(A.VALORDESCCONDICIONAL AS NUMERIC(15,2)) VALORDESCCONDICIONAL, ' +
                                'CAST(A.VALORDESPCONDICIONAL AS NUMERIC(15,2)) VALORDESPCONDICIONAL, ' +
                                'A.CODIGOIRRF, ' +
                                'A.DEDUCAOIRRF, ' +
                                'A.PERCENTBASEINSS, ' +
                                'A.PERCBASEINSSEMPREGADO, ' +
                                'A.CONTORCAMENTOANTIGO, ' +
                                'A.CODDEPTODESTINO, ' +
                                'A.DATACONTABILIZACAO, ' +
                                'A.CODVIATRANSPORTE, ' +
                                'CAST(A.VALORSERVICO AS NUMERIC(15,2)) VALORSERVICO, ' +
                                'A.SEQUENCIALESTOQUE, ' +
                                'A.DISTANCIA, ' +
                                'A.UNCALCULO, ' +
                                'A.FORMACALCULO, ' +
                                'A.INTEGRAAPLICACAO, ' +
                                'A.CLASSECONSUMO, ' +
                                'A.TIPOASSINANTE, ' +
                                'A.FASE, ' +
                                'A.TIPOUTILIZACAO, ' +
                                'A.GRUPOTENSAO, ' +
                                'A.DATALANCAMENTO, ' +
                                'A.EXTENPORANEO, ' +
                                'A.RECIBONFESTATUS, ' +
                                'A.RECIBONFETIPO, ' +
                                'A.RECIBONFENUMERO, ' +
                                'A.RECIBONFESITUACAO, ' +
                                'A.IDMOVCFO, ' +
                                'A.OCAUTONOMO, ' +
                                'CAST(A.VALORMERCADORIAS AS NUMERIC(15,2)) VALORMERCADORIAS, ' +
                                'A.NATUREZAVOLUMES, ' +
                                'A.VOLUMES, ' +
                                'A.CRO, ' +
                                'A.USARATEIOVALORFIN, ' +
                                'A.RECIBONFESERIE, ' +
                                'A.CODCOLCFOORIGEM, ' +
                                'A.CODCFOORIGEM, ' +
                                'CAST(A.VALORCTRCARATEAR AS NUMERIC(15,2)) VALORCTRCARATEAR, ' +
                                'A.CODCOLCFOAUX, ' +
                                'CAST(A.VRBASEINSSOUTRAEMPRESA AS NUMERIC(15,2)) VRBASEINSSOUTRAEMPRESA, ' +
                                'A.IDCEICFO, ' +
                                'A.CHAVEACESSONFE, ' +
                                'CAST(A.VLRSECCAT AS NUMERIC(15,2)) VLRSECCAT, ' +
                                'CAST(A.VLRDESPACHO AS NUMERIC(15,2)) VLRDESPACHO, ' +
                                'CAST(A.VLRPEDAGIO AS NUMERIC(15,2)) VLRPEDAGIO, ' +
                                'CAST(A.VLRFRETEOUTROS AS NUMERIC(15,2)) VLRFRETEOUTROS, ' +
                                'A.ABATIMENTONAOTRIB, ' +
                                'A.RATEIOCCUSTODEPTO, ' +
                                'CAST(A.VALORRATEIOLAN AS NUMERIC(15,2)) VALORRATEIOLAN, ' +
                                'A.CODCOLCFOTRANSFAT, ' +
                                'A.CODCFOTRANSFAT, ' +
                                'A.CODUSUARIOAPROVADESC, ' +
                                'A.STATUSANTERIOR, ' +
                                'CAST(A.VALORBRUTOORIG AS NUMERIC(15,2)) VALORBRUTOORIG, ' +
                                'CAST(A.VALORLIQUIDOORIG AS NUMERIC(15,2)) VALORLIQUIDOORIG, ' +
                                'CAST(A.VALOROUTROSORIG AS NUMERIC(15,2)) VALOROUTROSORIG, ' +
                                'CAST(A.VALORRATEIOLANORIG AS NUMERIC(15,2)) VALORRATEIOLANORIG, ' +
                                'A.DATAPROCESSAMENTO, ' +
                                'A.IDNATFRETE, ' +
                                'A.IDOPERACAO, ' +
                                'A.RECCREATEDBY, ' +
                                'A.RECCREATEDON, ' +
                                'A.RECMODIFIEDBY, ' +
                                'A.RECMODIFIEDON ' +
                                ' FROM TMOV A, TNFEESTADUAL B WHERE A.CODCOLIGADA = B.CODCOLIGADA AND A.IDMOV = B.IDMOV AND A.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qConsulta.SQL.Add( ' AND A.CODTMV IN (''2.2.10'', ''2.2.12'', ''2.2.20'', ''2.2.21'', ''2.2.30'', ''2.2.31'', ''2.2.40'', ''2.2.51'', ''2.2.52'', ''2.2.61'') ');
  qConsulta.SQL.Add( ' AND ((((B.STATUS = ''A'') AND (A.IDMOV NOT IN ( SELECT IDMOV FROM CRMTMOVCENTRALIZADO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) + ' )))) OR (((B.STATUS IN (''A'', ''C'')) AND (A.IDMOV IN ( SELECT IDMOV FROM CRMTMOVCENTRALIZADO WHERE STATUS <> A.STATUS AND STATUS IS NOT NULL AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) + ' ))))) ');
  qConsulta.SQL.Add( ' AND A.DATAEMISSAO >= GETDATE() - 30 ');

 //  qConsulta.SQL.Add( ' AND CODDEPTODESTINO IS NOT NULL ');
//  qConsulta.SQL.SaveToFile('C:\SQL.txt');
  qConsulta.Open;

  fMain.pbSeguranca.Position := 0;

  if qConsulta.RecordCount <> -1 then
   fMain.pbSeguranca.Max := qConsulta.RecordCount
  else
    fMain.pbSeguranca.Max := 0;

  while not qConsulta.Eof do
  begin
    qAuxiliar.Close;
    qAuxiliar.SQL.Clear;
    qAuxiliar.SQL.Add( ' DELETE FROM CRMTMOVCENTRALIZADO WHERE CODCOLIGADA = ' + IntToStr(FMain.Empresa) + ' AND IDMOV = ' + qConsulta.FieldByName( 'IDMOV' ).AsString);
    qAuxiliar.ExecSQL;

    idIntegracao := valorAutomatico( 'IDINTEGRACAO' + IntToStr( qConsulta.FieldByName( 'CODFILIAL' ).AsInteger ), 'Z' );

    aux := '#' + qConsulta.FieldByName( 'STATUS' ).AsString + 
           ' INSERT INTO TMOV ( ' +
                                'CODCOLIGADA, ' +
                                'IDMOV, ' +
                                'IDINTEGRACAO, ' +
                                'STATUS, ' +
                                'CODFILIAL, ' +
                                'CODLOC, ' +
                                'CODLOCENTREGA, ' +
                                'CODLOCDESTINO, ' +
                                'CODCFO, ' +
                                'CODCFONATUREZA, ' +
                                'NUMEROMOV, ' +
                                'SERIE, ' +
                                'CODTMV, ' +
                                'TIPO, ' +
                                'MOVIMPRESSO, ' +
                                'DOCIMPRESSO, ' +
                                'FATIMPRESSA, ' +
                                'DATAEMISSAO, ' +
                                'DATASAIDA, ' +
                                'DATAEXTRA1, ' +
                                'DATAEXTRA2, ' +
                                'CODRPR, ' +
                                'COMISSAOREPRES, ' +
                                'NORDEM, ' +
                                'CODCPG, ' +
                                'NUMEROTRIBUTOS, ' +
                                'VALORBRUTO, ' +
                                'VALORLIQUIDO, ' +
                                'VALOROUTROS, ' +
                                'OBSERVACAO, ' +
                                'PERCENTUALFRETE, ' +
                                'VALORFRETE, ' +
                                'PERCENTUALSEGURO, ' +
                                'VALORSEGURO, ' +
                                'PERCENTUALDESC, ' +
                                'VALORDESC, ' +
                                'PERCENTUALDESP, ' +
                                'VALORDESP, ' +
                                'PERCENTUALEXTRA1, ' +
                                'VALOREXTRA1, ' +
                                'PERCENTUALEXTRA2, ' +
                                'VALOREXTRA2, ' +
                                'PERCCOMISSAO, ' +
                                'CODMEN, ' +
                                'CODMEN2, ' +
                                'VIADETRANSPORTE, ' +
                                'PLACA, ' +
                                'CODETDPLACA, ' +
                                'PESOLIQUIDO, ' +
                                'PESOBRUTO, ' +
                                'MARCA, ' +
                                'NUMERO, ' +
                                'QUANTIDADE, ' +
                                'ESPECIE, ' +
                                'CODTB1FAT, ' +
                                'CODTB2FAT, ' +
                                'CODTB3FAT, ' +
                                'CODTB4FAT, ' +
                                'CODTB5FAT, ' +
                                'CODTB1FLX, ' +
                                'CODTB2FLX, ' +
                                'CODTB3FLX, ' +
                                'CODTB4FLX, ' +
                                'CODTB5FLX, ' +
                                'IDMOVRELAC, ' +
                                'IDMOVLCTFLUXUS, ' +
                                'IDMOVPEDDESDOBRADO, ' +
                                'CODMOEVALORLIQUIDO, ' +
                                'DATABASEMOV, ' +
                                'DATAMOVIMENTO, ' +
                                'NUMEROLCTGERADO, ' +
                                'GEROUFATURA, ' +
                                'NUMEROLCTABERTO, ' +
                                'FLAGEXPORTACAO, ' +
                                'EMITEBOLETA, ' +
                                'CODMENDESCONTO, ' +
                                'CODMENDESPESA, ' +
                                'CODMENFRETE, ' +
                                'FRETECIFOUFOB, ' +
                                'USADESPFINANC, ' +
                                'FLAGEXPORFISC, ' +
                                'FLAGEXPORFAZENDA, ' +
                                'VALORADIANTAMENTO, ' +
                                'CODTRA, ' +
                                'CODTRA2, ' +
                                'STATUSLIBERACAO, ' +
                                'CODCFOAUX, ' +
                                'IDLOT, ' +
                                'ITENSAGRUPADOS, ' +
                                'FLAGIMPRESSAOFAT, ' +
                                'DATACANCELAMENTOMOV, ' +
                                'VALORRECEBIDO, ' +
                                'SEGUNDONUMERO, ' +
                                'CODCCUSTO, ' +
                                'CODCXA, ' +
                                'CODVEN1, ' +
                                'CODVEN2, ' +
                                'CODVEN3, ' +
                                'CODVEN4, ' +
                                'PERCCOMISSAOVEN2, ' +
                                'CODCOLCFO, ' +
                                'CODCOLCFONATUREZA, ' +
                                'CODUSUARIO, ' +
                                'CODFILIALENTREGA, ' +
                                'CODFILIALDESTINO, ' +
                                'FLAGAGRUPADOFLUXUS, ' +
                                'CODCOLCXA, ' +
                                'GERADOPORLOTE, ' +
                                'CODDEPARTAMENTO, ' +
                                'CODCCUSTODESTINO, ' +
                                'CODEVENTO, ' +
                                'STATUSEXPORTCONT, ' +
                                'CODLOTE, ' +
                                'STATUSCHEQUE, ' +
                                'DATAENTREGA, ' +
                                'DATAPROGRAMACAO, ' +
                                'IDNAT, ' +
                                'IDNAT2, ' +
                                'CAMPOLIVRE1, ' +
                                'CAMPOLIVRE2, ' +
                                'CAMPOLIVRE3, ' +
                                'GEROUCONTATRABALHO, ' +
                                'GERADOPORCONTATRABALHO, ' +
                                'HORULTIMAALTERACAO, ' +
                                'CODLAF, ' +
                                'DATAFECHAMENTO, ' +
                                'NSEQDATAFECHAMENTO, ' +
                                'NUMERORECIBO, ' +
                                'IDLOTEPROCESSO, ' +
                                'IDOBJOF, ' +
                                'CODAGENDAMENTO, ' +
                                'CHAPARESP, ' +
                                'IDLOTEPROCESSOREFAT, ' +
                                'INDUSOOBJ, ' +
                                'SUBSERIE, ' +
                                'STSCOMPRAS, ' +
                                'CODLOCEXP, ' +
                                'IDCLASSMOV, ' +
                                'CODENTREGA, ' +
                                'CODFAIXAENTREGA, ' +
                                'DTHENTREGA, ' +
                                'CONTABILIZADOPORTOTAL, ' +
                                'CODLAFE, ' +
                                'IDPRJ, ' +
                                'NUMEROCUPOM, ' +
                                'NUMEROCAIXA, ' +
                                'FLAGEFEITOSALDO, ' +
                                'INTEGRADOBONUM, ' +
                                'CODMOELANCAMENTO, ' +
                                'NAONUMERADO, ' +
                                'FLAGPROCESSADO, ' +
                                'ABATIMENTOICMS, ' +
                                'TIPOCONSUMO, ' +
                                'HORARIOEMISSAO, ' +
                                'DATARETORNO, ' +
                                'USUARIOCRIACAO, ' +
                                'DATACRIACAO, ' +
                                'IDCONTATOENTREGA, ' +
                                'IDCONTATOCOBRANCA, ' +
                                'STATUSSEPARACAO, ' +
                                'STSEMAIL, ' +
                                'VALORFRETECTRC, ' +
                                'PONTOVENDA, ' +
                                'PRAZOENTREGA, ' +
                                'VALORBRUTOINTERNO, ' +
                                'IDAIDF, ' +
                                'IDSALDOESTOQUE, ' +
                                'VINCULADOESTOQUEFL, ' +
                                'IDREDUCAOZ, ' +
                                'HORASAIDA, ' +
                                'CODMUNSERVICO, ' +
                                'CODETDMUNSERV, ' +
                                'APROPRIADO, ' +
                                'CODIGOSERVICO, ' +
                                'DATADEDUCAO, ' +
                                'CODDIARIO, ' +
                                'SEQDIARIO, ' +
                                'SEQDIARIOESTORNO, ' +
                                'INSSEMOUTRAEMPRESA, ' +
                                'IDMOVCTRC, ' +
                                'DATAPROGRAMACAOANT, ' +
                                'CODTDO, ' +
                                'VALORDESCCONDICIONAL, ' +
                                'VALORDESPCONDICIONAL, ' +
                                'CODIGOIRRF, ' +
                                'DEDUCAOIRRF, ' +
                                'PERCENTBASEINSS, ' +
                                'PERCBASEINSSEMPREGADO, ' +
                                'CONTORCAMENTOANTIGO, ' +
                                'CODDEPTODESTINO, ' +
                                'DATACONTABILIZACAO, ' +
                                'CODVIATRANSPORTE, ' +
                                'VALORSERVICO, ' +
                                'SEQUENCIALESTOQUE, ' +
                                'DISTANCIA, ' +
                                'UNCALCULO, ' +
                                'FORMACALCULO, ' +
                                'INTEGRAAPLICACAO, ' +
                                'CLASSECONSUMO, ' +
                                'TIPOASSINANTE, ' +
                                'FASE, ' +
                                'TIPOUTILIZACAO, ' +
                                'GRUPOTENSAO, ' +
                                'DATALANCAMENTO, ' +
                                'EXTENPORANEO, ' +
                                'RECIBONFESTATUS, ' +
                                'RECIBONFETIPO, ' +
                                'RECIBONFENUMERO, ' +
                                'RECIBONFESITUACAO, ' +
                                'IDMOVCFO, ' +
                                'OCAUTONOMO, ' +
                                'VALORMERCADORIAS, ' +
                                'NATUREZAVOLUMES, ' +
                                'VOLUMES, ' +
                                'CRO, ' +
                                'USARATEIOVALORFIN, ' +
                                'RECIBONFESERIE, ' +
                                'CODCOLCFOORIGEM, ' +
                                'CODCFOORIGEM, ' +
                                'VALORCTRCARATEAR, ' +
                                'CODCOLCFOAUX, ' +
                                'VRBASEINSSOUTRAEMPRESA, ' +
                                'IDCEICFO, ' +
                                'CHAVEACESSONFE, ' +
                                'VLRSECCAT, ' +
                                'VLRDESPACHO, ' +
                                'VLRPEDAGIO, ' +
                                'VLRFRETEOUTROS, ' +
                                'ABATIMENTONAOTRIB, ' +
                                'RATEIOCCUSTODEPTO, ' +
                                'VALORRATEIOLAN, ' +
                                'CODCOLCFOTRANSFAT, ' +
                                'CODCFOTRANSFAT, ' +
                                'CODUSUARIOAPROVADESC, ' +
                                'STATUSANTERIOR, ' +
                                'VALORBRUTOORIG, ' +
                                'VALORLIQUIDOORIG, ' +
                                'VALOROUTROSORIG, ' +
                                'VALORRATEIOLANORIG, ' +
                                'DATAPROCESSAMENTO, ' +
                                'IDNATFRETE, ' +
                                'IDOPERACAO, ' +
                                'RECCREATEDBY, ' +
                                'RECCREATEDON, ' +
                                'RECMODIFIEDBY, ' +
                                'RECMODIFIEDON ) ' +

                                'VALUES ( ' +

                                {CODCOLIGADA} ' ' + IntToStr( qConsulta.FieldByName( 'CODCOLIGADA' ).AsInteger ) +
                                {IDMOV} ' , '  + qConsulta.FieldByName( 'IDMOV' ).AsString +
                                {IDINTEGRACAO} ' , ' + IntToStr( idIntegracao ) +
                                {STATUS} ' , ' + QuotedStr( qConsulta.FieldByName( 'STATUS' ).AsString ) +
                                {CODFILIAL} ' , ' + IntToStr( qConsulta.FieldByName( 'CODFILIAL' ).AsInteger )  +
                                {CODLOC} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODLOC' ).AsString, True ) +
                                {CODLOCENTREGA} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODLOCENTREGA' ).AsString, True ) +
                                {CODLOCDESTINO} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODLOCDESTINO' ).AsString, True ) +
                                {CODCFO} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODCFO' ).AsString, True ) +
                                {CODCFONATUREZA} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODCFONATUREZA' ).AsString, True ) +
                                {NUMEROMOV} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'NUMEROMOV' ).AsString, True ) +
                                {SERIE} ' , ' + VerificaCampoSQLNulo( qCoNsulta.FieldByName( 'SERIE' ).AsString, True ) +
                                {CODTMV} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODTMV' ).AsString, True ) +  //12
                                {TIPO} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'TIPO' ).AsString, True ) +
                                {MOVIMPRESSO} ' , ' + IntToStr( qConsulta.FieldByName( 'MOVIMPRESSO' ).AsInteger ) +
                                {DOCIMPRESSO} ' , ' + IntToStr( qConsulta.FieldByName( 'DOCIMPRESSO' ).AsInteger ) +
                                {FATIMPRESSA} ' , ' + IntToStr( qConsulta.FieldByName( 'FATIMPRESSA' ).AsInteger ) +
                                {DATAEMISSAO} ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsulta.FieldByName( 'DATAEMISSAO' ).AsDateTime ) ) +
                                {DATASAIDA} ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsulta.FieldByName( 'DATASAIDA' ).AsDateTime ) ) +
                                {DATAEXTRA1} ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsulta.FieldByName( 'DATAEXTRA1' ).AsDateTime ) )+
                                {DATAEXTRA2} ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsulta.FieldByName( 'DATAEXTRA2' ).AsDateTime ) ) +
                                {CODRPR} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODRPR' ).AsString, True ) +
                                {COMISSAOREPRES} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'COMISSAOREPRES' ).AsFloat ) + //11
                                {NORDEM} ' , ' + QuotedStr( qConsulta.FieldByName( 'NORDEM' ).AsString ) +
                                {CODCPG} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODCPG' ).AsString, True ) +
                                {NUMEROTRIBUTOS} ' , ' + QuotedStr( qConsulta.FieldByName( 'NUMEROTRIBUTOS' ).AsString ) +
                                {VALORBRUTO} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALORBRUTO' ).AsFloat ) +
                                {VALORLIQUIDO} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALORLIQUIDO' ).AsFloat )+
                                {VALOROUTROS} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALOROUTROS' ).AsFloat ) +
                                {OBSERVACAO} ' , ' + QuotedStr( qConsulta.FieldByName( 'OBSERVACAO' ).AsString ) +
                                {PERCENTUALFRETE} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'PERCENTUALFRETE' ).AsFloat ) +
                                {VALORFRETE} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALORFRETE' ).AsFloat ) +
                                {PERCENTUALSEGURO} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'PERCENTUALSEGURO' ).AsFloat ) + //10
                                {VALORSEGURO} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALORSEGURO' ).AsFloat ) +
                                {PERCENTUALDESC} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'PERCENTUALDESC' ).AsFloat ) +
                                {VALORDESC} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALORDESC' ).AsFloat ) +
                                {PERCENTUALDESP} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'PERCENTUALDESP' ).AsFloat ) +
                                {VALORDESP} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALORDESP' ).AsFloat ) +
                                {PERCENTUALEXTRA1} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'PERCENTUALEXTRA1' ).AsFloat ) +
                                {VALOREXTRA1} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALOREXTRA1' ).AsFloat ) +
                                {PERCENTUALEXTRA2} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'PERCENTUALEXTRA2' ).AsFloat ) +
                                {VALOREXTRA2} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALOREXTRA2' ).AsFloat ) +
                                {PERCCOMISSAO} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'PERCCOMISSAO' ).AsFloat ) + //10
                                {CODMEN} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODMEN' ).AsString, True ) +
                                {CODMEN2} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODMEN2' ).AsString, True ) +
                                {VIADETRANSPORTE} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'VIADETRANSPORTE' ).AsString, True ) +
                                {PLACA} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'PLACA' ).AsString, True ) +
                                {CODETDPLACA} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODETDPLACA' ).AsString, True ) +
                                {PESOLIQUIDO} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'PESOLIQUIDO' ).AsFloat ) +
                                {PESOBRUTO} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'PESOBRUTO' ).AsFloat ) +
                                {MARCA} ' , ' + QuotedStr( qConsulta.FieldByName( 'MARCA' ).AsString ) +
                                {NUMERO} ' , ' + IntToStr( qConsulta.FieldByName( 'NUMERO' ).AsInteger ) +
                                {QUANTIDADE} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'QUANTIDADE' ).AsFloat )  +
                                {ESPECIE} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'ESPECIE' ).AsString, True ) +
                                {CODTB1FAT} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODTB1FAT' ).AsString, True ) +
                                {CODTB2FAT} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODTB2FAT' ).AsString, True ) +
                                {CODTB3FAT} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODTB3FAT' ).AsString, True ) +  //14
                                {CODTB4FAT} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODTB4FAT' ).AsString, True ) +
                                {CODTB5FAT} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODTB5FAT' ).AsString, True ) +
                                {CODTB1FLX} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODTB1FLX' ).AsString, True ) +
                                {CODTB2FLX} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODTB2FLX' ).AsString, True ) +
                                {CODTB3FLX} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODTB3FLX' ).AsString, True ) +
                                {CODTB4FLX} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODTB4FLX' ).AsString, True ) +
                                {CODTB5FLX} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODTB5FLX' ).AsString, True ) +
                                {IDMOVRELAC} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'IDMOVRELAC' ).AsString, False ) +
                                {IDMOVLCTFLUXUS} ' , NULL ' + 
                                {IDMOVPEDDESDOBRADO} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'IDMOVPEDDESDOBRADO' ).AsString, False ) +
                                {CODMOEVALORLIQUIDO} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODMOEVALORLIQUIDO' ).AsString, True ) +      //11
                                {DATABASEMOV} ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', qConsulta.FieldByName( 'DATABASEMOV' ).AsDateTime ) ) +
                                {DATAMOVIMENTO} ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsulta.FieldByName( 'DATAMOVIMENTO' ).AsDateTime ) ) +
                                {NUMEROLCTGERADO} ' , ' + IntToStr( qConsulta.FieldByName( 'NUMEROLCTGERADO' ).AsInteger ) +
                                {GEROUFATURA} ' , ' +  IntToStr( qConsulta.FieldByName( 'GEROUFATURA' ).AsInteger ) +
                                {NUMEROLCTABERTO} ' , ' + IntToStr( qConsulta.FieldByName( 'NUMEROLCTABERTO' ).AsInteger ) +
                                {FLAGEXPORTACAO} ' , ' + IntToStr( qConsulta.FieldByName( 'FLAGEXPORTACAO' ).AsInteger   ) +
                                {EMITEBOLETA} ' , ' + QuotedStr( qConsulta.FieldByName( 'EMITEBOLETA' ).AsString ) +
                                {CODMENDESCONTO} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODMENDESCONTO' ).AsString, True ) +
                                {CODMENDESPESA} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODMENDESPESA' ).AsString, True ) +
                                {CODMENFRETE} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODMENFRETE' ).AsString, True ) +  //10
                                {FRETECIFOUFOB} ' , ' + IntToStr( qConsulta.FieldByName( 'FRETECIFOUFOB' ).AsInteger ) +
                                {USADESPFINANC} ' , ' + QuotedStr( qConsulta.FieldByName( 'USADESPFINANC' ).AsString ) +
                                {FLAGEXPORFISC} ' , ' + IntToStr( qConsulta.FieldByName( 'FLAGEXPORFISC' ).AsInteger ) +
                                {FLAGEXPORFAZENDA} ' , ' + IntToStr( qConsulta.FieldByName( 'FLAGEXPORFAZENDA' ).AsInteger ) +
                                {VALORADIANTAMENTO} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALORADIANTAMENTO' ).AsFloat ) +
                                {CODTRA} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODTRA' ).AsString, True ) +  //81
                                {CODTRA2} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODTRA2' ).AsString, True ) +
                                {STATUSLIBERACAO} ' , ' +  IntToStr( qConsulta.FieldByName( 'STATUSLIBERACAO' ).AsInteger ) +
                                {CODCFOAUX} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODCFOAUX' ).AsString, True ) +
                                {IDLOT} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'IDLOT' ).AsString, False ) +
                                {ITENSAGRUPADOS} ' , ' + IntToStr( qConsulta.FieldByName( 'ITENSAGRUPADOS' ).AsInteger ) + //11
                                {FLAGIMPRESSAOFAT} ' , ' + QuotedStr( qConsulta.FieldByName( 'FLAGIMPRESSAOFAT' ).AsString ) +
                                {DATACANCELAMENTOMOV} ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY',  qConsulta.FieldByName( 'DATACANCELAMENTOMOV' ).AsDateTime ) ) +
                                {VALORRECEBIDO} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALORRECEBIDO' ).AsFloat ) +
                                {SEGUNDONUMERO} ' , ' + QuotedStr( qConsulta.FieldByName( 'SEGUNDONUMERO' ).AsString ) +
                                {CODCCUSTO} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODCCUSTO' ).AsString, True ) +
                                {CODCXA} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODCXA' ).AsString, True ) +
                                {CODVEN1} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODVEN1' ).AsString, True ) +
                                {CODVEN2} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODVEN2' ).AsString, True ) +
                                {CODVEN3} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODVEN3' ).AsString, True ) +
                                {CODVEN4} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODVEN4' ).AsString, True ) +
                                {PERCCOMISSAOVEN2} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'PERCCOMISSAOVEN2' ).AsFloat ) +
                                {CODCOLCFO} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODCOLCFO' ).AsString, False ) +     //12
                                {CODCOLCFONATUREZA} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODCOLCFONATUREZA' ).AsString, False ) +
                                {CODUSUARIO} ' , ' + QuotedStr( qConsulta.FieldByName( 'CODUSUARIO' ).AsString ) +
                                {CODFILIALENTREGA} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODFILIALENTREGA' ).AsString, False ) +
                                {CODFILIALDESTINO} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODFILIALDESTINO' ).AsString, False ) +
                                {FLAGAGRUPADOFLUXUS} ' , ' + IntToStr( qConsulta.FieldByName( 'FLAGAGRUPADOFLUXUS' ).AsInteger ) +
                                {CODCOLCXA} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODCOLCXA' ).AsString, False ) +
                                {GERADOPORLOTE} ' , ' + IntToStr( qConsulta.FieldByName( 'GERADOPORLOTE' ).AsInteger ) +
                                {CODDEPARTAMENTO} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODDEPARTAMENTO' ).AsString, True ) +
                                {CODCCUSTODESTINO} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODCCUSTODESTINO' ).AsString, True ) +    //9
                                {CODEVENTO}  ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODEVENTO' ).AsString, False ) +
                                {STATUSEXPORTCONT}  ' , ' + IntToStr( qConsulta.FieldByName( 'STATUSEXPORTCONT' ).AsInteger ) +
                                {CODLOTE}  ' , NULL ' +
                                {STATUSCHEQUE}  ' , ' + IntToStr( qConsulta.FieldByName( 'STATUSCHEQUE' ).AsInteger ) +
                                {DATAENTREGA}  ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsulta.FieldByName( 'DATAENTREGA' ).AsDateTime ) ) +
                                {DATAPROGRAMACAO}' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsulta.FieldByName( 'DATAPROGRAMACAO' ).AsDateTime ) ) +
                                {IDNAT} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'IDNAT' ).AsString, False ) +
                                {IDNAT2} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'IDNAT2' ).AsString, False ) +
                                {CAMPOLIVRE1} ' , ' + QuotedStr( qConsulta.FieldByName( 'CAMPOLIVRE1' ).AsString ) +
                                {CAMPOLIVRE2} ' , ' + QuotedStr( qConsulta.FieldByName( 'CAMPOLIVRE2' ).AsString ) +
                                {CAMPOLIVRE3}' , ' + QuotedStr( qConsulta.FieldByName( 'CAMPOLIVRE3' ).AsString ) +
                                {GEROUCONTATRABALHO} ' , ' + IntToStr( qConsulta.FieldByName( 'GEROUCONTATRABALHO' ).AsInteger ) +//12
                                {GERADOPORCONTATRABALHO} ' , ' + IntToStr( qConsulta.FieldByName( 'GERADOPORCONTATRABALHO' ).AsInteger ) +
                                {HORULTIMAALTERACAO} ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY HH:MM:SS' , qConsulta.FieldByName( 'HORULTIMAALTERACAO' ).AsDateTime ) ) +
                                {CODLAF} ' , NULL ' +
                                {DATAFECHAMENTO} ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsulta.FieldByName( 'DATAFECHAMENTO' ).AsDateTime ) ) +
                                {NSEQDATAFECHAMENTO} ' , ' + IntToStr( qConsulta.FieldByName( 'NSEQDATAFECHAMENTO' ).AsInteger ) +
                                {NUMERORECIBO} ' , ' + QuotedStr( qConsulta.FieldByName( 'NUMERORECIBO' ).AsString ) +
                                {IDLOTEPROCESSO} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'IDLOTEPROCESSO' ).AsString, True ) +
                                {IDOBJOF} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'IDOBJOF' ).AsString, True ) +
                                {CODAGENDAMENTO} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODAGENDAMENTO' ).AsString, True ) +
                                {CHAPARESP} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CHAPARESP' ).AsString, True ) +    //12
                                {IDLOTEPROCESSOREFAT} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'IDLOTEPROCESSOREFAT' ).AsString, False ) +
                                {INDUSOOBJ} ' , ' + IntToStr( qConsulta.FieldByName( 'INDUSOOBJ' ).AsInteger ) +
                                {SUBSERIE} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'SUBSERIE' ).AsString, True ) +
                                {STSCOMPRAS}' , ' + QuotedStr( qConsulta.FieldByName( 'STSCOMPRAS' ).AsString ) +
                                {CODLOCEXP} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODLOCEXP' ).AsString, True ) +
                                {IDCLASSMOV} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'IDCLASSMOV' ).AsString, True ) +
                                {CODENTREGA} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODENTREGA' ).AsString, True ) +
                                {CODFAIXAENTREGA} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODFAIXAENTREGA' ).AsString, True ) +
                                {DTHENTREGA} ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY HH:MM:SS' , qConsulta.FieldByName( 'DTHENTREGA' ).AsDateTime ) ) +
                                {CONTABILIZADOPORTOTAL} ' , ' + QuotedStr( qConsulta.FieldByName( 'CONTABILIZADOPORTOTAL' ).AsString ) +
                                {CODLAFE} ' , NULL' + 
                                {IDPRJ} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'IDPRJ' ).AsString, False ) +  //12
                                {NUMEROCUPOM} ' , ' + IntToStr( qConsulta.FieldByName( 'NUMEROCUPOM' ).AsInteger ) +
                                {NUMEROCAIXA} ' , ' + IntToStr( qConsulta.FieldByName( 'NUMEROCAIXA' ).AsInteger ) +
                                {FLAGEFEITOSALDO} ' , ' + IntToStr( qConsulta.FieldByName( 'FLAGEFEITOSALDO' ).AsInteger ) +
                                {INTEGRADOBONUM} ' , ' + IntToStr( qConsulta.FieldByName( 'INTEGRADOBONUM' ).AsInteger ) +
                                {CODMOELANCAMENTO} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODMOELANCAMENTO' ).AsString, True ) +
                                {NAONUMERADO} ' , ' + QuotedStr( qConsulta.FieldByName( 'NAONUMERADO' ).AsString ) +
                                {FLAGPROCESSADO} ' , ' + IntToStr( qConsulta.FieldByName( 'FLAGPROCESSADO' ).AsInteger ) +
                                {ABATIMENTOICMS} ' , ' + IntToStr( qConsulta.FieldByName( 'ABATIMENTOICMS' ).AsInteger ) +   //147
                                {TIPOCONSUMO} ' , ' + IntToStr( qConsulta.FieldByName( 'TIPOCONSUMO' ).AsInteger ) +
                                {HORARIOEMISSAO} ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY HH:MM:SS' , qConsulta.FieldByName( 'HORARIOEMISSAO' ).AsDateTime ) ) +
                                {DATARETORNO} ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsulta.FieldByName( 'DATARETORNO' ).AsDateTime ) ) + //11
                                {USUARIOCRIACAO} ' , ' + QuotedStr( qConsulta.FieldByName( 'USUARIOCRIACAO' ).AsString ) +
                                {DATACRIACAO} ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsulta.FieldByName( 'DATACRIACAO' ).AsDateTime ) ) +
                                {IDCONTATOENTREGA} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'IDCONTATOENTREGA' ).AsString, False ) +
                                {IDCONTATOCOBRANCA} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'IDCONTATOCOBRANCA' ).AsString, False ) +
                                {STATUSSEPARACAO} ' , ' + QuotedStr( qConsulta.FieldByName( 'STATUSSEPARACAO' ).AsString ) +
                                {STSEMAIL} ' , ' + IntToStr( qConsulta.FieldByName( 'STSEMAIL' ).AsInteger ) +
                                {VALORFRETECTRC} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALORFRETECTRC' ).AsFloat ) +
                                {PONTOVENDA} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'PONTOVENDA' ).AsString, True ) +
                                {PRAZOENTREGA} ' , ' + IntToStr( qConsulta.FieldByName( 'PRAZOENTREGA' ).AsInteger ) +
                                {VALORBRUTOINTERNO} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALORBRUTOINTERNO' ).AsFloat ) +
                                {IDAIDF} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'IDAIDF' ).AsString, False ) +  //11
                                {IDSALDOESTOQUE}  ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'IDSALDOESTOQUE' ).AsString, False ) +
                                {VINCULADOESTOQUEFL} ' , ' + QuotedStr( qConsulta.FieldByName( 'VINCULADOESTOQUEFL' ).AsString ) +
                                {IDREDUCAOZ} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'IDREDUCAOZ' ).AsString, True ) +
                                {HORASAIDA} ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY HH:MM:SS' , qConsulta.FieldByName( 'HORASAIDA' ).AsDateTime ) ) +
                                {CODMUNSERVICO} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODMUNSERVICO' ).AsString, True ) +
                                {CODETDMUNSERV} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODETDMUNSERV' ).AsString, True ) +
                                {APROPRIADO} ' , ' + QuotedStr( qConsulta.FieldByName( 'APROPRIADO' ).AsString ) +
                                {CODIGOSERVICO} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODIGOSERVICO' ).AsString, True ) +
                                {DATADEDUCAO} ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY HH:MM:SS' , qConsulta.FieldByName( 'DATADEDUCAO' ).AsDateTime ) ) +
                                {CODDIARIO} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODDIARIO' ).AsString, True ) +
                                {SEQDIARIO} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'SEQDIARIO' ).AsString, True ) +
                                {SEQDIARIOESTORNO} ' , ' + QuotedStr( qConsulta.FieldByName( 'SEQDIARIOESTORNO' ).AsString ) + //12
                                {INSSEMOUTRAEMPRESA} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'INSSEMOUTRAEMPRESA' ).AsFloat ) +
                                {IDMOVCTRC} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'IDMOVCTRC' ).AsString, True ) +   //171
                                {DATAPROGRAMACAOANT} ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsulta.FieldByName( 'DATAPROGRAMACAOANT' ).AsDateTime ) ) +
                                {CODTDO} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODTDO' ).AsString, True ) +
                                {VALORDESCCONDICIONAL} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALORDESCCONDICIONAL' ).AsFloat ) +
                                {VALORDESPCONDICIONAL} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALORDESPCONDICIONAL' ).AsFloat ) +
                                {CODIGOIRRF} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODIGOIRRF' ).AsString, True ) +
                                {DEDUCAOIRRF} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'DEDUCAOIRRF' ).AsFloat ) +
                                {PERCENTBASEINSS} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'PERCENTBASEINSS' ).AsFloat ) +  //9
                                {PERCBASEINSSEMPREGADO} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'PERCBASEINSSEMPREGADO' ).AsFloat ) +
                                {CONTORCAMENTOANTIGO} ' , ' + QuotedStr( qConsulta.FieldByName( 'CONTORCAMENTOANTIGO' ).AsString ) +
                                {CODDEPTODESTINO} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODDEPTODESTINO' ).AsString, True ) +    //181
                                {DATACONTABILIZACAO} ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsulta.FieldByName( 'DATACONTABILIZACAO' ).AsDateTime ) ) +
                                {CODVIATRANSPORTE} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODVIATRANSPORTE' ).AsString, True ) +
                                {VALORSERVICO} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALORSERVICO' ).AsFloat ) +
                                {SEQUENCIALESTOQUE} ' , ' + QuotedStr( qConsulta.FieldByName( 'SEQUENCIALESTOQUE' ).AsString ) +
                                {DISTANCIA} ' , ' + QuotedStr( qConsulta.FieldByName( 'DISTANCIA' ).AsString ) + //8
                                {UNCALCULO} ' , ' + QuotedStr( qConsulta.FieldByName( 'UNCALCULO' ).AsString ) +
                                {FORMACALCULO} ' , ' + QuotedStr( qConsulta.FieldByName( 'FORMACALCULO' ).AsString ) +
                                {INTEGRAAPLICACAO} ' , ' + QuotedStr( qConsulta.FieldByName( 'INTEGRAAPLICACAO' ).AsString ) +
                                {CLASSECONSUMO} ' , ' + QuotedStr( qConsulta.FieldByName( 'CLASSECONSUMO' ).AsString ) +
                                {TIPOASSINANTE} ' , ' + QuotedStr( qConsulta.FieldByName( 'TIPOASSINANTE' ).AsString ) +
                                {FASE} ' , ' + QuotedStr( qConsulta.FieldByName( 'FASE' ).AsString ) +//193
                                {TIPOUTILIZACAO} ' , ' + QuotedStr( qConsulta.FieldByName( 'TIPOUTILIZACAO' ).AsString ) +
                                {GRUPOTENSAO} ' , ' + QuotedStr( qConsulta.FieldByName( 'GRUPOTENSAO' ).AsString ) +
                                {DATALANCAMENTO} ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', qConsulta.FieldByName( 'DATALANCAMENTO' ).AsDateTime ) ) + //9
                                {EXTENPORANEO} ' , ' + QuotedStr( qConsulta.FieldByName( 'EXTENPORANEO' ).AsString ) +
                                {RECIBONFESTATUS} ' , ' + QuotedStr( qConsulta.FieldByName( 'RECIBONFESTATUS' ).AsString ) +
                                {RECIBONFETIPO} ' , ' + QuotedStr( qConsulta.FieldByName( 'RECIBONFETIPO' ).AsString ) +
                                {RECIBONFENUMERO} ' , ' + QuotedStr( qConsulta.FieldByName( 'RECIBONFENUMERO' ).AsString ) +
                                {RECIBONFESITUACAO} ' , ' + QuotedStr( qConsulta.FieldByName( 'RECIBONFESITUACAO' ).AsString ) +
                                {IDMOVCFO} ' , NULL ' + 
                                {OCAUTONOMO} ' , ' + QuotedStr( qConsulta.FieldByName( 'OCAUTONOMO' ).AsString ) +
                                {VALORMERCADORIAS} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALORMERCADORIAS' ).AsFloat ) +
                                {NATUREZAVOLUMES} ' , ' + QuotedStr( qConsulta.FieldByName( 'NATUREZAVOLUMES' ).AsString ) +   //9
                                {VOLUMES} ' , ' + QuotedStr( qConsulta.FieldByName( 'VOLUMES' ).AsString ) +
                                {CRO} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CRO' ).AsString, True ) +
                                {USARATEIOVALORFIN} ' , ' + QuotedStr( qConsulta.FieldByName( 'USARATEIOVALORFIN' ).AsString ) +
                                {RECIBONFESERIE} ' , ' + QuotedStr( qConsulta.FieldByName( 'RECIBONFESERIE' ).AsString ) +
                                {CODCOLCFOORIGEM} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODCOLCFOORIGEM' ).AsString, True ) +
                                {CODCFOORIGEM} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODCFOORIGEM' ).AsString, True ) +
                                {VALORCTRCARATEAR} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALORCTRCARATEAR' ).AsFloat ) +
                                {CODCOLCFOAUX} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODCOLCFOAUX' ).AsString, True ) +  //211
                                {VRBASEINSSOUTRAEMPRESA} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VRBASEINSSOUTRAEMPRESA' ).AsFloat ) +
                                {IDCEICFO} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'IDCEICFO' ).AsString, True ) +
                                {CHAVEACESSONFE} ' , ' + QuotedStr( qConsulta.FieldByName( 'CHAVEACESSONFE' ).AsString ) +
                                {VLRSECCAT} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VLRSECCAT' ).AsFloat ) +
                                {VLRDESPACHO} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VLRDESPACHO' ).AsFloat ) +
                                {VLRPEDAGIO} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VLRPEDAGIO' ).AsFloat ) +
                                {VLRFRETEOUTROS} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VLRFRETEOUTROS' ).AsFloat ) +
                                {ABATIMENTONAOTRIB} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'ABATIMENTONAOTRIB' ).AsFloat ) +
                                {RATEIOCCUSTODEPTO} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'RATEIOCCUSTODEPTO' ).AsFloat ) +
                                {VALORRATEIOLAN} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALORRATEIOLAN' ).AsFloat ) +   //9
                                {CODCOLCFOTRANSFAT} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODCOLCFOTRANSFAT' ).AsString, True ) +
                                {CODCFOTRANSFAT} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'CODCFOTRANSFAT' ).AsString, True ) +
                                {CODUSUARIOAPROVADESC} ' , ' + QuotedStr( qConsulta.FieldByName( 'CODUSUARIOAPROVADESC' ).AsString ) +
                                {STATUSANTERIOR} ' , ' + QuotedStr( qConsulta.FieldByName( 'STATUSANTERIOR' ).AsString ) +
                                {VALORBRUTOORIG} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALORBRUTOORIG' ).AsFloat ) +
                                {VALORLIQUIDOORIG} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALORLIQUIDOORIG' ).AsFloat ) +
                                {VALOROUTROSORIG} ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALOROUTROSORIG' ).AsFloat ) + //8
                                {VALORRATEIOLANORIG}  ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALORRATEIOLANORIG' ).AsFloat ) +
                                {DATAPROCESSAMENTO} ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', qConsulta.FieldByName( 'DATAPROCESSAMENTO' ).AsDateTime ) ) +
                                {IDNATFRETE} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'IDNATFRETE' ).AsString, False ) +
                                {IDOPERACAO} ' , ' + VerificaCampoSQLNulo( qConsulta.FieldByName( 'IDOPERACAO' ).AsString, True ) +
                                {RECCREATEDBY} ' , ' + QuotedStr( qConsulta.FieldByName( 'RECCREATEDBY' ).AsString ) +
                                {RECCREATEDON} ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', qConsulta.FieldByName( 'RECCREATEDON' ).AsDateTime ) ) +
                                {RECMODIFIEDBY} ' , ' + QuotedStr( qConsulta.FieldByName( 'RECMODIFIEDBY' ).AsString ) +
                                {RECMODIFIEDON} ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', qConsulta.FieldByName( 'RECMODIFIEDON' ).AsDateTime ) ) +  ' ) ';

    fMain.mExport.Lines.Add(aux);

//    NUMEROCUPOM,NUMEROCAIXA,ABATIMENTOICMS,TIPOCONSUMO,STSEMAIL, PRAZOENTREGA, IDSALDOESTOQUE, INSSEMOUTRAEMPRESA

    fMain.mExport.Lines.Append( '' );

    fMain.mExport.Lines.Append(' *GO* ');

    fMain.mExport.Lines.Append( '' );

    qConsultaCompl.Close;
    qConsultaCompl.SQL.Clear;
    qConsultaCompl.SQL.Add( ' SELECT * FROM TMOVCOMPL WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qConsultaCompl.SQL.Add( ' AND IDMOV = ' + qConsulta.FieldByName( 'IDMOV' ).AsString );
    qConsultaCompl.Open;

    IF not qConsultaCompl.IsEmpty THEN
    begin
      aux := ' INSERT INTO TMOVCOMPL ( CODCOLIGADA, IDMOV, RECCREATEDBY, RECCREATEDON, RECMODIFIEDBY, RECMODIFIEDON, DRAWBACK, DTCOMPETENCIASERVICO, STATUSMOV, IDINTEGRACAO ) ';
      aux := aux + ' VALUES ( ' + qConsulta.FieldByName( 'CODCOLIGADA' ).AsString ;
      aux := aux + ' , ' + qConsulta.FieldByName( 'IDMOV' ).AsString;
      aux := aux + ' , ' + QuotedStr( qConsultaCompl.FieldByName( 'RECCREATEDBY' ).AsString )
                 + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', qConsultaCompl.FieldByName( 'RECCREATEDON' ).AsDateTime ) );
      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaCompl.FieldByName( 'RECMODIFIEDBY' ).AsString, True )
                 + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', qConsultaCompl.FieldByName( 'RECMODIFIEDON' ).AsDateTime ) );
      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaCompl.FieldByName( 'DRAWBACK' ).AsString, True )
                 + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', qConsultaCompl.FieldByName( 'DTCOMPETENCIASERVICO' ).AsDateTime ) );
      aux := aux + ' , ' + QuotedStr( qConsultaCompl.FieldByName( 'STATUSMOV' ).AsString )
                 + ' , ' + IntToStr( idIntegracao );
      aux := aux + ' ) ';

      fMain.mExport.Lines.Add(aux);

      fMain.mExport.Lines.Append( '' );

      fMain.mExport.Lines.Append(' *GO* ');

      fMain.mExport.Lines.Append( '' );
    END;

    qConsultaItm.Close;
    qConsultaItm.SQL.Clear;
    qConsultaItm.SQL.Add( ' SELECT A.CODCOLIGADA, ' +
                          'A.IDMOV, ' +
                          'A.NSEQITMMOV, ' +
                          'A.NUMEROSEQUENCIAL, ' +
                          'A.IDPRD, ' +
                          'A.CODTIP, ' +
                          'CAST(A.QUANTIDADE AS NUMERIC(15, 4)) QUANTIDADE, ' +
                          'CAST(A.PRECOUNITARIO AS NUMERIC(15, 4)) PRECOUNITARIO, ' +
                          'CAST(A.PRECOTABELA AS NUMERIC(15, 4)) PRECOTABELA, ' +
                          'CAST(A.PERCENTUALDESC AS NUMERIC(15, 4)) PERCENTUALDESC, ' +
                          'CAST(A.VALORDESC AS NUMERIC(15, 4)) VALORDESC, ' +
                          'CAST(A.PERCENTUALDESP AS NUMERIC(15, 4)) PERCENTUALDESP, ' +
                          'CAST(A.VALORDESP AS NUMERIC(15, 4)) VALORDESP, ' +
                          'A.DATAEMISSAO, ' +
                          'A.CODMEN, ' +
                          'A.NUMEROTRIBUTOS, ' +
                          'A.CODTB1FAT, ' +
                          'A.CODTB2FAT, ' +
                          'A.CODTB3FAT, ' +
                          'A.CODTB4FAT, ' +
                          'A.CODTB5FAT, ' +
                          'A.CODTB1FLX, ' +
                          'A.CODTB2FLX, ' +
                          'A.CODTB3FLX, ' +
                          'A.CODTB4FLX, ' +
                          'A.CODTB5FLX, ' +
                          'A.CAMPOLIVRE, ' +
                          'A.CODUND, ' +
                          'CAST(A.QUANTIDADEARECEBER AS NUMERIC(15, 4)) QUANTIDADEARECEBER, ' +
                          'A.CODNAT, ' +
                          'A.CODCPG, ' +
                          'A.DATAENTREGA, ' +
                          'A.PRATELEIRA, ' +
                          'A.IDCNT, ' +
                          'A.NSEQITMCNT, ' +
                          'A.DATAINIFAT, ' +
                          'A.DATAFIMFAT, ' +
                          'A.FLAGEFEITOSALDO, ' +
                          'CAST(A.VALORUNITARIO AS NUMERIC(15, 4)) VALORUNITARIO, ' +
                          'CAST(A.VALORFINANCEIRO AS NUMERIC(15, 4)) VALORFINANCEIRO, ' +
                          'A.IMPRIMEMOV, ' +
                          'A.CODCCUSTO, ' +
                          'A.FLAGREPASSE, ' +
                          'A.ALIQORDENACAO, ' +
                          'CAST(A.QUANTIDADEORIGINAL AS NUMERIC(15, 4)) QUANTIDADEORIGINAL, ' +
                          'A.IDNAT, ' +
                          'A.FLAG, ' +
                          'A.CHAPA, ' +
                          'A.INICIO, ' +
                          'A.TERMINO, ' +
                          'A.PREVINICIO, ' +
                          'A.STATUS, ' +
                          'A.BLOCK, ' +
                          'A.FLAGREFATURAMENTO, ' +
                          'A.IDCNTDESTINO, ' +
                          'A.NSEQITMCNTDEST, ' +
                          'A.FATORCONVUND, ' +
                          'A.IDPRJ, ' +
                          'A.IDTRF, ' +
                          'CAST(A.VALORTOTALITEM AS NUMERIC(15, 4)) VALORTOTALITEM, ' +
                          'A.VALORCODIGOPRD, ' +
                          'A.TIPOCODIGOPRD, ' +
                          'A.QTDUNDPEDIDO, ' +
                          'A.TRIBUTACAOECF, ' +
                          'A.CODFILIAL, ' +
                          'A.CODDEPARTAMENTO, ' +
                          'A.IDPRDCOMPOSTO, ' +
                          'CAST(A.QUANTIDADESEPARADA AS NUMERIC(15, 4)) QUANTIDADESEPARADA, ' +
                          'A.PERCENTCOMISSAO, ' +
                          'A.INDICENCM, ' +
                          'A.NCM, ' +
                          'A.CODRPR, ' +
                          'A.COMISSAOREPRES, ' +
                          'A.NSEQITMCNTMEDICAO, ' +
                          'CAST(A.VALORESCRITURACAO AS NUMERIC(15, 4)) VALORESCRITURACAO, ' +
                          'CAST(A.VALORFINPEDIDO AS NUMERIC(15, 4)) VALORFINPEDIDO, ' +
                          'CAST(A.VALORFRETECTRC AS NUMERIC(15, 4)) VALORFRETECTRC, ' +
                          'A.VALOROPFRM1, ' +
                          'A.VALOROPFRM2, ' +
                          'A.IDOBJOFICINA, ' +
                          'A.PRECOEDITADO, ' +
                          'CAST(A.QTDEVOLUMEUNITARIO AS NUMERIC(15, 4)) QTDEVOLUMEUNITARIO, ' +
                          'A.IDGRD, ' +
                          'A.CODVEN1, ' +
                          'A.CODLOCALBN, ' +
                          'A.REGISTROEXPORTACAO, ' +
                          'A.DATARE, ' +
                          'A.PRECOTOTALEDITADO, ' +
                          'A.CST, ' +
                          'CAST(A.VALORDESCCONDICONALITM AS NUMERIC(15, 4)) VALORDESCCONDICONALITM, ' +
                          'CAST(A.VALORDESPCONDICIONALITM AS NUMERIC(15, 4)) VALORDESPCONDICIONALITM, ' +
                          'A.DATAORCAMENTO, ' +
                          'A.CODTBORCAMENTO, ' +
                          'A.RATEIOFRETE, ' +
                          'A.RATEIOSEGURO, ' +
                          'A.RATEIODESC, ' +
                          'A.RATEIODESP, ' +
                          'A.RATEIOEXTRA1, ' +
                          'A.RATEIOEXTRA2, ' +
                          'A.RATEIOFRETECTRC, ' +
                          'A.RATEIODEDMAT, ' +
                          'A.RATEIODEDSUB, ' +
                          'A.RATEIODEDOUT, ' +
                          'A.IDCLASSIFENERGIACOMUNIC, ' +
                          'CAST(A.VALORUNTORCAMENTO AS NUMERIC(15, 4)) VALORUNTORCAMENTO, ' +
                          'CAST(A.VALSERVICONFE AS NUMERIC(15, 4)) VALSERVICONFE, ' +
                          'A.CODLOC, ' +
                          'CAST(A.VALORBEM AS NUMERIC(15, 4)) VALORBEM, ' +
                          'CAST(A.VALORLIQUIDO AS NUMERIC(15, 4)) VALORLIQUIDO, ' +
                          'A.CODIGOCODIF, ' +
                          'A.CODMUNSERVICO, ' +
                          'A.CODETDMUNSERV, ' +
                          'A.RATEIOCCUSTODEPTO, ' +
                          'A.CUSTOREPOSICAO, ' +
                          'A.CUSTOREPOSICAOB, ' +
                          'CAST(A.VALORFINTERCEIROS AS NUMERIC(15, 4)) VALORFINTERCEIROS, ' +
                          'CAST(A.VALORFINANCGERENCIAL AS NUMERIC(15, 4)) VALORFINANCGERENCIAL, ' +
                          'A.CODIGOSERVICO, ' +
                          'CAST(A.VALORUNITGERENCIAL AS NUMERIC(15, 4)) VALORUNITGERENCIAL, ' +
                          'A.IDINTEGRACAO, ' +
                          'A.IDTABPRECO, ' +
                          'CAST(A.VALORBRUTOITEM AS NUMERIC(15, 4)) VALORBRUTOITEM, ' +
                          'CAST(A.VALORBRUTOITEMORIG AS NUMERIC(15, 4)) VALORBRUTOITEMORIG, ' +
                          'A.CODCOLTBORCAMENTO, ' +
                          'A.CODPUBLIC, ' +
                          'A.QUANTIDADETOTAL, ' +
                          'A.PRODUTOSUBSTITUTO, ' +
                          'A.CODTBGRUPOORC, ' +
                          'A.PRECOUNITARIOSELEC, ' +
                          'CAST(A.VALORRATEIOLAN AS NUMERIC(15, 4)) VALORRATEIOLAN, ' +
                          'A.RECCREATEDBY, ' +
                          'A.RECCREATEDON, ' +
                          'A.RECMODIFIEDBY, ' +
                          'A.RECMODIFIEDON, ' +
                          '( SELECT CODIGOPRD FROM TPRD WHERE IDPRD = A.IDPRD AND CODCOLIGADA = A.CODCOLIGADA ) CODIGOPRD FROM TITMMOV A ' );
    qConsultaItm.SQL.Add( ' WHERE A.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qConsultaItm.SQL.Add( ' AND A.IDMOV = ' +  qConsulta.FieldByName( 'IDMOV' ).AsString );
    qConsultaItm.Open;
//--NUMEROTRIBUTOS,IDCNT,NSEQITMCNT,IMPRIMEMOV,FLAGREPASSE, QUANTIDADEORIGINAL,IDNAT,FLAG, IDTRF,TIPOCODIGOPRD, NSEQITMCNTMEDICAO,IDGRD,CUSTOREPOSICAO,CUSTOREPOSICAOB,VALORFINTERCEIROS,
//--IDTABPRECO, CODCOLTBORCAMENTO, CODPUBLIC, PRECOUNITARIOSELEC ,INICIO,TERMINO,PREVINICIO

    while not qConsultaItm.Eof do
    begin
      aux := ' INSERT INTO TITMMOV ( CODCOLIGADA,IDMOV,NSEQITMMOV,NUMEROSEQUENCIAL,IDPRD,CODTIP,QUANTIDADE,PRECOUNITARIO,PRECOTABELA,PERCENTUALDESC,VALORDESC,PERCENTUALDESP,VALORDESP,DATAEMISSAO,'; //14
      aux := aux + '  CODMEN,NUMEROTRIBUTOS,CODTB1FAT,CODTB2FAT,CODTB3FAT,CODTB4FAT,CODTB5FAT,CODTB1FLX,CODTB2FLX,CODTB3FLX,CODTB4FLX,CODTB5FLX,CAMPOLIVRE,CODUND,QUANTIDADEARECEBER,'; //15
      aux := aux + '  CODNAT,CODCPG,DATAENTREGA,PRATELEIRA,IDCNT,NSEQITMCNT,DATAINIFAT,DATAFIMFAT,FLAGEFEITOSALDO,VALORUNITARIO,VALORFINANCEIRO,IMPRIMEMOV,CODCCUSTO,FLAGREPASSE,'; //14
      aux := aux + '  ALIQORDENACAO,QUANTIDADEORIGINAL,IDNAT,FLAG,CHAPA,INICIO,TERMINO,PREVINICIO,STATUS,BLOCK,FLAGREFATURAMENTO,IDCNTDESTINO,NSEQITMCNTDEST,FATORCONVUND,IDPRJ,IDTRF,VALORTOTALITEM,';  //17
      aux := aux + '  VALORCODIGOPRD,TIPOCODIGOPRD,QTDUNDPEDIDO,TRIBUTACAOECF,CODFILIAL,CODDEPARTAMENTO,IDPRDCOMPOSTO,QUANTIDADESEPARADA,PERCENTCOMISSAO,INDICENCM,NCM,CODRPR,COMISSAOREPRES,';  //13
      aux := aux + '  NSEQITMCNTMEDICAO,VALORESCRITURACAO,VALORFINPEDIDO,VALORFRETECTRC,VALOROPFRM1,VALOROPFRM2,IDOBJOFICINA,PRECOEDITADO,QTDEVOLUMEUNITARIO,IDGRD,CODVEN1,CODLOCALBN,';  //12
      aux := aux + '  REGISTROEXPORTACAO,DATARE,PRECOTOTALEDITADO,CST,VALORDESCCONDICONALITM,VALORDESPCONDICIONALITM,DATAORCAMENTO,CODTBORCAMENTO,RATEIOFRETE,RATEIOSEGURO,RATEIODESC,'; //11
      aux := aux + '  RATEIODESP,RATEIOEXTRA1,RATEIOEXTRA2,RATEIOFRETECTRC,RATEIODEDMAT,RATEIODEDSUB,RATEIODEDOUT,IDCLASSIFENERGIACOMUNIC,VALORUNTORCAMENTO,VALSERVICONFE,CODLOC,VALORBEM,VALORLIQUIDO,'; //13
      aux := aux + '  CODIGOCODIF,CODMUNSERVICO,CODETDMUNSERV,RATEIOCCUSTODEPTO,CUSTOREPOSICAO,CUSTOREPOSICAOB,VALORFINTERCEIROS,VALORFINANCGERENCIAL,CODIGOSERVICO,VALORUNITGERENCIAL,IDINTEGRACAO,';  //11
      aux := aux + '  IDTABPRECO,VALORBRUTOITEM,VALORBRUTOITEMORIG,CODCOLTBORCAMENTO,CODPUBLIC,QUANTIDADETOTAL,PRODUTOSUBSTITUTO,CODTBGRUPOORC,PRECOUNITARIOSELEC,VALORRATEIOLAN,RECCREATEDBY,RECCREATEDON,';  //12
      aux := aux + '  RECMODIFIEDBY,RECMODIFIEDON ) VALUES ( ';   //2
//      aux := aux + ' ' + QuotedStr( qConsulta.FieldByName( 'CODCOLIGADA' ).AsString )+ '  ,  ( SELECT TOP 1 IDMOV FROM TMOV WHERE CODCOLIGADA = ' + qConsulta.FieldByName( 'CODCOLIGADA' ).AsString + ' AND CAMPOLIVRE2 = ' + IntToStr( idIntegracao );
      aux := aux + ' ' + QuotedStr( qConsulta.FieldByName( 'CODCOLIGADA' ).AsString )
                 + ' , ' + qConsulta.FieldByName( 'IDMOV' ).AsString;
      aux := aux + ' , ' + QuotedStr( qConsultaItm.FieldByName( 'NSEQITMMOV' ).AsString )
                 + ' , ' + QuotedStr( qConsultaItm.FieldByName( 'NUMEROSEQUENCIAL' ).AsString );
      aux := aux + ' , ( SELECT IDPRD FROM TPRD WHERE CODIGOPRD = ' + QuotedStr( qConsultaItm.FieldByName( 'CODIGOPRD' ).AsString ) + ' AND CODCOLIGADA = ' + qConsultaItm.FieldByName( 'CODCOLIGADA' ).AsString + ' ) , '
                 + VerificaCampoSQLNulo(  qConsultaItm.FieldByName( 'CODTIP' ).AsString, True );//6
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'QUANTIDADE' ).AsFloat )
                 + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'PRECOUNITARIO' ).AsFloat );
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'PRECOTABELA' ).AsFloat )
                 + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'PERCENTUALDESC' ).AsFloat );
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'VALORDESC' ).AsFloat )
                 + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'PERCENTUALDESP' ).AsFloat );
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'VALORDESP' ).AsFloat )
                 + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', qConsultaItm.FieldByName( 'DATAEMISSAO' ).AsDateTime ) );//14

      aux := aux + ' , ' + VerificaCampoSQLNulo(qConsultaItm.FieldByName( 'CODMEN' ).AsString, True )
                 + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'NUMEROTRIBUTOS' ).AsFloat );
      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'CODTB1FAT' ).AsString, True )
                 + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'CODTB2FAT' ).AsString, True );
      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'CODTB3FAT' ).AsString, True )
                 + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'CODTB4FAT' ).AsString, True );
      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'CODTB5FAT' ).AsString, True )
                 + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'CODTB1FLX' ).AsString, True );
      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'CODTB2FLX' ).AsString, True )
                 + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'CODTB3FLX' ).AsString, True );
      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'CODTB4FLX' ).AsString, True )
                 + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'CODTB5FLX' ).AsString, True );
      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'CAMPOLIVRE' ).AsString, True )
                 + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'CODUND' ).AsString, True );
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'QUANTIDADEARECEBER' ).AsFloat );   //15

      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'CODNAT' ).AsString, True );   //30
      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'CODCPG' ).AsString, True )
                 + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', qConsultaItm.FieldByName( 'DATAENTREGA' ).AsDateTime ) );
      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'PRATELEIRA' ).AsString, True )
                 + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'IDCNT' ).AsString, False);
      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'NSEQITMCNT' ).AsString, False) ;
      aux := aux + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', qConsultaItm.FieldByName( 'DATAINIFAT' ).AsDateTime ) )
                 + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', qConsultaItm.FieldByName( 'DATAFIMFAT' ).AsDateTime ) );
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'FLAGEFEITOSALDO' ).AsFloat )
                 + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'VALORUNITARIO' ).AsFloat );
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'VALORFINANCEIRO' ).AsFloat )
                 + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'IMPRIMEMOV' ).AsFloat );
      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'CODCCUSTO' ).AsString, True )
                 + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'FLAGREPASSE' ).AsFloat );  //14

      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'ALIQORDENACAO' ).AsFloat )
                 + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'QUANTIDADEORIGINAL' ).AsFloat );   //45
      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'IDNAT' ).AsString, False)
                 + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'FLAG' ).AsString, False);
      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'CHAPA' ).AsString, True )
                 + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', qConsultaItm.FieldByName( 'INICIO' ).AsDateTime ) );
      aux := aux + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', qConsultaItm.FieldByName( 'TERMINO' ).AsDateTime ) )
                 + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', qConsultaItm.FieldByName( 'PREVINICIO' ).AsDateTime ) );
      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'STATUS' ).AsString, True )
                 + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'BLOCK' ).AsString, True );
      aux := aux + ' , ' + VerificaCampoSQLNulo(  qConsultaItm.FieldByName( 'FLAGREFATURAMENTO' ).AsString, False )
                 + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'IDCNTDESTINO' ).AsString, False);
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'NSEQITMCNTDEST' ).AsFloat )
                 + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'FATORCONVUND' ).AsFloat );
      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'IDPRJ' ).AsString, False)
                 + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'IDTRF' ).AsString, False);
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'VALORTOTALITEM' ).AsFloat );     //17

      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'VALORCODIGOPRD' ).AsString, True );
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'TIPOCODIGOPRD' ).AsFloat )
                 + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'QTDUNDPEDIDO' ).AsFloat );
      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'TRIBUTACAOECF' ).AsString, True )
                 + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'CODFILIAL' ).AsString, True );
      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'CODDEPARTAMENTO' ).AsString, True )
                 + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'IDPRDCOMPOSTO' ).AsString, False);
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'QUANTIDADESEPARADA' ).AsFloat )
                 + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'PERCENTCOMISSAO' ).AsFloat );
      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'INDICENCM' ).AsString, True )
                 + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'NCM' ).AsString, True );   //71
      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'CODRPR' ).AsString, True )
                 + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'COMISSAOREPRES' ).AsString, False);//13

      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'NSEQITMCNTMEDICAO' ).AsFloat )
                 + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'VALORESCRITURACAO' ).AsFloat );
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'VALORFINPEDIDO' ).AsFloat )
                 + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'VALORFRETECTRC' ).AsFloat );
      aux := aux + ' , ' + QuotedStr( FormataFloatSQL( qConsultaItm.FieldByName( 'VALOROPFRM1' ).AsFloat ) )
                 + ' , ' + QuotedStr( FormataFloatSQL( qConsultaItm.FieldByName( 'VALOROPFRM2' ).AsFloat ) );
      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'IDOBJOFICINA' ).AsString, True )
                 + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'PRECOEDITADO' ).AsString, True );
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'QTDEVOLUMEUNITARIO' ).AsFloat )
                 + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'IDGRD' ).AsString, False );
      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'CODVEN1' ).AsString, True )
                 + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'CODLOCALBN' ).AsString, True ); //12

      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'REGISTROEXPORTACAO' ).AsString, True );
      aux := aux + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', qConsultaItm.FieldByName( 'DATARE' ).AsDateTime ) )
                 + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'PRECOTOTALEDITADO' ).AsString, True );
      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'CST' ).AsString, True )
                 + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'VALORDESCCONDICONALITM' ).AsFloat );
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'VALORDESPCONDICIONALITM' ).AsFloat )
                 + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', qConsultaItm.FieldByName( 'DATAORCAMENTO' ).AsDateTime ) );
      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'CODTBORCAMENTO' ).AsString, True )
                 + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'RATEIOFRETE' ).AsFloat );
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'RATEIOSEGURO' ).AsFloat )
                 + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'RATEIODESC' ).AsFloat ); //11

      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'RATEIODESP' ).AsFloat )
                 + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'RATEIOEXTRA1' ).AsFloat );
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'RATEIOEXTRA2' ).AsFloat )
                 + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'RATEIOFRETECTRC' ).AsFloat );    //100
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'RATEIODEDMAT' ).AsFloat )
                 + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'RATEIODEDSUB' ).AsFloat );
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'RATEIODEDOUT' ).AsFloat )
                 + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'IDCLASSIFENERGIACOMUNIC' ).AsString, False );
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'VALORUNTORCAMENTO' ).AsFloat )
                 + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'VALSERVICONFE' ).AsFloat );
      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'CODLOC' ).AsString, True )
                 + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'VALORBEM' ).AsFloat );
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'VALORLIQUIDO' ).AsFloat );  //13

      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'CODIGOCODIF' ).AsString, True );
      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'CODMUNSERVICO' ).AsString, True )
                 + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'CODETDMUNSERV' ).AsString, True );
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'RATEIOCCUSTODEPTO' ).AsFloat )
                 + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'CUSTOREPOSICAO' ).AsFloat );
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'CUSTOREPOSICAOB' ).AsFloat )
                 + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'VALORFINTERCEIROS' ).AsFloat );
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'VALORFINANCGERENCIAL' ).AsFloat )
                 + ' , ' + QuotedStr( qConsultaItm.FieldByName( 'CODIGOSERVICO' ).AsString );
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'VALORUNITGERENCIAL' ).AsFloat )
                 + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'IDINTEGRACAO' ).AsString, True );//11


      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'IDTABPRECO' ).AsString, False)
                 + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'VALORBRUTOITEM' ).AsFloat );
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'VALORBRUTOITEMORIG' ).AsFloat )
                 + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'CODCOLTBORCAMENTO' ).AsString, False);
      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'CODPUBLIC' ).AsString, False)
                 + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'QUANTIDADETOTAL' ).AsFloat );
      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'PRODUTOSUBSTITUTO' ).AsString, True )
                 + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'CODTBGRUPOORC' ).AsString, True );
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'PRECOUNITARIOSELEC' ).AsFloat )
                 + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'VALORRATEIOLAN' ).AsInteger );
      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'RECCREATEDBY' ).AsString, True )
                 + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', qConsultaItm.FieldByName( 'RECCREATEDON' ).AsDateTime ) );//12
      aux := aux + ' , ' + VerificaCampoSQLNulo( qConsultaItm.FieldByName( 'RECMODIFIEDBY' ).AsString, True )
                 + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', qConsultaItm.FieldByName( 'RECMODIFIEDON' ).AsDateTime ) );  // 134
      aux := aux + ' ) ';

      fMain.mExport.Lines.Add(aux);

      fMain.mExport.Lines.Append( '' );

      fMain.mExport.Lines.Append(' *GO* ');

      fMain.mExport.Lines.Append( '' );

      if fMain.mExport.Lines.Count > 25000 then
      begin
        fMain.mExport.Lines.SaveToFile( ExtractFilePath( Application.ExeName ) + fMain.Usuario + FormatDateTime( 'ddmmyyyyhhmmss', Now ) + 'B.fls' );
        fMain.mExport.Lines.Clear;
      end;

      Application.ProcessMessages;

      qConsultaItm.Next;
    end;

//    InsertMov( 'CRMTMOVCENTRALIZADO', 'CODCOLIGADA;IDMOV;IDINTEGRACAO', VarArrayOf( [ fMain.Empresa, qConsulta.FieldByName( 'IDMOV' ).AsString, idIntegracao  ] ) ) ;

//    for Acelerador := 1 to 10 do
    begin
      fMain.pbSeguranca.Position := fMain.pbSeguranca.Position + 1;

      Application.ProcessMessages;

      qConsulta.Next;
    end;
  end;

  if fMain.mExport.Lines.Count > 0 then
  begin
    fMain.mExport.Lines.SaveToFile( ExtractFilePath( Application.ExeName ) + fMain.Usuario + FormatDateTime( 'ddmmyyyyhhmmss', Now ) + 'B.fls' );
    fMain.mExport.Lines.Clear;
  end;

  qConsulta.Close;
  qConsulta.Free;

  qAuxiliar.Close;
  qAuxiliar.Free;

  qConsultaCompl.Close;
  qConsultaCompl.Free;

  qConsultaItm.Close;
  qConsultaItm.Free;

  Crip.Free;
end;

procedure acertaParcela( idmov, codcoligada:integer );
var qMov, qConsulta, qUpdate: TQuery;
    valorLiquido, total, VlParcela, SomaParcelas, Diferenca: Double;
    i : Integer;
begin
  qMov := TQuery.Create(nil);
  qMov.DatabaseName := DM.CRM.DatabaseName;

  qConsulta := TQuery.Create(nil);
  qConsulta.DatabaseName := DM.CRM.DatabaseName;

  qUpdate := TQuery.Create(nil);
  qUpdate.DatabaseName := DM.CRM.DatabaseName;

  qMov.Close;
  qMov.SQL.Clear;
  qMov.SQL.Add(' SELECT IDMOV, ' +
               '        COUNT(IDLAN) TOTAL, ' +
               '        VALORLIQUIDO ' +
               '    FROM (  SELECT B.IDMOV, B.IDLAN, ' +
               '                   B.VALORORIGINAL VALORORIGINAL, ' +
               '                   A.VALORLIQUIDO  VALORLIQUIDO ' +
               '             FROM TMOV A, ' +
               '                  CRMLANCAMENTO B ' +
               '            WHERE A.CODCOLIGADA =  B.CODCOLIGADA ' +
               '              AND A.IDMOV = B.IDMOV ' +
               '              AND A.CODCOLIGADA = ' + IntToStr( codcoligada ) +
               '              AND A.IDMOV = ' + IntToStr( idmov ) +
               '              AND STATUS <> ''C'' ' +
               '        GROUP BY B.IDMOV, B.IDLAN, B.VALORORIGINAL, A.VALORLIQUIDO) X ' +
               ' WHERE VALORORIGINAL <> VALORLIQUIDO ' +
               ' GROUP BY IDMOV, VALORLIQUIDO ');
  qMov.Open;

  while not qMov.Eof do
  begin
    SomaParcelas := 0;
    valorLiquido := RoundTo(qMov.FieldByName( 'VALORLIQUIDO' ).AsFloat, -2);
    total        := qMov.FieldByName( 'TOTAL' ).AsInteger;
    VlParcela := RoundTo(valorliquido / total, -2);

    qConsulta.SQL.Add( ' SELECT IDLAN FROM CRMLANCAMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qConsulta.SQL.Add( ' AND IDMOV = ' + IntToStr( idmov ) );
    qConsulta.Open;

    i := 1;

    while not qConsulta.Eof do
    begin
      SomaParcelas := SomaParcelas + VlParcela;

      if SomaParcelas > valorLiquido then
        Diferenca := SomaParcelas - ValorLiquido
      else if (i = Total) and (SomaParcelas < valorLiquido) then
        Diferenca := SomaParcelas - ValorLiquido
      else
        Diferenca := 0;

      qUpdate.SQL.Clear;
      qUpdate.SQL.Add( ' UPDATE CRMLANCAMENTO SET VALORORIGINAL = ' + FormataFloatSQL( VlParcela - Diferenca ) );
      qUpdate.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( codcoligada ) );
      qUpdate.SQL.Add( ' AND IDLAN = ' + IntToStr( qConsulta.FieldByName( 'IDLAN' ).AsInteger ) );
      qUpdate.SQL.Add( ' AND IDMOV = ' + IntToStr( idmov ) );
      qUpdate.ExecSQL;

      qConsulta.Next;

      Inc(i);
    end;

    qMov.Next;

  end;

  { NOVA ROTINA }
  qMov.First;

  while not qMov.Eof do
  begin
    SomaParcelas := 0;
    valorLiquido := RoundTo(qMov.FieldByName( 'VALORLIQUIDO' ).AsFloat, -2);
    total        := qMov.FieldByName( 'TOTAL' ).AsInteger;
    VlParcela := RoundTo(valorliquido / total, -2);

    qConsulta.SQL.Add( ' SELECT IDLAN FROM FLAN WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qConsulta.SQL.Add( ' AND IDMOV = ' + IntToStr( idmov ) );
    qConsulta.Open;

    i := 1;

    while not qConsulta.Eof do
    begin
      SomaParcelas := SomaParcelas + VlParcela;

      if SomaParcelas > valorLiquido then
        Diferenca := SomaParcelas - ValorLiquido
      else if (i = Total) and (SomaParcelas < valorLiquido) then
        Diferenca := SomaParcelas - ValorLiquido
      else
        Diferenca := 0;

      qUpdate.SQL.Clear;
      qUpdate.SQL.Add( ' UPDATE FLAN SET VALORORIGINAL = ' + FormataFloatSQL( VlParcela - Diferenca ) );
      qUpdate.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( codcoligada ) );
      qUpdate.SQL.Add( ' AND IDLAN = ' + IntToStr( qConsulta.FieldByName( 'IDLAN' ).AsInteger ) );
      qUpdate.SQL.Add( ' AND IDMOV = ' + IntToStr( idmov ) );
      qUpdate.ExecSQL;

      qConsulta.Next;

      Inc(i);
    end;

    qMov.Next;

  end;

  qUpdate.Close;
  qUpdate.Free;

  qMov.Close;
  qMov.Free;

  qConsulta.Close;
  qConsulta.Free;

end;

procedure CancelaPedidoDelphi(Pedidos: String);
var qryUpdateIB : TQuery;
begin
  qryUpdateIB := TQuery.Create( nil );
  qryUpdateIB.DatabaseName := dmEmbracal.dbIB.DatabaseName;

  try
    qryUpdateIB.Close;
    qryUpdateIB.SQL.Clear;
    qryUpdateIB.SQL.Add('UPDATE PEDIDO SET PEDSIT = 1, PEDCENTSTATUS = 2 WHERE PEDNUM IN (' + Pedidos + ')');
    qryUpdateIB.ExecSQL;
  finally
    qryUpdateIB.Free;
  end;  
end;

procedure geratxtClientes;
var aux: string;
    qConsulta, qConsultaItm : TQuery;
    idIntegracao: integer;
    Crip: TLbBlowfish;
begin
  Crip := TLbBlowfish.Create(nil);
  Crip.GenerateKey( 'crm sistemas' );

  qConsulta := TQuery.Create(nil);
  qConsulta.DatabaseName := DM.CRM.DatabaseName;

  qConsultaItm := TQuery.Create(nil);
  qConsultaItm.DatabaseName := DM.CRM.DatabaseName;

  qConsulta.Close;
  qConsulta.SQL.Clear;
  qConsulta.SQL.Add( ' SELECT ISNULL(PRODUTORRURAL, ''F'') PRODUTORRURAL, * FROM FCFO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qConsulta.SQL.Add( ' AND CODCFO NOT IN ( SELECT CODCFO FROM CRMFCFOCENTRALIZADO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qConsulta.SQL.Add( ' ) ' );
  qConsulta.Open;

  fMain.pbSeguranca.Position := 0;

  if qConsulta.RecordCount <> -1 then
    fMain.pbSeguranca.Max := qConsulta.RecordCount
  else
    fMain.pbSeguranca.Max := 0;
  
  while not qConsulta.Eof do
  begin
    idIntegracao := valorAutomatico( 'IDINTEGRACAO0', 'Z' );

    aux := ' INSERT INTO FCFO ( CODCOLIGADA, CODCFO, CAMPOALFAOP2, NOMEFANTASIA, NOME, CGCCFO, INSCRESTADUAL, PAGREC, RUA, NUMERO , COMPLEMENTO, BAIRRO, CIDADE, CODETD, CEP, TELEFONE, RUAPGTO, NUMEROPGTO, COMPLEMENTOPGTO, BAIRROPGTO,' ;
    aux := aux + ' CIDADEPGTO, CODETDPGTO, CEPPGTO, TELEFONEPGTO, RUAENTREGA, NUMEROENTREGA, COMPLEMENTREGA, BAIRROENTREGA, CIDADEENTREGA, CODETDENTREGA, CEPENTREGA, TELEFONEENTREGA, FAX, TELEX, EMAIL,' ;
    aux := aux + ' CONTATO, CODTCF, ATIVO, LIMITECREDITO, VALORULTIMOLAN, TIPOINSCRCNAB, SIMBMOEDAINDEX, DATAULTALTERACAO, DATACRIACAO, DATAULTMOVIMENTO, CONTEVENTOCONTAB, CAMPOLIVRE, CAMPOALFAOP1,' ;
    aux := aux + ' CAMPOALFAOP3, VALOROP1, VALOROP2, VALOROP3, DATAOP1, DATAOP2, DATAOP3, CODTRA, CHAPA, STATUSCOTACAO, DTINICATIVIDADES, PATRIMONIO, NUMFUNCIONARIOS, CODCOLCHAVESESTRANG,' ;
    aux := aux + ' CODCOLTCF, FAXDEDICADO, CODMUNICIPIO, CODCOLCONTAGER, CODCONTAGER, FORMAPAGAMENTO, IDENTPORCNPJ, INSCRMUNICIPAL, PESSOAFISOUJUR, CONTATOPGTO, CONTATOENTREGA, PAIS, PAISPAGTO, PAISENTREGA,' ;
    aux := aux + ' ULTIMODOCUMENTO, CONTRIBUINTE, CFOIMOB, TIPODOC, CODFINALIDADE, AGRUPCOB, CODCARGO, CODVINCULO, ENDCOBC, CIDENTIDADE, CI_ORGAO, CI_UF, CODPROF, CODPAGTOGPS, FAXENTREGA, EMAILENTREGA,' ;
    aux := aux + ' FAXPGTO, EMAILPGTO, SATISFACAO, VALFRETE, TPTOMADOR, CONTRIBUINTEISS, NUMDEPENDENTES, EMPRESA, ESTADOCIVIL, CODCOLCXA, CODCXA, PRODUTORRURAL, USUARIOALTERACAO, SUFRAMA, CODMUNICIPIOPGTO,' ;
    aux := aux + ' CODMUNICIPIOENTREGA, ORGAOPUBLICO, TELEFONECOMERCIAL, CAIXAPOSTAL, CAIXAPOSTALENTREGA, CAIXAPOSTALPAGAMENTO, CATEGORIAAUTONOMO, CBOAUTONOMO, CIAUTONOMO, IDCFO, CODIGOINSS, VROUTRASDEDUCOESIRRF,' ;
    aux := aux + ' CODRECEITA, CEI, OPTANTEPELOSIMPLES, TIPORUA,' ;
    aux := aux + ' TIPOBAIRRO, REGIMEISS, RETENCAOISS, DTNASCIMENTO, USUARIOCRIACAO, TIPOOPCOMBUSTIVEL, INSCRESTADUALST, LOCALIDADE, LOCALIDADEPGTO, LOCALIDADEENTREGA, TIPORUAPGTO, TIPORUAENTREGA, TIPOBAIRROPGTO, TIPOBAIRROENTREGA,' ;
    aux := aux + ' PORTE, RAMOATIV, NIT, CEPCAIXAPOSTAL, NUMDIASATRASO, IDPAIS, IDPAISPGTO, IDPAISENTREGA, TIPOCONTRIBUINTEINSS, NACIONALIDADE, CODCOLCFOFISCAL, IDCFOFISCAL, EMAILFISCAL, CALCULAAVP,CODUSUARIOACESSO,' ;
    aux := aux + ' RECCREATEDBY, RECCREATEDON, RECMODIFIEDBY, RECMODIFIEDON ) VALUES ( ' ;
    //INICIO PRIMEIRA LINHA -->
    aux := aux + ' ' + FormataFloatSQL( qConsulta.FieldByName( 'CODCOLIGADA' ).AsFloat )+ ' , ' + QuotedStr( qConsulta.FieldByName( 'CODCFO' ).AsString ) + ' , ' + IntToStr( idIntegracao );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'NOMEFANTASIA' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'NOME' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CGCCFO' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'INSCRESTADUAL' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'PAGREC' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'RUA' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'NUMERO' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'COMPLEMENTO' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'BAIRRO' ).AsString );

    if Trim(qConsulta.FieldByName( 'CIDADE' ).AsString) <> '' then
      aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CIDADE' ).AsString )
    else
      aux := aux + ' , ' + 'NULL';

    if Trim(qConsulta.FieldByName( 'CODETD' ).AsString) <> '' then
      aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODETD' ).AsString )
    else
      aux := aux + ' , ' + 'NULL';

    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CEP' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'TELEFONE' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'RUAPGTO' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'NUMEROPGTO' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'COMPLEMENTOPGTO' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'BAIRROPGTO' ).AsString );
    // <--FIM PRIMEIRA LINHA
    // SEGUNDA LINHA -->

    if Trim(qConsulta.FieldByName( 'CIDADEPGTO' ).AsString) <> '' then
      aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CIDADEPGTO' ).AsString )
    else
      aux := aux + ' , ' + 'NULL';

    if Trim(qConsulta.FieldByName( 'CODETDPGTO' ).AsString) <> '' then
      aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODETDPGTO' ).AsString )
    else
      aux := aux + ' , ' + 'NULL';

    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CEPPGTO' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'TELEFONEPGTO' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'RUAENTREGA' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'NUMEROENTREGA' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'COMPLEMENTREGA' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'BAIRROENTREGA' ).AsString );

    if Trim(qConsulta.FieldByName( 'CIDADEENTREGA' ).AsString) <> '' then
      aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CIDADEENTREGA' ).AsString )
    else
      aux := aux + ' , ' + 'NULL';

    if Trim(qConsulta.FieldByName( 'CODETDENTREGA' ).AsString) <> '' then
      aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODETDENTREGA' ).AsString )
    else
      aux := aux + ' , ' + 'NULL';

    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CEPENTREGA' ).AsString );

    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'TELEFONEENTREGA' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'FAX' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'TELEX' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'EMAIL' ).AsString );
    //<--SEGUNDA lINHA
    //TERCEIRA LINHA -->
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CONTATO' ).AsString );

    if Trim(qConsulta.FieldByName( 'CODTCF' ).AsString) <> '' then
      aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODTCF' ).AsString )
    else
      aux := aux + ' , ' + 'NULL';

    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'ATIVO' ).AsString );
    aux := aux + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'LIMITECREDITO' ).AsFloat ) + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALORULTIMOLAN' ).AsFloat );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'TIPOINSCRCNAB' ).AsString );

    if Trim(qConsulta.FieldByName( 'SIMBMOEDAINDEX' ).AsString) <> '' then
      aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'SIMBMOEDAINDEX' ).AsString )
    else
      aux := aux + ' , ' + 'NULL';

    aux := aux + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY',qConsulta.FieldByName( 'DATAULTALTERACAO' ).AsDateTime ) ) + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY',qConsulta.FieldByName( 'DATACRIACAO' ).AsDateTime ) );
    aux := aux + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY',qConsulta.FieldByName( 'DATAULTMOVIMENTO' ).AsDateTime ) ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'CONTEVENTOCONTAB' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CAMPOLIVRE' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'CAMPOALFAOP1' ).AsString );
    //<--TERCEIRA LINHA
    //QUARTA LINHA -->
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CAMPOALFAOP3' ).AsString );
    aux := aux + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALOROP1' ).AsFloat ) + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALOROP2' ).AsFloat );
    aux := aux + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALOROP3' ).AsFloat ) + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY',qConsulta.FieldByName( 'DATAOP1' ).AsDateTime ) );
    aux := aux + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', qConsulta.FieldByName( 'DATAOP2' ).AsDateTime ) ) + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY',qConsulta.FieldByName( 'DATAOP3' ).AsDateTime ) );

    if Trim(qConsulta.FieldByName( 'CODTRA' ).AsString) <> '' then
      aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODTRA' ).AsString )
    else
      aux := aux + ' , ' + 'NULL';

    if Trim(qConsulta.FieldByName( 'CHAPA' ).AsString) <> '' then
      aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CHAPA' ).AsString )
    else
      aux := aux + ' , ' + 'NULL';

    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'STATUSCOTACAO' ).AsString ) + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', qConsulta.FieldByName( 'DTINICATIVIDADES' ).AsDateTime ) );
    aux := aux + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'PATRIMONIO' ).AsFloat ) + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'NUMFUNCIONARIOS' ).AsFloat );


    if Trim(qConsulta.FieldByName( 'CODCOLCHAVESESTRANG' ).AsString) <> '' then
      aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODCOLCHAVESESTRANG' ).AsString )
    else
      aux := aux + ' , ' + 'NULL';

    //<--QUARTA LINHA
    //QUINTA LINHA -->
    aux := aux + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'CODCOLTCF' ).AsFloat );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'FAXDEDICADO' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODMUNICIPIO' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODCOLCONTAGER' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODCONTAGER' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'FORMAPAGAMENTO' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'IDENTPORCNPJ' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'INSCRMUNICIPAL' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'PESSOAFISOUJUR' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CONTATOPGTO' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'CONTATOENTREGA' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'PAIS' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'PAISPAGTO' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'PAISENTREGA' ).AsString );
    //<--QUINTA LINHA
    //SEXTA LINHA -->
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'ULTIMODOCUMENTO' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'CONTRIBUINTE' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CFOIMOB' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'TIPODOC' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODFINALIDADE' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'AGRUPCOB' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODCARGO' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODVINCULO' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'ENDCOBC' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'CIDENTIDADE' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CI_ORGAO' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'CI_UF' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODPROF' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODPAGTOGPS' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'FAXENTREGA' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'EMAILENTREGA' ).AsString );
    //<--SEXTA LINHA
    //SETIMA LINHA -->
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'FAXPGTO' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'EMAILPGTO' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'SATISFACAO' ).AsString ) + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALFRETE' ).AsFloat );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'TPTOMADOR' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'CONTRIBUINTEISS' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'NUMDEPENDENTES' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'EMPRESA' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'ESTADOCIVIL' ).AsString ) + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'CODCOLCXA' ).AsFloat );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODCXA' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'PRODUTORRURAL' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'USUARIOALTERACAO' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'SUFRAMA' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODMUNICIPIOPGTO' ).AsString );
    //<--SETIMA LINHA
    //OITAVA LINHA -->
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODMUNICIPIOENTREGA' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'ORGAOPUBLICO' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'TELEFONECOMERCIAL' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CAIXAPOSTAL' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'CAIXAPOSTALENTREGA' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CAIXAPOSTALPAGAMENTO' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'CATEGORIAAUTONOMO' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CBOAUTONOMO' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'CIAUTONOMO' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'IDCFO' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODIGOINSS' ).AsString );
    aux := aux + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VROUTRASDEDUCOESIRRF' ).AsFloat );
    //<--OITAVA LINHA
    //NONA LINHA -->

    if Trim(qConsulta.FieldByName( 'CODRECEITA' ).AsString) <> '' then
      aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODRECEITA' ).AsString )
    else
      aux := aux + ' , ' + 'NULL';

    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CEI' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'OPTANTEPELOSIMPLES' ).AsString );

    if Trim(qConsulta.FieldByName( 'TIPORUA' ).AsString) <> '' then
      aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'TIPORUA' ).AsString )
    else
      aux := aux + ' , ' + 'NULL';

    //<--NONA LINHA
    //DECIMA LINHA-->

    if Trim(qConsulta.FieldByName( 'TIPOBAIRRO' ).AsString) <> '' then
      aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'TIPOBAIRRO' ).AsString )
    else
      aux := aux + ' , ' + 'NULL';

    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'REGIMEISS' ).AsString ) + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'RETENCAOISS' ).AsFloat );
    aux := aux + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', qConsulta.FieldByName( 'DTNASCIMENTO' ).AsDateTime ) ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'USUARIOCRIACAO' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'TIPOOPCOMBUSTIVEL' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'INSCRESTADUALST' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'LOCALIDADE' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'LOCALIDADEPGTO' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'LOCALIDADEENTREGA' ).AsString );

    if Trim(qConsulta.FieldByName( 'TIPORUAPGTO' ).AsString) <> '' then
      aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'TIPORUAPGTO' ).AsString )
    else
      aux := aux + ' , ' + 'NULL';

    if Trim(qConsulta.FieldByName( 'TIPORUAENTREGA' ).AsString) <> '' then
      aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'TIPORUAENTREGA' ).AsString )
    else
      aux := aux + ' , ' + 'NULL';

    if Trim(qConsulta.FieldByName( 'TIPOBAIRROPGTO' ).AsString) <> '' then
      aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'TIPOBAIRROPGTO' ).AsString )
    else
      aux := aux + ' , ' + 'NULL';

    if Trim(qConsulta.FieldByName( 'TIPOBAIRROENTREGA' ).AsString) <> '' then
      aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'TIPOBAIRROENTREGA' ).AsString )
    else
      aux := aux + ' , ' + 'NULL';

    //<--DECIMA LINHA
    //DECIMA PRIMEIRA LINHA -->
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'PORTE' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'RAMOATIV' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'NIT' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CEPCAIXAPOSTAL' ).AsString ) + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'NUMDIASATRASO' ).AsFloat );

    if Trim(qConsulta.FieldByName( 'IDPAIS' ).AsString) <> '' then
      aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'IDPAIS' ).AsString )
    else
      aux := aux + ' , ' + 'NULL';

    if Trim(qConsulta.FieldByName( 'IDPAISPGTO' ).AsString) <> '' then
      aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'IDPAISPGTO' ).AsString )
    else
      aux := aux + ' , ' + 'NULL';

    if Trim(qConsulta.FieldByName( 'IDPAISENTREGA' ).AsString) <> '' then
      aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'IDPAISENTREGA' ).AsString )
    else
      aux := aux + ' , ' + 'NULL';

    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'TIPOCONTRIBUINTEINSS' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'NACIONALIDADE' ).AsString );

    if Trim(qConsulta.FieldByName( 'CODCOLCFOFISCAL' ).AsString) <> '' then
      aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODCOLCFOFISCAL' ).AsString )
    else
      aux := aux + ' , ' + 'NULL';

    if Trim(qConsulta.FieldByName( 'IDCFOFISCAL' ).AsString) <> '' then
      aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'IDCFOFISCAL' ).AsString )
    else
      aux := aux + ' , ' + 'NULL';

    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'EMAILFISCAL' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CALCULAAVP' ).AsString );

    if Trim(qConsulta.FieldByName( 'CODUSUARIOACESSO' ).AsString) <> '' then
      aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODUSUARIOACESSO' ).AsString )
    else
      aux := aux + ' , ' + 'NULL';

    //<--DECIMA PRIMEIRA LINHA
    //DECIMA SEGUNDA LINHA -->
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'RECCREATEDBY' ).AsString ) + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', qConsulta.FieldByName( 'RECCREATEDON' ).AsDateTime ) );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'RECMODIFIEDBY' ).AsString ) + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', qConsulta.FieldByName( 'RECMODIFIEDON' ).AsDateTime ) );
    aux := aux + ' ) ';


    fMain.mExport.Lines.Add(aux);

    fMain.mExport.Lines.Append( '' );

    fMain.mExport.Lines.Append(' *GO* ');

    fMain.mExport.Lines.Append( '' );

    qConsultaItm.Close;
    qConsultaItm.SQL.Clear;
    qConsultaItm.SQL.Add( ' SELECT * FROM FCFOCOMPL WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qConsultaItm.SQL.Add( ' AND CODCFO = ' + QuotedStr( qConsulta.FieldByName( 'CODCFO' ).AsString ) );
    qConsultaItm.Open;

    aux := ' INSERT INTO FCFOCOMPL ( CODCOLIGADA,CODCFO,FPECAS,MSGBLOQUEIO,RECCREATEDBY,RECCREATEDON,RECMODIFIEDBY,RECMODIFIEDON,INDNATRET,TCF_BKP,TCFBKP,IDINTEGRACAO )' ;
    aux := aux + ' VALUES (  ' + QuotedStr( qConsultaItm.FieldByName( 'CODCOLIGADA' ).AsString ) + ' , ' + QuotedStr( qConsultaItm.FieldByName( 'CODCFO' ).AsString ) ;
    aux := aux + ' , ' + QuotedStr( qConsultaItm.FieldByName( 'FPECAS' ).AsString ) + ' , ' + QuotedStr( qConsultaItm.FieldByName( 'MSGBLOQUEIO' ).AsString ) ;
    aux := aux + ' , ' + QuotedStr( qConsultaItm.FieldByName( 'RECCREATEDBY' ).AsString ) + ' , ' + QuotedStr(  FormatDateTime( 'MM/DD/YYYY', qConsultaItm.FieldByName( 'RECCREATEDON' ).AsDateTime ) ) ;
    aux := aux + ' , ' + QuotedStr( qConsultaItm.FieldByName( 'RECMODIFIEDBY' ).AsString ) + ' , ' + QuotedStr(  FormatDateTime( 'MM/DD/YYYY', qConsultaItm.FieldByName( 'RECMODIFIEDON' ).AsDateTime ) ) ;
    aux := aux + ' , ' + QuotedStr( qConsultaItm.FieldByName( 'INDNATRET' ).AsString ) + ' , ' + QuotedStr( qConsultaItm.FieldByName( 'TCF_BKP' ).AsString ) ;
    aux := aux + ' , ' + QuotedStr( qConsultaItm.FieldByName( 'TCFBKP' ).AsString ) + ' , ' + IntToStr( idIntegracao );
    aux := aux + ' ) ';

    fMain.mExport.Lines.Add(aux);

    fMain.mExport.Lines.Append( '' );

    fMain.mExport.Lines.Append(' *GO* ');

    fMain.mExport.Lines.Append( '' );

//    InsertMov( 'CRMFCFOCENTRALIZADO', 'CODCOLIGADA;CODCFO;IDINTEGRACAO', VarArrayOf( [ fMain.Empresa, qConsulta.FieldByName( 'CODCFO' ).AsString, idIntegracao  ] ) ) ;

    if fMain.mExport.Lines.Count > 25000 then
    begin
      fMain.mExport.Lines.SaveToFile( ExtractFilePath( Application.ExeName ) + fMain.Usuario + FormatDateTime( 'ddmmyyyyhhmmss', Now ) + 'A.fls' );
      fMain.mExport.Lines.Clear;
    end;

//    for Acelerador := 1 to 10000 do
    begin
      fMain.pbSeguranca.Position := fMain.pbSeguranca.Position + 1;

      Application.ProcessMessages;

      qConsulta.Next;
    end;
  end;

  if fMain.mExport.Lines.Count > 0 then
  begin
    fMain.mExport.Lines.SaveToFile( ExtractFilePath( Application.ExeName ) + fMain.Usuario + FormatDateTime( 'ddmmyyyyhhmmss', Now ) + 'A.fls' );
    fMain.mExport.Lines.Clear;
  end;

  qConsulta.Close;
  qConsulta.Free;

  qConsultaItm.Close;
  qConsultaItm.Free;

  Crip.Free;
end;

procedure geratxtProdutos;
var aux: string;
    qConsulta, qConsultadef : TQuery;
    idprd: integer;
    idIntegracao: integer;
    Crip: TLbBlowfish;
begin
  Crip := TLbBlowfish.Create(nil);
  Crip.GenerateKey( 'crm sistemas' );
  idprd := 0;

  qConsulta := TQuery.Create(nil);
  qConsulta.DatabaseName := DM.CRM.DatabaseName;

  qConsulta.Close;
  qConsulta.SQL.Clear;
  qConsulta.SQL.Add( ' SELECT * FROM TPRODUTO WHERE ( CODCOLPRD = 0 OR CODCOLPRD = ' + IntToStr( fMain.Empresa ) );
  qConsulta.SQL.Add( ' ) AND IDPRD NOT IN ( SELECT IDPRD FROM CRMTPRDCENTRALIZADO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qConsulta.SQL.Add( ' ) ' );
  qConsulta.Open;

  qConsultadef := TQuery.Create(nil);
  qConsultadef.DatabaseName := DM.CRM.DatabaseName;

  fMain.pbSeguranca.Position := 0;

  if qConsulta.RecordCount <> -1 then
    fMain.pbSeguranca.Max := qConsulta.RecordCount
  else
    fMain.pbSeguranca.Max := 0;
  
  while not qConsulta.Eof do
  begin
    idIntegracao := valorAutomatico( 'IDINTEGRACAO0', 'Z' );

    //--PESOLIQUIDO,PESOBRUTO,COMPRIMENTO,ESPESSURA,LARGURA,IDPRODUTORELAC,TEMPO,INATIVO,IDIMAGEM,TEMPOVALIDADE

    aux := ' INSERT INTO TPRODUTO ( CODCOLPRD,IDPRD,CAMPOLIVRE2,CODIGOPRD,NOMEFANTASIA,CODIGOREDUZIDO,ULTIMONIVEL,TIPO,DESCRICAO,DESCRICAOAUX,CODIGOAUXILIAR,REFERENCIACCF, ';
    aux := aux + 'NUMEROCCF,REFERENCIACP,DESCRICAOCP,PESOLIQUIDO,PESOBRUTO,COMPRIMENTO,ESPESSURA,LARGURA,COR,OBSERVACAO,DTCADASTRAMENTO,';
    aux := aux + 'CAMPOLIVRE,CAMPOLIVRE3,IDPRODUTORELAC,TEMPO,INATIVO,PESAVEL,DATAULTALTERACAO,IDIMAGEM,DIAMETRO,CODUSUARIO,';
    aux := aux + 'TEMPOVALIDADE,USUARIOCRIACAO,QTDEVOLUME,CODIGOEX,SERVICOPRODUTORMOFFICINA,PRODUTOEPI,PRODUTOBASE,NUMEROTRIBUTOS,EPERIODICO,';
    aux := aux + 'BLOCK,DATAEXTRA1,DATAEXTRA2,CONTROLADOPORLOTE,MASCARANUMSERIE,USANUMSERIE,VALIDADEMINIMA,RECCREATEDBY,RECCREATEDON,';
    aux := aux + 'RECMODIFIEDBY,RECMODIFIEDON ) VALUES ( ' ;
//    aux := aux + '   ' + QuotedStr( qConsulta.FieldByName( 'CODCOLPRD' ).AsString )+ ' , ( SELECT ISNULL( MAX( IDPRD ) , 0 ) + 1 FROM TPRODUTO ) ' + ' , ' + IntToStr( idIntegracao );
    aux := aux + '   ' + QuotedStr( qConsulta.FieldByName( 'CODCOLPRD' ).AsString )+ ' , ' + qConsulta.FieldByName( 'IDPRD' ).AsString + ' , ' + IntToStr( idIntegracao );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODIGOPRD' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'NOMEFANTASIA' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODIGOREDUZIDO' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'ULTIMONIVEL' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'TIPO' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'DESCRICAO' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'DESCRICAOAUX' ).AsString ) + ' , ' + QuotedStr( qCoNsulta.FieldByName( 'CODIGOAUXILIAR' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'REFERENCIACCF' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'NUMEROCCF' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'REFERENCIACP' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'DESCRICAOCP' ).AsString );
    aux := aux + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'PESOLIQUIDO' ).AsFloat ) + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'PESOBRUTO' ).AsFloat );
    aux := aux + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'COMPRIMENTO' ).AsFloat ) + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'ESPESSURA' ).AsFloat );
    aux := aux + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'LARGURA' ).AsFloat ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'COR' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'OBSERVACAO' ).AsString ) + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsulta.FieldByName( 'DTCADASTRAMENTO' ).AsDateTime ) );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CAMPOLIVRE' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CAMPOLIVRE3' ).AsString ) + ' , NULL ';
    aux := aux + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'TEMPO' ).AsFloat ) + ' , ' + IntToStr( qConsulta.FieldByName( 'INATIVO' ).AsInteger );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'PESAVEL' ).AsString ) + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsulta.FieldByName( 'DATAULTALTERACAO' ).AsDateTime ) );
    aux := aux + ' , NULL , ' + FormataFloatSQL( qConsulta.FieldByName( 'DIAMETRO' ).AsFloat );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODUSUARIO' ).AsString ) + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'TEMPOVALIDADE' ).AsFloat );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'USUARIOCRIACAO' ).AsString ) + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'QTDEVOLUME' ).AsFloat );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODIGOEX' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'SERVICOPRODUTORMOFFICINA' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'PRODUTOEPI' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'PRODUTOBASE' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'NUMEROTRIBUTOS' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'EPERIODICO' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'BLOCK' ).AsString ) + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsulta.FieldByName( 'DATAEXTRA1' ).AsDateTime ) )+ ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsulta.FieldByName( 'DATAEXTRA2' ).AsDateTime ) );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CONTROLADOPORLOTE' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'MASCARANUMSERIE' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'USANUMSERIE' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'VALIDADEMINIMA' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'RECCREATEDBY' ).AsString ) ;
    aux := aux + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', qConsulta.FieldByName( 'RECCREATEDON' ).AsDateTime ) );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'RECMODIFIEDBY' ).AsString ) + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', qConsulta.FieldByName( 'RECMODIFIEDON' ).AsDateTime ) );
    aux := aux + ' ) ';

    fMain.mExport.Lines.Add(aux);

    fMain.mExport.Lines.Append( '' );

    fMain.mExport.Lines.Append(' *GO* ');

    fMain.mExport.Lines.Append( '' );

    qConsultadef.Close;
    qConsultadef.SQL.Clear;
    qConsultadef.SQL.Add( ' SELECT * FROM TPRODUTODEF WHERE IDPRD = ' +  qConsulta.FieldByName( 'IDPRD' ).AsString );
    qConsultadef.Open;

    aux := ' INSERT INTO TPRODUTODEF ( CODCOLIGADA,IDPRD,CODFAB,NUMNOFABRIC,PRECO1,PRECO2,PRECO3,PRECO4,PRECO5,DATABASEPRECO1,DATABASEPRECO2,DATABASEPRECO3,'; //12
    aux := aux + 'DATABASEPRECO4,DATABASEPRECO5,CODMOEPRECO1,CODMOEPRECO2,CODMOEPRECO3,CODMOEPRECO4,CODMOEPRECO5,CODUNDCONTROLE,CODCPG,';  //9
    aux := aux + 'MARGEMLUCROFISC,FATORREDUCAOICMS,ESTOQUEMINIMO1,ESTOQUEMAXIMO1,ESTOQUEMINIMO2,ESTOQUEMAXIMO2,ESTOQUEMINIMO3,'; //7
    aux := aux + 'ESTOQUEMAXIMO3,PONTODEPEDIDO1,PONTODEPEDIDO2,PONTODEPEDIDO3,PERCENTCOMISSAO,DESCONTOCOMPRA,DESCONTOVENDA,';   //7
    aux := aux + 'CUSTOUNITARIO,DTCUSTOUNITARIO,CODTIP,CODTB1FAT,CODTB2FAT,CODTB3FAT,CODTB4FAT,CODTB5FAT,MARGEMBRUTALUCRO,'; //9
    aux := aux + 'SALDOGERALFISICO,PERCENTCOMISSAO2,CODUNDCOMPRA,CODUNDVENDA,RECALCCUSTOMEDIO,CUSTOMEDIO,DATACUSTOMEDIO,'; //7
    aux := aux + 'DTULTIMACOMPRA,TIPOCONTA,SALDOGERALFINANC,DTULTIMACOMPRAB,CUSTOREPOSICAOB,CUSTOREPOSICAO,';//6
    aux := aux + 'LOCALDESCARGA,CODCOLCONTAGER,CODCONTAGER,USANUMDECPRECO,NUMDECPRECO,CLASSEFISCALECF,MULTIPLOPRD,CODTIPOAPL,'; //8
    aux := aux + 'CODDIEF,TOLERANCIASUP,TOLERANCIAINF,CODGRUPO,TRIBUTACAOECF,TIPOCALCULOCUSTO,CUSTOPADRAO,REPASSEFABRIC,'; //8
    aux := aux + 'INVENTARIOFISCAL,CODGRUPOBEM,GRPFATURAMENTO,TOLINFPRECO,TOLSUPPRECO,MULTIPLOQTDECOMPRADA,MULTIPLOPRDVENDA,';  //7
    aux := aux + 'CODTBORCAMENTO,IDPRDFISCALS,IDPRDFISCALE,CODCOLTBORCAMENTO,RECALCSALDO1,RECALCSALDO2,RECALCSALDO3,RECALCSALDO4,'; //8
    aux := aux + 'RECALCSALDO5,RECALCSALDO6,RECALCSALDO7,RECALCSALDO8,RECALCSALDO9,RECALCSALDO10,DATAPRIMEIRAALT,IDGRD,CODGRD,'; //9
    aux := aux + 'CODCOLUNA,CODLINHA,RECCREATEDBY,RECCREATEDON,RECMODIFIEDBY,RECMODIFIEDON ) VALUES ( ' ;  //6
//    CODCOLIGADA,IDPRD,CODFAB,NUMNOFABRIC,PRECO1,PRECO2,PRECO3,PRECO4,PRECO5,DATABASEPRECO1,DATABASEPRECO2,DATABASEPRECO3,
//    aux := aux + '   ' + QuotedStr( qConsultadef.FieldByName( 'CODCOLIGADA' ).AsString ) + ' , ( SELECT TOP 1 IDPRD FROM TPRODUTO WHERE  CODIGOPRD = ' + QuotedStr( qConsulta.FieldByName( 'CODIGOPRD' ).AsString ) + ' AND CODCOLPRD = ' + qConsulta.FieldByName( 'CODCOLPRD' ).AsString + ' ) ' ;
    aux := aux + '   ' + QuotedStr( qConsultadef.FieldByName( 'CODCOLIGADA' ).AsString ) + ' , ' +  qConsultadef.FieldByName( 'IDPRD' ).AsString;
    aux := aux + ' , ' + QuotedStr( qConsultadef.FieldByName( 'CODFAB' ).AsString ) + ' , ' + QuotedStr( qConsultadef.FieldByName( 'NUMNOFABRIC' ).AsString );
    aux := aux + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'PRECO1' ).AsFloat ) + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'PRECO2' ).AsFloat );
    aux := aux + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'PRECO3' ).AsFloat ) + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'PRECO4' ).AsFloat );
    aux := aux + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'PRECO5' ).AsFloat ) + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsultadef.FieldByName( 'DATABASEPRECO1' ).AsDateTime ) );
    aux := aux + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsultadef.FieldByName( 'DATABASEPRECO2' ).AsDateTime ) ) + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsultadef.FieldByName( 'DATABASEPRECO3' ).AsDateTime ) ); //12
//    DATABASEPRECO4,DATABASEPRECO5,CODMOEPRECO1,CODMOEPRECO2,CODMOEPRECO3,CODMOEPRECO4,CODMOEPRECO5,CODUNDCONTROLE,CODCPG,
    aux := aux + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsultadef.FieldByName( 'DATABASEPRECO4' ).AsDateTime ) ) + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsultadef.FieldByName( 'DATABASEPRECO5' ).AsDateTime ) );
    aux := aux + ' , ' + QuotedStr( qConsultadef.FieldByName( 'CODMOEPRECO1' ).AsString ) + ' , ' + QuotedStr( qConsultadef.FieldByName( 'CODMOEPRECO2' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsultadef.FieldByName( 'CODMOEPRECO3' ).AsString ) + ' , ' + QuotedStr( qConsultadef.FieldByName( 'CODMOEPRECO4' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsultadef.FieldByName( 'CODMOEPRECO5' ).AsString ) + ' , ' + QuotedStr( qConsultadef.FieldByName( 'CODUNDCONTROLE' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsultadef.FieldByName( 'CODCPG' ).AsString );//9
//    MARGEMLUCROFISC,FATORREDUCAOICMS,ESTOQUEMINIMO1,ESTOQUEMAXIMO1,ESTOQUEMINIMO2,ESTOQUEMAXIMO2,ESTOQUEMINIMO3,
    aux := aux + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'MARGEMLUCROFISC' ).AsFloat );
    aux := aux + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'FATORREDUCAOICMS' ).AsFloat ) + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'ESTOQUEMINIMO1' ).AsFloat )+ ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'ESTOQUEMAXIMO1' ).AsFloat );
    aux := aux + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'ESTOQUEMINIMO2' ).AsFloat ) + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'ESTOQUEMAXIMO2' ).AsFloat );
    aux := aux + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'ESTOQUEMINIMO3' ).AsFloat );//7
// ESTOQUEMAXIMO3,PONTODEPEDIDO1,PONTODEPEDIDO2,PONTODEPEDIDO3,PERCENTCOMISSAO,DESCONTOCOMPRA,DESCONTOVENDA,
    aux := aux + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'ESTOQUEMAXIMO3' ).AsFloat );
    aux := aux + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'PONTODEPEDIDO1' ).AsFloat ) + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'PONTODEPEDIDO2' ).AsFloat );
    aux := aux + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'PONTODEPEDIDO3' ).AsFloat ) + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'PERCENTCOMISSAO' ).AsFloat );
    aux := aux + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'DESCONTOCOMPRA' ).AsFloat ) + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'DESCONTOVENDA' ).AsFloat ); //7
//   CUSTOUNITARIO,DTCUSTOUNITARIO,CODTIP,CODTB1FAT,CODTB2FAT,CODTB3FAT,CODTB4FAT,CODTB5FAT,MARGEMBRUTALUCRO,
    aux := aux + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'CUSTOUNITARIO' ).AsFloat ) + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsultadef.FieldByName( 'DTCUSTOUNITARIO' ).AsDateTime ) );
    aux := aux + ' , ' + QuotedStr( qConsultadef.FieldByName( 'CODTIP' ).AsString ) + ' , ' + QuotedStr( qConsultadef.FieldByName( 'CODTB1FAT' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsultadef.FieldByName( 'CODTB2FAT' ).AsString ) + ' , ' + QuotedStr( qConsultadef.FieldByName( 'CODTB3FAT' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsultadef.FieldByName( 'CODTB4FAT' ).AsString ) + ' , ' + QuotedStr( qConsultadef.FieldByName( 'CODTB5FAT' ).AsString );
    aux := aux + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'MARGEMBRUTALUCRO' ).AsFloat );//9
//   SALDOGERALFISICO,PERCENTCOMISSAO2,CODUNDCOMPRA,CODUNDVENDA,RECALCCUSTOMEDIO,CUSTOMEDIO,DATACUSTOMEDIO,
    aux := aux + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'SALDOGERALFISICO' ).AsFloat );
    aux := aux + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'PERCENTCOMISSAO2' ).AsFloat ) + ' , ' + QuotedStr( qConsultadef.FieldByName( 'CODUNDCOMPRA' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsultadef.FieldByName( 'CODUNDVENDA' ).AsString ) + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'RECALCCUSTOMEDIO' ).AsFloat );
    aux := aux + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'CUSTOMEDIO' ).AsFloat ) + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsultadef.FieldByName( 'DATACUSTOMEDIO' ).AsDateTime ) );//7
//  DTULTIMACOMPRA,TIPOCONTA,SALDOGERALFINANC,DTULTIMACOMPRAB,CUSTOREPOSICAOB,CUSTOREPOSICAO,
    aux := aux + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsultadef.FieldByName( 'DTULTIMACOMPRA' ).AsDateTime ) ) + ' , ' + QuotedStr( qConsultadef.FieldByName( 'TIPOCONTA' ).AsString );
    aux := aux + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'SALDOGERALFINANC' ).AsFloat ) + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsultadef.FieldByName( 'DTULTIMACOMPRAB' ).AsDateTime ) );
    aux := aux + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'CUSTOREPOSICAOB' ).AsFloat ) + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'CUSTOREPOSICAO' ).AsFloat ); //6
//   LOCALDESCARGA,CODCOLCONTAGER,CODCONTAGER,USANUMDECPRECO,NUMDECPRECO,CLASSEFISCALECF,MULTIPLOPRD,CODTIPOAPL,
    aux := aux + ' , ' + QuotedStr( qConsultadef.FieldByName( 'LOCALDESCARGA' ).AsString );
    aux := aux + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'CODCOLCONTAGER' ).AsFloat ) + ' , ' + QuotedStr( qConsultadef.FieldByName( 'CODCONTAGER' ).AsString ) ;
    aux := aux + ' , ' + QuotedStr( qConsultadef.FieldByName( 'USANUMDECPRECO' ).AsString ) + ' , ' + QuotedStr( qConsultadef.FieldByName( 'NUMDECPRECO' ).AsString ) ;
    aux := aux + ' , ' + QuotedStr( qConsultadef.FieldByName( 'CLASSEFISCALECF' ).AsString ) + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'MULTIPLOPRD' ).AsFloat ) ;
    aux := aux + ' , ' + QuotedStr( qConsultadef.FieldByName( 'CODTIPOAPL' ).AsString ); //8
//  CODDIEF,TOLERANCIASUP,TOLERANCIAINF,CODGRUPO,TRIBUTACAOECF,TIPOCALCULOCUSTO,CUSTOPADRAO,REPASSEFABRIC,
    aux := aux + ' , ' + QuotedStr( qConsultadef.FieldByName( 'CODDIEF' ).AsString ) ;
    aux := aux + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'TOLERANCIASUP' ).AsFloat ) + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'TOLERANCIAINF' ).AsFloat ) ;
    aux := aux + ' , ' + QuotedStr( qConsultadef.FieldByName( 'CODGRUPO' ).AsString ) + ' , ' + QuotedStr( qConsultadef.FieldByName( 'TRIBUTACAOECF' ).AsString ) ;
    aux := aux + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'TIPOCALCULOCUSTO' ).AsFloat ) + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'CUSTOPADRAO' ).AsFloat ) ;
    aux := aux + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'REPASSEFABRIC' ).AsFloat ) ;//8
// INVENTARIOFISCAL,CODGRUPOBEM,GRPFATURAMENTO,TOLINFPRECO,TOLSUPPRECO,MULTIPLOQTDECOMPRADA,MULTIPLOPRDVENDA,
    aux := aux + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'INVENTARIOFISCAL' ).AsFloat ) + ' , ' + QuotedStr( qConsultadef.FieldByName( 'CODGRUPOBEM' ).AsString ) ;
    aux := aux + ' , ' + QuotedStr( qConsultadef.FieldByName( 'GRPFATURAMENTO' ).AsString ) + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'TOLINFPRECO' ).AsFloat ) ;
    aux := aux + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'TOLSUPPRECO' ).AsFloat ) + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'MULTIPLOQTDECOMPRADA' ).AsFloat ) ;
    aux := aux + ' , ' + FormataFloatSQL( qConsultadef.FieldByName( 'MULTIPLOPRDVENDA' ).AsFloat ) ;  //7
//  CODTBORCAMENTO,IDPRDFISCALS,IDPRDFISCALE,CODCOLTBORCAMENTO,RECALCSALDO1,RECALCSALDO2,RECALCSALDO3,RECALCSALDO4,
    aux := aux + ' , ' + QuotedStr( qConsultadef.FieldByName( 'CODTBORCAMENTO' ).AsString ) + ' , ' + IntToStr( qConsultadef.FieldByName( 'IDPRDFISCALS' ).AsInteger ) ;
    aux := aux + ' , ' + IntToStr( qConsultadef.FieldByName( 'IDPRDFISCALE' ).AsInteger ) + ' , ' + IntToStr( qConsultadef.FieldByName( 'CODCOLTBORCAMENTO' ).AsInteger ) ;
    aux := aux + ' , ' + QuotedStr( qConsultadef.FieldByName( 'RECALCSALDO1' ).AsString ) + ' , ' + QuotedStr( qConsultadef.FieldByName( 'RECALCSALDO2' ).AsString ) ;
    aux := aux + ' , ' + QuotedStr( qConsultadef.FieldByName( 'RECALCSALDO3' ).AsString ) + ' , ' + QuotedStr( qConsultadef.FieldByName( 'RECALCSALDO4' ).AsString ) ;
//  RECALCSALDO5,RECALCSALDO6,RECALCSALDO7,RECALCSALDO8,RECALCSALDO9,RECALCSALDO10,DATAPRIMEIRAALT,IDGRD,CODGRD,
    aux := aux + ' , ' + QuotedStr( qConsultadef.FieldByName( 'RECALCSALDO5' ).AsString ) + ' , ' + QuotedStr( qConsultadef.FieldByName( 'RECALCSALDO6' ).AsString ) ;
    aux := aux + ' , ' + QuotedStr( qConsultadef.FieldByName( 'RECALCSALDO7' ).AsString ) + ' , ' + QuotedStr( qConsultadef.FieldByName( 'RECALCSALDO8' ).AsString ) ;
    aux := aux + ' , ' + QuotedStr( qConsultadef.FieldByName( 'RECALCSALDO9' ).AsString ) + ' , ' + QuotedStr( qConsultadef.FieldByName( 'RECALCSALDO10' ).AsString ) ;
    aux := aux + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsultadef.FieldByName( 'DATAPRIMEIRAALT' ).AsDateTime ) ) + ' , ' + QuotedStr( qConsultadef.FieldByName( 'IDGRD' ).AsString ) ;
    aux := aux + ' , ' + QuotedStr( qConsultadef.FieldByName( 'CODGRD' ).AsString );  //9
//  CODCOLUNA,CODLINHA,RECCREATEDBY,RECCREATEDON,RECMODIFIEDBY,RECMODIFIEDON
    aux := aux + ' , ' + QuotedStr( qConsultadef.FieldByName( 'CODCOLUNA' ).AsString ) ;
    aux := aux + ' , ' + QuotedStr( qConsultadef.FieldByName( 'CODLINHA' ).AsString ) + ' , ' + QuotedStr( qConsultadef.FieldByName( 'RECCREATEDBY' ).AsString ) ;
    aux := aux + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', qConsultadef.FieldByName( 'RECCREATEDON' ).AsDateTime ) );
    aux := aux + ' , ' + QuotedStr( qConsultadef.FieldByName( 'RECMODIFIEDBY' ).AsString ) + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', qConsultadef.FieldByName( 'RECMODIFIEDON' ).AsDateTime ) ); //6
    aux := aux + ' ) ';

    fMain.mExport.Lines.Add(aux);

    fMain.mExport.Lines.Append( '' );

    fMain.mExport.Lines.Append(' *GO* ');

    fMain.mExport.Lines.Append( '' );

    if fMain.mExport.Lines.Count > 25000 then
    begin
      fMain.mExport.Lines.SaveToFile( ExtractFilePath( Application.ExeName ) + fMain.Usuario + FormatDateTime( 'ddmmyyyyhhmmss', Now ) + 'C.fls' );
      fMain.mExport.Lines.Clear;
    end;

//    InsertMov( 'CRMTPRDCENTRALIZADO', 'CODCOLIGADA;IDPRD;IDINTEGRACAO', VarArrayOf( [ fMain.Empresa, qConsulta.FieldByName( 'IDPRD' ).AsString, idIntegracao  ] ) ) ;

//    for Acelerador := 1 to 10 do
    begin
      fMain.pbSeguranca.Position := fMain.pbSeguranca.Position + 1;

      Application.ProcessMessages;

      qConsulta.Next;
    end;
  end;

  if fMain.mExport.Lines.Count > 0 then
  begin
    fMain.mExport.Lines.SaveToFile( ExtractFilePath( Application.ExeName ) + fMain.Usuario + FormatDateTime( 'ddmmyyyyhhmmss', Now ) + 'C.fls' );
    fMain.mExport.Lines.Clear;
  end;

  qConsulta.Close;
  qConsulta.Free;

  Crip.Free;
end;

procedure geratxtMotorista;
var aux: string; qConsulta: TQuery;
    idIntegracao: INTEGER;
    Crip: TLbBlowfish;
begin
  Crip := TLbBlowfish.Create(nil);
  Crip.GenerateKey( 'crm sistemas' );

  qConsulta := TQuery.Create(nil);
  qConsulta.DatabaseName := DM.CRM.DatabaseName;

  qConsulta.Close;
  qConsulta.SQL.Clear;
  qConsulta.SQL.Add( ' SELECT * FROM CRMMOTORISTA WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qConsulta.SQL.Add( ' AND CODMOTORISTA NOT IN ( SELECT CODMOTORISTA FROM CRMMOTORISTACENTRALIZADO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qConsulta.SQL.Add( ' ) ' );
  qConsulta.Open;

  fMain.pbSeguranca.Position := 0;

  if qConsulta.RecordCount <> -1 then
    fMain.pbSeguranca.Max := qConsulta.RecordCount
  else
    fMain.pbSeguranca.Max := 0;

  while not qConsulta.Eof do
  begin
    aux := ' INSERT INTO CRMMOTORISTA  ( CODCOLIGADA, ' +
                                       ' CODMOTORISTA, ' +
                                       ' NOME, ' +
                                       ' RUA, ' +
                                       ' NUMERO, ' +
                                       ' BAIRRO, ' +
                                       ' CEP, ' +
                                       ' CIDADE, ' +
                                       ' CODETD, ' +
                                       ' CPF, ' +
                                       ' RG, ' +
                                       ' CNH, ' +
                                       ' CLASSECNH, ' +
                                       ' CODCFO, ' +
                                       ' CODCOLCFO ' +
                                       ' ) VALUES ( ' +
                                       qConsulta.FieldByName( 'CODCOLIGADA' ).AsString + ' , ' +
                                       QuotedStr(qConsulta.FieldByName( 'CODMOTORISTA' ).AsString) + ' , ' +
                                       QuotedStr(qConsulta.FieldByName( 'NOME' ).AsString) + ' , ' +
                                       QuotedStr(qConsulta.FieldByName( 'RUA' ).AsString) + ' , ' +
                                       QuotedStr(qConsulta.FieldByName( 'NUMERO' ).AsString) + ' , ' +
                                       QuotedStr(qConsulta.FieldByName( 'BAIRRO' ).AsString) + ' , ' +
                                       QuotedStr(qConsulta.FieldByName( 'CEP' ).AsString) + ' , ' +
                                       QuotedStr(qConsulta.FieldByName( 'CIDADE' ).AsString) + ' , ' +
                                       QuotedStr(qConsulta.FieldByName( 'CODETD' ).AsString) + ' , ' +
                                       QuotedStr(qConsulta.FieldByName( 'CPF' ).AsString) + ' , ' +
                                       QuotedStr(qConsulta.FieldByName( 'RG' ).AsString) + ' , ' +
                                       QuotedStr(qConsulta.FieldByName( 'CNH' ).AsString) + ' , ' +
                                       QuotedStr(qConsulta.FieldByName( 'CLASSECNH' ).AsString) + ' , ' +
                                       'NULL , ' +
                                       'NULL ) ';

    fMain.mExport.Lines.Add(aux);

    fMain.mExport.Lines.Append( '' );

    fMain.mExport.Lines.Append(' *GO* ');

    fMain.mExport.Lines.Append( '' );

    if fMain.mExport.Lines.Count > 25000 then
    begin
      fMain.mExport.Lines.SaveToFile( ExtractFilePath( Application.ExeName ) + fMain.Usuario + FormatDateTime( 'ddmmyyyyhhmmss', Now ) + 'H.fls' );
      fMain.mExport.Lines.Clear;
    end;

//    for Acelerador := 1 to 10000 do
    begin
      fMain.pbSeguranca.Position := fMain.pbSeguranca.Position + 1;

      Application.ProcessMessages;

      qConsulta.Next;
    end;
  end;

  if fMain.mExport.Lines.Count > 0 then
  begin
    fMain.mExport.Lines.SaveToFile( ExtractFilePath( Application.ExeName ) + fMain.Usuario + FormatDateTime( 'ddmmyyyyhhmmss', Now ) + 'H.fls' );
    fMain.mExport.Lines.Clear;
  end;

  qConsulta.Close;
  qConsulta.Free;

  Crip.Free;
end;

procedure geratxtTTRA;
var aux: string; qConsulta: TQuery;
    idIntegracao: INTEGER;
    Crip: TLbBlowfish;
begin
  Crip := TLbBlowfish.Create(nil);
  Crip.GenerateKey( 'crm sistemas' );

  qConsulta := TQuery.Create(nil);
  qConsulta.DatabaseName := DM.CRM.DatabaseName;

  qConsulta.Close;
  qConsulta.SQL.Clear;
  qConsulta.SQL.Add( ' SELECT * FROM TTRA WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qConsulta.SQL.Add( ' AND CODTRA NOT IN ( SELECT CODTRA FROM CRMTTRACENTRALIZADO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qConsulta.SQL.Add( ' ) ' );
  qConsulta.Open;

  fMain.pbSeguranca.Position := 0;

  if qConsulta.RecordCount <> -1 then
    fMain.pbSeguranca.Max := qConsulta.RecordCount
  else
    fMain.pbSeguranca.Max := 0;

  while not qConsulta.Eof do
  begin
    aux := ' INSERT INTO TTRA(CODCOLIGADA, ' +
           '                  CODTRA, ' +
           '                  NOME, ' +
           '                  RUA, ' +
           '                  NUMERO, ' +
           '                  COMPLEMENTO, ' +
           '                  BAIRRO, ' +
           '                  CIDADE, ' +
           '                  CODETD, ' +
           '                  CEP, ' +
           '                  CGC, ' +
           '                  INSCRESTADUAL, ' +
           '                  CONTATO, ' +
           '                  TELEFONE, ' +
           '                  TELEX, ' +
           '                  FAX, ' +
           '                  LIVRE, ' +
           '                  NOMEFANTASIA, ' +
           '                  PAIS, ' +
           '                  CEI, ' +
           '                  INSCRMUNICIPAL, ' +
           '                  INATIVO, ' +
           '                  EMAIL ' +
           ' ) VALUES ( ' + qConsulta.FieldByName( 'CODCOLIGADA' ).AsString + ' , ' +
                            QuotedStr(qConsulta.FieldByName( 'CODTRA' ).AsString) + ' , ' +
                            QuotedStr(qConsulta.FieldByName( 'NOME' ).AsString) + ' , ' +
                            QuotedStr(qConsulta.FieldByName( 'RUA' ).AsString) + ' , ' +
                            QuotedStr(qConsulta.FieldByName( 'NUMERO' ).AsString) + ' , ' +
                            QuotedStr(qConsulta.FieldByName( 'COMPLEMENTO' ).AsString) + ' , ' +
                            QuotedStr(qConsulta.FieldByName( 'BAIRRO' ).AsString) + ' , ' +
                            QuotedStr(qConsulta.FieldByName( 'CIDADE' ).AsString) + ' , ' +
                            QuotedStr(qConsulta.FieldByName( 'CODETD' ).AsString) + ' , ' +
                            QuotedStr(qConsulta.FieldByName( 'CEP' ).AsString) + ' , ' +
                            QuotedStr(qConsulta.FieldByName( 'CGC' ).AsString) + ' , ' +
                            QuotedStr(qConsulta.FieldByName( 'INSCRESTADUAL' ).AsString) + ' , ' +
                            QuotedStr(qConsulta.FieldByName( 'CONTATO' ).AsString) + ' , ' +
                            QuotedStr(qConsulta.FieldByName( 'TELEFONE' ).AsString) + ' , ' +
                            QuotedStr(qConsulta.FieldByName( 'TELEX' ).AsString) + ' , ' +
                            QuotedStr(qConsulta.FieldByName( 'FAX' ).AsString) + ' , ' +
                            QuotedStr(qConsulta.FieldByName( 'LIVRE' ).AsString) + ' , ' +
                            QuotedStr(qConsulta.FieldByName( 'NOMEFANTASIA' ).AsString) + ' , ' +
                            QuotedStr(qConsulta.FieldByName( 'PAIS' ).AsString) + ' , ' +
                            QuotedStr(qConsulta.FieldByName( 'CEI' ).AsString) + ' , ' +
                            QuotedStr(qConsulta.FieldByName( 'INSCRMUNICIPAL' ).AsString) + ' , ' +
                            qConsulta.FieldByName( 'INATIVO' ).AsString + ' , ' +
                            QuotedStr(qConsulta.FieldByName( 'EMAIL' ).AsString) + ')';

    fMain.mExport.Lines.Add(aux);

    fMain.mExport.Lines.Append( '' );

    fMain.mExport.Lines.Append(' *GO* ');

    fMain.mExport.Lines.Append( '' );

    if fMain.mExport.Lines.Count > 25000 then
    begin
      fMain.mExport.Lines.SaveToFile( ExtractFilePath( Application.ExeName ) + fMain.Usuario + FormatDateTime( 'ddmmyyyyhhmmss', Now ) + 'I.fls' );
      fMain.mExport.Lines.Clear;
    end;

//    for Acelerador := 1 to 10000 do
    begin
      fMain.pbSeguranca.Position := fMain.pbSeguranca.Position + 1;

      Application.ProcessMessages;

      qConsulta.Next;
    end;
  end;

  if fMain.mExport.Lines.Count > 0 then
  begin
    fMain.mExport.Lines.SaveToFile( ExtractFilePath( Application.ExeName ) + fMain.Usuario + FormatDateTime( 'ddmmyyyyhhmmss', Now ) + 'I.fls' );
    fMain.mExport.Lines.Clear;
  end;

  qConsulta.Close;
  qConsulta.Free;

  Crip.Free;
end;

procedure geratxtRelacionamento;
var aux: string; qConsulta: TQuery;
    idIntegracao: INTEGER;
    Crip: TLbBlowfish;
begin
  Crip := TLbBlowfish.Create(nil);
  Crip.GenerateKey( 'crm sistemas' );

  qConsulta := TQuery.Create(nil);
  qConsulta.DatabaseName := DM.CRM.DatabaseName;

  qConsulta.Close;
  qConsulta.SQL.Clear;
  qConsulta.SQL.Add( ' SELECT * FROM CRMRELAC WHERE CODCOLORIGEM = ' + IntToStr( fMain.Empresa ) );
  qConsulta.SQL.Add( ' AND IDMOVORIGEM NOT IN ( SELECT IDMOVORIGEM FROM CRMRELACCENTRALIZADO WHERE CODCOLORIGEM = ' + IntToStr( fMain.Empresa ) );
  qConsulta.SQL.Add( ' ) ' );
  qConsulta.Open;

  fMain.pbSeguranca.Position := 0;

  if qConsulta.RecordCount <> -1 then
    fMain.pbSeguranca.Max := qConsulta.RecordCount
  else
    fMain.pbSeguranca.Max := 0;

  while not qConsulta.Eof do
  begin
    aux := ' INSERT INTO CRMRELAC  ( CODCOLORIGEM, ' +
                                   ' IDMOVORIGEM, ' +
                                   ' CODCOLDESTINO, ' +
                                   ' IDMOVDESTINO ) VALUES ( ' +
                                   qConsulta.FieldByName( 'CODCOLORIGEM' ).AsString + ' , ' +
                                   qConsulta.FieldByName( 'IDMOVORIGEM' ).AsString + ' , ' +
                                   qConsulta.FieldByName( 'CODCOLDESTINO' ).AsString + ' , ' +
                                   qConsulta.FieldByName( 'IDMOVDESTINO' ).AsString  + ' ) ';

    fMain.mExport.Lines.Add(aux);

    fMain.mExport.Lines.Append( '' );

    fMain.mExport.Lines.Append(' *GO* ');

    fMain.mExport.Lines.Append( '' );

    if fMain.mExport.Lines.Count > 25000 then
    begin
      fMain.mExport.Lines.SaveToFile( ExtractFilePath( Application.ExeName ) + fMain.Usuario + FormatDateTime( 'ddmmyyyyhhmmss', Now ) + 'G.fls' );
      fMain.mExport.Lines.Clear;
    end;

//    for Acelerador := 1 to 10000 do
    begin
      fMain.pbSeguranca.Position := fMain.pbSeguranca.Position + 1;

      Application.ProcessMessages;

      qConsulta.Next;
    end;
  end;

  if fMain.mExport.Lines.Count > 0 then
  begin
    fMain.mExport.Lines.SaveToFile( ExtractFilePath( Application.ExeName ) + fMain.Usuario + FormatDateTime( 'ddmmyyyyhhmmss', Now ) + 'G.fls' );
    fMain.mExport.Lines.Clear;
  end;

  qConsulta.Close;
  qConsulta.Free;

  Crip.Free;
end;

procedure geratxtVeiculo;
var aux: string; qConsulta: TQuery;
    idIntegracao: INTEGER;
    Crip: TLbBlowfish;
begin
  Crip := TLbBlowfish.Create(nil);
  Crip.GenerateKey( 'crm sistemas' );

  qConsulta := TQuery.Create(nil);
  qConsulta.DatabaseName := DM.CRM.DatabaseName;

  qConsulta.Close;
  qConsulta.SQL.Clear;
  qConsulta.SQL.Add( ' SELECT * FROM CRMVEICULO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qConsulta.SQL.Add( ' AND IDVEICULO NOT IN ( SELECT IDVEICULO FROM CRMVEICULOCENTRALIZADO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qConsulta.SQL.Add( ' ) ' );
  qConsulta.Open;

  fMain.pbSeguranca.Position := 0;

  if qConsulta.RecordCount <> -1 then
    fMain.pbSeguranca.Max := qConsulta.RecordCount
  else
    fMain.pbSeguranca.Max := 0;

  while not qConsulta.Eof do
  begin
    aux := ' INSERT INTO CRMVEICULO (CODCOLIGADA, ' +
                                   ' IDVEICULO, ' +
                                   ' CODFILIAL, ' +
                                   ' DESCRICAO, ' +
                                   ' TIPO, ' +
                                   ' PLACA, ' +
                                   ' TARA, ' +
                                   ' PESOLIQUIDO, ' +
                                   ' DATACRIACAO, ' +
                                   ' USUARIOCRIACAO, ' +
                                   ' DATAALTERACAO, ' +
                                   ' USUARIOALTERACAO, ' +
                                   ' IDTIPOVEICULO, ' +
                                   ' CODETD) VALUES ( ' +
                                   qConsulta.FieldByName( 'CODCOLIGADA' ).AsString + ' , ' +
                                   qConsulta.FieldByName( 'IDVEICULO' ).AsString + ' , ' +
                                   qConsulta.FieldByName( 'CODFILIAL' ).AsString + ' , ' +
                                   QuotedStr( qConsulta.FieldByName( 'DESCRICAO' ).AsString ) + ' , ' +
                                   QuotedStr( qConsulta.FieldByName( 'TIPO' ).AsString ) + ' , ' +
                                   QuotedStr( qConsulta.FieldByName( 'PLACA' ).AsString )+ ' , ' +
                                   FormataFloatSQL( qConsulta.FieldByName( 'TARA' ).AsFloat ) + ' , ' +
                                   FormataFloatSQL( qCoNsulta.FieldByName( 'PESOLIQUIDO' ).AsFloat )+ ' , ' +
                                   QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsulta.FieldByName( 'DATACRIACAO' ).AsDateTime ) ) + ' , ' +
                                   QuotedStr( qConsulta.FieldByName( 'USUARIOCRIACAO' ).AsString ) + ' , ' +
                                   QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsulta.FieldByName( 'DATAALTERACAO' ).AsDateTime ) ) + ' , ' +
                                   QuotedStr( qConsulta.FieldByName( 'USUARIOALTERACAO' ).AsString ) + ' , ' +
                                   QuotedStr( qConsulta.FieldByName( 'IDTIPOVEICULO' ).AsString ) + ' , ' +
                                   QuotedStr( qConsulta.FieldByName( 'CODETD' ).AsString ) + ' ) ';

    fMain.mExport.Lines.Add(aux);

    fMain.mExport.Lines.Append( '' );

    fMain.mExport.Lines.Append(' *GO* ');

    fMain.mExport.Lines.Append( '' );

    if fMain.mExport.Lines.Count > 25000 then
    begin
      fMain.mExport.Lines.SaveToFile( ExtractFilePath( Application.ExeName ) + fMain.Usuario + FormatDateTime( 'ddmmyyyyhhmmss', Now ) + 'D.fls' );
      fMain.mExport.Lines.Clear;
    end;

//    for Acelerador := 1 to 10000 do
    begin
      fMain.pbSeguranca.Position := fMain.pbSeguranca.Position + 1;

      Application.ProcessMessages;

      qConsulta.Next;
    end;
  end;

  if fMain.mExport.Lines.Count > 0 then
  begin
    fMain.mExport.Lines.SaveToFile( ExtractFilePath( Application.ExeName ) + fMain.Usuario + FormatDateTime( 'ddmmyyyyhhmmss', Now ) + 'D.fls' );
    fMain.mExport.Lines.Clear;
  end;

  qConsulta.Close;
  qConsulta.Free;

  Crip.Free;
end;

procedure geratxtPesagem;
var aux: string; qConsulta: TQuery;
    idIntegracao: INTEGER;
    Crip: TLbBlowfish;
begin
  Crip := TLbBlowfish.Create(nil);
  Crip.GenerateKey( 'crm sistemas' );

  qConsulta := TQuery.Create(nil);
  qConsulta.DatabaseName := DM.CRM.DatabaseName;

  qConsulta.Close;
  qConsulta.SQL.Clear;
  qConsulta.SQL.Add( ' SELECT *, ISNULL(IDMOV, -1) IDMOV2 ' +
                     '   FROM CRMPESAGEM ' +
                     '  WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                     '    AND IDPESAGEM NOT IN (SELECT B.IDPESAGEM ' +
                     '                            FROM CRMMOVIMENTO A, CRMITMMOVIMENTO B ' +
                     '                           WHERE A.CODCOLIGADA = B.CODCOLIGADA ' +
                     '                             AND A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                     '                             AND A.IDMOV = B.IDMOV ' +
                     '                             AND B.IDPESAGEM IS NOT NULL ' +
                     '                             AND A.STATUS <> ''F'')  ' );
  qConsulta.Open;

  fMain.pbSeguranca.Position := 0;

  if qConsulta.RecordCount <> -1 then
    fMain.pbSeguranca.Max := qConsulta.RecordCount
  else
    fMain.pbSeguranca.Max := 0;

  while not qConsulta.Eof do
  begin
    idIntegracao := valorAutomatico( 'IDINTEGRACAO' + IntToStr( qConsulta.FieldByName( 'CODFILIAL' ).AsInteger ), 'Z' );

    aux := ' INSERT INTO CRMPESAGEM ( CODCOLIGADA,IDPESAGEM,CODMOTORISTA,IDVEICULO,IDINTEGRACAO,PESOBRUTO,PESOCALIBRACAO,PESO1,PESO2,TARACAMINHAO,DATACRIACAO,';   //10
    aux := aux + 'USUARIOCRIACAO,DATAALTERACAO,USUARIOALTERACAO,PESOLIQUIDO,PESLIQUIDOTOTAL,PESOLIQUIDOTOTAL,IDPRD,CODLOC,DATAHORACRIACAO,STATUS,TIPOPESAGEM, CODFILIAL, IDMOV ) VALUES ( ' ;  //13
    aux := aux + '   ' + QuotedStr( qConsulta.FieldByName( 'CODCOLIGADA' ).AsString )+ ' , ' + qConsulta.FieldByName( 'IDPESAGEM' ).AsString;
//    aux := aux + '   ' + QuotedStr( qConsulta.FieldByName( 'CODCOLIGADA' ).AsString )+ ' , ( SELECT ISNULL( MAX( IDPESAGEM ) , 0 ) + 1 FROM CRMPESAGEM WHERE CODCOLIGADA = '+ IntToStr( fMain.Empresa ) + ' ) ';
//    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODMOTORISTA' ).AsString ) + ' , ( SELECT MAX(IDVEICULO) FROM CRMVEICULO WHERE PLACA = ' + QuotedStr( qConsulta.FieldByName( 'PLACA' ).AsString ) + ' AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) + ' ) ' + ' , ' + IntToStr( idIntegracao );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODMOTORISTA' ).AsString ) + ' , ' + qConsulta.FieldByName( 'IDVEICULO' ).AsString  + ' , ' + IntToStr( idIntegracao );
    aux := aux + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'PESOBRUTO' ).AsFloat ) + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'PESOCALIBRACAO' ).AsFloat );
    aux := aux + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'PESO1' ).AsFloat ) + ' , ' + FormataFloatSQL( qCoNsulta.FieldByName( 'PESO2' ).AsFloat );
    aux := aux + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'TARACAMINHAO' ).AsFloat ) + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsulta.FieldByName( 'DATACRIACAO' ).AsDateTime ) );   //10

    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'USUARIOCRIACAO' ).AsString ) + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsulta.FieldByName( 'DATAALTERACAO' ).AsDateTime ) );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'USUARIOALTERACAO' ).AsString ) + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'PESOLIQUIDO' ).AsFloat );
    aux := aux + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'PESLIQUIDOTOTAL' ).AsFloat ) + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'PESOLIQUIDOTOTAL' ).AsFloat );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'IDPRD' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODLOC' ).AsString );
    aux := aux + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY HH:MM:SS' , qConsulta.FieldByName( 'DATAHORACRIACAO' ).AsDateTime ) ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'STATUS' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'TIPOPESAGEM' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODFILIAL' ).AsString );
    aux := aux + ' , ' + qConsulta.FieldByName( 'IDMOV2' ).AsString;
    aux := aux + ' ) ';

    fMain.mExport.Lines.Add(aux);

    fMain.mExport.Lines.Append( '' );

    fMain.mExport.Lines.Append(' *GO* ');

    fMain.mExport.Lines.Append( '' );

    if fMain.mExport.Lines.Count > 25000 then
    begin
      fMain.mExport.Lines.SaveToFile( ExtractFilePath( Application.ExeName ) + fMain.Usuario + FormatDateTime( 'ddmmyyyyhhmmss', Now ) + 'E.fls' );
      fMain.mExport.Lines.Clear;
    end;

//    InsertMov( 'CRMPESAGEMCENTRALIZADO', 'CODCOLIGADA;IDPESAGEM;IDINTEGRACAO', VarArrayOf( [ fMain.Empresa, qConsulta.FieldByName( 'IDPESAGEM' ).AsString, idIntegracao  ] ) ) ;

//    for Acelerador := 1 to 10000 do
    begin
      fMain.pbSeguranca.Position := fMain.pbSeguranca.Position + 1;

      Application.ProcessMessages;

      qConsulta.Next;
    end;
  end;

  if fMain.mExport.Lines.Count > 0 then
  begin
    fMain.mExport.Lines.SaveToFile( ExtractFilePath( Application.ExeName ) + fMain.Usuario + FormatDateTime( 'ddmmyyyyhhmmss', Now ) + 'E.fls' );
    fMain.mExport.Lines.Clear;
  end;

  qConsulta.Close;
  qConsulta.Free;

  Crip.Free;
end;

procedure geratxtMovimentoCRM;
var aux: string; qConsulta, qConsultaItm, qPesagemAux: TQuery;
    idintegracao: integer;
    Crip: TLbBlowfish;
    SQLValorTabela, SQLValorTabela2, SQLValorFrete, SQLValorFrete2, TipoValor: String;
begin
  Crip := TLbBlowfish.Create(nil);
  Crip.GenerateKey( 'crm sistemas' );

  qConsulta := TQuery.Create(nil);
  qConsulta.DatabaseName := DM.CRM.DatabaseName;

  qConsultaItm := TQuery.Create(nil);
  qConsultaItm.DatabaseName := DM.CRM.DatabaseName;

  qPesagemAux := TQuery.Create(nil);
  qPesagemAux.DatabaseName := DM.CRM.DatabaseName;

  qConsulta.Close;
  qConsulta.SQL.Clear;
  qConsulta.SQL.Add( ' SELECT COUNT(*) QTD FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qConsulta.SQL.Add( ' AND STATUS = ''F'' AND IDMOV NOT IN ( SELECT IDMOV FROM CRMMOVCRMCENTRALIZADO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qConsulta.SQL.Add( ' ) ' );
  qConsulta.Open;

  if not qConsulta.isEmpty then
    fMain.pbSeguranca.Max := qConsulta.FieldByName('QTD').AsInteger
  else
    fMain.pbSeguranca.Max := 0;

  qConsulta.Close;
  qConsulta.SQL.Clear;
  qConsulta.SQL.Add( ' SELECT A.* FROM CRMMOVIMENTO A, CRMITMMOVIMENTO B WHERE A.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) +
                     '   AND A.CODCOLIGADA = B.CODCOLIGADA AND A.IDMOV = B.IDMOV AND ISNULL(B.IDPESAGEM, 0) <> 0 ');
  qConsulta.SQL.Add( ' AND A.STATUS IN (''F'') AND A.IDMOV NOT IN ( SELECT IDMOV FROM CRMMOVCRMCENTRALIZADO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qConsulta.SQL.Add( ' ) ' );
  qConsulta.Open;

  fMain.pbSeguranca.Position := 0;

  while not qConsulta.Eof do
  begin
    SQLValorTabela := '';
    SQLValorTabela2 := '';
    SQLValorFrete := '';
    SQLValorFrete2:= '';

    try
      qPesagemAux.Close;
      qPesagemAux.SQL.Clear;
      qPesagemAux.SQL.Add( ' SELECT IDINTEGRACAO FROM CRMPESAGEM WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
      qPesagemAux.SQL.Add( ' AND IDPESAGEM = ( SELECT IDPESAGEM FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
      qPesagemAux.SQL.Add( ' AND IDMOV = ' + qConsulta.FieldByName( 'IDMOV' ).AsString + ' ) ' );
      qPesagemAux.Open;
    except on e: exception do
//      ShowMessage(e.Message);
    end;

    if qPesagemAux.IsEmpty then
       idIntegracao := valorAutomatico( 'IDINTEGRACAO' + IntToStr( qConsulta.FieldByName( 'CODFILIAL' ).AsInteger ), 'Z' )
    else
       idintegracao := qPesagemAux.FieldByName( 'IDINTEGRACAO' ).AsInteger;

    aux := ' INSERT INTO CRMMOVIMENTO ( CODCOLIGADA,IDMOV,IDINTEGRACAO,CODFILIAL,CODCFO,STATUS,DATAEMISSAO,DATASAIDA,NORDEM,CODCPG,VALORBRUTO,VALORTOTALIPI,QUANTIDADETOTAL,' ;
    aux := aux + 'VALORLIQUIDO,OBSERVACAO,VALORDESC,PESOLIQUIDO,PESOBRUTO,DATAMOVIMENTO,FRETECIFOUFOB,VALORFRETE,CODTRA,CODTRA2,CODCOLCFO,' ;
    aux := aux + 'CODUSUARIO,DATAENTREGA,USUARIOCRIACAO,DATACRIACAO,USUARIOALTERACAO,DATAALTERACAO,VALOREXTRA2,CONTATO,' ;
    aux := aux + 'MOVIMPRESSO,MOVENVIADO,MOTIVOCANCELAMENTO,CODUSUARIOAPROVACAO,DATAAPROVACAO,TIPOMOVIMENTO,IDMOVGERADO,NORDEMGERADO,' ;
    aux := aux + 'FRETECIFOUFOB2,VALORFRETE2,CODRPR,CODVEN,VALORSERVICO,CODCXA,FRETEEMITIDO,CODUSUARIOFRETE,DATAFRETE,IDNAT,IDMOVDESDOBRA,' ;
    aux := aux + 'NUMEROMOVGERADO,NUMPROCESSO,CULTURA,DESTACAFRETE,NOTAMAE,IDTIPONF,IDMOVORIGEM,CARREGATTRA,' ;
    aux := aux + 'DATAVENCIMENTO, OBSERVACAOPRODUTO ) VALUES ( ' ;
//    aux := aux + '   ' + QuotedStr( qConsulta.FieldByName( 'CODCOLIGADA' ).AsString )+ ' , ( SELECT ISNULL( MAX( IDMOV ) , 0 ) + 1 FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) + ' ) ' + ' , ' + IntToStr( idintegracao );
    aux := aux + '   ' + QuotedStr( qConsulta.FieldByName( 'CODCOLIGADA' ).AsString )+ ' , ' + qConsulta.FieldByName( 'IDMOV' ).AsString + ' , ' + IntToStr( idintegracao );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODFILIAL' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODCFO' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'STATUS' ).AsString ) + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsulta.FieldByName( 'DATAEMISSAO' ).AsDateTime ) );
    aux := aux + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsulta.FieldByName( 'DATASAIDA' ).AsDateTime ) ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'NORDEM' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODCPG' ).AsString ) + ' , ' + FormataFloatSQL(  qCoNsulta.FieldByName( 'VALORBRUTO' ).AsFloat );
    aux := aux + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALORTOTALIPI' ).AsFloat ) + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'QUANTIDADETOTAL' ).AsFloat ) ;
    aux := aux + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALORLIQUIDO' ).AsFloat ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'OBSERVACAO' ).AsString );
    aux := aux + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALORDESC' ).AsFloat ) + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'PESOLIQUIDO' ).AsFloat );
    aux := aux + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'PESOBRUTO' ).AsFloat ) + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsulta.FieldByName( 'DATAMOVIMENTO' ).AsDateTime ) );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'FRETECIFOUFOB' ).AsString ) + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALORFRETE' ).AsFloat );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODTRA' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODTRA2' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODCOLCFO' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODUSUARIO' ).AsString );
    aux := aux + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsulta.FieldByName( 'DATAENTREGA' ).AsDateTime ) ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'USUARIOCRIACAO' ).AsString );
    aux := aux + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsulta.FieldByName( 'DATACRIACAO' ).AsDateTime ) ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'USUARIOALTERACAO' ).AsString );
    aux := aux + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsulta.FieldByName( 'DATAALTERACAO' ).AsDateTime ) );
    aux := aux + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALOREXTRA2' ).AsFloat ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'CONTATO' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'MOVIMPRESSO' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'MOVENVIADO' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'MOTIVOCANCELAMENTO' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODUSUARIOAPROVACAO' ).AsString );
    aux := aux + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsulta.FieldByName( 'DATAAPROVACAO' ).AsDateTime ) ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'TIPOMOVIMENTO' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'IDMOVGERADO' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'NORDEMGERADO' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'FRETECIFOUFOB2' ).AsString ) + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALORFRETE2' ).AsFloat );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODRPR' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODVEN' ).AsString );
    aux := aux + ' , ' + FormataFloatSQL( qConsulta.FieldByName( 'VALORSERVICO' ).AsFloat ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODCXA' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'FRETEEMITIDO' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'CODUSUARIOFRETE' ).AsString );
    aux := aux + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsulta.FieldByName( 'DATAFRETE' ).AsDateTime ) ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'IDNAT' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'IDMOVDESDOBRA' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'NUMEROMOVGERADO' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'NUMPROCESSO' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'CULTURA' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'DESTACAFRETE' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'NOTAMAE' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'IDTIPONF' ).AsString );
    aux := aux + ' , ' + QuotedStr( qConsulta.FieldByName( 'IDMOVORIGEM' ).AsString ) + ' , ' + QuotedStr( qConsulta.FieldByName( 'CARREGATTRA' ).AsString );
    aux := aux + ' , ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsulta.FieldByName( 'DATAVENCIMENTO' ).AsDateTime ) ) + ', ' + QuotedStr( qConsulta.FieldByName( 'OBSERVACAOPRODUTO' ).AsString ) ;
    aux := aux + ' ) ';

    fMain.mExport.Lines.Add(aux);

    fMain.mExport.Lines.Append( '' );

    fMain.mExport.Lines.Append(' *GO* ');

    fMain.mExport.Lines.Append( '' );

    try
      qConsultaItm.Close;
      qConsultaItm.SQL.Clear;
      qConsultaItm.SQL.Add( ' SELECT *, ( SELECT CODIGOPRD FROM TPRODUTO WHERE IDPRD = CRMITMMOVIMENTO.IDPRD AND CODCOLPRD = CRMITMMOVIMENTO.CODCOLIGADA ) CODIGOPRD FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
      qConsultaItm.SQL.Add( ' AND IDMOV = '  + IntToStr( qConsulta.FieldByName( 'IDMOV' ).AsInteger ) );
      qConsultaItm.SQL.Add( ' AND IDPESAGEM >= 0 ');
      qConsultaItm.Open;
    except on e: exception do
//      ShowMessage(e.Message);
    end;

    while not qConsultaItm.Eof do
    begin
      aux := ' INSERT INTO CRMITMMOVIMENTO ( CODCOLIGADA,IDMOV,NSEQITMMOV,IDPRD,QUANTIDADE,PRECOUNITARIO,VALORTOTALUNITARIO,VALORDESC,CODTB3FAT,CODUND,QUANTIDADEARECEBER,';
      aux := aux + 'VALORTOTALITEM,MOEDA,BASECALCULOIPI,' ;
      aux := aux + 'ALIQUOTA,VALORIPI,HISTORICO,VALORUNITARIODOLAR,VALORFRETEEXTRA,VALORTOTALDOLAR,VALORTOTALUNITARIODOLAR,TAXA,VALORDESCDOLAR,CLASSEPRODUTO,PESO1,PESO2,PESOCALIBRACAO,';
      aux := aux + ' VROP1,VROP2,VROP3,CODINDICE,IDPESAGEM,IDPRD2,PESOBRUTO,PESOLIQUIDO,PESLIQUIDOTOTAL,PESOLIQUIDOTOTAL,INTEGRADO,INTEGRACAO,IDNAT,CODLOC,SERIE, IDINTEGRACAO, CODFILIAL ) VALUES ( ' ;
      aux := aux + '   ' + QuotedStr( qConsultaItm.FieldByName( 'CODCOLIGADA' ).AsString );
//      aux := aux + ' , ( SELECT TOP 1 IDMOV FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) + ' AND IDINTEGRACAO = ' + IntToStr( idintegracao ) + ' AND CODFILIAL = ' + qConsulta.FieldByName( 'CODFILIAL' ).AsString  + ' ) ' ;
      aux := aux + ' ,  ' + qConsulta.FieldByName( 'IDMOV' ).AsString;
      aux := aux + ' , ' + QuotedStr( qConsultaItm.FieldByName( 'NSEQITMMOV' ).AsString ) + ' , ( SELECT TOP 1 IDPRD FROM TPRODUTO WHERE CODIGOPRD = ' + QuotedStr( qConsultaItm.FieldByName( 'CODIGOPRD' ).AsString ) + ' AND CODCOLPRD = ' + qConsultaItm.FieldByName( 'CODCOLIGADA' ).AsString + ' ) ' ;
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'QUANTIDADE' ).AsFloat ) + ' , ' + FormataFloatSQL(  qConsultaItm.FieldByName( 'PRECOUNITARIO' ).AsFloat );
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'VALORTOTALUNITARIO' ).AsFloat ) + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'VALORDESC' ).AsFloat );
      aux := aux + ' , ' + QuotedStr( qConsultaItm.FieldByName( 'CODTB3FAT' ).AsString ) + ' , ' + QuotedStr( qConsultaItm.FieldByName( 'CODUND' ).AsString );
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'QUANTIDADEARECEBER' ).AsFloat ) + ' , ' + FormataFloatSQL(  qConsultaItm.FieldByName( 'VALORTOTALITEM' ).AsFloat );
      aux := aux + ' , ' + QuotedStr( qConsultaItm.FieldByName( 'MOEDA' ).AsString ) + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'BASECALCULOIPI' ).AsFloat ) ;
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'ALIQUOTA' ).AsFloat ) + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'VALORIPI' ).AsFloat );
      aux := aux + ' , ' + QuotedStr( qConsultaItm.FieldByName( 'HISTORICO' ).AsString ) + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'VALORUNITARIODOLAR' ).AsFloat );
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'VALORFRETEEXTRA' ).AsFloat ) + ' , ' + FormataFloatSQL(  qConsultaItm.FieldByName( 'VALORTOTALDOLAR' ).AsFloat );
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'VALORTOTALUNITARIODOLAR' ).AsFloat ) + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'TAXA' ).AsFloat );
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'VALORDESCDOLAR' ).AsFloat ) + ' , ' + QuotedStr( qConsultaItm.FieldByName( 'CLASSEPRODUTO' ).AsString );
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'PESO1' ).AsFloat ) + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'PESO2' ).AsFloat );
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'PESOCALIBRACAO' ).AsFloat ) + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'VROP1' ).AsFloat );
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'VROP2' ).AsFloat )  + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'VROP3' ).AsFloat );
      aux := aux + ' , ' + QuotedStr(qConsultaItm.FieldByName( 'CODINDICE' ).AsString ) + ' , ' + QuotedStr( qConsultaItm.FieldByName( 'IDPESAGEM' ).AsString );
      aux := aux + ' , ' + QuotedStr( qConsultaItm.FieldByName( 'IDPRD2' ).AsString ) + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'PESOBRUTO' ).AsFloat );
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'PESOLIQUIDO' ).AsFloat ) + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'PESLIQUIDOTOTAL' ).AsFloat );
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'PESOLIQUIDOTOTAL' ).AsFloat ) + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'INTEGRADO' ).AsFloat );
      aux := aux + ' , ' + FormataFloatSQL( qConsultaItm.FieldByName( 'INTEGRACAO' ).AsFloat )  + ' , ' + QuotedStr( qConsultaItm.FieldByName( 'IDNAT' ).AsString );
      aux := aux + ' , ' + QuotedStr( qConsultaItm.FieldByName( 'CODLOC' ).AsString ) + ' , ' + QuotedStr( qConsultaItm.FieldByName( 'SERIE' ).AsString );
      aux := aux + ' , ' + IntToStr( idintegracao ) + ' , ' + QuotedStr( qConsultaItm.FieldByName( 'CODFILIAL' ).AsString );
      aux := aux + ' ) ';

      fMain.mExport.Lines.Add(aux);

      fMain.mExport.Lines.Append( '' );

      fMain.mExport.Lines.Append(' *GO* ');

      fMain.mExport.Lines.Append( '' );

      if qConsulta.FieldByName( 'FRETECIFOUFOB' ).AsString = '1' then
        TipoValor := 'MAX'
      else
        TipoValor := 'MIN';

      { ROTINA PARA ATUALIZAÇÃO CAMPOS DE VALORES DE TABELA E FRETE }
      SQLValorTabela := ' SELECT ' + TipoValor + '(B.VROP1) ' +
                        '  FROM CRMINDEX A, ' +
                        '       CRMITMINDEX B ' +
                        ' WHERE A.CODCOLIGADA = ' + qConsulta.FieldByName( 'CODCOLIGADA' ).AsString  +
                        '   AND A.CODCFO = ' + QuotedStr( qConsulta.FieldByName( 'CODCFO' ).AsString ) +
                        '   AND B.IDPRD = ( SELECT TOP 1 IDPRD FROM TPRODUTO WHERE CODIGOPRD = ' + QuotedStr( qConsultaItm.FieldByName( 'CODIGOPRD' ).AsString ) + ' AND CODCOLPRD = ' + qConsultaItm.FieldByName( 'CODCOLIGADA' ).AsString + ' ) ' +
                        '   AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                        '   AND A.IDINDEX = B.IDINDEX ';

      SQLValorTabela2 := ' SELECT ' + TipoValor + '(B.VROP2) ' +
                         '  FROM CRMINDEX A, ' +
                         '       CRMITMINDEX B ' +
                         ' WHERE A.CODCOLIGADA = ' + qConsulta.FieldByName( 'CODCOLIGADA' ).AsString  +
                         '   AND A.CODCFO = ' + QuotedStr( qConsulta.FieldByName( 'CODCFO' ).AsString ) +
                         '   AND B.IDPRD = ( SELECT TOP 1 IDPRD FROM TPRODUTO WHERE CODIGOPRD = ' + QuotedStr( qConsultaItm.FieldByName( 'CODIGOPRD' ).AsString ) + ' AND CODCOLPRD = ' + qConsultaItm.FieldByName( 'CODCOLIGADA' ).AsString + ' ) ' +
                         '   AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                         '   AND A.IDINDEX = B.IDINDEX ';

      SQLValorFrete := ' SELECT ' + TipoValor + '(B.VRFRETE) ' +
                       '  FROM CRMINDEX A, ' +
                       '       CRMITMINDEX B ' +
                       ' WHERE A.CODCOLIGADA = ' + qConsulta.FieldByName( 'CODCOLIGADA' ).AsString  +
                       '   AND A.CODCFO = ' + QuotedStr( qConsulta.FieldByName( 'CODCFO' ).AsString ) +
                       '   AND B.IDPRD = ( SELECT TOP 1 IDPRD FROM TPRODUTO WHERE CODIGOPRD = ' + QuotedStr( qConsultaItm.FieldByName( 'CODIGOPRD' ).AsString ) + ' AND CODCOLPRD = ' + qConsultaItm.FieldByName( 'CODCOLIGADA' ).AsString + ' ) ' +
                       '   AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                       '   AND A.IDINDEX = B.IDINDEX ';

      SQLValorFrete2 := ' SELECT ' + TipoValor + '(B.VRFRETE2) ' +
                        '  FROM CRMINDEX A, ' +
                        '       CRMITMINDEX B ' +
                        ' WHERE A.CODCOLIGADA = ' + qConsulta.FieldByName( 'CODCOLIGADA' ).AsString  +
                        '   AND A.CODCFO = ' + QuotedStr( qConsulta.FieldByName( 'CODCFO' ).AsString ) +
                        '   AND B.IDPRD = ( SELECT TOP 1 IDPRD FROM TPRODUTO WHERE CODIGOPRD = ' + QuotedStr( qConsultaItm.FieldByName( 'CODIGOPRD' ).AsString ) + ' AND CODCOLPRD = ' + qConsultaItm.FieldByName( 'CODCOLIGADA' ).AsString + ' ) ' +
                        '   AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                        '   AND A.IDINDEX = B.IDINDEX ';

      aux := ' UPDATE CRMITMMOVIMENTO SET VLTABELA = (' + SQLValorTabela + '), ' +
             '                            VLTABELA2 = (' + SQLValorTabela2 + '), ' +
             '                            VLFRETE = (' + SQLValorFrete + '), ' +
             '                            VLFRETE2 = (' + SQLValorFrete + ')' +
             ' WHERE CODCOLIGADA = ' + qConsultaItm.FieldByName( 'CODCOLIGADA' ).AsString + ' AND IDMOV = ' + qConsulta.FieldByName( 'IDMOV' ).AsString;

      fMain.mExport.Lines.Add(aux);

      fMain.mExport.Lines.Append( '' );

      fMain.mExport.Lines.Append(' *GO* ');

      fMain.mExport.Lines.Append( '' );

      { *********************************************************** }

      if fMain.mExport.Lines.Count > 25000 then
      begin
        fMain.mExport.Lines.SaveToFile( ExtractFilePath( Application.ExeName ) + fMain.Usuario + FormatDateTime( 'ddmmyyyyhhmmss', Now ) + 'F.fls' );
        fMain.mExport.Lines.Clear;
      end;

      Application.ProcessMessages;

      qConsultaItm.Next;
    end;

    fMain.pbSeguranca.Position := fMain.pbSeguranca.Position + 1;
    Application.ProcessMessages;

    qConsulta.Next;
  end;

  if fMain.mExport.Lines.Count > 0 then
  begin
    fMain.mExport.Lines.SaveToFile( ExtractFilePath( Application.ExeName ) + fMain.Usuario + FormatDateTime( 'ddmmyyyyhhmmss', Now ) + 'F.fls' );
    fMain.mExport.Lines.Clear;
  end;

  qConsulta.Close;
  qConsulta.Free;

  qConsultaItm.Close;
  qConsultaItm.Free;

  qPesagemAux.Close;
  qPesagemAux.Free;

  Crip.Free;
end;

procedure EnviaArquivo( CaminhoArquivo: String; NomeArquivo: String; Apaga: Boolean = True ) ;
var Senha: TLbBlowfish;
    SenhaStr: String;
    ErroEnvio : Boolean;
    Tentativas : Integer;
label Inicio;
begin
  Tentativas := 1;

  Inicio:

  ErroEnvio := False;

  DM.qParTotal.Close;
  DM.qParTotal.Params[0].Value := fMain.Empresa;
  DM.qParTotal.Open;

  Senha := TLbBlowfish.Create( nil );
  Senha.GenerateKey( 'crm sistemas' );
  SenhaStr := Senha.DecryptString( DM.qParTotal.FieldByName( 'PASSWORDFTP' ).AsString );

  if not fMain.FTPEmb.Connected then
  begin
    fMain.FTPEmb.Disconnect();
    fMain.FTPEmb.Host := DM.qParTotal.FieldByName( 'HOSTFTP' ).AsString ;
    fMain.FTPEmb.Port := DM.qParTotal.FieldByName( 'PORTAFTP' ).AsInteger;
    fMain.FTPEmb.Username := DM.qParTotal.FieldByName( 'USUARIOFTP' ).AsString;
    fMain.FTPEmb.Password := SenhaStr;
    fMain.FTPEmb.Passive := True; { usa modo ativo }
    fMain.FTPEmb.RecvBufferSize := 32768;
    fMain.FTPEmb.SendBufferSize := 32768;

    try
      { Espera até 10 segundos pela conexão }
        fMain.FTPEmb.Connect(true, 10000);
        fMain.lbStatusFTP.Caption := '';
    except on E: Exception do
      begin
        ErroEnvio := True;
        fMain.lbStatusFTP.Caption := 'Atenção FTP não conectado [ Erro - ' + e.Message + ' ]';
        Application.ProcessMessages;
        Sleep(1000);
      end;
    end;
  end;

  if fMain.FTPEmb.Connected then
  begin
    try
      fMain.FTPEmb.ChangeDir('/webroot/security');

      if TamanhoArquivo(CaminhoArquivo) > 0 then
        fMain.FTPEmb.Put(CaminhoArquivo, NomeArquivo, True);

      if Apaga then
        DeleteFile(PChar(CaminhoArquivo));

      Application.ProcessMessages;
    except on e: exception do
      begin
        fMain.FTPEmb.Disconnect;
        ErroEnvio := True;
        Inc(Tentativas);
        fMain.lbStatusFTP.Caption := 'Erro ao enviar arquivo ao FTP [ Erro - ' + e.Message + ' ]';
        Application.ProcessMessages;
        Sleep(1000);
      end;
    end;
  end;

  if (ErroEnvio) and (Tentativas <= 50) then
    GoTo Inicio;
end;

procedure receberArquivo(Extensao: String);
var Senha: TLbBlowfish;
    SenhaStr, ExtensaoAux: String;
    ListaArquivos : TStringList;
    i, tentativas : Integer;
    ErroRecebimento : Boolean;
label Inicio;
begin
  Tentativas := 1;

  Inicio:

  ErroRecebimento := False;

  DM.qParTotal.Close;
  DM.qParTotal.Params[0].Value := fMain.Empresa;
  DM.qParTotal.Open;

  ExtensaoAux := '*.' + Extensao;

  if not DirectoryExists(ExtractFilePath(Application.ExeName) + 'FTP') then
    CreateDir(PChar(ExtractFilePath(Application.ExeName) + 'FTP'));

  if not DirectoryExists(ExtractFilePath(Application.ExeName) + 'FTP\Sincronizados') then
    CreateDir(PChar(ExtractFilePath(Application.ExeName) + 'FTP\Sincronizados'));

  Senha := TLbBlowfish.Create( nil );
  Senha.GenerateKey( 'crm sistemas' );
  SenhaStr := Senha.DecryptString( DM.qParTotal.FieldByName( 'PASSWORDFTP' ).AsString );

  with fMain do
  begin
    if not FTPEmb.Connected then
    begin
      FTPEmb.Disconnect();
      FTPEmb.Host := DM.qParTotal.FieldByName( 'HOSTFTP' ).AsString ;
      FTPEmb.Port := DM.qParTotal.FieldByName( 'PORTAFTP' ).AsInteger;
      FTPEmb.Username := DM.qParTotal.FieldByName( 'USUARIOFTP' ).AsString;
      FTPEmb.Password := SenhaStr;
      FTPEmb.Passive := True; { usa modo ativo }
      FTPEmb.RecvBufferSize := 32768;
      FTPEmb.SendBufferSize := 32768;

      try
        { Espera até 10 segundos pela conexão }
        FTPEmb.Connect(true, 10000);
        fMain.lbStatusFTP.Caption := '';
      except on E: Exception do
        begin
          ErroRecebimento := True;
          fMain.lbStatusFTP.Caption := 'Atenção FTP não conectado [ Erro - ' + e.Message + ' ]';
          Application.ProcessMessages;
          Sleep(1000);
        end;
      end;
    end;

    try
      FTPEmb.ChangeDir('/webroot/security');
      fMain.ListaFTP.Clear;

      FTPEmb.List(fMain.ListaFTP.Items, ExtensaoAux, False);
    except
      fMain.ListaFTP.Clear;
    end;

    pnlProgresso.Visible := True;

    lbEtapa.Caption := 'Recebendo arquivos . . .';

    fMain.pbSeguranca.Position := 0;
    fMain.pbSeguranca.Max := fMain.ListaFTP.Items.Count;

    if fMain.ListaFTP.Items.Count = 0 then
    begin
      try
        if envia = 1 then
          FTPEmb.Delete('MATRIZ.flr')
        else if recebe = 1 then
          FTPEmb.Delete('FILIAL.fls')
      except on e:exception do
        begin
          fMain.FTPEmb.Disconnect;
          ErroRecebimento := True;
          Inc(Tentativas);
          fMain.lbStatusFTP.Caption := 'Erro ao receber arquivo do FTP [ Erro - ' + e.Message + ' ]';
          Application.ProcessMessages;
          Sleep(1000);
        end;
      end;
      
      Exit;
    end;

    for i := 0 to Pred(fMain.ListaFTP.Items.Count) do
    begin
      lbEtapa.Caption := 'Recebendo ' + IntToStr(i + 1) + ' de ' + IntToStr(Pred(fMain.ListaFTP.Items.Count)) + ' arquivo(s)';
      fMain.pbSeguranca.Position := fMain.pbSeguranca.Position + 1;

      if (Pos('.' + UpperCase(Extensao), UpperCase(fMain.ListaFTP.Items.Strings[i])) <> 0) and (FTPEmb.Connected) then
      begin
        try
          if not FileExists(ExtractFilePath( Application.ExeName ) + 'FTP\' + fMain.ListaFTP.Items.Strings[i]) then
            FTPEmb.Get(fMain.ListaFTP.Items.Strings[i] , ExtractFilePath( Application.ExeName ) + 'FTP\' + fMain.ListaFTP.Items.Strings[i] , True, True );

          if (Pos('MATRIZ', fMain.ListaFTP.Items.Strings[i]) = 0) and (Pos('FILIAL', fMain.ListaFTP.Items.Strings[i]) = 0) then
            FTPEmb.Delete(fMain.ListaFTP.Items.Strings[i]);

          Application.ProcessMessages;

          if TamanhoArquivo(ExtractFilePath( Application.ExeName ) + 'FTP\' + fMain.ListaFTP.Items.Strings[i]) = 0 then
            DeleteFile(PChar(ExtractFilePath( Application.ExeName ) + 'FTP\' + fMain.ListaFTP.Items.Strings[i]));
        except on e:exception do
          begin
            fMain.FTPEmb.Disconnect;
            ErroRecebimento := True;
            Inc(Tentativas);
            fMain.lbStatusFTP.Caption := 'Erro ao receber arquivo do FTP [ Erro - ' + e.Message + ' ]';
            Application.ProcessMessages;
            Sleep(1000);
          end;
        end;
      end;
    end;

    lbEtapa.Caption := 'Recebendo ' + IntToStr(i + 1) + ' de ' + IntToStr(Pred(fMain.ListaFTP.Items.Count)) + ' arquivo(s)';
    fMain.pbSeguranca.Position := fMain.pbSeguranca.Position + 1;

    if (ErroRecebimento) and (Tentativas <= 50) then
      GoTo Inicio;

    try
      if envia = 1 then
        FTPEmb.Delete('MATRIZ.flr')
      else if recebe = 1 then
        FTPEmb.Delete('FILIAL.fls')
    except on e:exception do
      begin
        fMain.FTPEmb.Disconnect;
        ErroRecebimento := True;
        Inc(Tentativas);
        fMain.lbStatusFTP.Caption := 'Erro ao receber arquivo do FTP [ Erro - ' + e.Message + ' ]';
        Application.ProcessMessages;
        Sleep(1000);
      end;
    end;

    pnlProgresso.Visible := False;

    FTPEmb.Disconnect();
  end;
end;

function VerificaCampoSQLNulo(ValorCampo: String; Quoted : Boolean): String;
begin
  if Trim(ValorCampo) = '' then
    Result := 'NULL'
  else
  begin
    if Quoted then
      Result := QuotedStr(ValorCampo)
    else
      Result := ValorCampo;
  end;
end;

function ExisteArquivoFTP(Extensao: String): Boolean;
var Senha: TLbBlowfish;
    SenhaStr, ExtensaoAux: String;
    ListaArquivos : TStringList;
    i : Integer;
begin
  ExtensaoAux := '*.' + Extensao;

  Senha := TLbBlowfish.Create( nil );

  Senha.GenerateKey( 'crm sistemas' );

  DM.qParTotal.Close;
  DM.qParTotal.Params[0].Value := fMain.Empresa;
  DM.qParTotal.Open;

  SenhaStr := Senha.DecryptString( DM.qParTotal.FieldByName( 'PASSWORDFTP' ).AsString );

  with fMain do
  begin
    FTPEmb.Disconnect();
    FTPEmb.Host := DM.qParTotal.FieldByName( 'HOSTFTP' ).AsString ;
    FTPEmb.Port := DM.qParTotal.FieldByName( 'PORTAFTP' ).AsInteger;
    FTPEmb.Username := DM.qParTotal.FieldByName( 'USUARIOFTP' ).AsString;
    FTPEmb.Password := SenhaStr;
    FTPEmb.Passive := True; { usa modo ativo }
    FTPEmb.RecvBufferSize := 32768;
    FTPEmb.SendBufferSize := 32768;

    try
      { Espera até 10 segundos pela conexão }
      FTPEmb.Connect(true, 10000);
      fMain.lbStatusFTP.Caption := '';
    except on E: Exception do
      fMain.lbStatusFTP.Caption := 'Atenção FTP não conectado [ Erro - ' + e.Message + ' ]';
    end;

    if not FTPEmb.Connected then
      Result := True
    else
    begin
      FTPEmb.ChangeDir('/webroot/security');

      fMain.ListaFTP.Clear;

      try
        FTPEmb.List(fMain.ListaFTP.Items, ExtensaoAux, False);
      except
      end;

      Result := (fMain.ListaFTP.Items.Count >= 50);
    end;
  end;
end;

function TamanhoArquivo(Arquivo: string): Real;
begin
  with TFileStream.Create(Arquivo, fmOpenRead or fmShareExclusive) do
    try
      Result := Size;
    finally
      Free;
    end;
end;

function ExisteArquivoFTPEspecifico(NomeArquivo : String): Boolean;
var Senha: TLbBlowfish;
    SenhaStr, ExtensaoAux: String;
    ListaArquivos : TStringList;
    i : Integer;
begin
  ExtensaoAux := '*.*';
  Senha := TLbBlowfish.Create( nil );
  Senha.GenerateKey( 'crm sistemas' );

  DM.qParTotal.Close;
  DM.qParTotal.Params[0].Value := fMain.Empresa;
  DM.qParTotal.Open;

  SenhaStr := Senha.DecryptString( DM.qParTotal.FieldByName( 'PASSWORDFTP' ).AsString );

  with fMain do
  begin
    FTPEmb.Disconnect();
    FTPEmb.Host := DM.qParTotal.FieldByName( 'HOSTFTP' ).AsString ;
    FTPEmb.Port := DM.qParTotal.FieldByName( 'PORTAFTP' ).AsInteger;
    FTPEmb.Username := DM.qParTotal.FieldByName( 'USUARIOFTP' ).AsString;
    FTPEmb.Password := SenhaStr;
    FTPEmb.Passive := True; { usa modo ativo }
    FTPEmb.RecvBufferSize := 32768;
    FTPEmb.SendBufferSize := 32768;

    try
      { Espera até 10 segundos pela conexão }
      FTPEmb.Connect(true, 10000);
      fMain.lbStatusFTP.Caption := '';
    except on E: Exception do
      fMain.lbStatusFTP.Caption := 'Atenção FTP não conectado [ Erro - ' + e.Message + ' ]';
    end;

    if not FTPEmb.Connected then
      Result := True
    else
    begin
      FTPEmb.ChangeDir('/webroot/security');

      fMain.ListaFTP.Clear;

      try
        FTPEmb.List(fMain.ListaFTP.Items, ExtensaoAux, False);
      except
      end;

      Result := False;

      for i := 0 to Pred(fMain.ListaFTP.Items.Count) do
        if UpperCase(fMain.ListaFTP.Items[i]) = UpperCase(NomeArquivo) then
        begin
          Result := True;
          Break;
        end;
    end;
  end;
end;

function QtdArquivosFTP(Extensao : String): Integer;
var Senha: TLbBlowfish;
    SenhaStr, ExtensaoAux: String;
    ListaArquivos : TStringList;
    i : Integer;
begin
  Result := 0;
  ExtensaoAux := '*.' + Extensao;
  Senha := TLbBlowfish.Create( nil );
  Senha.GenerateKey( 'crm sistemas' );

  DM.qParTotal.Close;
  DM.qParTotal.Params[0].Value := fMain.Empresa;
  DM.qParTotal.Open;

  SenhaStr := Senha.DecryptString( DM.qParTotal.FieldByName( 'PASSWORDFTP' ).AsString );

  with fMain do
  begin
    FTPEmb.Disconnect();
    FTPEmb.Host := DM.qParTotal.FieldByName( 'HOSTFTP' ).AsString ;
    FTPEmb.Port := DM.qParTotal.FieldByName( 'PORTAFTP' ).AsInteger;
    FTPEmb.Username := DM.qParTotal.FieldByName( 'USUARIOFTP' ).AsString;
    FTPEmb.Password := SenhaStr;
    FTPEmb.Passive := True; { usa modo ativo }
    FTPEmb.RecvBufferSize := 32768;
    FTPEmb.SendBufferSize := 32768;

    try
      { Espera até 10 segundos pela conexão }
      FTPEmb.Connect(true, 10000);
      fMain.lbStatusFTP.Caption := '';
    except on E: Exception do
      fMain.lbStatusFTP.Caption := 'Atenção FTP não conectado [ Erro - ' + e.Message + ' ]';
    end;

    if not FTPEmb.Connected then
      Result := 100
    else
    begin
      FTPEmb.ChangeDir('/webroot/security');

      fMain.ListaFTP.Clear;

      try
        FTPEmb.List(fMain.ListaFTP.Items, ExtensaoAux, False);
      except
      end;

      Result := fMain.ListaFTP.Items.Count;
    end;
  end;
end;

procedure ApagaArquivoFTPEspecifico(NomeArquivo : String);
var Senha: TLbBlowfish;
    SenhaStr, ExtensaoAux: String;
    ListaArquivos : TStringList;
    i : Integer;
begin
  ExtensaoAux := '*.*';

  Senha := TLbBlowfish.Create( nil );

  Senha.GenerateKey( 'crm sistemas' );

  DM.qParTotal.Close;
  DM.qParTotal.Params[0].Value := fMain.Empresa;
  DM.qParTotal.Open;

  SenhaStr := Senha.DecryptString( DM.qParTotal.FieldByName( 'PASSWORDFTP' ).AsString );

  with fMain do
  begin
    FTPEmb.Disconnect();
    FTPEmb.Host := DM.qParTotal.FieldByName( 'HOSTFTP' ).AsString ;
    FTPEmb.Port := DM.qParTotal.FieldByName( 'PORTAFTP' ).AsInteger;
    FTPEmb.Username := DM.qParTotal.FieldByName( 'USUARIOFTP' ).AsString;
    FTPEmb.Password := SenhaStr;
    FTPEmb.Passive := True; { usa modo ativo }
    FTPEmb.RecvBufferSize := 32768;
    FTPEmb.SendBufferSize := 32768;

    try
      { Espera até 10 segundos pela conexão }
      FTPEmb.Connect(true, 10000);
      fMain.lbStatusFTP.Caption := '';
    except on E: Exception do
      fMain.lbStatusFTP.Caption := 'Atenção FTP não conectado [ Erro - ' + e.Message + ' ]';
    end;

    FTPEmb.ChangeDir('/webroot/security');

    try
      FTPEmb.Delete(UpperCase(NomeArquivo));
    except
    end;
  end;
end;

function IntegrandoFiliais: Boolean;
begin
  with DM do
  begin
    QAux.Close;
    QAux.SQL.Clear;
    QAux.SQL.Add('SELECT ISNULL(INTEGRANDOFILIAIS, ''N'') INTEGRANDOFILIAIS FROM CRMPARAMETROS WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa));
    QAux.Open;

    Result := QAux.FieldByName('INTEGRANDOFILIAIS').AsString = 'S';
  end;
end;


function PedidoVencido(Id: Integer): Boolean;
var qConsulta : TQuery;
begin
  qConsulta := TQuery.Create(nil);
  qConsulta.DatabaseName := DM.CRM.DatabaseName;

  qConsulta.SQL.Clear;
  qConsulta.SQL.Add(' SELECT CAST(ISNULL(DATAVALIDADE, GETDATE()) AS DATE) DATAVALIDADE FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDMOV = ' + IntToStr(Id));
  qConsulta.Open;

  if qConsulta.FieldByName('DATAVALIDADE').Value < StrToDate(FormatDateTime('DD/MM/YYYY', Now)) then
    Result := True
  else
    Result := False;

  qConsulta.Free;
end;

function RetornaDataComDiaFixo(DataAtual: TDate; CodCPG: String; NumeroParcela: Integer): TDate;
var qConsulta : TQuery;
begin
  qConsulta := TQuery.Create(nil);
  qConsulta.DatabaseName := DM.CRM.DatabaseName;

  qConsulta.SQL.Clear;
  qConsulta.SQL.Add(' SELECT * FROM TCPGDIASFIXOS WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND CODCPG = ' + QuotedStr(CodCPG)+ ' AND NUMPARCELA = ' + IntToStr(NumeroParcela));
  qConsulta.Open;

  if not qConsulta.IsEmpty then
    Result := StrToDate(FormatFloat('00', qConsulta.FieldByName('DIA').AsInteger) + '/' + FormatDateTime('MM/YYYY', DataAtual))
  else
    Result := DataAtual;

  qConsulta.Free;
end;

function RetornaDataVencimentoUnico(DataBase: TDate; CodCPG: String): TDate;

  function UltimaDia(pMes: Integer; pAno: Integer): Integer;
  begin
    if pMes in ([2]) then
    begin
      if IsLeapYear(pAno) then
        Result := 29
      else
        Result := 28 ;
    end
    else if pMes in ([1, 3, 5, 7, 8, 10, 12]) then
      Result := 31
    else
      Result := 30
  end;

var varDia, varMes, varAno, Aux : Integer;
begin
  varDia := StrToInt(FormatDateTime('DD', DataBase));
  varMes := StrToInt(FormatDateTime('MM', DataBase));
  varAno := StrToInt(FormatDateTime('YYYY', DataBase));

  with DM do
  begin
    QAux.Close;
    QAux.SQL.Clear;
    QAux.SQL.Add(' SELECT * FROM TCPG WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND CODCPG = ' + QuotedStr(CodCPG));
    QAux.Open;

    if QAux.FieldByName('TIPO1').AsString = '1' then
    begin
      { Fora Semana }
      if (varDia >= 1) and (varDia <= 7) then
        varDia := 7
      else if (varDia >= 8) and (varDia <= 14) then
        varDia := 14
      else if (varDia >= 15) and (varDia <= 21) then
        varDia := 21
      else if (varDia >= 22) then
        varDia := UltimaDia(varMes, varAno);
    end
    else if QAux.FieldByName('TIPO1').AsString = '2' then
    begin
      { Fora Mês }
      varDia := UltimaDia(varMes, varAno);
    end
    else if QAux.FieldByName('TIPO1').AsString = '3' then
    begin
      { Fora Quinzena }
      if (varDia >= 1) and (varDia <= 15) then
        varDia := 15
      else
        varDia := UltimaDia(varMes, varAno);
    end
    else if QAux.FieldByName('TIPO1').AsString = '4' then
    begin
      { Fora Dezena }
      if (varDia >= 1) and (varDia <= 10) then
        varDia := 10
      else if (varDia >= 11) and (varDia <= 20) then
        varDia := 20
      else if (varDia >= 21) then
        varDia := UltimaDia(varMes, varAno);
    end
    else if QAux.FieldByName('TIPO1').AsString = '5' then
    begin
      { Fora Ano }
      varMes := 12;
      varDia := UltimaDia(varMes, varAno);
    end;

    if varMes = 13 then
    begin
      varMes := 1;
      Inc(varAno);
    end;

    Result := StrToDate(FormatFloat('00', varDia) + '/' + FormatFloat('00', varMes) + '/' + FormatFloat('0000', varAno)) + QAux.FieldByName('PRAZO1').AsInteger;
    
    { DIA SEMANA - DIASVENCSEMANA }
    Aux := DayOfWeek(Result); {1-Domingo, 2-Segunda, 3-Terça, 4-Quarta, 5-Quinta, 6-Sexta, 7-Sábado}

    if (QAux.FieldByName('DIASVENCSEMANA').AsString = '1') then
    begin
      { Segunda }
      if Aux = 1 then
        Result := Result + 1
      else if Aux = 2 then
        Result := Result
      else if Aux = 3 then
        Result := Result + 6
      else if Aux = 4 then
        Result := Result + 5
      else if Aux = 5 then
        Result := Result + 4
      else if Aux = 6 then
        Result := Result + 3
      else if Aux = 7 then
        Result := Result + 2;
    end
    else if (QAux.FieldByName('DIASVENCSEMANA').AsString = '2') then
    begin
      { Terça }
      if Aux = 1 then
        Result := Result + 2
      else if Aux = 2 then
        Result := Result + 1
      else if Aux = 3 then
        Result := Result
      else if Aux = 4 then
        Result := Result + 6
      else if Aux = 5 then
        Result := Result + 5
      else if Aux = 6 then
        Result := Result + 4
      else if Aux = 7 then
        Result := Result + 3;
    end
    else if (QAux.FieldByName('DIASVENCSEMANA').AsString = '4') then
    begin
      { Quarta }
      if Aux = 1 then
        Result := Result + 3
      else if Aux = 2 then
        Result := Result + 2
      else if Aux = 3 then
        Result := Result + 1
      else if Aux = 4 then
        Result := Result
      else if Aux = 5 then
        Result := Result + 6
      else if Aux = 6 then
        Result := Result + 5
      else if Aux = 7 then
        Result := Result + 4;
    end
    else if (QAux.FieldByName('DIASVENCSEMANA').AsString = '8') then
    begin
      { Quinta }
      if Aux = 1 then
        Result := Result + 4
      else if Aux = 2 then
        Result := Result + 3
      else if Aux = 3 then
        Result := Result + 2
      else if Aux = 4 then
        Result := Result + 1
      else if Aux = 5 then
        Result := Result
      else if Aux = 6 then
        Result := Result + 6
      else if Aux = 7 then
        Result := Result + 5;
    end
    else if (QAux.FieldByName('DIASVENCSEMANA').AsString = '16') then
    begin
      { Sexta }
      if Aux = 1 then
        Result := Result + 5
      else if Aux = 2 then
        Result := Result + 4
      else if Aux = 3 then
        Result := Result + 3
      else if Aux = 4 then
        Result := Result + 2
      else if Aux = 5 then
        Result := Result + 1
      else if Aux = 6 then
        Result := Result
      else if Aux = 7 then
        Result := Result + 6;
    end
    else if (QAux.FieldByName('DIASVENCSEMANA').AsString = '32') then
    begin
      { Sábado }
      if Aux = 1 then
        Result := Result + 6
      else if Aux = 2 then
        Result := Result + 5
      else if Aux = 3 then
        Result := Result + 4
      else if Aux = 4 then
        Result := Result + 3
      else if Aux = 5 then
        Result := Result + 2
      else if Aux = 6 then
        Result := Result + 1
      else if Aux = 7 then
        Result := Result;
    end
    else if (QAux.FieldByName('DIASVENCSEMANA').AsString = '64') then
    begin
      { Domingo }
      if Aux = 1 then
        Result := Result
      else if Aux = 2 then
        Result := Result + 6
      else if Aux = 3 then
        Result := Result + 5
      else if Aux = 4 then
        Result := Result + 4
      else if Aux = 5 then
        Result := Result + 3
      else if Aux = 6 then
        Result := Result + 2
      else if Aux = 7 then
        Result := Result + 1;
    end;
  end;
end;

procedure geratxtCRMTransportadora;
var aux: string; qConsulta: TQuery;
    idIntegracao: INTEGER;
    Crip: TLbBlowfish;
begin
  Crip := TLbBlowfish.Create(nil);
  Crip.GenerateKey( 'crm sistemas' );

  qConsulta := TQuery.Create(nil);
  qConsulta.DatabaseName := DM.CRM.DatabaseName;

  qConsulta.Close;
  qConsulta.SQL.Clear;
  qConsulta.SQL.Add( ' SELECT * FROM CRMTRANSPORTADORA WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qConsulta.SQL.Add( ' AND CODTRANSPORTADORA NOT IN ( SELECT CODTRANSPORTADORA FROM CRMTRANSPORTADORACENTRALIZADO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qConsulta.SQL.Add( ' ) ' );
  qConsulta.Open;

  fMain.pbSeguranca.Position := 0;

  if qConsulta.RecordCount <> -1 then
    fMain.pbSeguranca.Max := qConsulta.RecordCount
  else
    fMain.pbSeguranca.Max := 0;

  while not qConsulta.Eof do
  begin
    aux := ' INSERT INTO CRMTRANSPORTADORA  ( CODCOLIGADA, ' +
                                            ' CODTRANSPORTADORA, ' +
                                            ' NOME, ' +
                                            ' RUA, ' +
                                            ' NUMERO, ' +
                                            ' BAIRRO, ' +
                                            ' CEP, ' +
                                            ' CIDADE, ' +
                                            ' CODETD, ' +
                                            ' CPF, ' +
                                            ' RG, ' +
                                            ' CNPJ, ' +
                                            ' INSCRESTADUAL, ' +
                                            ' CODTRA, ' +
                                            ' CODCFO, ' +
                                            ' CODCOLCFO, ' +
                                            ' CONTROLAFRETE, ' +
                                            ' CODCCUSTO, ' +
                                            ' CODCPG ' +
                                            ' ) VALUES ( ' +
                                           qConsulta.FieldByName( 'CODCOLIGADA' ).AsString + ' , ' +
                                           QuotedStr(qConsulta.FieldByName( 'CODTRANSPORTADORA' ).AsString) + ' , ' +
                                           QuotedStr(qConsulta.FieldByName( 'NOME' ).AsString) + ' , ' +
                                           QuotedStr(qConsulta.FieldByName( 'RUA' ).AsString) + ' , ' +
                                           QuotedStr(qConsulta.FieldByName( 'NUMERO' ).AsString) + ' , ' +
                                           QuotedStr(qConsulta.FieldByName( 'BAIRRO' ).AsString) + ' , ' +
                                           QuotedStr(qConsulta.FieldByName( 'CEP' ).AsString) + ' , ' +
                                           QuotedStr(qConsulta.FieldByName( 'CIDADE' ).AsString) + ' , ' +
                                           QuotedStr(qConsulta.FieldByName( 'CODETD' ).AsString) + ' , ' +
                                           QuotedStr(qConsulta.FieldByName( 'CPF' ).AsString) + ' , ' +
                                           QuotedStr(qConsulta.FieldByName( 'RG' ).AsString) + ' , ' +
                                           QuotedStr(qConsulta.FieldByName( 'CNPJ' ).AsString) + ' , ' +
                                           QuotedStr(qConsulta.FieldByName( 'INSCRESTADUAL' ).AsString) + ' , ' +
                                           QuotedStr(qConsulta.FieldByName( 'CODTRA' ).AsString) + ' , ' +
                                           QuotedStr(qConsulta.FieldByName( 'CODCFO' ).AsString) + ' , ' +
                                           QuotedStr(qConsulta.FieldByName( 'CODCOLCFO' ).AsString) + ' , ' +
                                           QuotedStr(qConsulta.FieldByName( 'CONTROLAFRETE' ).AsString) + ' , ' +
                                           QuotedStr(qConsulta.FieldByName( 'CODCCUSTO' ).AsString) + ' , ' +
                                           QuotedStr(qConsulta.FieldByName( 'CODCPG' ).AsString) + ' ) ';

    fMain.mExport.Lines.Add(aux);

    fMain.mExport.Lines.Append( '' );

    fMain.mExport.Lines.Append(' *GO* ');

    fMain.mExport.Lines.Append( '' );

    if fMain.mExport.Lines.Count > 25000 then
    begin
      fMain.mExport.Lines.SaveToFile( ExtractFilePath( Application.ExeName ) + fMain.Usuario + FormatDateTime( 'ddmmyyyyhhmmss', Now ) + 'K.fls' );
      fMain.mExport.Lines.Clear;
    end;

//    for Acelerador := 1 to 10000 do
    begin
      fMain.pbSeguranca.Position := fMain.pbSeguranca.Position + 1;

      Application.ProcessMessages;

      qConsulta.Next;
    end;
  end;

  if fMain.mExport.Lines.Count > 0 then
  begin
    fMain.mExport.Lines.SaveToFile( ExtractFilePath( Application.ExeName ) + fMain.Usuario + FormatDateTime( 'ddmmyyyyhhmmss', Now ) + 'K.fls' );
    fMain.mExport.Lines.Clear;
  end;

  qConsulta.Close;
  qConsulta.Free;

  Crip.Free;
end;

procedure geratxtVeiculoTransportadora;
var aux: string; qConsulta: TQuery;
    idIntegracao: INTEGER;
    Crip: TLbBlowfish;
begin
  Crip := TLbBlowfish.Create(nil);
  Crip.GenerateKey( 'crm sistemas' );

  qConsulta := TQuery.Create(nil);
  qConsulta.DatabaseName := DM.CRM.DatabaseName;

  qConsulta.Close;
  qConsulta.SQL.Clear;
  qConsulta.SQL.Add( ' SELECT * FROM CRMVEICULOTRANSPORTADORA WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qConsulta.SQL.Add( ' AND IDVEICULO NOT IN ( SELECT IDVEICULO FROM CRMVEICULOTRANSPORTADORACENTRALIZADO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qConsulta.SQL.Add( ' ) ' );
  qConsulta.Open;

  fMain.pbSeguranca.Position := 0;

  if qConsulta.RecordCount <> -1 then
    fMain.pbSeguranca.Max := qConsulta.RecordCount
  else
    fMain.pbSeguranca.Max := 0;

  while not qConsulta.Eof do
  begin
    aux := ' INSERT INTO CRMVEICULOTRANSPORTADORA (CODCOLIGADA, ' +
                                                 ' CODTRANSPORTADORA, ' +
                                                 ' CODMOTORISTA, ' +
                                                 ' DATACRIACAO, ' +
                                                 ' USUARIOCRIACAO, ' +
                                                 ' DATAALTERACAO, ' +
                                                 ' USUARIOALTERACAO, ' +
                                                 ' IDVEICULO, ' +
                                                 ' CODFILIAL) VALUES ( ' +
                                   qConsulta.FieldByName( 'CODCOLIGADA' ).AsString + ' , ' +
                                   qConsulta.FieldByName( 'CODTRANSPORTADORA' ).AsString + ' , ' +
                                   qConsulta.FieldByName( 'CODMOTORISTA' ).AsString + ' , ' +
                                   QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsulta.FieldByName( 'DATACRIACAO' ).AsDateTime ) ) + ' , ' +
                                   QuotedStr( qConsulta.FieldByName( 'USUARIOCRIACAO' ).AsString ) + ' , ' +
                                   QuotedStr( FormatDateTime( 'MM/DD/YYYY' , qConsulta.FieldByName( 'DATAALTERACAO' ).AsDateTime ) ) + ' , ' +
                                   QuotedStr( qConsulta.FieldByName( 'USUARIOALTERACAO' ).AsString ) + ' , ' +
                                   qConsulta.FieldByName( 'IDVEICULO' ).AsString + ' , ' +
                                   qConsulta.FieldByName( 'CODFILIAL' ).AsString + ' ) ';

    fMain.mExport.Lines.Add(aux);

    fMain.mExport.Lines.Append( '' );

    fMain.mExport.Lines.Append(' *GO* ');

    fMain.mExport.Lines.Append( '' );

    if fMain.mExport.Lines.Count > 25000 then
    begin
      fMain.mExport.Lines.SaveToFile( ExtractFilePath( Application.ExeName ) + fMain.Usuario + FormatDateTime( 'ddmmyyyyhhmmss', Now ) + 'J.fls' );
      fMain.mExport.Lines.Clear;
    end;

//    for Acelerador := 1 to 10000 do
    begin
      fMain.pbSeguranca.Position := fMain.pbSeguranca.Position + 1;

      Application.ProcessMessages;

      qConsulta.Next;
    end;
  end;

  if fMain.mExport.Lines.Count > 0 then
  begin
    fMain.mExport.Lines.SaveToFile( ExtractFilePath( Application.ExeName ) + fMain.Usuario + FormatDateTime( 'ddmmyyyyhhmmss', Now ) + 'J.fls' );
    fMain.mExport.Lines.Clear;
  end;

  qConsulta.Close;
  qConsulta.Free;

  Crip.Free;
end;

function RetornaMascaraMovimento(CodTMV: String): String;
var qConsulta : TQuery;
begin
  qConsulta := TQuery.Create(nil);
  qConsulta.DatabaseName := DM.CRM.DatabaseName;

  try
    qConsulta.SQL.Clear;
    qConsulta.SQL.Add(' SELECT MASCARANUMEROMOV FROM TTMV WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND CODTMV = ' + QuotedStr(CodTMV));
    qConsulta.Open;

    if not qConsulta.IsEmpty then
      Result := StringReplace(qConsulta.FieldByName('MASCARANUMEROMOV').AsString, '#', '0', [rfReplaceAll, rfIgnoreCase])
    else
      Result := '000000';
  except
    Result := '000000';
  end;

  qConsulta.Free;
end;

procedure CorrigeNotaPulada(CodAutoInc: String; CodSistema: String; Mascara: String; SerieNota: String);
var qUpdate, qUltReg : TQuery;
    ExisteNota : Boolean;
    Incremento : Integer;
begin
  try
    qUpdate := TQuery.Create( nil );
    qUpdate.DatabaseName := DM.CRM.DatabaseName;

    qUltReg := TQuery.Create( nil );
    qUltReg.DatabaseName := DM.CRM.DatabaseName;

    qUltReg.Close;
    qUltReg.SQL.Clear;
    qUltReg.SQL.Add( ' SELECT VALAUTOINC, CODCOLIGADA FROM GAUTOINC WHERE CODSISTEMA = ' + QuotedStr ( CodSistema ) );
    qUltReg.SQL.Add( ' AND CODAUTOINC = ' + QuotedStr( CodAutoInc ) + ' AND CODCOLIGADA = 0' );
    qUltReg.Open;

    ExisteNota := False;
    Incremento := 0;

    if qUltReg.RecordCount > 0 then
    begin
      while ExisteNota = False do
      begin
        with DM do
        begin
          try
            QAux.Close;
            QAux.SQL.Clear;
            QAux.SQL.Add(' SELECT A.* FROM TMOV A, TTMV B WHERE A.CODCOLIGADA = B.CODCOLIGADA AND A.CODTMV = B.CODTMV AND B.TIPOEMITENTE = ''E'' ' +
                         '    AND A.CODCOLIGADA = 0 AND CAST(A.NUMEROMOV AS INTEGER) = ' + IntToStr(qUltReg.FieldByName ('VALAUTOINC').AsInteger - Incremento) +
                         '    AND A.SERIE = ' + QuotedStr(SerieNota));
            QAux.Open;

            if (qUltReg.FieldByName ('VALAUTOINC').AsInteger < 0) or ((qUltReg.FieldByName ('VALAUTOINC').AsInteger - Incremento - 1) < 0) or (Incremento > 100) then
              ExisteNota := True
            else if QAux.IsEmpty then
            begin
              qUpdate.Close;
              qUpdate.SQL.Clear;
              qUpdate.SQL.Add( ' UPDATE GAUTOINC SET VALAUTOINC = ' + IntToStr ( qUltReg.FieldByName ('VALAUTOINC').AsInteger - 1 - Incremento) + ' WHERE ' );
              qUpdate.SQL.Add( ' CODAUTOINC = ' + QuotedStr ( CodAutoInc ) + ' AND CODCOLIGADA = 0' );
              qUpdate.SQL.Add( ' AND CODSISTEMA = ' + QuotedStr(CodSistema) );
              qUpdate.ExecSQL;

              Inc(Incremento);
            end
            else
              ExisteNota := True;
          except
            ExisteNota := True;
          end;
        end;
      end;
    end
    else
    begin
      qUltReg.Close;
      qUltReg.SQL.Clear;
      qUltReg.SQL.Add( ' SELECT VALAUTOINC FROM GAUTOINC WHERE CODSISTEMA = ' + QuotedStr ( CodSistema ) );
      qUltReg.SQL.Add( ' AND CODAUTOINC = ' + QuotedStr( CodAutoInc ) + ' AND CODCOLIGADA = ' + IntToStr (fmain.Empresa) );
      qUltReg.Open;

      while ExisteNota = False do
      begin
        with DM do
        begin
          try
            QAux.Close;
            QAux.SQL.Clear;
            QAux.SQL.Add(' SELECT A.* FROM TMOV A, TTMV B WHERE A.CODCOLIGADA = B.CODCOLIGADA AND A.CODTMV = B.CODTMV AND B.TIPOEMITENTE = ''E'' ' +
                         '    AND A.CODCOLIGADA = ' + IntToStr ( fMain.Empresa ) + ' AND CAST(A.NUMEROMOV AS INTEGER) = ' + IntToStr(qUltReg.FieldByName ('VALAUTOINC').AsInteger - Incremento) +
                         '    AND A.SERIE = ' + QuotedStr(SerieNota));
            QAux.Open;

            if (qUltReg.FieldByName ('VALAUTOINC').AsInteger < 0) or ((qUltReg.FieldByName ('VALAUTOINC').AsInteger - Incremento - 1) < 0) or (Incremento > 100) then
              ExisteNota := True
            else if QAux.IsEmpty then
            begin
              qUpdate.Close;
              qUpdate.SQL.Clear;
              qUpdate.SQL.Add( ' UPDATE GAUTOINC SET VALAUTOINC = ' + IntToStr ( qUltReg.FieldByName ('VALAUTOINC').AsInteger - Incremento - 1 ) + ' WHERE ' );
              qUpdate.SQL.Add( ' CODAUTOINC = ' + QuotedStr ( CodAutoInc ) + ' AND CODCOLIGADA = ' + IntToStr ( fMain.Empresa ) );
              qUpdate.SQL.Add( ' AND CODSISTEMA = ' + QuotedStr(CodSistema) );
              qUpdate.ExecSQL;

              Inc(Incremento);
            end
            else
              ExisteNota := True;
          except
            ExisteNota := True;
          end;
        end;
      end;
    end;
  finally
    qUpdate.Free;
    qUltReg.Free;
  end;
end;

function RetornaAliquotaProduto(Coligada: Integer; IdPrd: Integer; Campo: String): Real;
var qConsulta : TQuery;
begin
  qConsulta := TQuery.Create( nil );
  qConsulta.DatabaseName := DM.CRM.DatabaseName;

  qConsulta.Close;
  qConsulta.SQL.Clear;
//  qConsulta.SQL.Add( ' SELECT ALIQTOTTRIB FROM TPRDFISCAL WHERE CODCOLIGADA = ' + IntToStr ( Coligada ) );
  qConsulta.SQL.Add( ' SELECT ' + Campo + ' FROM TPRDCODFISCAL WHERE CODCOLIGADA = ' + IntToStr ( Coligada ) );
  qConsulta.SQL.Add( ' AND IDPRD = ' + IntToStr(IdPrd) );
  qConsulta.Open;

  Result := qConsulta.FieldByName(Campo).AsFloat;

  qConsulta.Destroy;
end;

function RetornaCampoAliquotaProduto(Coligada: Integer; IdPrd: Integer; Campo: String): String;
var qConsulta : TQuery;
begin
  qConsulta := TQuery.Create( nil );
  qConsulta.DatabaseName := DM.CRM.DatabaseName;

  qConsulta.Close;
  qConsulta.SQL.Clear;
//  qConsulta.SQL.Add( ' SELECT ALIQTOTTRIB FROM TPRDFISCAL WHERE CODCOLIGADA = ' + IntToStr ( Coligada ) );
  qConsulta.SQL.Add( ' SELECT ' + Campo + ' FROM TPRDCODFISCAL WHERE CODCOLIGADA = ' + IntToStr ( Coligada ) );
  qConsulta.SQL.Add( ' AND IDPRD = ' + IntToStr(IdPrd) );
  qConsulta.Open;

  Result := qConsulta.FieldByName(Campo).AsString;

  qConsulta.Destroy;
end;

function TipoMovimentoCategoriaVendas(Coligada: Integer; CodTMV: String): Boolean;
var qConsulta : TQuery;
begin
  qConsulta := TQuery.Create( nil );
  qConsulta.DatabaseName := DM.CRM.DatabaseName;

  Result := False;

  qConsulta.Close;
  qConsulta.SQL.Clear;
  qConsulta.SQL.Add( ' SELECT * FROM CRMPARAMETROS WHERE CODCOLIGADA = ' + IntToStr ( Coligada ) );
  qConsulta.Open;

  if CodTMV = qConsulta.FieldByName('CODTMVMAE').AsString then
    Result := True
  else if CodTMV = qConsulta.FieldByName('CODTMVVENDAORDEM').AsString then
    Result := True;

  qConsulta.Destroy;
end;

procedure GeraArquivosSeguranca;
var ArquivoNome: String;
begin
  try
    with fMain do
    begin
      lbEtapa.Caption := 'Geração de Arquivos  -  Etapa 1 de 11';
      Application.ProcessMessages;

      pnlProgresso.Visible := True;
      mExport.Clear;

      geratxtClientes; {*******}

      lbEtapa.Caption := 'Geração de Arquivos  -  Etapa 2 de 11';
      Application.ProcessMessages;

      geratxtMovimentos; {*******}

      lbEtapa.Caption := 'Geração de Arquivos  -  Etapa 3 de 11';
      Application.ProcessMessages;

      geratxtProdutos; {*******}

      lbEtapa.Caption := 'Geração de Arquivos  -  Etapa 4 de 11';
      Application.ProcessMessages;

      geratxtVeiculo; {*******}

      lbEtapa.Caption := 'Geração de Arquivos  -  Etapa 5 de 11';
      Application.ProcessMessages;

//      geratxtPesagem; {*******}
      dmSeguranca.GeraXMLPesagem;

      lbEtapa.Caption := 'Geração de Arquivos  -  Etapa 6 de 11';
      Application.ProcessMessages;

      geratxtMovimentoCRM; {*******}

      lbEtapa.Caption := 'Geração de Arquivos  -  Etapa 7 de 11';
      Application.ProcessMessages;

      geratxtRelacionamento; {*******}

      lbEtapa.Caption := 'Geração de Arquivos  -  Etapa 8 de 11';
      Application.ProcessMessages;

      geratxtMotorista; {*******}

      lbEtapa.Caption := 'Geração de Arquivos  -  Etapa 9 de 11';
      Application.ProcessMessages;

      geratxtTTRA; {*******}

      lbEtapa.Caption := 'Geração de Arquivos  -  Etapa 10 de 11';
      Application.ProcessMessages;

      geratxtVeiculoTransportadora; {*******} 

      lbEtapa.Caption := 'Geração de Arquivos  -  Etapa 11 de 11';
      Application.ProcessMessages;

      geratxtCRMTransportadora; {*******}    

      if mExport.Lines.Count > 0 then
      begin
        ArquivoNome := usuario + FormatDateTime( 'ddmmyyyyhhmmss', Now ) + 'J.fls';
        mExport.Lines.SaveToFile( ExtractFilePath( Application.ExeName ) + ArquivoNome );
        mExport.Lines.Clear;
      end;
    end;
  except
  end;
end;

procedure RenomeiaArquivos(Extensao: String);
var Senha: TLbBlowfish;
    SenhaStr: String;
    ErroEnvio : Boolean;
    Tentativas, i : Integer;
label Inicio;
begin
  Tentativas := 1;

  Inicio:

  ErroEnvio := False;

  DM.qParTotal.Close;
  DM.qParTotal.Params[0].Value := fMain.Empresa;
  DM.qParTotal.Open;

  Senha := TLbBlowfish.Create( nil );
  Senha.GenerateKey( 'crm sistemas' );
  SenhaStr := Senha.DecryptString( DM.qParTotal.FieldByName( 'PASSWORDFTP' ).AsString );

  if not fMain.FTPEmb.Connected then
  begin
    fMain.FTPEmb.Disconnect();
    fMain.FTPEmb.Host := DM.qParTotal.FieldByName( 'HOSTFTP' ).AsString ;
    fMain.FTPEmb.Port := DM.qParTotal.FieldByName( 'PORTAFTP' ).AsInteger;
    fMain.FTPEmb.Username := DM.qParTotal.FieldByName( 'USUARIOFTP' ).AsString;
    fMain.FTPEmb.Password := SenhaStr;
    fMain.FTPEmb.Passive := True; { usa modo ativo }
    fMain.FTPEmb.RecvBufferSize := 32768;
    fMain.FTPEmb.SendBufferSize := 32768;

    try
      { Espera até 10 segundos pela conexão }
        fMain.FTPEmb.Connect(true, 10000);
        fMain.lbStatusFTP.Caption := '';
    except on E: Exception do
      begin
        ErroEnvio := True;
        fMain.lbStatusFTP.Caption := 'Atenção FTP não conectado [ Erro - ' + e.Message + ' ]';
        Application.ProcessMessages;
        Sleep(1000);
      end;
    end;
  end;

  if fMain.FTPEmb.Connected then
  begin
    fMain.FTPEmb.ChangeDir('/webroot/security');

    fMain.ListaFTP.Clear;

    try
      fMain.FTPEmb.List(fMain.ListaFTP.Items, Extensao, False);
    except
    end;

    try
      for i := 0 to Pred(fMain.ListaFTP.Items.Count)do
        fMain.FTPEmb.Rename(fMain.ListaFTP.Items.Strings[i], Copy(fMain.ListaFTP.Items.Strings[i], 2, Length(fMain.ListaFTP.Items.Strings[i])));
    except on e: exception do
      begin
        ErroEnvio := True;
        Inc(Tentativas);
        fMain.lbStatusFTP.Caption := 'Erro ao renomear arquivo do FTP [ Erro - ' + e.Message + ' ]';
        Application.ProcessMessages;
        Sleep(1000);
      end;
    end;
  end;

  if (ErroEnvio) and (Tentativas <= 50) then
    GoTo Inicio;
end;

function NomeComputador : string;
var
  lpBuffer : PChar;
  nSize : DWord;
const Buff_Size = MAX_COMPUTERNAME_LENGTH + 1;
begin
  nSize := Buff_Size;
  lpBuffer := StrAlloc(Buff_Size);
  GetComputerName(lpBuffer,nSize);
  Result := String(lpBuffer);
  StrDispose(lpBuffer);
end;

function LetrasENumeros(Texto: string): Boolean;
var
  I: integer;
  L,N: string;
begin
  Result := True;

  for I := 1 to Length(Texto) do
  begin
    if not ((Texto[I] in ['0'..'9']) or (Texto[I] in ['A'..'Z'])) then
    begin
      Result := False;
      Break;
    end;
  end;
end;

function RetornaIdMovRM(IdMovCRM: Integer; Coligada: Integer): Integer;
begin
  with DM do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT IDMOVDESTINO FROM CRMRELAC WHERE CODCOLORIGEM = ' + IntToStr(Coligada) + ' AND IDMOVORIGEM = ' + IntToStr(IdMovCRM));
    qAux.Open;

    Result := qAux.FieldByName('IDMOVDESTINO').AsInteger
  end;
end;

function RetornaTipoContribuinteCliente(CodigoCFO: String; Coligada: Integer): Integer;
begin
  with DM do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT CONTRIBUINTE FROM FCFO WHERE CODCOLIGADA = ' + IntToStr(Coligada) + ' AND CODCFO = ' + QuotedStr(CodigoCFO));
    qAux.Open;

    Result := qAux.FieldByName('CONTRIBUINTE').AsInteger
  end;
end;

function RetornaNomeProduto(IdentificadorPrd: Integer; Coligada: Integer): String;
begin
  with DM do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT NOMEFANTASIA FROM TPRODUTO WHERE CODCOLPRD = ' + IntToStr(Coligada) + ' AND IDPRD = ' + IntToStr(IdentificadorPrd));
    qAux.Open;

    Result := UpperCase(qAux.FieldByName('NOMEFANTASIA').AsString);
  end;
end;

procedure LimpaArquivosRecebidosIntegracao(Mensagem: Boolean = True);
var CodFilial, i: Integer;
    SearchRec  : TSearchRec;
begin
  for CodFilial := 1 to 10 do
  begin
    if DirectoryExists(ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + IntToStr(CodFilial)) then
    begin
      i := FindFirst( ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + IntToStr(CodFilial) + '\*.xml', faAnyFile, SearchRec );

      while i = 0 do
      begin
        DeleteFile(PChar(ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + IntToStr(CodFilial) + '\' + SearchRec.Name));
        Sleep(500);
        Application.ProcessMessages;

        i := FindNext( SearchRec );
      end;
    end;
  end;

  if Mensagem then
    Application.MessageBox('Processo de limpeza de arquivos finalizado!', 'CRMi', MB_ICONINFORMATION);
end;

end.

