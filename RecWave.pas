unit RecWave;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,mmsystem, StdCtrls, OleCtrls, ExtCtrls,  Menus,
  ComCtrls, Buttons,  ImgList,
   MPlayer, Jpeg;

type
  TForm1 = class(TForm)
    Timer1: TTimer;
    SaveDialog1: TSaveDialog;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    Label1: TLabel;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    SpeedButton4: TSpeedButton;
    SpeedButton5: TSpeedButton;
    TrackPitch: TTrackBar;
    TabSheet2: TTabSheet;
    TabSheet3: TTabSheet;
    Label3: TLabel;
    Label4: TLabel;
    FrequencyLow: TTrackBar;
    FrequencyHigh: TTrackBar;
    Label2: TLabel;
    Label6: TLabel;
    MediaPlayer1: TMediaPlayer;
    Image3: TImage;
    Panel1: TPanel;
    Panel2: TPanel;
    SpeedButton15: TSpeedButton;
    TrackPitch1: TTrackBar;
    TrackPitch2: TTrackBar;
    Label7: TLabel;
    Image1: TImage;
    Image2: TImage;
    TabSheet4: TTabSheet;
    SpeedButton16: TSpeedButton;
    SpeedButton17: TSpeedButton;
    SpeedButton18: TSpeedButton;
    SpeedButton19: TSpeedButton;
    Label8: TLabel;
    Label9: TLabel;
    Memo1: TMemo;
    TabSheet5: TTabSheet;
    Oder3: TSpeedButton;
    Oder2: TSpeedButton;
    Oder1: TSpeedButton;
    Oder0: TSpeedButton;
    TabSheet6: TTabSheet;
    SpeedButton6: TSpeedButton;
    SpeedButton7: TSpeedButton;
    SpeedButton8: TSpeedButton;
    SpeedButton9: TSpeedButton;
    SpeedButton10: TSpeedButton;
    SpeedButton11: TSpeedButton;
    SpeedButton12: TSpeedButton;
    TabSheet7: TTabSheet;
    SpeedButton13: TSpeedButton;
    SpeedButton14: TSpeedButton;
    GroupBox2: TGroupBox;
    TrackWait: TTrackBar;
    Label5: TLabel;
    GroupBox3: TGroupBox;
    SpeedButton20: TSpeedButton;
    OpenDialog1: TOpenDialog;
    Edit1: TEdit;
    Oder4: TSpeedButton;
    Oder5: TSpeedButton;
    Oder6: TSpeedButton;
    GroupBox1: TGroupBox;
    TrackTime1: TTrackBar;
    Label10: TLabel;
    Oder7: TSpeedButton;
    Oder8: TSpeedButton;
    Start: TSpeedButton;
    Stop: TSpeedButton;
    Minimize: TSpeedButton;
    Exit: TSpeedButton;
    SaveInToFile: TSpeedButton;
    SaveOutToFile: TSpeedButton;
    playmusic: TSpeedButton;
    Stopmusic: TSpeedButton;
    procedure FormCreate(Sender: TObject);
    procedure StartClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure TrackPitchChange(Sender: TObject);
    procedure FrequencyLowChange(Sender: TObject);
    procedure FrequencyHighChange(Sender: TObject);
    procedure TrackWaitChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure StopClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure SpeedButton5Click(Sender: TObject);
    procedure PlayMusicClick(Sender: TObject);
    procedure StopMusicClick(Sender: TObject);
    procedure ExitClick(Sender: TObject);
    procedure MinimizeClick(Sender: TObject);
    procedure SaveOutToFileClick(Sender: TObject);
    procedure AboutClick(Sender: TObject);
    procedure SpeedButton7Click(Sender: TObject);
    procedure SpeedButton8Click(Sender: TObject);
    procedure SpeedButton11Click(Sender: TObject);
    procedure SpeedButton10Click(Sender: TObject);
    procedure SpeedButton9Click(Sender: TObject);
    procedure SpeedButton12Click(Sender: TObject);
    procedure SaveInToFileClick(Sender: TObject);
    procedure MediaPlayer1Notify(Sender: TObject);
    procedure SpeedButton13Click(Sender: TObject);
    procedure SpeedButton14Click(Sender: TObject);
    procedure SpeedButton6Click(Sender: TObject);
    procedure TrackPitch1Change(Sender: TObject);
    procedure TrackPitch2Change(Sender: TObject);
    procedure SpeedButton15Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure imagedraw(Sender: TObject);
    procedure HelpClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure SpeedButton16Click(Sender: TObject);
    procedure SpeedButton17Click(Sender: TObject);
    procedure SpeedButton18Click(Sender: TObject);
    procedure SpeedButton19Click(Sender: TObject);
    procedure SpeedButton20Click(Sender: TObject);
    procedure TrackTime1Change(Sender: TObject);
    procedure Image2DblClick(Sender: TObject);
  private
    Info           :Pmmtime;
    FWaveHdrIn       : PWAVEHDR;
    FInMem,FOutMem : PChar;
    FWaveIn        : HWAVEIN;
    FWaveFormat    : PWAVEFORMATEX;
    FMaxFmtSize    : DWORD;

    { Private declarations }
  public
    procedure InitWaveRecord;
    procedure StartWaveRecord;
    procedure AllocWaveFormatEx;
    procedure PlayWave;
    procedure SetArray;
    procedure Setdb;
    procedure Change(t: Cardinal);
    function  GetBufIn(n: Cardinal): shortint;
    procedure SetBufIn(n: Cardinal;Value: shortint);
    function  GetBufOut(n: Cardinal): shortint;
    procedure SetBufOut(n: Cardinal;Value: shortint);
    property  BufIn[n: Cardinal]: shortint read GetBufIn write SetBufIn;
    property  BufOut[n: Cardinal]: shortint read GetBufOut write SetBufOut;

     { Public declarations }
  end;

type
     TWaveheader = record
        RIFFfiledescriptionheader :  Dword;
        sizeoffile                :  Dword;
        WAVEdescriptionheader     :  Dword;
        fmtdescriptionheader      :  Dword;
        sizeofWAVEsectionchunck   :  DWORD;
        WAVEtypeformat            :  Word;
        Channels                  :  word;
        samplerate                :  Dword;
        bytespersec               :  Dword;
        Blockalignment            :  word;
        Bitspersample             :  word;
        datadescriptionheader     :  FOURCC ;
        sizeofdatachunk           :  Dword;
end;

const
  p      =pi;
  T0     =200;
  u0     =8000/t0;
  samplerate = 13000;
  w      =2*p/t0;
  maxf=round(3000/u0);

var
   Form1: TForm1;
   FWavOut : PHWAVEOUT;
   FWaveHdrOut : PWAVEHDR;
   Bitmap1,Bitmap2:TBitmap;

   f      : array[1..t0,1..t0] of real48;

   TrackEq: array[1..13] of TTrackBar ;
   LabelEq: array[1..13] of Tlabel;

   db     :array[0..maxf] of real48;

   a0,Pitch1,Pitch2,fa,fb,s:real48;

   n1,m1,t,td,c,r,tg,i,t1,t2,WAVE_BUFSIZE:Cardinal;

   j,skin,h:byte;

   size,n,Wait,L1,L2,k,nsaveout,nsavein:word;

   Waveheader:TWaveheader;

   Frec,Fclose,fe,fstop,fdraw,pi:boolean;

   nor: shortint;

   getdir:string;

implementation
    uses About,math;
{$R *.dfm}


procedure TForm1.FormCreate(Sender: TObject);
var
     j:integer;
begin
     getdir:=ExtractFilePath(Application.ExeName);
     nsaveout:=1;
     nsavein:=1;
     for j:=1 to 13 do
     begin
          Trackeq[j]:=ttrackbar.Create(self);
          Trackeq[j].Parent:=TabSheet4;
          Trackeq[j].Orientation:=trVertical;
          Trackeq[j].Min:=0;
          Trackeq[j].Max:=10;
          Trackeq[j].Position:=5;
          Trackeq[j].ThumbLength:=12;
          Trackeq[j].TickMarks:=tmBoth;
          Trackeq[j].TickStyle:=tsNone;
          Trackeq[j].Frequency:=1;
          Trackeq[j].LineSize:=1;
          Trackeq[j].PageSize:=1;
          Trackeq[j].Width:=13;
          Trackeq[j].Height:=102;
          Trackeq[j].Top:=3;
          Trackeq[j].Left:=35+(j-1)*27;
          Trackeq[j].Tag:=j;

          Labeleq[j]:=Tlabel.Create(self);
          Labeleq[j].ParentFont:=false;
          Labeleq[j].font.Size:=4;
          Labeleq[j].Parent:=TabSheet4;
          Labeleq[j].Width:=20;
          Labeleq[j].Caption:=floattostr(round((j-1)*4.9+1)/10);
          Labeleq[j].Top:=106;
          Labeleq[j].Left:=37+(j-1)*27;
     end;
     Bitmap1:=TBitmap.Create;
     Bitmap1.LoadFromFile(getdir+'\White.bmp');
     bitmap1.Canvas.Pen.Color:=clblue;
     PageControl1.ActivePageIndex:=0;
     image3.Align:=alclient;
     Fclose:=false;
     fe:=true;
  //   image3.Picture.LoadFromFile(getdir+'skin\'+inttostr(skin)+'.jpg');
  //   tJPEGImage(Image3.Picture.Graphic). PixelFormat := TJPEGPixelFormat(form1.PixelsPerInch);
//     dxfDesigner1.IniFile := getdir+'skin\'+inttostr(skin)+'Position.ini';
//     dxfDesigner1.LoadPosition;
     Label1.caption:=inttostr(TrackPitch1.Position*20);
     Label7.caption:=inttostr(TrackPitch2.Position*20);
     Label3.caption:=inttostr(FrequencyLow.Position*10+50);
     Label4.caption:=inttostr(Frequencyhigh.Position*10+50);
     Label5.caption:=floattostr(2*TrackWait.Position/5-0.2)+'sec';
     Label10.caption:=inttostr(Tracktime1.Position)+'min';
     fdraw:=true;
end;

procedure TForm1.FormShow(Sender: TObject);
begin
{     if NOT((screen.DesktopWidth=800) and (screen.DesktopHeight=600)) then
     begin
          application.MessageBox('Please Change Size'+#13+#13+' Desktop To 800,600','Screen',0);
          application.Terminate;
     end;}
     Edit1.Text:=getdir+'music.wav';
     Stop.Enabled:=false;
     Stopmusic.Enabled:=false;
     SaveOutToFile.Enabled:=false;
     SaveInToFile.Enabled:=false;
     SpeedButton14.Click;

     TabSheet6.Destroy;
     TabSheet7.Destroy;

   //  aboutbox.dxfShapedForm1.Visible:=true;
end;

procedure TForm1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
     if Fclose then
     begin
          waveInReset(FWaveIn);
          waveoutReset(FWavOut^);
          WaveInUnPrePareHeader(FWaveIn,FWaveHdrIn,SizeOf(FWaveHdrIn^));
          WaveOutUnPrePareHeader(FWavOut^,FWaveHdrOut,SizeOf(FWaveHdrOut^));
          WaveInClose(FWaveIn);
          waveoutclose(FWavOut^);
          FreeMem(FInMem);
          FreeMem(FOutMem);
          FreeMem(Info);
          FreeMem(FWaveHdrIn);
          FreeMem(FWaveHdrOut);
          FreeMem(FWaveFormat);
          freemem(FWavOut);
     end;
end;

procedure TForm1.TrackPitchChange(Sender: TObject);
begin
     TrackPitch1.Position:=Trackpitch.Position;
     TrackPitch2.Position:=Trackpitch.Position;
end;

procedure TForm1.FrequencyLowChange(Sender: TObject);
begin
     if Frequencylow.Position> Frequencyhigh.Position then
     begin
          Frequencylow.Position:=Frequencyhigh.Position;
     end;
     Label3.caption:=inttostr(Frequencylow.Position*10+50);
end;

procedure TForm1.FrequencyHighChange(Sender: TObject);
begin
     if Frequencylow.Position> Frequencyhigh.Position then
     begin
          Frequencyhigh.Position:=Frequencylow.Position;
     end;
     Label4.caption:=inttostr(Frequencyhigh.Position*10+50);
end;

procedure TForm1.TrackWaitChange(Sender: TObject);
begin
     Label5.caption:=floattostr(2*TrackWait.Position/5-0.2)+'sec';
end;

procedure TForm1.SpeedButton1Click(Sender: TObject);
begin
     TrackPitch.Position:=0;
end;

procedure TForm1.SpeedButton2Click(Sender: TObject);
begin
     TrackPitch.Position:=-10;
end;

procedure TForm1.SpeedButton3Click(Sender: TObject);
begin
     TrackPitch.Position:=16;
end;

procedure TForm1.SpeedButton4Click(Sender: TObject);
begin
     TrackPitch.Position:=10;
end;

procedure TForm1.SpeedButton5Click(Sender: TObject);
begin
     TrackPitch.Position:=20;
end;

procedure TForm1.PlayMusicClick(Sender: TObject);
begin
     if MediaPlayer1.DeviceID<>0 then
     begin
     MediaPlayer1.Position:=0;
     MediaPlayer1.Play;
     playmusic.Enabled:=false;
     stopmusic.Enabled:=true;
     fstop:=false;
     end;
end;

procedure TForm1.StopMusicClick(Sender: TObject);
begin
     MediaPlayer1.Stop;
     playmusic.Enabled:=true;
     stopmusic.Enabled:=false;
     fstop:=true;
end;

procedure TForm1.ExitClick(Sender: TObject);
begin
     close;
end;

procedure TForm1.MinimizeClick(Sender: TObject);
begin
     application.minimize;
end;

procedure TForm1.SaveOutToFileClick(Sender: TObject);
var
    Fs:file;
begin
     SaveDialog1.InitialDir:=GetCurrentDir;
     SaveDialog1.FileName:='SoundOut'+inttostr(nsaveout)+'.wav';
     if SaveDialog1.Execute then
     begin
          nsaveout:=nsaveout+1;
          waveheader.sizeoffile:=i;
          Waveheader.sizeofdatachunk:=i-44;
          AssignFile(FS,SaveDialog1.FileName);
          Rewrite(FS,1);
          blockwrite(FS,waveheader,Sizeof(waveheader),r);
          blockwrite(FS,foutmem^,waveheader.sizeoffile);
          CloseFile(FS);
          SaveOutToFile.Enabled:=false;
     end;
end;

procedure TForm1.AboutClick(Sender: TObject);
begin
     AboutBox.Show;
end;

procedure TForm1.SpeedButton7Click(Sender: TObject);
begin
     skin:=1;
     image3.Picture.LoadFromFile(getdir+'\skin\1.jpg');
     tJPEGImage(Image3.Picture.Graphic). PixelFormat := TJPEGPixelFormat(form1.PixelsPerInch);
  //   dxfDesigner1.IniFile := getdir+'\skin\1Position.ini';
  //   dxfDesigner1.LoadPosition;
end;

procedure TForm1.SpeedButton8Click(Sender: TObject);
begin
     skin:=2;
     image3.Picture.LoadFromFile(getdir+'\skin\2.jpg');
     tJPEGImage(Image3.Picture.Graphic). PixelFormat := TJPEGPixelFormat(form1.PixelsPerInch);
  //   dxfDesigner1.IniFile := getdir+'\skin\2Position.ini';
 //    dxfDesigner1.LoadPosition;
end;

procedure TForm1.SpeedButton11Click(Sender: TObject);
begin
     skin:=3;
     image3.Picture.LoadFromFile(getdir+'\skin\3.jpg');
     tJPEGImage(Image3.Picture.Graphic). PixelFormat := TJPEGPixelFormat(form1.PixelsPerInch);
   //  dxfDesigner1.IniFile := getdir+'\skin\3Position.ini';
   //  dxfDesigner1.LoadPosition;
end;

procedure TForm1.SpeedButton10Click(Sender: TObject);
begin
     skin:=4;
     image3.Picture.LoadFromFile(getdir+'\skin\4.jpg');
     tJPEGImage(Image3.Picture.Graphic). PixelFormat := TJPEGPixelFormat(form1.PixelsPerInch);
  //   dxfDesigner1.IniFile := getdir+'\skin\4Position.ini';
   //  dxfDesigner1.LoadPosition;
end;

procedure TForm1.SpeedButton9Click(Sender: TObject);
begin
     skin:=5;
     image3.Picture.LoadFromFile(getdir+'\skin\5.jpg');
     tJPEGImage(Image3.Picture.Graphic). PixelFormat := TJPEGPixelFormat(form1.PixelsPerInch);
    // dxfDesigner1.IniFile := getdir+'\skin\5Position.ini';
  //   dxfDesigner1.LoadPosition;
end;

procedure TForm1.SpeedButton12Click(Sender: TObject);
begin
     skin:=6;
     image3.Picture.LoadFromFile(getdir+'\skin\6.jpg');
     tJPEGImage(Image3.Picture.Graphic). PixelFormat := TJPEGPixelFormat(form1.PixelsPerInch);
  //   dxfDesigner1.IniFile := getdir+'\skin\6Position.ini';
  //   dxfDesigner1.LoadPosition;
end;

procedure TForm1.SaveInToFileClick(Sender: TObject);
var
     Fs:file;
begin
     SaveDialog1.InitialDir:=GetCurrentDir;
     SaveDialog1.FileName:='SoundIn'+inttostr(nsavein)+'.wav';
     if SaveDialog1.Execute then
     begin
          nsavein:=nsavein+1;
          waveheader.sizeoffile:=i;
          Waveheader.sizeofdatachunk:=i-44;
          AssignFile(FS,SaveDialog1.FileName);
          Rewrite(FS,1);
          blockwrite(FS,waveheader,Sizeof(waveheader),r);
          blockwrite(FS,FInMem^,waveheader.sizeoffile);
          CloseFile(FS);
          SaveInToFile.Enabled:=false;
     end;
end;

procedure TForm1.MediaPlayer1Notify(Sender: TObject);
begin
     if not fstop then
     MediaPlayer1.Play;
end;

procedure TForm1.SpeedButton13Click(Sender: TObject);
begin
if (not fe) then
     begin
          form1.Font.Name:='Nazanin';
          form1.Font.Size:=11;
          form1.Font.Style:=[fsbold];
          Start.Caption:='����';
          Stop.Caption:=' ����� ���'+#13+'      ��� ';
          StopMusic.Caption:='  ����� ���'+#13+'     ����';
          PlayMusic.Caption:='��� ����';
          SaveOutToFile.Caption:=' ����� ����'+#13+'    ����� �����';
          SaveInToFile.Caption:='����� ����� '+#13+'      ���� ';
          Exit.Caption:='���� ��'+#13+'  ������';
          Minimize.Caption:='  ���� ���� '+#13+'     �� ������';
    //      About.Caption:='������';
   //      Help.Caption:='��������';
          SpeedButton1.Caption:='����';
          SpeedButton2.Caption:='���';
          SpeedButton3.Caption:='ȍ�';
          SpeedButton4.Caption:='��';
          SpeedButton5.Caption:='��Ҙ';
          SpeedButton15.Caption:='�����';
          SpeedButton6.Caption:='��� ���';
          SpeedButton15.Caption:='�����';
          SpeedButton20.Caption:='������ ����';
          oder0.Caption:='��� ���';
          TabSheet1.Caption:='�� ���';
          TabSheet2.Caption:='�������';
          TabSheet3.Caption:='�����';
          TabSheet4.Caption:='��������';
          TabSheet5.Caption:='�����';
//          TabSheet6.Caption:='����';
//          TabSheet7.Caption:='����';
          Label2.Caption:=':       �ј��� ����';
          Label6.Caption:=':   �ј��� �����';
          Application.Title:='����� ���';
          GroupBox1.BiDiMode:=bdrightToleft;
          GroupBox1.Caption:='��� ���� ��� ���';
          GroupBox2.BiDiMode:=bdrightToleft;
          GroupBox2.Caption:='����';
          GroupBox3.BiDiMode:=bdrightToleft;
          GroupBox3.Caption:='������ ����';
          label2.Left:=338;
          label6.Left:=335;
          label4.Left:=297;
          label3.Left:=297;
    //      aboutbox.dxfShapedForm1.Visible:=true;
     //     aboutbox.dxfShapedForm2.Visible:=false;
    //      aboutbox.dxfShapedForm2.Active:=false;
    ////      aboutbox.dxfShapedForm1.Active:=true;
   //       aboutbox.dxfShapedForm1.Show;
   //       aboutbox.dxfShapedForm2.Hide;
          fe:=true;
     end;
end;

procedure TForm1.SpeedButton14Click(Sender: TObject);
begin
     if fe then
     begin
          form1.Font.Name:='MS Sans Serif';
          form1.Font.Size:=8;
          Start.Caption:='Start';
          Stop.Caption:='Stop ';
          StopMusic.Caption:='Stop Music';
          PlayMusic.Caption:='PlayMusic';
          SaveOutToFile.Caption:='SaveOut'+#13+'  ToFile';
          SaveInToFile.Caption:=' SaveIn'+#13+'  ToFile';
          Exit.Caption:='Exit';
          Minimize.Caption:='Minimize';
      //    About.Caption:='About';
     //     Help.Caption:='Help';
          SpeedButton1.Caption:='Defult';
          SpeedButton2.Caption:='Man';
          SpeedButton3.Caption:='Child';
          SpeedButton4.Caption:='Woman';
          SpeedButton5.Caption:='SPARE';
          SpeedButton6.Caption:='Defult';
          SpeedButton15.Caption:='Robot';
          SpeedButton20.Caption:='Browse...';
          oder0.Caption:='Defult';
          TabSheet1.Caption:='Pitch';
          TabSheet2.Caption:='Option';
          TabSheet3.Caption:='Filter';
          TabSheet4.Caption:='Equalizer';
          TabSheet5.Caption:='More';
//          TabSheet6.Caption:='Skin';
//          TabSheet7.Caption:='Language';
          Application.Title:='Change Speech';
          GroupBox1.BiDiMode:=bdleftToright;
          GroupBox1.Caption:='Time Record Sound';
          GroupBox2.BiDiMode:=bdleftToright;
          GroupBox2.Caption:='Wait';
          GroupBox3.BiDiMode:=bdleftToright;
          GroupBox3.Caption:='Choose Music';
          label2.Left:=10;
          label2.Caption:='Frequence High :';
          label6.Left:=10;
          label6.Caption:='Frequence Low  :';
          label4.Left:=120;
          label3.Left:=120;
          label4.top:=4;
          label3.top:=64;
   //       aboutbox.dxfShapedForm2.Visible:=true;
   ///       aboutbox.dxfShapedForm1.Visible:=false;
  //        aboutbox.dxfShapedForm1.Active:=false;
  //        aboutbox.dxfShapedForm2.Active:=true;
  //        aboutbox.dxfShapedForm2.Show;
  //        aboutbox.dxfShapedForm1.Hide;
          fe:=false;
     end;
end;

procedure TForm1.SpeedButton6Click(Sender: TObject);
begin
     skin:=0;
     image3.Picture.LoadFromFile(getdir+'\skin\0.jpg');
     tJPEGImage(Image3.Picture.Graphic). PixelFormat := TJPEGPixelFormat(form1.PixelsPerInch);
 //    dxfDesigner1.IniFile :=getdir+'\skin\0Position.ini';
  //   dxfDesigner1.LoadPosition;
end;

procedure TForm1.TrackPitch1Change(Sender: TObject);
begin
     label1.Caption:=inttostr(TrackPitch1.Position*20);
end;

procedure TForm1.TrackTime1Change(Sender: TObject);
begin
     Label10.caption:=inttostr(Tracktime1.Position)+'min';
end;

procedure TForm1.TrackPitch2Change(Sender: TObject);
begin
     label7.Caption:=inttostr(TrackPitch2.Position*20);
end;


procedure TForm1.SpeedButton15Click(Sender: TObject);
begin
     TrackPitch1.Position:=9;
     TrackPitch2.Position:=-9;
end;

procedure TForm1.imagedraw(Sender: TObject);
begin
     fdraw:=not fdraw;
     bitmap1.LoadFromFile(getdir+'\White.bmp');
end;

procedure TForm1.HelpClick(Sender: TObject);
begin
     winexec(pchar('explorer.exe '+getdir+'mainhelp1.htm'),SW_SHOWMAXIMIZED);
     winexec(pchar('explorer.exe '+getdir+'mainhelp1.htm'),SW_SHOWMAXIMIZED);
end;

procedure TForm1.Button1Click(Sender: TObject);
var j:Integer;
begin
     h:=h+1;
     memo1.Clear;
     for j:=1 to 13 do
       memo1.Lines.Append(inttostr(trackeq[j].Position));
end;

procedure TForm1.SpeedButton16Click(Sender: TObject);
var j:Integer;
begin
     h:=1;
     memo1.Clear;
     memo1.Lines.LoadFromFile(getdir+'/conf'+inttostr(h)+'.txt');
     for j:=1 to 13 do
       trackeq[j].Position:=strtoint(memo1.Lines[j-1]);
end;

procedure TForm1.SpeedButton17Click(Sender: TObject);
var j:Integer;
begin
     h:=2;
     memo1.Clear;
     memo1.Lines.LoadFromFile(getdir+'/conf'+inttostr(h)+'.txt');
     for j:=1 to 13 do
       trackeq[j].Position:=strtoint(memo1.Lines[j-1]);
end;

procedure TForm1.SpeedButton18Click(Sender: TObject);
var j:Integer;
begin
     h:=3;
     memo1.Clear;
     memo1.Lines.LoadFromFile(getdir+'/conf'+inttostr(h)+'.txt');
     for j:=1 to 13 do
       trackeq[j].Position:=strtoint(memo1.Lines[j-1]);
end;

procedure TForm1.SpeedButton19Click(Sender: TObject);
var j:Integer;
begin
     h:=4;
     memo1.Clear;
     memo1.Lines.LoadFromFile(getdir+'/conf'+inttostr(h)+'.txt');
     for j:=1 to 13 do
       trackeq[j].Position:=strtoint(memo1.Lines[j-1]);
end;

procedure TForm1.SpeedButton20Click(Sender: TObject);
begin
     OpenDialog1.InitialDir:=GetCurrentDir;
     if OpenDialog1.Execute then
     begin
          mediaplayer1.FileName:=OpenDialog1.FileName;
          mediaplayer1.open;
          edit1.Text:=mediaplayer1.FileName;
     end;
end;

procedure TForm1.StartWaveRecord;
begin
     WaveInOpen(@FWaveIn,Wave_Mapper,FWaveFormat,Handle,0,CALLBACK_WINDOW);
     FWaveHdrIn.dwBufferLength:=Wave_BufSize;
     FWaveHdrIn.lpData:=FInMem;
     WaveInPrepareHeader(FWaveIn,FWaveHdrIn,SizeOf(FWaveHdrIn^));
     WaveInStart(FWaveIn);
     WaveInAddBuffer(FWaveIn,FWaveHdrIn,SizeOf(FWaveHdrIn^));
end;

procedure TForm1.AllocWaveFormatEx;
begin
     FMaxFmtSize:=50;
     FWaveFormat:=AllocMem(FMaxFmtSize);
     FWaveFormat.wFormatTag      := WAVE_FORMAT_PCM;
     FWaveFormat.nChannels       := 1;
     FWaveFormat.nSamplesPerSec  := samplerate;
     FWaveFormat.nAvgBytesPerSec := samplerate*1;
     FWaveFormat.nBlockAlign     := 1;
     FWaveFormat.wBitsPerSample  := 8;
     FWaveFormat.cbSize          := 0;
end;

procedure TForm1.InitWaveRecord;
begin
     AllocWaveFormatEx;
   //if WaveInGetNumDevs=0 then       {number waveform-audio input devices}
     FWaveHdrIn:=AllocMem(SizeOf(FWaveHdrIn^));
     FInMem:=AllocMem(Wave_BufSize);
     FOutMem:=AllocMem(Wave_BufSize);

end;

procedure TForm1.PlayWave;
begin
     FWavOut:=AllocMem(SizeOf(FWavOut^));
     waveoutopen(FWavOut,WAVE_MAPPER,FWaveFormat,Handle,0,WAVE_ALLOWSYNC);
     FWaveHdrOut:=AllocMem(SizeOf(FWaveHdrOut^));
     FWaveHdrOut.lpData:=FOutMem;
     FWaveHdrOut.dwBufferLength:=WAVE_BUFSIZE;
     waveoutprepareheader(FWavOut^,FWaveHdrOut,sizeof(FWaveHdrOut^));
     waveoutwrite(FWavOut^,FWaveHdrOut,sizeof(FWaveHdrOut^));
end;

procedure TForm1.StopClick(Sender: TObject);
begin
     timer1.Enabled:=false;
     waveInReset(FWaveIn);
     waveoutReset(FWavOut^);
     WaveInUnPrePareHeader(FWaveIn,FWaveHdrIn,SizeOf(FWaveHdrIn^));
     WaveOutUnPrePareHeader(FWavOut^,FWaveHdrOut,SizeOf(FWaveHdrOut^));
     WaveInClose(FWaveIn);
     waveoutclose(FWavOut^);
     FreeMem(Info);
     FreeMem(FWaveHdrIn);
     FreeMem(FWaveHdrOut);
     FreeMem(FWaveFormat);
     freemem(FWavOut);
     Fclose:=False;
     bitmap1.LoadFromFile(getdir+'\White.bmp');
     image1.canvas.Draw(0,0,bitmap1);
     image2.canvas.Draw(0,0,bitmap1);
     Start.Enabled:=true;
     stop.Enabled:=false;
     SaveInToFile.Enabled:=true;
     SaveOutToFile.Enabled:=true;
   //  Help.Enabled:=true;
     TabSheet1.Enabled:=true;
     TabSheet2.Enabled:=true;
     TabSheet3.Enabled:=true;
     TabSheet4.Enabled:=true;
     TabSheet5.Enabled:=true;
//     TabSheet6.Enabled:=true;
//     TabSheet7.Enabled:=true;
end;

procedure Tform1.Setdb;
var
     g:word;
begin
     for g:=0 to maxf do
     db[g]:=(10-Trackeq[round(12*g/maxf+1)].Position)/5;
end;


procedure TForm1.StartClick(Sender: TObject);
begin
     WAVE_BUFSIZE:=TrackTime1.Position*60*samplerate;
     setdb;
     if Frec then
     begin
          FreeMem(FInMem);
          FreeMem(FOutMem);
     end;
     frec:=true;
     Fclose:=true;
     InitWaveRecord;
{ *******************Set Wave Header File ************************}
     Waveheader.RIFFfiledescriptionheader:=1179011410;// 'riff'
     //Waveheader.sizeoffile
     Waveheader.WAVEdescriptionheader:=1163280727 ;     //     Wave
     Waveheader.fmtdescriptionheader:=544501094;            //       fmt
     Waveheader.sizeofWAVEsectionchunck:=16;      //16
     Waveheader.WAVEtypeformat :=WAVE_FORMAT_PCM;
     Waveheader.Channels :=1;
     Waveheader.samplerate :=samplerate;
     Waveheader.bytespersec :=samplerate*1;
     Waveheader.Blockalignment:=1;
     Waveheader.Bitspersample :=8;
     Waveheader.datadescriptionheader :=1635017060;         //data
     //Waveheader.sizeofdatachunk:=291939;
{***************************End**********************************}
     Start.Enabled:=false;
     Exit.Enabled:=False;
     SaveInToFile.Enabled:=false;
     SaveOutToFile.Enabled:=false;
   //  help.Enabled:=False;
     TabSheet1.Enabled:=false;
     TabSheet2.Enabled:=false;
     TabSheet3.Enabled:=false;
     TabSheet4.Enabled:=false;
     TabSheet5.Enabled:=false;
//     TabSheet6.Enabled:=false;
//     TabSheet7.Enabled:=false;
{**********************************}
     wait:=TrackWait.Position*200+50;
     pitch1:=2*p*TrackPitch1.Position*20/13000;
     pitch2:=2*p*TrackPitch2.Position*20/13000;

{*********************************}
     L1:=round((FrequencyLow.Position*10+50)/u0);
     L2:=round((Frequencyhigh.Position*10+50)/u0);

     setarray;

     a0:=0;
     td:=0;
     m1:=0;
     tg:=0;
     size:=sizeof(info^);
     info:=allocmem(size);
     startwaverecord;
     sleep(Wait);
     timer1.Enabled:=true;
end;

function  Tform1.GetBufIn(n: Cardinal): shortint;
begin
     GetbufIn:=ord(FInMem[n])-128;
end;

function  Tform1.GetBufOut(n: Cardinal): shortint;
begin
     GetbufOut:=ord(FOutmem[n])-128;
end;

procedure Tform1.SetBufIn(n: Cardinal;Value: shortint);
begin
     FInMem[n]:=chr(Value+128);
end;

procedure Tform1.SetBufOut(n: Cardinal;Value: shortint);
begin
     Foutmem[n]:=chr(Value+128);
end;
procedure Tform1.SetArray;
var
     k,t,n:word;
     sf,w1,ws,wc:real48;
begin

     for t:=1 to T0 do
     for k:=1 to t0 do
     begin
          sf:=0;
          for n:=L1 to L2 do
          begin
               w1:=n*w;
               ws:=(w1+pitch1);
               wc:=(w1+pitch2);

               if (oder0.Down)  then  sf:=sf+db[n]*(cos(w1*k)*cos(wc*t) + sin(w1*k)*sin(ws*t));

               if (oder1.Down)  then  sf:=sf+db[n]*( cos(w1*k)*cos(wc*t)*cos(wc*t) + sin(w1*k)*sin(ws*t)*sin(ws*t));

               if (oder2.Down)  then  sf:=sf+db[n]*( cos(w1*k)*cos(wc*t*3) + sin(w1*k)*sin(ws*t*2));

               if (oder3.Down)  then  sf:=sf+db[n]*( cos(w1*k)*cos(wc*t)*cos(wc*t)*cos(wc*t)+ sin(w1*k)*sin(ws*t)*sin(ws*t));

               if (oder4.Down) then  sf:=sf+db[n]*(sin(cos(w1*k-(w1+pitch1)*t)*6*p));

               if (oder5.Down) then  sf:=sf+db[n]*(cos(w1*k-(w+pitch1)*n*t));

               if (oder6.Down) then  sf:=sf+db[n]*(cos(w1*t-(L1+L2-n)*w*k));

               if (oder7.Down) then  sf:=sf+db[n]*(cos(w1*t-w1*k)*round(sin(w1)*10)/10);

               if (oder8.Down) then  sf:=sf+db[n]*(cos(w1*k)*abs(cos(wc*t)) + sin(w1*k)*sin(ws*t));

          end;
          sf:=(1+2*sf)/t0;
          f[t,k]:=sf;
     end;
end;


procedure tform1.Change(t:Cardinal);
var
     j:byte;
     k:word;
begin
     s:=0;
     for k:=1 to t0 do
       s:=s+bufIn[k+td]*f[t-td,k];
     bufOut[t]:=round(s);
     if pi then
     if (t mod 3500) =0 then
     begin
          Bitmap1.Canvas.MoveTo(0,72);
          BitMap1.Canvas.Pen.Color:=clwhite;
          for j:=1 to 203 do
          begin
               Bitmap1.Canvas.LineTo(j,145-round(145*(bufIn[j+t-3500]+128)/255));
               if fdraw then    bitmap1.Canvas.MoveTo(j+1,144);
          end;
          Bitmap1.Canvas.MoveTo(0,72);
          BitMap1.Canvas.Pen.Color:=clblue;
          for j:=1 to 203 do
          begin
               Bitmap1.Canvas.LineTo(j,145-round(145*(bufIn[j+t]+128)/255));
               if fdraw then    bitmap1.Canvas.MoveTo(j+1,144);
          end;
          image1.canvas.Draw(0,0,bitmap1);
          image2.canvas.Draw(0,0,bitmap1);
     end;
     if (t mod t0) =0 then
     begin
          if td<>0 then
            for j:=1 to 10 do
            begin
                 t1:=td+j;
                 t2:=td-j;
                 bufout[t1-1]:=round((bufout[t1-1]+bufout[t1])/2);
                 bufout[t2]:=round((bufout[t2+1]+bufout[t2])/2);
            end;
               td:=td+t0;
     end;
  //   bufOut[t] := Bufin[t];
end;

procedure TForm1.Timer1Timer(Sender: TObject);
var i:integer;
begin
     waveingetposition(fwavein,info,size);
     n1:=info.sample-800;
     if n1 > WAVE_BUFSIZE-10000 then StopClick(self);
     for i:=m1+1 to n1 do   Change(i);
     if m1=0 then
      begin
           playWave;
           Stop.Enabled:=true;
           Exit.Enabled:=true;
      end;
     m1:=n1;
end;

procedure TForm1.Image2DblClick(Sender: TObject);
begin
     Pi:=not pi;
  //   bitmap1.LoadFromFile(getdir+'\White.bmp');
   //  bitmap2.LoadFromFile(getdir+'\White.bmp');

end;

end.
