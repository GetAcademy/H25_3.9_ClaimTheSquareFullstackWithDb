using ClaimTheSquareFullstack.ViewModel;
using Dapper;
using Microsoft.Data.SqlClient;

var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();

app.UseHttpsRedirection();
app.UseDefaultFiles();
app.UseStaticFiles();

var connStr = @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=ClaimTheSquare;Integrated Security=True";

app.MapGet("/text-objects", async () =>
{
    var sql = "SELECT * FROM TextObject";
    using var conn = new SqlConnection(connStr);
    return await conn.QueryAsync<TextObject>(sql);
});

app.MapPost("/text-objects", async (TextObject textObject) =>
{
    var sql = "INSERT INTO TextObject VALUES (@Index, @Text, @ForeColor, @BackColor);";
    using var conn = new SqlConnection(connStr);
    return await conn.ExecuteAsync(sql, textObject);
});

app.Run();
