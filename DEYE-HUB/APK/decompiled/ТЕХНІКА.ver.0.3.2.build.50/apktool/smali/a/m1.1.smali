.class public final La/m1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/AutoCloseable;


# static fields
.field public static volatile synthetic F:[I


# instance fields
.field public A:Ljava/util/concurrent/ScheduledFuture;

.field public B:J

.field public volatile C:Z

.field public volatile D:J

.field public volatile E:J

.field public volatile a:J

.field public b:J

.field public c:Z

.field public d:I

.field public e:Z

.field public f:Z

.field public g:Z

.field public h:J

.field public final i:La/h0;

.field public j:J

.field public k:Z

.field public l:Z

.field public final m:Ljava/util/concurrent/ScheduledExecutorService;

.field public final n:La/j1;

.field public final o:La/h1;

.field public volatile p:J

.field public volatile q:Z

.field public r:Z

.field public volatile s:La/y;

.field public volatile t:Ljava/net/Socket;

.field public volatile u:La/x1;

.field public volatile v:La/w;

.field public volatile w:La/k1;

.field public x:La/y;

.field public y:J

.field public final z:La/F;


# direct methods
.method public constructor <init>(La/j1;La/h1;)V
    .locals 6

    new-instance v0, La/f1;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x8

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v1

    iput-wide v1, p0, La/m1;->a:J

    const-wide/16 v1, -0x1

    iput-wide v1, p0, La/m1;->h:J

    new-instance v3, La/h0;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    const/4 v4, 0x1

    iput v4, v3, La/h0;->a:I

    iput v4, v3, La/h0;->c:I

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    iput-wide v4, v3, La/h0;->d:J

    iput-wide v1, v3, La/h0;->g:J

    iput-wide v1, v3, La/h0;->h:J

    iput-wide v1, v3, La/h0;->i:J

    iput-object v3, p0, La/m1;->i:La/h0;

    const-wide/high16 v1, -0x8000000000000000L

    iput-wide v1, p0, La/m1;->j:J

    new-instance v1, La/F;

    invoke-direct {v1}, La/F;-><init>()V

    iput-object v1, p0, La/m1;->z:La/F;

    iput-object p1, p0, La/m1;->n:La/j1;

    iput-object p2, p0, La/m1;->o:La/h1;

    iput-object v0, p0, La/m1;->m:Ljava/util/concurrent/ScheduledExecutorService;

    return-void
.end method

.method public static j(Ljava/io/IOException;)Z
    .locals 1

    instance-of v0, p0, La/M1;

    if-nez v0, :cond_1

    instance-of v0, p0, La/t1;

    if-nez v0, :cond_1

    instance-of p0, p0, La/r1;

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

    iget-object v0, p0, La/m1;->u:La/x1;

    const/4 v1, 0x0

    iput-object v1, p0, La/m1;->u:La/x1;

    iget-object v2, p0, La/m1;->t:Ljava/net/Socket;

    iput-object v1, p0, La/m1;->t:Ljava/net/Socket;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, La/x1;->close()V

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

.method public final b(JLa/y;)Z
    .locals 2

    iget-boolean v0, p0, La/m1;->q:Z

    if-eqz v0, :cond_0

    iget-wide v0, p0, La/m1;->p:J

    cmp-long p1, v0, p1

    if-nez p1, :cond_0

    iget-object p1, p0, La/m1;->s:La/y;

    if-ne p1, p3, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final c(JLa/y;ILjava/lang/Exception;)V
    .locals 1

    invoke-virtual {p0, p1, p2, p3}, La/m1;->b(JLa/y;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, La/m1;->i:La/h0;

    invoke-virtual {v0, p4, p5}, La/h0;->d(ILjava/lang/Exception;)La/i0;

    move-result-object p4

    iget-object p5, p0, La/m1;->n:La/j1;

    invoke-interface {p5, p1, p2, p3, p4}, La/j1;->h(JLa/y;La/i0;)V

    :cond_0
    return-void
.end method

.method public final close()V
    .locals 1

    invoke-virtual {p0}, La/m1;->n()V

    iget-object v0, p0, La/m1;->m:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    return-void
.end method

.method public final declared-synchronized d(JLa/y;)V
    .locals 0

    monitor-enter p0

    :try_start_0
    invoke-virtual {p0, p1, p2, p3}, La/m1;->b(JLa/y;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, La/m1;->a()V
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

.method public final e(JLa/y;)Ljava/util/LinkedHashMap;
    .locals 16

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    move-object/from16 v4, p3

    iget-object v7, v1, La/m1;->i:La/h0;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    const/4 v8, 0x1

    iput v8, v7, La/h0;->a:I

    const/4 v9, 0x0

    iput v9, v7, La/h0;->b:I

    iput v8, v7, La/h0;->c:I

    iput-wide v5, v7, La/h0;->d:J

    const-wide/16 v10, -0x1

    iput-wide v10, v7, La/h0;->i:J

    iput-wide v10, v7, La/h0;->h:J

    iput-wide v10, v7, La/h0;->g:J

    iput v9, v7, La/h0;->e:I

    iget-object v12, v1, La/m1;->o:La/h1;

    invoke-interface {v12, v4}, La/h1;->b(La/y;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {v12, v7}, La/h1;->j(La/h0;)Ljava/net/Socket;

    move-result-object v0

    invoke-virtual {v1, v2, v3, v4, v0}, La/m1;->f(JLa/y;Ljava/net/Socket;)Ljava/util/LinkedHashMap;

    move-result-object v0

    return-object v0

    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    const/4 v0, 0x7

    iput v0, v7, La/h0;->a:I

    iput v9, v7, La/h0;->b:I

    iput v8, v7, La/h0;->c:I

    iput-wide v5, v7, La/h0;->d:J

    iput-wide v10, v7, La/h0;->i:J

    iput-wide v10, v7, La/h0;->h:J

    iput-wide v10, v7, La/h0;->g:J

    iput v9, v7, La/h0;->e:I

    const/16 v5, 0x40

    const/4 v13, 0x0

    :try_start_0
    invoke-interface {v12, v4, v9}, La/h1;->c(La/y;Z)Ljava/net/Socket;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v14, v0

    move v15, v9

    goto :goto_2

    :catch_0
    move-exception v0

    :goto_0
    move-object v6, v0

    goto :goto_1

    :catch_1
    move-exception v0

    goto :goto_0

    :goto_1
    invoke-virtual/range {v1 .. v6}, La/m1;->c(JLa/y;ILjava/lang/Exception;)V

    move v15, v8

    move-object v14, v13

    :goto_2
    if-eqz v14, :cond_2

    :try_start_1
    invoke-virtual {v1, v2, v3, v4, v14}, La/m1;->f(JLa/y;Ljava/net/Socket;)Ljava/util/LinkedHashMap;

    move-result-object v0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_2

    return-object v0

    :catch_2
    move-exception v0

    move-object v6, v0

    invoke-virtual/range {v1 .. v6}, La/m1;->c(JLa/y;ILjava/lang/Exception;)V

    invoke-virtual/range {p0 .. p3}, La/m1;->d(JLa/y;)V

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    move-object/from16 v4, p3

    move v15, v8

    goto :goto_3

    :catch_3
    move-exception v0

    move-object v6, v0

    invoke-static {v6}, La/m1;->j(Ljava/io/IOException;)Z

    move-result v0

    move-object/from16 v1, p0

    if-eqz v0, :cond_1

    move-wide/from16 v2, p1

    move-object/from16 v4, p3

    invoke-virtual/range {v1 .. v6}, La/m1;->c(JLa/y;ILjava/lang/Exception;)V

    invoke-virtual/range {p0 .. p3}, La/m1;->d(JLa/y;)V

    move-object v13, v6

    goto :goto_3

    :cond_1
    throw v6

    :cond_2
    :goto_3
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    const/4 v0, 0x6

    iput v0, v7, La/h0;->a:I

    iput v9, v7, La/h0;->b:I

    iput v8, v7, La/h0;->c:I

    iput-wide v5, v7, La/h0;->d:J

    iput-wide v10, v7, La/h0;->i:J

    iput-wide v10, v7, La/h0;->h:J

    iput-wide v10, v7, La/h0;->g:J

    iput v9, v7, La/h0;->e:I

    :try_start_2
    invoke-interface {v12, v7}, La/h1;->j(La/h0;)Ljava/net/Socket;

    move-result-object v0

    invoke-virtual {v1, v2, v3, v4, v0}, La/m1;->f(JLa/y;Ljava/net/Socket;)Ljava/util/LinkedHashMap;

    move-result-object v0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_4

    return-object v0

    :catch_4
    move-exception v0

    move-object v5, v0

    invoke-static {v5}, La/m1;->j(Ljava/io/IOException;)Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {v7, v5}, La/h0;->c(Ljava/lang/Exception;)V

    if-nez v14, :cond_4

    if-nez v15, :cond_4

    invoke-virtual/range {p0 .. p3}, La/m1;->d(JLa/y;)V

    const/16 v6, 0x40

    invoke-virtual {v7, v6, v5}, La/h0;->d(ILjava/lang/Exception;)La/i0;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v10

    :try_start_3
    invoke-interface {v12, v4, v8}, La/h1;->c(La/y;Z)Ljava/net/Socket;

    move-result-object v14
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_5
    .catch Ljava/lang/SecurityException; {:try_start_3 .. :try_end_3} :catch_5

    goto :goto_4

    :catch_5
    move v15, v8

    :goto_4
    if-eqz v14, :cond_4

    invoke-virtual/range {p0 .. p3}, La/m1;->b(JLa/y;)Z

    move-result v6

    if-eqz v6, :cond_3

    iget-object v6, v1, La/m1;->n:La/j1;

    invoke-interface {v6, v2, v3, v4, v0}, La/j1;->h(JLa/y;La/i0;)V

    :cond_3
    const/16 v0, 0x8

    iput v0, v7, La/h0;->a:I

    iput v9, v7, La/h0;->b:I

    iput v8, v7, La/h0;->c:I

    iput-wide v10, v7, La/h0;->d:J

    const-wide/16 v10, -0x1

    iput-wide v10, v7, La/h0;->i:J

    iput-wide v10, v7, La/h0;->h:J

    iput-wide v10, v7, La/h0;->g:J

    iput v9, v7, La/h0;->e:I

    :try_start_4
    invoke-virtual {v1, v2, v3, v4, v14}, La/m1;->f(JLa/y;Ljava/net/Socket;)Ljava/util/LinkedHashMap;

    move-result-object v0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_7
    .catch Ljava/lang/SecurityException; {:try_start_4 .. :try_end_4} :catch_6

    return-object v0

    :catch_6
    move-exception v0

    invoke-virtual {v7, v0}, La/h0;->c(Ljava/lang/Exception;)V

    goto :goto_5

    :catch_7
    move-exception v0

    move-object v13, v0

    invoke-static {v13}, La/m1;->j(Ljava/io/IOException;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {v7, v13}, La/h0;->c(Ljava/lang/Exception;)V

    :cond_4
    move v8, v15

    goto :goto_5

    :cond_5
    throw v13

    :goto_5
    instance-of v0, v5, La/w1;

    if-nez v0, :cond_9

    instance-of v0, v13, La/w1;

    if-nez v0, :cond_8

    if-nez v13, :cond_7

    if-eqz v8, :cond_6

    const-string v0, "\u0417\u0431\u0435\u0440\u0435\u0436\u0435\u043d\u0438\u0439 IP \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u0438\u0439. \u041d\u0435 \u0432\u0434\u0430\u043b\u043e\u0441\u044f \u0432\u0456\u0434\u043a\u0440\u0438\u0442\u0438 \u043e\u043a\u0440\u0435\u043c\u0435 \u0437\u2019\u0454\u0434\u043d\u0430\u043d\u043d\u044f Wi-Fi."

    goto :goto_6

    :cond_6
    const-string v0, "VPN \u0443\u0432\u0456\u043c\u043a\u043d\u0435\u043d\u043e. \u0417\u0431\u0435\u0440\u0435\u0436\u0435\u043d\u0438\u0439 IP \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u0438\u0439. Android \u043d\u0435 \u043f\u043e\u043a\u0430\u0437\u0430\u0432 \u0437\u0430\u0441\u0442\u043e\u0441\u0443\u043d\u043a\u0443 \u043e\u043a\u0440\u0435\u043c\u0443 \u043c\u0435\u0440\u0435\u0436\u0443 Wi-Fi."

    goto :goto_6

    :cond_7
    const-string v0, "\u041b\u043e\u0433\u0435\u0440 \u043d\u0435 \u0432\u0456\u0434\u043f\u043e\u0432\u0456\u0432 \u0447\u0435\u0440\u0435\u0437 Wi-Fi \u0442\u0430 \u0441\u0438\u0441\u0442\u0435\u043c\u043d\u0438\u0439 \u043c\u0430\u0440\u0448\u0440\u0443\u0442. \u041f\u0435\u0440\u0435\u0432\u0456\u0440 \u0437\u0431\u0435\u0440\u0435\u0436\u0435\u043d\u0438\u0439 IP \u0456 \u0434\u043e\u0441\u0442\u0443\u043f \u0434\u043e \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u0457 \u043c\u0435\u0440\u0435\u0436\u0456 \u0443 VPN."

    :goto_6
    new-instance v2, La/l1;

    invoke-direct {v2, v0, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    :cond_8
    throw v13

    :cond_9
    throw v5

    :cond_a
    throw v5
.end method

.method public final f(JLa/y;Ljava/net/Socket;)Ljava/util/LinkedHashMap;
    .locals 3

    monitor-enter p0

    :try_start_0
    invoke-virtual {p0, p1, p2, p3}, La/m1;->b(JLa/y;)Z

    move-result v0

    if-eqz v0, :cond_1

    iput-object p4, p0, La/m1;->t:Ljava/net/Socket;

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    iget-object v0, p0, La/m1;->i:La/h0;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, La/h0;->a(I)V

    new-instance v0, Ljava/net/InetSocketAddress;

    iget-object v1, p3, La/y;->a:Ljava/lang/String;

    iget v2, p3, La/y;->e:I

    invoke-direct {v0, v1, v2}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v1, 0x1388

    invoke-virtual {p4, v0, v1}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    invoke-virtual {p4, v1}, Ljava/net/Socket;->setSoTimeout(I)V

    const/4 v0, 0x1

    invoke-virtual {p4, v0}, Ljava/net/Socket;->setTcpNoDelay(Z)V

    new-instance v0, La/x1;

    new-instance v1, La/g1;

    invoke-direct {v1, p0, p1, p2, p3}, La/g1;-><init>(La/m1;JLa/y;)V

    invoke-direct {v0, p3, p4, v1}, La/x1;-><init>(La/y;Ljava/net/Socket;Ljava/util/function/BooleanSupplier;)V

    monitor-enter p0

    :try_start_1
    invoke-virtual {p0, p1, p2, p3}, La/m1;->b(JLa/y;)Z

    move-result p1

    if-eqz p1, :cond_0

    iput-object v0, p0, La/m1;->u:La/x1;

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iget-object p1, p0, La/m1;->i:La/h0;

    const/4 p2, 0x3

    invoke-virtual {p1, p2}, La/h0;->a(I)V

    invoke-virtual {v0}, La/x1;->e()La/q1;

    iget-object p1, p0, La/m1;->i:La/h0;

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, La/h0;->a(I)V

    invoke-virtual {v0}, La/x1;->g()Ljava/util/LinkedHashMap;

    move-result-object p1

    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :cond_0
    :try_start_2
    invoke-virtual {v0}, La/x1;->close()V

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

.method public final declared-synchronized g(La/y;)V
    .locals 8

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, La/m1;->s:La/y;

    if-ne p1, v0, :cond_0

    iget-boolean v0, p0, La/m1;->q:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, La/m1;->r:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, La/m1;->C:Z

    if-nez v0, :cond_0

    iget-object v0, p0, La/m1;->A:Ljava/util/concurrent/ScheduledFuture;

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
    iget-object v0, p0, La/m1;->A:Ljava/util/concurrent/ScheduledFuture;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    iget-wide v3, p0, La/m1;->p:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-wide/16 v6, 0x0

    move-object v2, p0

    move-object v5, p1

    :try_start_1
    invoke-virtual/range {v2 .. v7}, La/m1;->k(JLa/y;J)V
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

.method public final declared-synchronized h()Z
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, La/m1;->q:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, La/m1;->r:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, La/m1;->g:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, La/m1;->A:Ljava/util/concurrent/ScheduledFuture;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit p0

    const/4 v0, 0x1

    return v0

    :catchall_0
    move-exception v0

    goto :goto_0

    :cond_0
    monitor-exit p0

    const/4 v0, 0x0

    return v0

    :goto_0
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final declared-synchronized i(La/y;)Z
    .locals 9

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, La/m1;->s:La/y;

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    iget-boolean v0, p0, La/m1;->q:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, La/m1;->r:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, La/m1;->C:Z

    if-eqz v0, :cond_1

    :cond_0
    move-object v3, p0

    goto :goto_2

    :cond_1
    iget-object v0, p0, La/m1;->A:Ljava/util/concurrent/ScheduledFuture;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 v2, 0x1

    if-nez v0, :cond_2

    :try_start_1
    iput-boolean v2, p0, La/m1;->f:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return v1

    :catchall_0
    move-exception v0

    move-object p1, v0

    move-object v3, p0

    goto :goto_3

    :cond_2
    :try_start_2
    iget-boolean v3, p0, La/m1;->g:Z

    if-eqz v3, :cond_3

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v3}, Ljava/util/concurrent/Delayed;->getDelay(Ljava/util/concurrent/TimeUnit;)J

    move-result-wide v3

    const-wide/16 v5, 0x1c2

    cmp-long v0, v3, v5

    if-gtz v0, :cond_4

    :cond_3
    move-object v3, p0

    goto :goto_1

    :cond_4
    iget-object v0, p0, La/m1;->A:Ljava/util/concurrent/ScheduledFuture;

    invoke-interface {v0, v1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    iput-boolean v1, p0, La/m1;->g:Z

    iget-wide v4, p0, La/m1;->p:J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    const-wide/16 v7, 0x0

    move-object v3, p0

    move-object v6, p1

    :try_start_3
    invoke-virtual/range {v3 .. v8}, La/m1;->k(JLa/y;J)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    monitor-exit p0

    return v2

    :catchall_1
    move-exception v0

    :goto_0
    move-object p1, v0

    goto :goto_3

    :catchall_2
    move-exception v0

    move-object v3, p0

    goto :goto_0

    :goto_1
    monitor-exit p0

    return v1

    :goto_2
    monitor-exit p0

    return v1

    :goto_3
    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p1
.end method

.method public final declared-synchronized k(JLa/y;J)V
    .locals 8

    monitor-enter p0

    :try_start_0
    iget-wide v2, p0, La/m1;->B:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, p0, La/m1;->B:J

    iget-object v7, p0, La/m1;->m:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v0, La/e1;

    move-object v1, p0

    move-wide v4, p1

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, La/e1;-><init>(La/m1;JJLa/y;)V

    sget-object v2, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v7, v0, p4, p5, v2}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v0

    iput-object v0, p0, La/m1;->A:Ljava/util/concurrent/ScheduledFuture;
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

.method public final declared-synchronized l(J)Z
    .locals 6

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, La/m1;->q:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-boolean v0, p0, La/m1;->r:Z

    if-eqz v0, :cond_2

    const-wide/32 v2, 0xea60

    cmp-long p1, p1, v2

    if-gez p1, :cond_0

    goto :goto_0

    :cond_0
    sget-object p1, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    iget-wide v2, p0, La/m1;->a:J

    invoke-virtual {p1, v2, v3}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide p1

    const-wide/16 v2, 0x2

    mul-long/2addr p1, v2

    const-wide/16 v2, 0x2710

    add-long/2addr p1, v2

    const-wide/16 v2, 0x7530

    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iget-wide v2, p0, La/m1;->h:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-ltz v0, :cond_1

    iget-object v0, p0, La/m1;->o:La/h1;

    invoke-interface {v0}, La/h1;->g()J

    move-result-wide v2

    iget-wide v4, p0, La/m1;->h:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sub-long/2addr v2, v4

    cmp-long p1, v2, p1

    if-gez p1, :cond_1

    monitor-exit p0

    return v1

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_1
    monitor-exit p0

    const/4 p1, 0x1

    return p1

    :cond_2
    :goto_0
    monitor-exit p0

    return v1

    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final declared-synchronized m(La/y;Ljava/lang/String;Ljava/lang/String;Ljava/util/LinkedHashSet;)Z
    .locals 9

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, La/m1;->r:Z

    if-eqz v0, :cond_2

    iget-wide v0, p0, La/m1;->p:J

    invoke-virtual {p0, v0, v1, p1}, La/m1;->b(JLa/y;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, La/m1;->w:La/k1;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, La/m1;->w:La/k1;

    iget-object v0, v0, La/k1;->c:Ljava/lang/String;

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
    new-instance v2, La/k1;

    iget-wide v6, p0, La/m1;->p:J

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v8, p4

    invoke-direct/range {v2 .. v8}, La/k1;-><init>(La/y;Ljava/lang/String;Ljava/lang/String;JLjava/util/LinkedHashSet;)V

    iput-object v2, p0, La/m1;->w:La/k1;

    invoke-virtual {p0}, La/m1;->o()V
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

.method public final declared-synchronized n()V
    .locals 5

    monitor-enter p0

    const-wide/16 v0, -0x1

    :try_start_0
    iput-wide v0, p0, La/m1;->h:J

    const/4 v0, 0x0

    iput-boolean v0, p0, La/m1;->g:Z

    iput-boolean v0, p0, La/m1;->f:Z

    iput-boolean v0, p0, La/m1;->C:Z

    iput-boolean v0, p0, La/m1;->q:Z

    iput-boolean v0, p0, La/m1;->r:Z

    iget-wide v1, p0, La/m1;->p:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, p0, La/m1;->p:J

    const/4 v1, 0x0

    iput-object v1, p0, La/m1;->w:La/k1;

    iget-object v2, p0, La/m1;->A:Ljava/util/concurrent/ScheduledFuture;

    if-eqz v2, :cond_0

    invoke-interface {v2, v0}, Ljava/util/concurrent/Future;->cancel(Z)Z

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_0
    :goto_0
    iput-object v1, p0, La/m1;->A:Ljava/util/concurrent/ScheduledFuture;

    invoke-virtual {p0}, La/m1;->a()V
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

.method public final declared-synchronized o()V
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, La/m1;->w:La/k1;

    if-eqz v0, :cond_1

    iget-boolean v1, v0, La/k1;->f:Z

    if-nez v1, :cond_1

    iget-wide v1, v0, La/k1;->d:J

    iget-object v3, v0, La/k1;->a:La/y;

    invoke-virtual {p0, v1, v2, v3}, La/m1;->b(JLa/y;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, v0, La/k1;->f:Z

    iget-object v1, p0, La/m1;->m:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, La/q;

    const/4 v3, 0x3

    invoke-direct {v2, p0, v0, v3}, La/q;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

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
