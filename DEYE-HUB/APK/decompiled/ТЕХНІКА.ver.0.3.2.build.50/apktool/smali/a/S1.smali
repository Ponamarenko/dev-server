.class public final La/S1;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:J

.field public volatile b:Z

.field public volatile c:Z

.field public volatile d:Ljava/net/Socket;

.field public e:Landroid/net/Network;


# direct methods
.method public constructor <init>()V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/16 v2, 0x1964

    add-long/2addr v0, v2

    iput-wide v0, p0, La/S1;->a:J

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, La/S1;->b:Z

    iget-object v0, p0, La/S1;->d:Ljava/net/Socket;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public final b(Landroid/content/Context;La/s1;La/Q1;Ljava/lang/String;)La/Q1;
    .locals 9

    invoke-virtual {p0, p1}, La/S1;->c(Landroid/content/Context;)V

    invoke-virtual {p2, p1}, La/s1;->d(Landroid/content/Context;)V

    const/4 v1, 0x0

    :try_start_0
    iget-boolean v0, p2, La/s1;->a:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/net/Socket;

    invoke-direct {v0}, Ljava/net/Socket;-><init>()V

    :goto_0
    move-object v3, v0

    goto :goto_1

    :cond_0
    iget-object v0, p2, La/s1;->c:Ljava/lang/Object;

    check-cast v0, Landroid/net/Network;

    invoke-virtual {v0}, Landroid/net/Network;->getSocketFactory()Ljavax/net/SocketFactory;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/net/SocketFactory;->createSocket()Ljava/net/Socket;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :goto_1
    :try_start_1
    iput-object v3, p0, La/S1;->d:Ljava/net/Socket;

    invoke-virtual {p0, p1}, La/S1;->c(Landroid/content/Context;)V

    iget-object p1, p2, La/s1;->b:Ljava/lang/Object;

    move-object v2, p1

    check-cast v2, La/y;

    new-instance v4, La/a0;

    const/4 p1, 0x1

    invoke-direct {v4, p0, p1}, La/a0;-><init>(Ljava/lang/Object;I)V

    iget-boolean v5, p3, La/Q1;->a:Z

    iget-object v6, p3, La/Q1;->c:Ljava/lang/String;

    move-object v7, p4

    invoke-static/range {v2 .. v7}, La/L;->v(La/y;Ljava/net/Socket;La/a0;ZLjava/lang/String;Ljava/lang/String;)La/Q1;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-virtual {v3}, Ljava/net/Socket;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    iput-object v1, p0, La/S1;->d:Ljava/net/Socket;

    return-object p1

    :catchall_0
    move-exception v0

    move-object p1, v0

    move-object p2, v1

    goto :goto_3

    :catchall_1
    move-exception v0

    move-object p1, v0

    if-eqz v3, :cond_1

    :try_start_3
    invoke-virtual {v3}, Ljava/net/Socket;->close()V

    goto :goto_2

    :catchall_2
    move-exception v0

    move-object p2, v0

    move-object v8, p2

    move-object p2, p1

    move-object p1, v8

    goto :goto_3

    :cond_1
    :goto_2
    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :goto_3
    if-eqz p2, :cond_3

    if-eq p2, p1, :cond_2

    :try_start_4
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_4

    :catchall_3
    move-exception v0

    move-object p1, v0

    goto :goto_5

    :cond_2
    :goto_4
    move-object p1, p2

    :cond_3
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    :goto_5
    iput-object v1, p0, La/S1;->d:Ljava/net/Socket;

    throw p1
.end method

.method public final c(Landroid/content/Context;)V
    .locals 4

    iget-boolean v0, p0, La/S1;->b:Z

    if-nez v0, :cond_1

    sget-object v0, Lua/tehnika/monitor/WidgetRefresh;->c:La/S1;

    if-ne v0, p0, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, La/S1;->a:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_1

    iget-object v0, p0, La/S1;->e:Landroid/net/Network;

    const-string v1, "connectivity"

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object p1

    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    return-void

    :cond_0
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1

    :cond_1
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1
.end method
