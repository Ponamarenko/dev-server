.class public final La/I1;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/util/ArrayList;

.field public b:I

.field public c:Ljava/lang/String;

.field public volatile d:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, La/I1;->a:Ljava/util/ArrayList;

    const/4 v0, -0x1

    iput v0, p0, La/I1;->b:I

    const-string v0, "idle"

    iput-object v0, p0, La/I1;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 2

    iget v0, p0, La/I1;->b:I

    if-gez v0, :cond_0

    const-string v0, "success"

    iget-object v1, p0, La/I1;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, La/I1;->b()I

    move-result v0

    if-ltz v0, :cond_0

    invoke-virtual {p0}, La/I1;->b()I

    move-result v0

    const/4 v1, 0x3

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final b()I
    .locals 2

    iget-object v0, p0, La/I1;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, -0x1

    return v0

    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/H1;

    iget v0, v0, La/H1;->a:I

    return v0
.end method

.method public final c()I
    .locals 1

    iget v0, p0, La/I1;->d:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, La/I1;->d:I

    return v0
.end method

.method public final d()Z
    .locals 2

    const-string v0, "running"

    iget-object v1, p0, La/I1;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
