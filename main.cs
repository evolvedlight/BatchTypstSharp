#!/usr/bin/dotnet run

#:package typstsharp@0.0.8
#:package Sep@0.12.0

using nietras.SeparatedValues;
using typstsharp;
using System.Diagnostics;
using System.Text.Json;
using System.Text.Json.Serialization;

IEnumerable<PersonBalance> GetMockData()
{
    using var reader = Sep.New(',').Reader().FromFile("MOCK_DATA.csv");
    foreach (var row in reader)
    {
        yield return new PersonBalance(
            int.Parse(row["id"].Span.ToString()),
            row["first_name"].Span.ToString(),
            row["last_name"].Span.ToString(),
            row["email"].Span.ToString(),
            decimal.Parse(row["balance"].Span.ToString())
        );
    }
}

var compiler = TypstCompiler.FromFile("template/invoice.typ");
Directory.CreateDirectory("output");

var mockData = GetMockData().ToList();
var sw = Stopwatch.StartNew();
foreach (var person in mockData.Take(1))
{
    compiler.SetSysInputs(new Dictionary<string, string>
    {
        ["data"] = JsonSerializer.Serialize(person, SourceGenerationContext.Default.PersonBalance),
    });

    var result = compiler.Compile();
    var file = result.Buffers[0];
    await File.WriteAllBytesAsync($"output/output{person.Id}.pdf", file);
}
var elapsed = sw.Elapsed;
Console.WriteLine($"Elapsed time: {elapsed.TotalSeconds} seconds, meaning {elapsed.TotalMilliseconds / mockData.Count()}ms per document.");

record PersonBalance(int Id, string FirstName, string LastName, string Email, decimal Balance);

[JsonSourceGenerationOptions(WriteIndented = false)]
[JsonSerializable(typeof(PersonBalance))]
internal partial class SourceGenerationContext : JsonSerializerContext { }