program Main;

uses
  StackLib;

var
  Stack1, Stack2, Merged: TStack;
  ValueToDelete: Integer;
  Deleted: Boolean;
begin
  InitStack(Stack1);
  InitStack(Stack2);

  { Заполняем первый стек }
  Push(Stack1, 1);
  Push(Stack1, 2);
  Push(Stack1, 3);

  { Заполняем второй стек }
  Push(Stack2, 10);
  Push(Stack2, 20);
  Push(Stack2, 30);

  Writeln('Стек 1:');
  PrintStack(Stack1);
  Writeln;

  Writeln('Стек 2:');
  PrintStack(Stack2);
  Writeln;

  MergeStacks(Stack1, Stack2, Merged);
  Writeln('После слияния двух стеков:');
  PrintStack(Merged);
  Writeln;

  ReverseStack(Merged);
  Writeln('После переворота стека:');
  PrintStack(Merged);
  Writeln;

  Write('Введите элемент для удаления: ');
  Readln(ValueToDelete);

  Deleted := RemoveElement(Merged, ValueToDelete);
  if Deleted then
    Writeln('Элемент удален.')
  else
    Writeln('Элемент не найден.');

  Writeln;
  Writeln('Стек после удаления:');
  PrintStack(Merged);
end.
