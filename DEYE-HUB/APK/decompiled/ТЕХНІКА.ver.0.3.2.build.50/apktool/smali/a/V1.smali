.class public final La/V1;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:La/W1;

.field public final b:La/U1;

.field public final c:Ljava/lang/String;

.field public final d:Ljava/lang/String;

.field public final e:Z

.field public f:La/E1;


# direct methods
.method public constructor <init>(La/U1;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/V1;->b:La/U1;

    iput-object p2, p0, La/V1;->c:Ljava/lang/String;

    iput-object p3, p0, La/V1;->d:Ljava/lang/String;

    const/4 p1, 0x0

    iput-object p1, p0, La/V1;->a:La/W1;

    const/4 p1, 0x0

    iput-boolean p1, p0, La/V1;->e:Z

    return-void
.end method

.method public constructor <init>(La/W1;Ljava/lang/String;Z)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/V1;->a:La/W1;

    iput-object p2, p0, La/V1;->d:Ljava/lang/String;

    const/4 p1, 0x0

    iput-object p1, p0, La/V1;->b:La/U1;

    const-string p1, "wifi"

    iput-object p1, p0, La/V1;->c:Ljava/lang/String;

    iput-boolean p3, p0, La/V1;->e:Z

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;)Z
    .locals 1

    iget-object v0, p0, La/V1;->b:La/U1;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, La/U1;->a(Landroid/content/Context;)Z

    move-result p1

    return p1

    :cond_0
    invoke-static {p1}, La/W1;->d(Landroid/content/Context;)La/W1;

    move-result-object p1

    iget-object v0, p0, La/V1;->a:La/W1;

    invoke-virtual {v0, p1}, La/W1;->e(La/W1;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, v0, La/W1;->c:La/f0;

    iget-object v0, p0, La/V1;->d:Ljava/lang/String;

    invoke-virtual {p1, v0}, La/f0;->a(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public final b(Landroid/content/Context;Ljava/lang/String;)Ljava/net/Socket;
    .locals 1

    iget-object v0, p0, La/V1;->d:Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-virtual {p0, p1}, La/V1;->a(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, La/V1;->b:La/U1;

    if-nez p1, :cond_0

    iget-object p1, p0, La/V1;->a:La/W1;

    invoke-virtual {p1, v0}, La/W1;->f(Ljava/lang/String;)Ljava/net/Socket;

    move-result-object p1

    return-object p1

    :cond_0
    iget-object p2, p0, La/V1;->c:Ljava/lang/String;

    invoke-virtual {p1, p2}, La/U1;->d(Ljava/lang/String;)La/d0;

    move-result-object p1

    invoke-interface {p1, v0}, La/d0;->l(Ljava/lang/String;)Ljava/net/Socket;

    move-result-object p1

    return-object p1

    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u041c\u0435\u0440\u0435\u0436\u0430 \u0437\u043c\u0456\u043d\u0438\u043b\u0430\u0441\u044f. \u041f\u043e\u0432\u0442\u043e\u0440\u0438 \u043f\u043e\u0448\u0443\u043a"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
