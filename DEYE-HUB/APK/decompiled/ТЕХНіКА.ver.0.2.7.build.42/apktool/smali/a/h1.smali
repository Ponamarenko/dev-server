.class public final La/h1;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:La/i1;

.field public final b:La/g1;

.field public final c:Ljava/lang/String;

.field public final d:Ljava/lang/String;


# direct methods
.method public constructor <init>(La/g1;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/h1;->b:La/g1;

    iput-object p2, p0, La/h1;->c:Ljava/lang/String;

    iput-object p3, p0, La/h1;->d:Ljava/lang/String;

    const/4 p1, 0x0

    iput-object p1, p0, La/h1;->a:La/i1;

    return-void
.end method

.method public constructor <init>(La/i1;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/h1;->a:La/i1;

    iput-object p2, p0, La/h1;->d:Ljava/lang/String;

    const/4 p1, 0x0

    iput-object p1, p0, La/h1;->b:La/g1;

    const-string p1, "wifi"

    iput-object p1, p0, La/h1;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Lua/tehnika/monitor/MainActivity;)Z
    .locals 1

    iget-object v0, p0, La/h1;->b:La/g1;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, La/g1;->a(Landroid/content/Context;)Z

    move-result p1

    return p1

    :cond_0
    invoke-static {p1}, La/i1;->c(Landroid/content/Context;)La/i1;

    move-result-object p1

    iget-object v0, p0, La/h1;->a:La/i1;

    invoke-virtual {v0, p1}, La/i1;->d(La/i1;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, v0, La/i1;->c:La/E;

    iget-object v0, p0, La/h1;->d:Ljava/lang/String;

    invoke-virtual {p1, v0}, La/E;->a(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method
