.class public final La/L0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/AutoCloseable;


# instance fields
.field public volatile a:J

.field public b:J

.field public c:J

.field public final d:Ljava/util/concurrent/ScheduledExecutorService;

.field public final e:La/I0;

.field public final f:La/F0;

.field public volatile g:J

.field public volatile h:Z

.field public i:Z

.field public volatile j:La/a;

.field public volatile k:Ljava/net/Socket;

.field public volatile l:La/U0;

.field public volatile m:La/H0;

.field public volatile n:La/J0;

.field public o:La/a;

.field public final p:La/i;

.field public q:Ljava/util/concurrent/ScheduledFuture;

.field public r:J

.field public volatile s:Z

.field public volatile t:J

.field public volatile u:J


# direct methods
.method public constructor <init>(La/I0;La/F0;)V
    .locals 4

    new-instance v0, La/D0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x8

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v1

    iput-wide v1, p0, La/L0;->a:J

    const-wide/high16 v1, -0x8000000000000000L

    iput-wide v1, p0, La/L0;->c:J

    new-instance v1, La/i;

    invoke-direct {v1}, La/i;-><init>()V

    iput-object v1, p0, La/L0;->p:La/i;

    iput-object p1, p0, La/L0;->e:La/I0;

    iput-object p2, p0, La/L0;->f:La/F0;

    iput-object v0, p0, La/L0;->d:Ljava/util/concurrent/ScheduledExecutorService;

    return-void
.end method

.method public static g(Ljava/io/IOException;)Z
    .locals 1

    instance-of v0, p0, La/Z0;

    if-nez v0, :cond_1

    instance-of v0, p0, La/R0;

    if-nez v0, :cond_1

    instance-of p0, p0, La/P0;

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

    iget-object v0, p0, La/L0;->l:La/U0;

    const/4 v1, 0x0

    iput-object v1, p0, La/L0;->l:La/U0;

    iget-object v2, p0, La/L0;->k:Ljava/net/Socket;

    iput-object v1, p0, La/L0;->k:Ljava/net/Socket;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, La/U0;->close()V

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

    iget-boolean v0, p0, La/L0;->h:Z

    if-eqz v0, :cond_0

    iget-wide v0, p0, La/L0;->g:J

    cmp-long p1, v0, p1

    if-nez p1, :cond_0

    iget-object p1, p0, La/L0;->j:La/a;

    if-ne p1, p3, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final declared-synchronized c(JLa/a;)V
    .locals 0

    monitor-enter p0

    :try_start_0
    invoke-virtual {p0, p1, p2, p3}, La/L0;->b(JLa/a;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, La/L0;->a()V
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

.method public final close()V
    .locals 1

    invoke-virtual {p0}, La/L0;->j()V

    iget-object v0, p0, La/L0;->d:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    return-void
.end method

.method public final d(JLa/a;)Ljava/util/LinkedHashMap;
    .locals 7

    iget-object v0, p0, La/L0;->f:La/F0;

    invoke-interface {v0, p3}, La/F0;->b(La/a;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-interface {v0}, La/F0;->h()Ljava/net/Socket;

    move-result-object v0

    invoke-virtual {p0, p1, p2, p3, v0}, La/L0;->e(JLa/a;Ljava/net/Socket;)Ljava/util/LinkedHashMap;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    :try_start_0
    invoke-interface {v0, p3, v3}, La/F0;->c(La/a;Z)Ljava/net/Socket;

    move-result-object v4
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-object v4, v1

    move v3, v2

    :goto_0
    if-eqz v4, :cond_2

    :try_start_1
    invoke-virtual {p0, p1, p2, p3, v4}, La/L0;->e(JLa/a;Ljava/net/Socket;)Ljava/util/LinkedHashMap;

    move-result-object p1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_1

    return-object p1

    :catch_1
    invoke-virtual {p0, p1, p2, p3}, La/L0;->c(JLa/a;)V

    move v3, v2

    goto :goto_1

    :catch_2
    move-exception v1

    invoke-static {v1}, La/L0;->g(Ljava/io/IOException;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {p0, p1, p2, p3}, La/L0;->c(JLa/a;)V

    goto :goto_1

    :cond_1
    throw v1

    :cond_2
    :goto_1
    :try_start_2
    invoke-interface {v0}, La/F0;->h()Ljava/net/Socket;

    move-result-object v5

    invoke-virtual {p0, p1, p2, p3, v5}, La/L0;->e(JLa/a;Ljava/net/Socket;)Ljava/util/LinkedHashMap;

    move-result-object p1
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3

    return-object p1

    :catch_3
    move-exception v5

    invoke-static {v5}, La/L0;->g(Ljava/io/IOException;)Z

    move-result v6

    if-eqz v6, :cond_9

    if-nez v4, :cond_3

    if-nez v3, :cond_3

    invoke-virtual {p0, p1, p2, p3}, La/L0;->c(JLa/a;)V

    :try_start_3
    invoke-interface {v0, p3, v2}, La/F0;->c(La/a;Z)Ljava/net/Socket;

    move-result-object v4
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_4
    .catch Ljava/lang/SecurityException; {:try_start_3 .. :try_end_3} :catch_4

    goto :goto_2

    :catch_4
    move v3, v2

    :goto_2
    if-eqz v4, :cond_3

    :try_start_4
    invoke-virtual {p0, p1, p2, p3, v4}, La/L0;->e(JLa/a;Ljava/net/Socket;)Ljava/util/LinkedHashMap;

    move-result-object p1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_5
    .catch Ljava/lang/SecurityException; {:try_start_4 .. :try_end_4} :catch_6

    return-object p1

    :catch_5
    move-exception v1

    invoke-static {v1}, La/L0;->g(Ljava/io/IOException;)Z

    move-result p1

    if-eqz p1, :cond_4

    :cond_3
    move v2, v3

    goto :goto_3

    :cond_4
    throw v1

    :catch_6
    :goto_3
    instance-of p1, v5, La/T0;

    if-nez p1, :cond_8

    instance-of p1, v1, La/T0;

    if-nez p1, :cond_7

    if-nez v1, :cond_6

    if-eqz v2, :cond_5

    const-string p1, "\u0417\u0431\u0435\u0440\u0435\u0436\u0435\u043d\u0438\u0439 IP \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u0438\u0439. \u041d\u0435 \u0432\u0434\u0430\u043b\u043e\u0441\u044f \u0432\u0456\u0434\u043a\u0440\u0438\u0442\u0438 \u043e\u043a\u0440\u0435\u043c\u0435 \u0437\u2019\u0454\u0434\u043d\u0430\u043d\u043d\u044f Wi-Fi."

    goto :goto_4

    :cond_5
    const-string p1, "VPN \u0443\u0432\u0456\u043c\u043a\u043d\u0435\u043d\u043e. \u0417\u0431\u0435\u0440\u0435\u0436\u0435\u043d\u0438\u0439 IP \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u0438\u0439. Android \u043d\u0435 \u043f\u043e\u043a\u0430\u0437\u0430\u0432 \u0437\u0430\u0441\u0442\u043e\u0441\u0443\u043d\u043a\u0443 \u043e\u043a\u0440\u0435\u043c\u0443 \u043c\u0435\u0440\u0435\u0436\u0443 Wi-Fi."

    goto :goto_4

    :cond_6
    const-string p1, "\u041b\u043e\u0433\u0435\u0440 \u043d\u0435 \u0432\u0456\u0434\u043f\u043e\u0432\u0456\u0432 \u0447\u0435\u0440\u0435\u0437 Wi-Fi \u0442\u0430 \u0441\u0438\u0441\u0442\u0435\u043c\u043d\u0438\u0439 \u043c\u0430\u0440\u0448\u0440\u0443\u0442. \u041f\u0435\u0440\u0435\u0432\u0456\u0440 \u0437\u0431\u0435\u0440\u0435\u0436\u0435\u043d\u0438\u0439 IP \u0456 \u0434\u043e\u0441\u0442\u0443\u043f \u0434\u043e \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u0457 \u043c\u0435\u0440\u0435\u0436\u0456 \u0443 VPN."

    :goto_4
    new-instance p2, La/K0;

    invoke-direct {p2, p1, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :cond_7
    throw v1

    :cond_8
    throw v5

    :cond_9
    throw v5
.end method

.method public final e(JLa/a;Ljava/net/Socket;)Ljava/util/LinkedHashMap;
    .locals 3

    monitor-enter p0

    :try_start_0
    invoke-virtual {p0, p1, p2, p3}, La/L0;->b(JLa/a;)Z

    move-result v0

    if-eqz v0, :cond_1

    iput-object p4, p0, La/L0;->k:Ljava/net/Socket;

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    new-instance v0, Ljava/net/InetSocketAddress;

    iget-object v1, p3, La/a;->a:Ljava/lang/String;

    iget v2, p3, La/a;->e:I

    invoke-direct {v0, v1, v2}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v1, 0x1388

    invoke-virtual {p4, v0, v1}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    invoke-virtual {p4, v1}, Ljava/net/Socket;->setSoTimeout(I)V

    const/4 v0, 0x1

    invoke-virtual {p4, v0}, Ljava/net/Socket;->setTcpNoDelay(Z)V

    new-instance v0, La/U0;

    new-instance v1, La/E0;

    invoke-direct {v1, p0, p1, p2, p3}, La/E0;-><init>(La/L0;JLa/a;)V

    invoke-direct {v0, p3, p4, v1}, La/U0;-><init>(La/a;Ljava/net/Socket;La/E0;)V

    monitor-enter p0

    :try_start_1
    invoke-virtual {p0, p1, p2, p3}, La/L0;->b(JLa/a;)Z

    move-result p1

    if-eqz p1, :cond_0

    iput-object v0, p0, La/L0;->l:La/U0;

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-virtual {v0}, La/U0;->e()V

    invoke-virtual {v0}, La/U0;->g()Ljava/util/LinkedHashMap;

    move-result-object p1

    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :cond_0
    :try_start_2
    invoke-virtual {v0}, La/U0;->close()V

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

.method public final declared-synchronized f(La/a;)V
    .locals 8

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, La/L0;->j:La/a;

    if-ne p1, v0, :cond_0

    iget-boolean v0, p0, La/L0;->h:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, La/L0;->i:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, La/L0;->s:Z

    if-nez v0, :cond_0

    iget-object v0, p0, La/L0;->q:Ljava/util/concurrent/ScheduledFuture;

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
    iget-object v0, p0, La/L0;->q:Ljava/util/concurrent/ScheduledFuture;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    iget-wide v3, p0, La/L0;->g:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-wide/16 v6, 0x0

    move-object v2, p0

    move-object v5, p1

    :try_start_1
    invoke-virtual/range {v2 .. v7}, La/L0;->h(JLa/a;J)V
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

.method public final declared-synchronized h(JLa/a;J)V
    .locals 8

    monitor-enter p0

    :try_start_0
    iget-wide v2, p0, La/L0;->r:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, p0, La/L0;->r:J

    iget-object v7, p0, La/L0;->d:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v0, La/C0;

    move-object v1, p0

    move-wide v4, p1

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, La/C0;-><init>(La/L0;JJLa/a;)V

    sget-object v2, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v7, v0, p4, p5, v2}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v0

    iput-object v0, p0, La/L0;->q:Ljava/util/concurrent/ScheduledFuture;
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

.method public final declared-synchronized i(La/a;Ljava/lang/String;Ljava/lang/String;Ljava/util/LinkedHashSet;)Z
    .locals 9

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, La/L0;->i:Z

    if-eqz v0, :cond_2

    iget-wide v0, p0, La/L0;->g:J

    invoke-virtual {p0, v0, v1, p1}, La/L0;->b(JLa/a;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, La/L0;->n:La/J0;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, La/L0;->n:La/J0;

    iget-object v0, v0, La/J0;->c:Ljava/lang/String;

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
    new-instance v2, La/J0;

    iget-wide v6, p0, La/L0;->g:J

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v8, p4

    invoke-direct/range {v2 .. v8}, La/J0;-><init>(La/a;Ljava/lang/String;Ljava/lang/String;JLjava/util/LinkedHashSet;)V

    iput-object v2, p0, La/L0;->n:La/J0;

    invoke-virtual {p0}, La/L0;->k()V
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

.method public final declared-synchronized j()V
    .locals 5

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_0
    iput-boolean v0, p0, La/L0;->s:Z

    iput-boolean v0, p0, La/L0;->h:Z

    iput-boolean v0, p0, La/L0;->i:Z

    iget-wide v1, p0, La/L0;->g:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, p0, La/L0;->g:J

    const/4 v1, 0x0

    iput-object v1, p0, La/L0;->n:La/J0;

    iget-object v2, p0, La/L0;->q:Ljava/util/concurrent/ScheduledFuture;

    if-eqz v2, :cond_0

    invoke-interface {v2, v0}, Ljava/util/concurrent/Future;->cancel(Z)Z

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_0
    :goto_0
    iput-object v1, p0, La/L0;->q:Ljava/util/concurrent/ScheduledFuture;

    invoke-virtual {p0}, La/L0;->a()V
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

.method public final declared-synchronized k()V
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, La/L0;->n:La/J0;

    if-eqz v0, :cond_1

    iget-boolean v1, v0, La/J0;->f:Z

    if-nez v1, :cond_1

    iget-wide v1, v0, La/J0;->d:J

    iget-object v3, v0, La/J0;->a:La/a;

    invoke-virtual {p0, v1, v2, v3}, La/L0;->b(JLa/a;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, v0, La/J0;->f:Z

    iget-object v1, p0, La/L0;->d:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, La/T;

    const/4 v3, 0x2

    invoke-direct {v2, p0, v0, v3}, La/T;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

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
