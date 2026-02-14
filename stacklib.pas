unit StackLib;

interface

const
  MAX_SIZE = 100;

type
  TStack = record
    Data: array[1..MAX_SIZE] of Integer;
    Top: Integer;
  end;

procedure InitStack(var S: TStack);
function IsEmpty(const S: TStack): Boolean;
function IsFull(const S: TStack): Boolean;
procedure Push(var S: TStack; Value: Integer);
function Pop(var S: TStack; var Value: Integer): Boolean;
procedure PrintStack(const S: TStack);

procedure MergeStacks(const S1, S2: TStack; var ResultStack: TStack);
procedure ReverseStack(var S: TStack);
function RemoveElement(var S: TStack; Value: Integer): Boolean;

implementation

procedure InitStack(var S: TStack);
begin
  S.Top := 0;
end;

function IsEmpty(const S: TStack): Boolean;
begin
  IsEmpty := S.Top = 0;
end;

function IsFull(const S: TStack): Boolean;
begin
  IsFull := S.Top = MAX_SIZE;
end;

procedure Push(var S: TStack; Value: Integer);
begin
  if IsFull(S) then
  begin
    Writeln('Ошибка: стек переполнен');
    Exit;
  end;

  S.Top := S.Top + 1;
  S.Data[S.Top] := Value;
end;

function Pop(var S: TStack; var Value: Integer): Boolean;
begin
  if IsEmpty(S) then
  begin
    Pop := False;
    Exit;
  end;

  Value := S.Data[S.Top];
  S.Top := S.Top - 1;
  Pop := True;
end;

procedure PrintStack(const S: TStack);
var
  I: Integer;
begin
  if IsEmpty(S) then
  begin
    Writeln('Стек пуст');
    Exit;
  end;

  Writeln('Элементы стека (сверху вниз):');
  for I := S.Top downto 1 do
    Writeln(S.Data[I]);
end;

procedure MergeStacks(const S1, S2: TStack; var ResultStack: TStack);
var
  I: Integer;
begin
  InitStack(ResultStack);

  if S1.Top + S2.Top > MAX_SIZE then
  begin
    Writeln('Ошибка: после слияния стек будет больше MAX_SIZE');
    Exit;
  end;

  { Копируем элементы первого стека }
  for I := 1 to S1.Top do
    Push(ResultStack, S1.Data[I]);

  { Потом добавляем элементы второго стека }
  for I := 1 to S2.Top do
    Push(ResultStack, S2.Data[I]);
end;

procedure ReverseStack(var S: TStack);
var
  Temp: TStack;
  Value: Integer;
begin
  InitStack(Temp);

  { Перекладываем элементы в другой стек }
  while Pop(S, Value) do
    Push(Temp, Value);

  S := Temp;
end;

function RemoveElement(var S: TStack; Value: Integer): Boolean;
var
  Temp: TStack;
  Current: Integer;
  Found: Boolean;
begin
  InitStack(Temp);
  Found := False;

  { Удаляем только первое совпадение, если смотреть сверху стека }
  while Pop(S, Current) do
  begin
    if (Current = Value) and (not Found) then
      Found := True
    else
      Push(Temp, Current);
  end;

  { Возвращаем элементы обратно, чтобы порядок сохранился }
  while Pop(Temp, Current) do
    Push(S, Current);

  RemoveElement := Found;
end;

end.
