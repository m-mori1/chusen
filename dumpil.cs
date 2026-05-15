using System;
using System.IO;
using System.Linq;
using System.Reflection;
using System.Reflection.Emit;
using System.Collections.Generic;
class Program
{
    static Dictionary<int, OpCode> OpCodesMap = typeof(OpCodes)
        .GetFields(BindingFlags.Public | BindingFlags.Static)
        .Select(f => (OpCode)f.GetValue(null))
        .ToDictionary(o => o.Value);

    static void Dump(MethodInfo method)
    {
        var body = method.GetMethodBody();
        if (body == null)
        {
            Console.WriteLine("[no body]");
            return;
        }
        var il = body.GetILAsByteArray();
        var reader = new BinaryReader(new MemoryStream(il));
        var module = method.Module;
        while (reader.BaseStream.Position < reader.BaseStream.Length)
        {
            long pos = reader.BaseStream.Position;
            byte op = reader.ReadByte();
            int code = op;
            if (code == 0xFE)
            {
                byte second = reader.ReadByte();
                code = (code << 8) | second;
            }
            var opcode = OpCodesMap[code];
            string operandText = string.Empty;
            switch (opcode.OperandType)
            {
                case OperandType.InlineNone:
                    break;
                case OperandType.ShortInlineI:
                    operandText = reader.ReadSByte().ToString();
                    break;
                case OperandType.InlineI:
                    operandText = reader.ReadInt32().ToString();
                    break;
                case OperandType.InlineI8:
                    operandText = reader.ReadInt64().ToString();
                    break;
                case OperandType.ShortInlineR:
                    operandText = reader.ReadSingle().ToString();
                    break;
                case OperandType.InlineR:
                    operandText = reader.ReadDouble().ToString();
                    break;
                case OperandType.ShortInlineBrTarget:
                {
                    var delta = reader.ReadSByte();
                    operandText = (reader.BaseStream.Position + delta).ToString();
                    break;
                }
                case OperandType.InlineBrTarget:
                {
                    var delta = reader.ReadInt32();
                    operandText = (reader.BaseStream.Position + delta).ToString();
                    break;
                }
                case OperandType.InlineField:
                    operandText = module.ResolveField(reader.ReadInt32()).ToString();
                    break;
                case OperandType.InlineMethod:
                    operandText = module.ResolveMethod(reader.ReadInt32()).ToString();
                    break;
                case OperandType.InlineType:
                    operandText = module.ResolveType(reader.ReadInt32()).ToString();
                    break;
                case OperandType.InlineTok:
                    operandText = module.ResolveMember(reader.ReadInt32()).ToString();
                    break;
                case OperandType.InlineSig:
                    operandText = "sig:" + reader.ReadInt32();
                    break;
                case OperandType.InlineString:
                    operandText = module.ResolveString(reader.ReadInt32());
                    break;
                case OperandType.InlineSwitch:
                {
                    var count = reader.ReadInt32();
                    var targets = new List<int>();
                    for (int i = 0; i < count; i++)
                    {
                        var delta = reader.ReadInt32();
                        targets.Add((int)reader.BaseStream.Position + delta);
                    }
                    operandText = string.Join(",", targets);
                    break;
                }
                case OperandType.ShortInlineVar:
                    operandText = reader.ReadByte().ToString();
                    break;
                case OperandType.InlineVar:
                    operandText = reader.ReadInt16().ToString();
                    break;
                default:
                    operandText = "?";
                    break;
            }
            Console.WriteLine($"{pos:X4}: {opcode.Name} {operandText}");
        }
    }

    static void Main(string[] args)
    {
        if (args.Length < 3)
        {
            Console.WriteLine("Usage: dumpil <assembly> <type> <method>");
            return;
        }
        var asm = Assembly.LoadFrom(args[0]);
        var type = asm.GetType(args[1]);
        if (type == null)
        {
            Console.WriteLine("Type not found");
            return;
        }
        var method = type.GetMethod(args[2], BindingFlags.Instance | BindingFlags.Static | BindingFlags.NonPublic | BindingFlags.Public);
        if (method == null)
        {
            Console.WriteLine("Method not found");
            return;
        }
        Dump(method);
    }
}
