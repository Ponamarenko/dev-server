.class public final synthetic La/u;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/ToLongFunction;


# virtual methods
.method public final applyAsLong(Ljava/lang/Object;)J
    .locals 2

    check-cast p1, La/A;

    iget-object p1, p1, La/A;->a:Ljava/lang/String;

    invoke-static {p1}, La/E;->g(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method
