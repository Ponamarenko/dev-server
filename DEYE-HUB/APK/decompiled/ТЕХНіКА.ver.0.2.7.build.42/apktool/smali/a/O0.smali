.class public final La/O0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/AutoCloseable;


# instance fields
.field public volatile a:J

.field public b:J

.field public c:J

.field public final d:La/F;

.field public e:J

.field public f:Z

.field public g:Z

.field public final h:Ljava/util/concurrent/ScheduledExecutorService;

.field public final i:La/L0;

.field public final j:La/J0;

.field public volatile k:J

.field public volatile l:Z

.field public m:Z

.field public volatile n:La/a;

.field public volatile o:Ljava/net/Socket;

.field public volatile p:La/X0;

.field public volatile q:La/I;

.field public volatile r:La/M0;

.field public s:La/a;

.field public final t:La/i;

.field public u:Ljava/util/concurrent/ScheduledFuture;

.field public v:J

.field public volatile w:Z

.field public volatile x:J

.field public volatile y:J


# direct methods
.method public constructor <init>(La/L0;La/J0;)V
    .locals 6

    new-instance v0, La/H0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x8

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v1

    iput-wide v1, p0, La/O0;->a:J

    const-wide/high16 v1, -0x8000000000000000L

    iput-wide v1, p0, La/O0;->c:J

    new-instance v3, La/F;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    const/4 v4, 0x1

    iput v4, v3, La/F;->a:I

    iput v4, v3, La/F;->b:I

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    iput-wide v4, v3, La/F;->c:J

    iput-object v3, p0, La/O0;->d:La/F;

    iput-wide v1, p0, La/O0;->e:J

    new-instance v1, La/i;

    invoke-direct {v1}, La/i;-><init>()V

    iput-object v1, p0, La/O0;->t:La/i;

    iput-object p1, p0, La/O0;->i:La/L0;

    iput-object p2, p0, La/O0;->j:La/J0;

    iput-object v0, p0, La/O0;->h:Ljava/util/concurrent/ScheduledExecutorService;

    return-void
.end method

.method public static h(Ljava/io/IOException;)Z
    .locals 1

    instance-of v0, p0, La/c1;

    if-nez v0, :cond_1

    instance-of v0, p0, La/U0;

    if-nez v0, :cond_1

    instance-of p0, p0, La/S0;

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public final a()V
    .locals 3

    iget-object v0, p0, La/O0;->p:La/X0;

    const/4 v1, 0x0

    iput-object v1, p0, La/O0;->p:La/X0;

    iget-object v2, p0, La/O0;->o:Ljava/net/Socket;

    iput-object v1, p0, La/O0;->o:Ljava/net/Socket;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, La/X0;->close()V

    return-void

    :cond_0
    if-eqz v2, :cond_1

    :try_start_0
    invoke-virtual {v2}, Ljava/net/Socket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.method public final b(JLa/a;)Z
    .locals 2

    iget-boolean v0, p0, La/O0;->l:Z

    if-eqz v0, :cond_0

    iget-wide v0, p0, La/O0;->k:J

    cmp-long p1, v0, p1

    if-nez p1, :cond_0

    iget-object p1, p0, La/O0;->n:La/a;

    if-ne p1, p3, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final c(JLa/a;ILjava/lang/Exception;)V
    .locals 1

    invoke-virtual {p0, p1, p2, p3}, La/O0;->b(JLa/a;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, La/O0;->d:La/F;

    invoke-virtual {v0, p4, p5}, La/F;->b(ILjava/lang/Exception;)La/G;

    move-result-object p4

    iget-object p5, p0, La/O0;->i:La/L0;

    invoke-interface {p5, p1, p2, p3, p4}, La/L0;->f(JLa/a;La/G;)V

    :cond_0
    return-void
.end method

.method public final close()V
    .locals 1

    invoke-virtual {p0}, La/O0;->k()V

    iget-object v0, p0, La/O0;->h:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    return-void
.end method

.method public final declared-synchronized d(JLa/a;)V
    .locals 0

    monitor-enter p0

    :try_start_0
    invoke-virtual {p0, p1, p2, p3}, La/O0;->b(JLa/a;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, La/O0;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    goto :goto_0

    :cond_0
    :try_start_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Cancelled"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :goto_0
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final e(JLa/a;)Ljava/util/LinkedHashMap;
    .locals 11

    iget-object v1, p0, La/O0;->d:La/F;

    const/4 v2, 0x1

    iput v2, v1, La/F;->a:I

    invoke-virtual {v1, v2}, La/F;->a(I)V

    iget-object v3, p0, La/O0;->j:La/J0;

    invoke-interface {v3, p3}, La/J0;->b(La/a;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {v3, v1}, La/J0;->i(La/F;)Ljava/net/Socket;

    move-result-object v0

    invoke-virtual {p0, p1, p2, p3, v0}, La/O0;->f(JLa/a;Ljava/net/Socket;)Ljava/util/LinkedHashMap;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 v0, 0x7

    iput v0, v1, La/F;->a:I

    invoke-virtual {v1, v2}, La/F;->a(I)V

    const/16 v8, 0x2d

    const/4 v10, 0x0

    const/4 v0, 0x0

    :try_start_0
    invoke-interface {v3, p3, v0}, La/J0;->c(La/a;Z)Ljava/net/Socket;

    move-result-object v4
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    move-wide v5, p1

    move-object v7, p3

    move p1, v0

    move-object p2, v4

    move-object v4, p0

    goto :goto_2

    :catch_0
    move-exception v0

    :goto_0
    move-object v4, p0

    move-wide v5, p1

    move-object v7, p3

    move-object v9, v0

    goto :goto_1

    :catch_1
    move-exception v0

    goto :goto_0

    :goto_1
    invoke-virtual/range {v4 .. v9}, La/O0;->c(JLa/a;ILjava/lang/Exception;)V

    move p1, v2

    move-object p2, v10

    :goto_2
    if-eqz p2, :cond_2

    :try_start_1
    invoke-virtual {p0, v5, v6, v7, p2}, La/O0;->f(JLa/a;Ljava/net/Socket;)Ljava/util/LinkedHashMap;

    move-result-object p1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_2

    return-object p1

    :catch_2
    move-exception v0

    move-object v9, v0

    invoke-virtual/range {v4 .. v9}, La/O0;->c(JLa/a;ILjava/lang/Exception;)V

    invoke-virtual {p0, v5, v6, v7}, La/O0;->d(JLa/a;)V

    move-object v4, p0

    move p1, v2

    goto :goto_3

    :catch_3
    move-exception v0

    move-object v9, v0

    invoke-static {v9}, La/O0;->h(Ljava/io/IOException;)Z

    move-result p3

    move-object v4, p0

    if-eqz p3, :cond_1

    invoke-virtual/range {v4 .. v9}, La/O0;->c(JLa/a;ILjava/lang/Exception;)V

    invoke-virtual {p0, v5, v6, v7}, La/O0;->d(JLa/a;)V

    move-object v10, v9

    goto :goto_3

    :cond_1
    throw v9

    :cond_2
    :goto_3
    const/4 p3, 0x6

    iput p3, v1, La/F;->a:I

    invoke-virtual {v1, v2}, La/F;->a(I)V

    :try_start_2
    invoke-interface {v3, v1}, La/J0;->i(La/F;)Ljava/net/Socket;

    move-result-object p3

    invoke-virtual {p0, v5, v6, v7, p3}, La/O0;->f(JLa/a;Ljava/net/Socket;)Ljava/util/LinkedHashMap;

    move-result-object p1
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_4

    return-object p1

    :catch_4
    move-exception v0

    move-object p3, v0

    invoke-static {p3}, La/O0;->h(Ljava/io/IOException;)Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-static {p3}, La/I;->g(Ljava/lang/Exception;)I

    move-result v0

    iput v0, v1, La/F;->d:I

    if-nez p2, :cond_4

    if-nez p1, :cond_4

    invoke-virtual {p0, v5, v6, v7}, La/O0;->d(JLa/a;)V

    invoke-virtual {v1, v8, p3}, La/F;->b(ILjava/lang/Exception;)La/G;

    move-result-object v0

    :try_start_3
    invoke-interface {v3, v7, v2}, La/J0;->c(La/a;Z)Ljava/net/Socket;

    move-result-object p2
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_5
    .catch Ljava/lang/SecurityException; {:try_start_3 .. :try_end_3} :catch_5

    goto :goto_4

    :catch_5
    move p1, v2

    :goto_4
    if-eqz p2, :cond_4

    invoke-virtual {p0, v5, v6, v7}, La/O0;->b(JLa/a;)Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, v4, La/O0;->i:La/L0;

    invoke-interface {v3, v5, v6, v7, v0}, La/L0;->f(JLa/a;La/G;)V

    :cond_3
    const/16 v0, 0x8

    iput v0, v1, La/F;->a:I

    invoke-virtual {v1, v2}, La/F;->a(I)V

    :try_start_4
    invoke-virtual {p0, v5, v6, v7, p2}, La/O0;->f(JLa/a;Ljava/net/Socket;)Ljava/util/LinkedHashMap;

    move-result-object p1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_7
    .catch Ljava/lang/SecurityException; {:try_start_4 .. :try_end_4} :catch_6

    return-object p1

    :catch_6
    move-exception v0

    move-object p1, v0

    invoke-static {p1}, La/I;->g(Ljava/lang/Exception;)I

    move-result p1

    iput p1, v1, La/F;->d:I

    goto :goto_5

    :catch_7
    move-exception v0

    move-object v10, v0

    invoke-static {v10}, La/O0;->h(Ljava/io/IOException;)Z

    move-result p2

    if-eqz p2, :cond_5

    invoke-static {v10}, La/I;->g(Ljava/lang/Exception;)I

    move-result p2

    iput p2, v1, La/F;->d:I

    :cond_4
    move v2, p1

    goto :goto_5

    :cond_5
    throw v10

    :goto_5
    instance-of p1, p3, La/W0;

    if-nez p1, :cond_9

    instance-of p1, v10, La/W0;

    if-nez p1, :cond_8

    if-nez v10, :cond_7

    if-eqz v2, :cond_6

    const-string p1, "\u0417\u0431\u0435\u0440\u0435\u0436\u0435\u043d\u0438\u0439 IP \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u0438\u0439. \u041d\u0435 \u0432\u0434\u0430\u043b\u043e\u0441\u044f \u0432\u0456\u0434\u043a\u0440\u0438\u0442\u0438 \u043e\u043a\u0440\u0435\u043c\u0435 \u0437\u2019\u0454\u0434\u043d\u0430\u043d\u043d\u044f Wi-Fi."

    goto :goto_6

    :cond_6
    const-string p1, "VPN \u0443\u0432\u0456\u043c\u043a\u043d\u0435\u043d\u043e. \u0417\u0431\u0435\u0440\u0435\u0436\u0435\u043d\u0438\u0439 IP \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u0438\u0439. Android \u043d\u0435 \u043f\u043e\u043a\u0430\u0437\u0430\u0432 \u0437\u0430\u0441\u0442\u043e\u0441\u0443\u043d\u043a\u0443 \u043e\u043a\u0440\u0435\u043c\u0443 \u043c\u0435\u0440\u0435\u0436\u0443 Wi-Fi."

    goto :goto_6

    :cond_7
    const-string p1, "\u041b\u043e\u0433\u0435\u0440 \u043d\u0435 \u0432\u0456\u0434\u043f\u043e\u0432\u0456\u0432 \u0447\u0435\u0440\u0435\u0437 Wi-Fi \u0442\u0430 \u0441\u0438\u0441\u0442\u0435\u043c\u043d\u0438\u0439 \u043c\u0430\u0440\u0448\u0440\u0443\u0442. \u041f\u0435\u0440\u0435\u0432\u0456\u0440 \u0437\u0431\u0435\u0440\u0435\u0436\u0435\u043d\u0438\u0439 IP \u0456 \u0434\u043e\u0441\u0442\u0443\u043f \u0434\u043e \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u0457 \u043c\u0435\u0440\u0435\u0436\u0456 \u0443 VPN."

    :goto_6
    new-instance p2, La/N0;

    invoke-direct {p2, p1, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :cond_8
    throw v10

    :cond_9
    throw p3

    :cond_a
    throw p3
.end method

.method public final f(JLa/a;Ljava/net/Socket;)Ljava/util/LinkedHashMap;
    .locals 3

    monitor-enter p0

    :try_start_0
    invoke-virtual {p0, p1, p2, p3}, La/O0;->b(JLa/a;)Z

    move-result v0

    if-eqz v0, :cond_1

    iput-object p4, p0, La/O0;->o:Ljava/net/Socket;

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    iget-object v0, p0, La/O0;->d:La/F;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, La/F;->a(I)V

    new-instance v0, Ljava/net/InetSocketAddress;

    iget-object v1, p3, La/a;->a:Ljava/lang/String;

    iget v2, p3, La/a;->e:I

    invoke-direct {v0, v1, v2}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v1, 0x1388

    invoke-virtual {p4, v0, v1}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    invoke-virtual {p4, v1}, Ljava/net/Socket;->setSoTimeout(I)V

    const/4 v0, 0x1

    invoke-virtual {p4, v0}, Ljava/net/Socket;->setTcpNoDelay(Z)V

    new-instance v0, La/X0;

    new-instance v1, La/I0;

    invoke-direct {v1, p0, p1, p2, p3}, La/I0;-><init>(La/O0;JLa/a;)V

    invoke-direct {v0, p3, p4, v1}, La/X0;-><init>(La/a;Ljava/net/Socket;La/I0;)V

    monitor-enter p0

    :try_start_1
    invoke-virtual {p0, p1, p2, p3}, La/O0;->b(JLa/a;)Z

    move-result p1

    if-eqz p1, :cond_0

    iput-object v0, p0, La/O0;->p:La/X0;

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iget-object p1, p0, La/O0;->d:La/F;

    const/4 p2, 0x3

    invoke-virtual {p1, p2}, La/F;->a(I)V

    invoke-virtual {v0}, La/X0;->e()V

    iget-object p1, p0, La/O0;->d:La/F;

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, La/F;->a(I)V

    invoke-virtual {v0}, La/X0;->g()Ljava/util/LinkedHashMap;

    move-result-object p1

    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :cond_0
    :try_start_2
    invoke-virtual {v0}, La/X0;->close()V

    new-instance p1, Ljava/io/IOException;

    const-string p2, "Cancelled"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :goto_0
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1

    :catchall_1
    move-exception p1

    goto :goto_1

    :cond_1
    :try_start_3
    invoke-virtual {p4}, Ljava/net/Socket;->close()V

    new-instance p1, Ljava/io/IOException;

    const-string p2, "Cancelled"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :goto_1
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p1
.end method

.method public final declared-synchronized g(La/a;)V
    .locals 8

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, La/O0;->n:La/a;

    if-ne p1, v0, :cond_0

    iget-boolean v0, p0, La/O0;->l:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, La/O0;->m:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, La/O0;->w:Z

    if-nez v0, :cond_0

    iget-object v0, p0, La/O0;->u:Ljava/util/concurrent/ScheduledFuture;

    if-eqz v0, :cond_0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v1}, Ljava/util/concurrent/Delayed;->getDelay(Ljava/util/concurrent/TimeUnit;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_1

    :cond_0
    move-object v2, p0

    goto :goto_1

    :cond_1
    iget-object v0, p0, La/O0;->u:Ljava/util/concurrent/ScheduledFuture;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    iget-wide v3, p0, La/O0;->k:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-wide/16 v6, 0x0

    move-object v2, p0

    move-object v5, p1

    :try_start_1
    invoke-virtual/range {v2 .. v7}, La/O0;->i(JLa/a;J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :goto_0
    move-object p1, v0

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object v2, p0

    goto :goto_0

    :goto_1
    monitor-exit p0

    return-void

    :goto_2
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public final declared-synchronized i(JLa/a;J)V
    .locals 8

    monitor-enter p0

    :try_start_0
    iget-wide v2, p0, La/O0;->v:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, p0, La/O0;->v:J

    iget-object v7, p0, La/O0;->h:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v0, La/G0;

    move-object v1, p0

    move-wide v4, p1

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, La/G0;-><init>(La/O0;JJLa/a;)V

    sget-object v2, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v7, v0, p4, p5, v2}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v0

    iput-object v0, p0, La/O0;->u:Ljava/util/concurrent/ScheduledFuture;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final declared-synchronized j(La/a;Ljava/lang/String;Ljava/lang/String;Ljava/util/LinkedHashSet;)Z
    .locals 9

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, La/O0;->m:Z

    if-eqz v0, :cond_2

    iget-wide v0, p0, La/O0;->k:J

    invoke-virtual {p0, v0, v1, p1}, La/O0;->b(JLa/a;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, La/O0;->r:La/M0;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, La/O0;->r:La/M0;

    iget-object v0, v0, La/M0;->c:Ljava/lang/String;

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    monitor-exit p0

    return v1

    :catchall_0
    move-exception v0

    move-object p1, v0

    goto :goto_1

    :cond_1
    :try_start_1
    new-instance v2, La/M0;

    iget-wide v6, p0, La/O0;->k:J

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v8, p4

    invoke-direct/range {v2 .. v8}, La/M0;-><init>(La/a;Ljava/lang/String;Ljava/lang/String;JLjava/util/LinkedHashSet;)V

    iput-object v2, p0, La/O0;->r:La/M0;

    invoke-virtual {p0}, La/O0;->l()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return v1

    :cond_2
    :goto_0
    monitor-exit p0

    const/4 p1, 0x0

    return p1

    :goto_1
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public final declared-synchronized k()V
    .locals 5

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_0
    iput-boolean v0, p0, La/O0;->w:Z

    iput-boolean v0, p0, La/O0;->l:Z

    iput-boolean v0, p0, La/O0;->m:Z

    iget-wide v1, p0, La/O0;->k:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, p0, La/O0;->k:J

    const/4 v1, 0x0

    iput-object v1, p0, La/O0;->r:La/M0;

    iget-object v2, p0, La/O0;->u:Ljava/util/concurrent/ScheduledFuture;

    if-eqz v2, :cond_0

    invoke-interface {v2, v0}, Ljava/util/concurrent/Future;->cancel(Z)Z

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_0
    :goto_0
    iput-object v1, p0, La/O0;->u:Ljava/util/concurrent/ScheduledFuture;

    invoke-virtual {p0}, La/O0;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final declared-synchronized l()V
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, La/O0;->r:La/M0;

    if-eqz v0, :cond_1

    iget-boolean v1, v0, La/M0;->f:Z

    if-nez v1, :cond_1

    iget-wide v1, v0, La/M0;->d:J

    iget-object v3, v0, La/M0;->a:La/a;

    invoke-virtual {p0, v1, v2, v3}, La/O0;->b(JLa/a;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, v0, La/M0;->f:Z

    iget-object v1, p0, La/O0;->h:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, La/V;

    const/4 v3, 0x2

    invoke-direct {v2, p0, v0, v3}, La/V;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x78

    invoke-interface {v1, v2, v3, v4, v0}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method
