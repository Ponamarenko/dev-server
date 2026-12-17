.class public final La/X0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field public final a:La/a;

.field public final b:Ljava/net/Socket;

.field public final c:La/I0;

.field public d:I

.field public e:J

.field public f:La/R0;

.field public g:La/T0;

.field public h:Ljava/util/ArrayList;

.field public i:La/m;

.field public j:Ljava/util/List;

.field public k:La/V0;

.field public l:Z

.field public m:I


# direct methods
.method public constructor <init>(La/a;Ljava/net/Socket;La/I0;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iput-object v0, p0, La/X0;->j:Ljava/util/List;

    iput-object p1, p0, La/X0;->a:La/a;

    iput-object p2, p0, La/X0;->b:Ljava/net/Socket;

    iput-object p3, p0, La/X0;->c:La/I0;

    return-void
.end method

.method public static b(La/V0;I)Z
    .locals 1

    iget v0, p0, La/V0;->a:I

    if-gt v0, p1, :cond_0

    iget p0, p0, La/V0;->b:I

    add-int/2addr v0, p0

    if-ge p1, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static d(J)Z
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    sub-long/2addr p0, v0

    const-wide/32 v0, 0x62590080

    cmp-long p0, p0, v0

    if-gez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public final a(II)Z
    .locals 7

    iget-object v0, p0, La/X0;->g:La/T0;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    if-nez p1, :cond_2

    const/16 p1, 0x17

    if-ne p2, p1, :cond_2

    return v2

    :cond_0
    iget-object v0, p0, La/X0;->h:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    move v4, v1

    :cond_1
    if-lt v4, v3, :cond_3

    iget-object v0, p0, La/X0;->k:La/V0;

    if-eqz v0, :cond_2

    iget v3, v0, La/V0;->a:I

    if-ne v3, p1, :cond_2

    iget p1, v0, La/V0;->b:I

    if-ne p1, p2, :cond_2

    return v2

    :cond_2
    return v1

    :cond_3
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, La/V0;

    iget v6, v5, La/V0;->a:I

    if-ne v6, p1, :cond_1

    iget v5, v5, La/V0;->b:I

    if-ne v5, p2, :cond_1

    return v2
.end method

.method public final c()V
    .locals 4

    iget-boolean v0, p0, La/X0;->l:Z

    if-nez v0, :cond_1

    iget-object v0, p0, La/X0;->c:La/I0;

    invoke-virtual {v0}, La/I0;->getAsBoolean()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, La/X0;->b:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->isClosed()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/net/Socket;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ljava/net/Socket;->getPort()I

    move-result v1

    iget-object v2, p0, La/X0;->a:La/a;

    iget v3, v2, La/a;->e:I

    if-ne v1, v3, :cond_0

    invoke-virtual {v0}, Ljava/net/Socket;->getInetAddress()Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v0

    iget-object v1, v2, La/a;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0417\u043c\u0456\u043d\u0438\u0432\u0441\u044f \u043f\u0440\u0438\u0441\u0442\u0440\u0456\u0439 \u0441\u0435\u0430\u043d\u0441\u0443"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Cancelled"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final close()V
    .locals 1

    :try_start_0
    iget-object v0, p0, La/X0;->b:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public final declared-synchronized e()V
    .locals 15

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, La/X0;->g:La/T0;

    if-nez v0, :cond_7

    new-instance v0, La/V0;

    const/16 v1, 0x17

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, La/V0;-><init>(II)V

    const-wide v3, 0x165a0bc00L

    invoke-virtual {p0, v0, v3, v4}, La/X0;->m(La/V0;J)[I

    move-result-object v0

    iget-object v1, p0, La/X0;->a:La/a;

    iget-object v1, v1, La/a;->b:Ljava/lang/String;

    invoke-static {v0, v1}, La/o;->k([ILjava/lang/String;)La/R0;

    move-result-object v1

    const-string v3, "auto"

    iget-object v4, p0, La/X0;->a:La/a;

    iget-object v4, v4, La/a;->b:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v3, v1, La/R0;->c:Ljava/lang/String;

    goto :goto_0

    :catchall_0
    move-exception v0

    goto/16 :goto_4

    :cond_0
    iget-object v3, p0, La/X0;->a:La/a;

    iget-object v3, v3, La/a;->b:Ljava/lang/String;

    :goto_0
    if-eqz v3, :cond_6

    invoke-static {v3}, La/o;->g(Ljava/lang/String;)La/T0;

    move-result-object v3

    iget v4, v1, La/R0;->a:I

    iget-boolean v5, v3, La/T0;->c:Z

    const/4 v6, 0x1

    if-eqz v5, :cond_1

    const/4 v5, 0x3

    goto :goto_1

    :cond_1
    move v5, v6

    :goto_1
    if-ne v4, v5, :cond_5

    iput-object v3, p0, La/X0;->g:La/T0;

    iput-object v1, p0, La/X0;->f:La/R0;

    iget v5, v1, La/R0;->b:I

    invoke-virtual {v3, v4, v5}, La/T0;->c(II)Ljava/util/ArrayList;

    move-result-object v4

    iput-object v4, p0, La/X0;->h:Ljava/util/ArrayList;

    iget v4, v1, La/R0;->b:I

    const/4 v5, 0x4

    if-nez v4, :cond_2

    iget v4, v1, La/R0;->a:I

    new-instance v7, Ljava/util/TreeSet;

    invoke-direct {v7}, Ljava/util/TreeSet;-><init>()V

    iget-object v8, v3, La/T0;->d:Ljava/util/LinkedHashMap;

    const-string v9, "pv"

    invoke-virtual {v8, v9}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, La/Q0;

    invoke-virtual {v8, v7, v4, v5}, La/Q0;->a(Ljava/util/TreeSet;II)V

    invoke-static {v7, v6}, La/T0;->b(Ljava/util/TreeSet;I)Ljava/util/ArrayList;

    move-result-object v4

    iput-object v4, p0, La/X0;->j:Ljava/util/List;

    :cond_2
    new-instance v4, La/m;

    new-instance v7, La/e;

    iget-object v8, v3, La/T0;->a:Ljava/lang/String;

    iget v9, v1, La/R0;->a:I

    iget v3, v1, La/R0;->b:I

    if-nez v3, :cond_3

    move v10, v5

    goto :goto_2

    :cond_3
    move v10, v3

    :goto_2
    invoke-static {v0}, La/p;->a([I)Ljava/lang/String;

    move-result-object v11

    iget-object v12, v1, La/R0;->d:Ljava/lang/String;

    invoke-static {v0}, La/o;->C([I)Z

    move-result v13

    iget v1, v1, La/R0;->b:I

    if-lez v1, :cond_4

    move v14, v6

    goto :goto_3

    :cond_4
    move v14, v2

    :goto_3
    invoke-direct/range {v7 .. v14}, La/e;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;ZZ)V

    invoke-direct {v4, v7}, La/m;-><init>(La/e;)V

    iput-object v4, p0, La/X0;->i:La/m;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v4, v2, v0, v5, v6}, La/m;->a(I[IJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_5
    :try_start_1
    new-instance v0, La/U0;

    const-string v1, "\u0424\u0430\u0437\u043d\u0456\u0441\u0442\u044c \u043d\u0435 \u0432\u0456\u0434\u043f\u043e\u0432\u0456\u0434\u0430\u0454 \u043f\u0440\u043e\u0444\u0456\u043b\u044e"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6
    new-instance v0, La/U0;

    const-string v1, "\u0422\u0438\u043f \u043f\u0440\u0438\u0441\u0442\u0440\u043e\u044e \u043d\u0435 \u0440\u043e\u0437\u043f\u0456\u0437\u043d\u0430\u043d\u043e. \u041e\u0431\u0435\u0440\u0438 \u0441\u0443\u043c\u0456\u0441\u043d\u0438\u0439 \u043f\u0440\u043e\u0444\u0456\u043b\u044c \u0432\u0440\u0443\u0447\u043d\u0443"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_7
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0421\u0435\u0430\u043d\u0441 \u0443\u0436\u0435 \u0432\u0438\u0437\u043d\u0430\u0447\u0435\u043d\u043e"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_4
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final f()Ljava/util/LinkedHashMap;
    .locals 10

    iget-object v0, p0, La/X0;->i:La/m;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    iget-object v5, v0, La/m;->a:La/e;

    iget-object v6, v5, La/e;->d:Ljava/util/Map;

    invoke-interface {v6}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_0
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_3

    iget-object v5, v5, La/e;->d:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_1
    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_2

    return-object v4

    :cond_2
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, La/g;

    iget-object v6, v5, La/g;->b:Ljava/lang/String;

    invoke-interface {v4, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    invoke-virtual {v0, v5, v3, v1, v2}, La/m;->n(La/g;Ljava/util/HashMap;J)La/n;

    move-result-object v6

    if-eqz v6, :cond_1

    iget-object v8, v6, La/n;->a:Ljava/lang/Object;

    iget-object v5, v5, La/g;->b:Ljava/lang/String;

    invoke-virtual {v3, v5, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_3
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, La/g;

    iget-object v8, v7, La/g;->a:Ljava/util/Map;

    const-string v9, "enabled_lookup"

    invoke-interface {v8, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_0

    iget-object v8, v7, La/g;->a:Ljava/util/Map;

    const-string v9, "validation"

    invoke-interface {v8, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_0

    invoke-virtual {v0, v7, v3, v1, v2}, La/m;->n(La/g;Ljava/util/HashMap;J)La/n;

    move-result-object v8

    if-eqz v8, :cond_0

    iget-object v9, v8, La/n;->a:Ljava/lang/Object;

    iget-object v7, v7, La/g;->b:Ljava/lang/String;

    invoke-virtual {v3, v7, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v4, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method

.method public final declared-synchronized g()Ljava/util/LinkedHashMap;
    .locals 15

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, La/X0;->l:Z

    if-nez v0, :cond_16

    iget-object v0, p0, La/X0;->g:La/T0;

    if-eqz v0, :cond_15

    iget-object v0, p0, La/X0;->h:Ljava/util/ArrayList;

    if-eqz v0, :cond_15

    iget-object v0, p0, La/X0;->i:La/m;

    iget-object v1, v0, La/m;->f:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->clear()V

    iget-object v0, v0, La/m;->j:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iget-object v1, p0, La/X0;->g:La/T0;

    iget-boolean v1, v1, La/T0;->c:Z

    const/4 v2, 0x0

    if-nez v1, :cond_1

    iget-object v1, p0, La/X0;->h:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    :goto_0
    if-lt v2, v3, :cond_0

    goto/16 :goto_9

    :cond_0
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v2, v2, 0x1

    check-cast v4, La/V0;

    invoke-virtual {p0, v4, v0}, La/X0;->l(La/V0;Ljava/util/HashMap;)V

    goto :goto_0

    :catchall_0
    move-exception v0

    goto/16 :goto_e

    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iget-object v5, p0, La/X0;->h:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    move v7, v2

    :goto_1
    const/16 v8, 0x2bb

    const/16 v9, 0x2b2

    if-lt v7, v6, :cond_d

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v5

    move v6, v2

    :goto_2
    if-lt v6, v5, :cond_c

    move v5, v2

    :goto_3
    const/4 v6, 0x2

    const/4 v7, 0x3

    if-lt v5, v7, :cond_2

    goto :goto_6

    :cond_2
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v0, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v12

    move v13, v2

    :goto_4
    if-lt v13, v12, :cond_b

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v12

    move v13, v2

    :goto_5
    if-lt v13, v12, :cond_a

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    if-ne v10, v12, :cond_8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    if-ne v11, v10, :cond_8

    :goto_6
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v1

    move v3, v2

    :goto_7
    if-lt v3, v1, :cond_3

    goto :goto_9

    :cond_3
    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v3, v3, 0x1

    check-cast v5, La/V0;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/32 v8, 0x59682f00

    :try_start_1
    invoke-virtual {p0, v5, v8, v9}, La/X0;->m(La/V0;J)[I

    move-result-object v8

    move v9, v2

    :goto_8
    array-length v10, v8

    if-lt v9, v10, :cond_4

    goto :goto_7

    :cond_4
    iget v10, v5, La/V0;->a:I

    add-int/2addr v10, v9

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aget v11, v8, v9

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v0, v10, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch La/c1; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/EOFException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/lit8 v9, v9, 0x1

    goto :goto_8

    :catch_0
    move-exception v8

    goto :goto_a

    :catch_1
    :try_start_2
    iget-object v1, p0, La/X0;->i:La/m;

    invoke-virtual {v1, v5}, La/m;->o(La/V0;)V

    const/4 v1, 0x1

    iput-boolean v1, p0, La/X0;->l:Z

    invoke-virtual {p0}, La/X0;->close()V

    :goto_9
    iget-object v1, p0, La/X0;->c:La/I0;

    invoke-virtual {v1}, La/I0;->getAsBoolean()Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, p0, La/X0;->i:La/m;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v0, v2, v3}, La/m;->b(Ljava/util/HashMap;J)V

    iget-object v1, p0, La/X0;->g:La/T0;

    iget-object v2, p0, La/X0;->f:La/R0;

    iget v3, v2, La/R0;->a:I

    iget v2, v2, La/R0;->b:I

    invoke-virtual {v1, v0, v3, v2}, La/T0;->a(Ljava/util/HashMap;II)Ljava/util/LinkedHashMap;

    move-result-object v0

    iget-object v1, p0, La/X0;->i:La/m;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v0, v2, v3}, La/m;->i(Ljava/util/LinkedHashMap;J)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_5
    :try_start_3
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Cancelled"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_a
    iget v9, v8, La/c1;->a:I

    if-eq v9, v6, :cond_7

    if-eq v9, v7, :cond_7

    const/4 v10, 0x6

    if-ne v9, v10, :cond_6

    goto :goto_b

    :cond_6
    throw v8

    :cond_7
    :goto_b
    iget-object v8, p0, La/X0;->i:La/m;

    invoke-virtual {v8, v5}, La/m;->o(La/V0;)V

    goto :goto_7

    :cond_8
    if-eq v5, v6, :cond_9

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_3

    :cond_9
    new-instance v0, La/S0;

    const-string v1, "Unstable GRID/LOAD"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_a
    invoke-virtual {v1, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    add-int/lit8 v13, v13, 0x1

    check-cast v14, La/V0;

    invoke-virtual {p0, v14, v0}, La/X0;->l(La/V0;Ljava/util/HashMap;)V

    goto/16 :goto_5

    :cond_b
    invoke-virtual {v3, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    add-int/lit8 v13, v13, 0x1

    check-cast v14, La/V0;

    invoke-virtual {p0, v14, v0}, La/X0;->l(La/V0;Ljava/util/HashMap;)V

    goto/16 :goto_4

    :cond_c
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, La/V0;

    invoke-virtual {p0, v7, v0}, La/X0;->l(La/V0;Ljava/util/HashMap;)V

    goto/16 :goto_2

    :cond_d
    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v7, v7, 0x1

    check-cast v10, La/V0;

    invoke-static {v10, v9}, La/X0;->b(La/V0;I)Z

    move-result v9

    if-nez v9, :cond_14

    invoke-static {v10, v8}, La/X0;->b(La/V0;I)Z

    move-result v8

    if-eqz v8, :cond_e

    goto :goto_d

    :cond_e
    const/16 v8, 0x271

    invoke-static {v10, v8}, La/X0;->b(La/V0;I)Z

    move-result v8

    if-nez v8, :cond_13

    const/16 v8, 0x283

    invoke-static {v10, v8}, La/X0;->b(La/V0;I)Z

    move-result v8

    if-eqz v8, :cond_f

    goto :goto_c

    :cond_f
    iget v8, v10, La/V0;->a:I

    const/16 v9, 0x2a0

    const/4 v11, 0x4

    if-ne v8, v9, :cond_10

    iget v9, v10, La/V0;->b:I

    if-le v9, v11, :cond_11

    :cond_10
    const/16 v9, 0x2d7

    if-ne v8, v9, :cond_12

    iget v8, v10, La/V0;->b:I

    if-gt v8, v11, :cond_12

    :cond_11
    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :cond_12
    invoke-virtual {p0, v10, v0}, La/X0;->l(La/V0;Ljava/util/HashMap;)V

    goto/16 :goto_1

    :cond_13
    :goto_c
    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :cond_14
    :goto_d
    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :cond_15
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0421\u043f\u043e\u0447\u0430\u0442\u043a\u0443 \u0432\u0438\u0437\u043d\u0430\u0447 \u043f\u0440\u043e\u0444\u0456\u043b\u044c"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_16
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Discard incomplete PV stream"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_e
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method

.method public final declared-synchronized h([Ljava/lang/String;La/i;La/a0;J)V
    .locals 9

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, La/X0;->i:La/m;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, p2, v1, v2}, La/m;->k(La/i;J)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-lt v3, v1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, La/V0;

    invoke-static {p4, p5}, La/X0;->d(J)Z

    move-result v5

    if-nez v5, :cond_e

    :goto_1
    iget-object v0, p0, La/X0;->c:La/I0;

    invoke-virtual {v0}, La/I0;->getAsBoolean()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p3}, La/a0;->run()V

    goto :goto_2

    :catchall_0
    move-exception p1

    goto/16 :goto_b

    :cond_1
    :goto_2
    invoke-static {p4, p5}, La/X0;->d(J)Z

    move-result p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p3, :cond_2

    monitor-exit p0

    return-void

    :cond_2
    :try_start_1
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, La/X0;->i:La/m;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v1, p1, p2, v3, v4}, La/m;->l([Ljava/lang/String;La/i;J)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    move v3, v2

    :goto_3
    if-lt v3, v1, :cond_b

    invoke-virtual {p3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez p1, :cond_6

    :try_start_2
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p1

    move v1, v2

    :cond_3
    if-lt v1, p1, :cond_4

    goto :goto_4

    :cond_4
    invoke-virtual {p3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v1, v1, 0x1

    check-cast v3, La/V0;

    invoke-static {p4, p5}, La/X0;->d(J)Z

    move-result v4

    if-nez v4, :cond_5

    goto :goto_4

    :cond_5
    invoke-virtual {p0, v3, p2}, La/X0;->k(La/V0;La/i;)V

    iget v3, v3, La/V0;->a:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-wide/16 v4, 0x0

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {p2, v3, v4}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    cmp-long v3, v3, v5

    if-lez v3, :cond_3

    :goto_4
    :try_start_3
    iget-object p1, p0, La/X0;->i:La/m;

    invoke-virtual {p1}, La/m;->f()V

    goto :goto_5

    :catchall_1
    move-exception p1

    iget-object p2, p0, La/X0;->i:La/m;

    invoke-virtual {p2}, La/m;->f()V

    throw p1

    :cond_6
    :goto_5
    move p1, v2

    :goto_6
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p3

    if-ge p1, p3, :cond_8

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, La/V0;

    iget p3, p3, La/V0;->a:I

    iget v1, p0, La/X0;->m:I

    if-lt p3, v1, :cond_7

    goto :goto_7

    :cond_7
    add-int/lit8 p1, p1, 0x1

    goto :goto_6

    :cond_8
    :goto_7
    move p3, v2

    :goto_8
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt p3, v1, :cond_9

    iput v2, p0, La/X0;->m:I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-void

    :cond_9
    add-int v1, p1, p3

    :try_start_4
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    rem-int/2addr v1, v3

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/V0;

    invoke-static {p4, p5}, La/X0;->d(J)Z

    move-result v3

    if-nez v3, :cond_a

    iget p1, v1, La/V0;->a:I

    iput p1, p0, La/X0;->m:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit p0

    return-void

    :cond_a
    :try_start_5
    invoke-virtual {p0, v1, p2}, La/X0;->k(La/V0;La/i;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_8

    :cond_b
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, La/V0;

    iget-object v5, p0, La/X0;->i:La/m;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move v6, v2

    :goto_9
    iget v7, v4, La/V0;->b:I

    if-lt v6, v7, :cond_c

    move-object v5, v0

    goto :goto_a

    :cond_c
    iget-object v7, v5, La/m;->k:Ljava/util/TreeSet;

    iget v8, v4, La/V0;->a:I

    add-int/2addr v8, v6

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/TreeSet;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_d

    move-object v5, p3

    :goto_a
    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_3

    :cond_d
    add-int/lit8 v6, v6, 0x1

    goto :goto_9

    :cond_e
    invoke-virtual {p0, v4, p2}, La/X0;->k(La/V0;La/i;)V

    goto/16 :goto_0

    :goto_b
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p1
.end method

.method public final declared-synchronized i(La/i;)Ljava/lang/Double;
    .locals 10

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, La/X0;->j:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    monitor-exit p0

    return-object v1

    :cond_0
    :try_start_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-object v0, p0, La/X0;->j:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_6

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iget-object v4, p0, La/X0;->j:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v5, :cond_3

    :try_start_2
    iget-object p1, p0, La/X0;->g:La/T0;

    iget-object v2, p0, La/X0;->f:La/R0;

    iget v2, v2, La/R0;->a:I

    iget-object p1, p1, La/T0;->d:Ljava/util/LinkedHashMap;

    const-string v3, "pv"

    invoke-virtual {p1, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, La/Q0;

    const/4 v3, 0x4

    invoke-virtual {p1, v0, v2, v3}, La/Q0;->b(Ljava/util/HashMap;II)Ljava/lang/Double;

    move-result-object p1
    :try_end_2
    .catch La/S0; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p1, :cond_2

    :try_start_3
    iget-object v1, p0, La/X0;->i:La/m;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v0, v2, v3}, La/m;->b(Ljava/util/HashMap;J)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_5

    :cond_2
    :goto_1
    monitor-exit p0

    return-object p1

    :catch_0
    monitor-exit p0

    return-object v1

    :cond_3
    :try_start_4
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, La/V0;

    iput-object v5, p0, La/X0;->k:La/V0;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    const-wide/32 v6, 0x59682f00

    :try_start_5
    invoke-virtual {p0, v5, v6, v7}, La/X0;->m(La/V0;J)[I

    move-result-object v6

    const/4 v7, 0x0

    :goto_2
    array-length v8, v6
    :try_end_5
    .catch La/c1; {:try_start_5 .. :try_end_5} :catch_2
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    if-lt v7, v8, :cond_4

    :try_start_6
    iput-object v1, p0, La/X0;->k:La/V0;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_0

    :cond_4
    :try_start_7
    aget v8, v6, v7

    const v9, 0xffff

    if-ne v8, v9, :cond_5

    iget-object v0, p0, La/X0;->i:La/m;

    invoke-virtual {v0, v5}, La/m;->o(La/V0;)V
    :try_end_7
    .catch La/c1; {:try_start_7 .. :try_end_7} :catch_2
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_1
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :try_start_8
    iput-object v1, p0, La/X0;->k:La/V0;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    monitor-exit p0

    return-object v1

    :catchall_1
    move-exception p1

    goto :goto_4

    :catch_1
    move-exception v0

    goto :goto_3

    :cond_5
    :try_start_9
    iget v8, v5, La/V0;->a:I

    add-int/2addr v8, v7

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aget v9, v6, v7

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v0, v8, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_9
    .catch La/c1; {:try_start_9 .. :try_end_9} :catch_2
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_1
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :goto_3
    :try_start_a
    invoke-static {p1, v5, v2, v3}, La/m;->c(La/i;La/V0;J)V

    throw v0

    :catch_2
    invoke-static {p1, v5, v2, v3}, La/m;->c(La/i;La/V0;J)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    :try_start_b
    iput-object v1, p0, La/X0;->k:La/V0;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    monitor-exit p0

    return-object v1

    :goto_4
    :try_start_c
    iput-object v1, p0, La/X0;->k:La/V0;

    throw p1

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La/V0;

    iget v4, v4, La/V0;->a:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-wide/16 v5, 0x0

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {p1, v4, v5}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    cmp-long v4, v4, v2

    if-lez v4, :cond_1

    monitor-exit p0

    return-object v1

    :goto_5
    :try_start_d
    monitor-exit p0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    throw p1
.end method

.method public final declared-synchronized j(La/h;La/i;)Z
    .locals 7

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, La/X0;->i:La/m;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, p1, p2, v1, v2}, La/m;->m(La/h;La/i;J)La/V0;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    monitor-exit p0

    const/4 p1, 0x0

    return p1

    :cond_0
    :try_start_1
    iput-object v0, p0, La/X0;->k:La/V0;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v1, 0x0

    :try_start_2
    iget-object v2, p0, La/X0;->i:La/m;

    iget v3, v0, La/V0;->a:I

    const-wide/32 v4, 0x59682f00

    invoke-virtual {p0, v0, v4, v5}, La/X0;->m(La/V0;J)[I

    move-result-object v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v2, v3, v4, v5, v6}, La/m;->a(I[IJ)V

    invoke-virtual {p1, v0}, La/h;->a(La/V0;)V
    :try_end_2
    .catch La/c1; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :goto_0
    :try_start_3
    iput-object v1, p0, La/X0;->k:La/V0;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p1

    goto :goto_5

    :catchall_1
    move-exception p1

    goto :goto_4

    :catch_0
    move-exception v2

    goto :goto_1

    :catch_1
    move-exception p2

    goto :goto_2

    :goto_1
    :try_start_4
    invoke-virtual {p1, v0}, La/h;->a(La/V0;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {p2, v0, v3, v4}, La/m;->c(La/i;La/V0;J)V

    throw v2

    :goto_2
    iget p2, p2, La/c1;->a:I

    const/4 v2, 0x2

    if-eq p2, v2, :cond_1

    const/4 v3, 0x3

    if-ne p2, v3, :cond_2

    :cond_1
    iget p2, v0, La/V0;->b:I

    if-ge p2, v2, :cond_3

    :cond_2
    invoke-virtual {p1, v0}, La/h;->a(La/V0;)V

    goto :goto_0

    :cond_3
    div-int/2addr p2, v2

    iget-object p1, p1, La/h;->d:Ljava/lang/Object;

    check-cast p1, Ljava/util/HashMap;

    iget v2, v0, La/V0;->a:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p1, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/2addr v2, p2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v0, v0, La/V0;->b:I

    sub-int/2addr v0, p2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, v2, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_0

    :goto_3
    monitor-exit p0

    const/4 p1, 0x1

    return p1

    :goto_4
    :try_start_5
    iput-object v1, p0, La/X0;->k:La/V0;

    throw p1

    :goto_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p1
.end method

.method public final k(La/V0;La/i;)V
    .locals 6

    iput-object p1, p0, La/X0;->k:La/V0;

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, La/X0;->i:La/m;

    iget v2, p1, La/V0;->a:I

    const-wide/32 v3, 0x59682f00

    invoke-virtual {p0, p1, v3, v4}, La/X0;->m(La/V0;J)[I

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v1, v2, v3, v4, v5}, La/m;->a(I[IJ)V

    if-eqz p2, :cond_0

    invoke-virtual {p2, p1}, La/i;->a(La/V0;)V
    :try_end_0
    .catch La/c1; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception v1

    goto :goto_1

    :cond_0
    :goto_0
    iput-object v0, p0, La/X0;->k:La/V0;

    return-void

    :goto_1
    :try_start_1
    iget-object v2, p0, La/X0;->i:La/m;

    invoke-virtual {v2, p1}, La/m;->o(La/V0;)V

    iget-object v2, p0, La/X0;->c:La/I0;

    invoke-virtual {v2}, La/I0;->getAsBoolean()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {p2, p1, v2, v3}, La/m;->c(La/i;La/V0;J)V

    :cond_1
    throw v1

    :catch_1
    iget-object v1, p0, La/X0;->i:La/m;

    invoke-virtual {v1, p1}, La/m;->o(La/V0;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {p2, p1, v1, v2}, La/m;->c(La/i;La/V0;J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iput-object v0, p0, La/X0;->k:La/V0;

    return-void

    :goto_2
    iput-object v0, p0, La/X0;->k:La/V0;

    throw p1
.end method

.method public final l(La/V0;Ljava/util/HashMap;)V
    .locals 4

    const-wide v0, 0x165a0bc00L

    invoke-virtual {p0, p1, v0, v1}, La/X0;->m(La/V0;J)[I

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    array-length v2, v0

    if-lt v1, v2, :cond_0

    return-void

    :cond_0
    iget v2, p1, La/V0;->a:I

    add-int/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aget v3, v0, v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p2, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public final m(La/V0;J)[I
    .locals 32

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    iget v2, v1, La/X0;->d:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    iput v2, v1, La/X0;->d:I

    iget-object v4, v1, La/X0;->a:La/a;

    iget-boolean v5, v4, La/a;->c:Z

    const v6, 0xffff

    if-eqz v5, :cond_0

    move v8, v6

    goto :goto_0

    :cond_0
    const/16 v8, 0xff

    :goto_0
    and-int v12, v2, v8

    iget v9, v4, La/a;->f:I

    iget-wide v10, v4, La/a;->d:J

    const/4 v13, 0x7

    const/16 v16, 0x10

    const/16 v15, 0x1a

    const/16 v17, 0x2

    const/16 v18, 0x1b

    const/16 v19, 0x0

    const/16 v20, 0x1e

    const/16 v21, 0x1c

    const/16 v22, 0xb

    const/16 v23, 0x4

    const/16 v24, 0xa

    const/16 v2, 0xc

    const/16 v25, 0x8

    const/16 v8, 0xf7

    const/16 v26, 0x5

    const/16 v27, 0x3

    const/4 v14, 0x6

    if-eqz v5, :cond_2

    if-lt v9, v3, :cond_1

    if-gt v9, v8, :cond_1

    new-array v5, v2, [B

    ushr-int/lit8 v6, v12, 0x8

    int-to-byte v6, v6

    aput-byte v6, v5, v19

    int-to-byte v6, v12

    aput-byte v6, v5, v3

    aput-byte v14, v5, v26

    int-to-byte v3, v9

    aput-byte v3, v5, v14

    aput-byte v27, v5, v13

    iget v3, v0, La/V0;->a:I

    ushr-int/lit8 v6, v3, 0x8

    int-to-byte v6, v6

    aput-byte v6, v5, v25

    const/16 v6, 0x9

    int-to-byte v3, v3

    aput-byte v3, v5, v6

    iget v3, v0, La/V0;->b:I

    ushr-int/lit8 v6, v3, 0x8

    int-to-byte v6, v6

    aput-byte v6, v5, v24

    int-to-byte v3, v3

    aput-byte v3, v5, v22

    :goto_1
    move v3, v13

    goto/16 :goto_2

    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Invalid unit"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget v5, v0, La/V0;->a:I

    const-wide/16 v28, 0x1

    cmp-long v28, v10, v28

    if-ltz v28, :cond_10

    const-wide v28, 0xffffffffL

    cmp-long v28, v10, v28

    if-gtz v28, :cond_10

    if-lt v9, v3, :cond_10

    if-gt v9, v8, :cond_10

    if-ltz v5, :cond_10

    if-gt v5, v6, :cond_10

    iget v6, v0, La/V0;->b:I

    if-lt v6, v3, :cond_10

    const/16 v8, 0x7d

    if-gt v6, v8, :cond_10

    add-int v8, v5, v6

    move/from16 v28, v3

    const/high16 v3, 0x10000

    if-gt v8, v3, :cond_10

    const/16 v3, 0x24

    new-array v3, v3, [B

    const/16 v8, -0x5b

    aput-byte v8, v3, v19

    const/16 v8, 0x17

    aput-byte v8, v3, v28

    aput-byte v16, v3, v27

    const/16 v8, 0x45

    aput-byte v8, v3, v23

    int-to-byte v8, v12

    aput-byte v8, v3, v26

    invoke-static {v13, v10, v11, v3}, La/o;->n(IJ[B)V

    aput-byte v17, v3, v22

    int-to-byte v8, v9

    aput-byte v8, v3, v15

    aput-byte v27, v3, v18

    ushr-int/lit8 v8, v5, 0x8

    int-to-byte v8, v8

    aput-byte v8, v3, v21

    const/16 v8, 0x1d

    int-to-byte v5, v5

    aput-byte v5, v3, v8

    ushr-int/lit8 v5, v6, 0x8

    int-to-byte v5, v5

    aput-byte v5, v3, v20

    const/16 v5, 0x1f

    int-to-byte v6, v6

    aput-byte v6, v3, v5

    invoke-static {v3, v15, v14}, La/o;->f([BII)I

    move-result v5

    const/16 v6, 0x20

    int-to-byte v8, v5

    aput-byte v8, v3, v6

    ushr-int/lit8 v5, v5, 0x8

    int-to-byte v5, v5

    const/16 v6, 0x21

    aput-byte v5, v3, v6

    invoke-static {v3}, La/o;->d([B)I

    move-result v5

    int-to-byte v5, v5

    const/16 v6, 0x22

    aput-byte v5, v3, v6

    const/16 v5, 0x23

    const/16 v6, 0x15

    aput-byte v6, v3, v5

    move-object v5, v3

    goto/16 :goto_1

    :goto_2
    iget-wide v13, v1, La/X0;->e:J

    const-wide/32 v28, 0x5f5e100

    add-long v13, v13, v28

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v28

    sub-long v13, v13, v28

    iget-wide v6, v1, La/X0;->e:J

    const-wide/16 v28, 0x0

    cmp-long v6, v6, v28

    if-eqz v6, :cond_3

    cmp-long v6, v13, v28

    if-lez v6, :cond_3

    const-wide/32 v28, 0xf4240

    :try_start_0
    div-long v6, v13, v28

    rem-long v13, v13, v28

    long-to-int v13, v13

    invoke-static {v6, v7, v13}, Ljava/lang/Thread;->sleep(JI)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    new-instance v2, Ljava/io/IOException;

    const-string v3, "Cancelled"

    invoke-direct {v2, v3, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    :cond_3
    :goto_3
    invoke-virtual {v1}, La/X0;->c()V

    iget-boolean v6, v4, La/a;->c:Z

    const-string v7, "\u0417\u0430\u043f\u0438\u0442 \u043d\u0435 \u0432\u0445\u043e\u0434\u0438\u0442\u044c \u0434\u043e \u043f\u043b\u0430\u043d\u0443 \u0447\u0438\u0442\u0430\u043d\u043d\u044f"

    if-eqz v6, :cond_5

    array-length v13, v5

    if-ne v13, v2, :cond_4

    aget-byte v2, v5, v3

    const/16 v8, 0xff

    and-int/2addr v2, v8

    move/from16 v3, v27

    if-ne v2, v3, :cond_4

    move/from16 v2, v25

    invoke-static {v5, v2}, La/o;->A([BI)I

    move-result v2

    move/from16 v3, v24

    invoke-static {v5, v3}, La/o;->A([BI)I

    move-result v3

    invoke-virtual {v1, v2, v3}, La/X0;->a(II)Z

    move-result v2

    if-eqz v2, :cond_4

    move/from16 v2, v19

    invoke-static {v5, v2}, La/o;->A([BI)I

    move-result v3

    if-ne v3, v12, :cond_4

    move/from16 v3, v17

    invoke-static {v5, v3}, La/o;->A([BI)I

    move-result v13

    if-nez v13, :cond_4

    move/from16 v3, v23

    invoke-static {v5, v3}, La/o;->A([BI)I

    move-result v3

    const/4 v13, 0x6

    if-ne v3, v13, :cond_4

    aget-byte v3, v5, v13

    const/16 v8, 0xff

    and-int/2addr v3, v8

    if-ne v3, v9, :cond_4

    const/4 v13, 0x3

    goto :goto_4

    :cond_4
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5
    move/from16 v2, v19

    aget-byte v3, v5, v18

    const/16 v8, 0xff

    and-int/2addr v3, v8

    const/4 v13, 0x3

    if-ne v3, v13, :cond_f

    move/from16 v3, v21

    invoke-static {v5, v3}, La/o;->A([BI)I

    move-result v3

    move/from16 v14, v20

    invoke-static {v5, v14}, La/o;->A([BI)I

    move-result v14

    invoke-virtual {v1, v3, v14}, La/X0;->a(II)Z

    move-result v3

    if-eqz v3, :cond_f

    aget-byte v3, v5, v15

    and-int/2addr v3, v8

    if-ne v3, v9, :cond_f

    invoke-static {v5}, La/o;->m([B)J

    move-result-wide v19

    cmp-long v3, v19, v10

    if-nez v3, :cond_f

    aget-byte v3, v5, v26

    and-int/2addr v3, v8

    and-int/lit16 v14, v12, 0xff

    if-ne v3, v14, :cond_f

    const/16 v3, 0x8

    invoke-static {v5, v15, v3}, La/o;->f([BII)I

    move-result v3

    if-nez v3, :cond_f

    :goto_4
    invoke-virtual {v1}, La/X0;->c()V

    iget-object v3, v1, La/X0;->b:Ljava/net/Socket;

    invoke-virtual {v3}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {v3}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/OutputStream;->flush()V

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v13

    iput-wide v13, v1, La/X0;->e:J

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v13

    add-long v13, v13, p2

    invoke-virtual {v3}, Ljava/net/Socket;->getSoTimeout()I

    move-result v5

    if-eqz v6, :cond_6

    :try_start_1
    new-instance v2, La/b1;

    invoke-direct {v2, v3, v13, v14, v5}, La/b1;-><init>(Ljava/net/Socket;JI)V

    iget v0, v0, La/V0;->b:I

    invoke-static {v2, v12, v9, v0}, La/o;->v(La/b1;III)[I

    move-result-object v0

    invoke-virtual {v1}, La/X0;->c()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v3, v5}, Ljava/net/Socket;->setSoTimeout(I)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    return-object v0

    :catchall_0
    move-exception v0

    goto/16 :goto_9

    :cond_6
    move/from16 v6, v16

    :goto_5
    if-ge v2, v6, :cond_e

    :try_start_3
    iget-object v7, v1, La/X0;->c:La/I0;

    invoke-virtual {v7}, La/I0;->getAsBoolean()Z

    move-result v7

    if-eqz v7, :cond_e

    new-instance v7, La/b1;

    invoke-direct {v7, v3, v13, v14, v5}, La/b1;-><init>(Ljava/net/Socket;JI)V

    invoke-static {v7}, La/o;->u(Ljava/io/InputStream;)[B

    move-result-object v9

    invoke-virtual {v1}, La/X0;->c()V

    invoke-static {v9}, La/o;->m([B)J

    move-result-wide v19

    move-wide/from16 v21, v10

    iget-wide v10, v4, La/a;->d:J

    cmp-long v7, v19, v10

    if-nez v7, :cond_d

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v19

    const-wide/16 v23, 0x3e8

    div-long v19, v19, v23

    move-wide/from16 v6, v21

    const/4 v8, 0x3

    move-wide/from16 v30, v19

    move-wide/from16 v20, v13

    move-wide/from16 v13, v30

    invoke-static/range {v9 .. v14}, La/o;->e([BJIJ)[B

    move-result-object v10

    if-eqz v10, :cond_7

    invoke-virtual {v1}, La/X0;->c()V

    invoke-virtual {v3}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {v3}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v9

    invoke-virtual {v9}, Ljava/io/OutputStream;->flush()V

    :goto_6
    move/from16 v22, v15

    const/4 v0, 0x2

    goto :goto_7

    :cond_7
    invoke-static {v12, v6, v7, v9}, La/o;->p(IJ[B)Z

    move-result v10

    if-nez v10, :cond_8

    goto :goto_6

    :cond_8
    iget-wide v10, v4, La/a;->d:J

    iget v13, v4, La/a;->f:I

    iget v14, v0, La/V0;->b:I

    move/from16 v22, v15

    array-length v15, v9

    move/from16 v8, v18

    if-le v15, v8, :cond_c

    aget-byte v15, v9, v22

    move/from16 v18, v8

    const/16 v8, 0xff

    and-int/2addr v15, v8

    const/4 v8, 0x3

    if-eq v15, v8, :cond_9

    goto :goto_8

    :cond_9
    aget-byte v15, v9, v18

    and-int/lit16 v8, v15, 0xff

    mul-int/lit8 v0, v14, 0x2

    if-ne v8, v0, :cond_a

    goto :goto_8

    :cond_a
    const/4 v0, 0x2

    if-lt v8, v0, :cond_b

    const/16 v14, 0xfa

    if-gt v8, v14, :cond_b

    and-int/lit8 v14, v15, 0x1

    if-nez v14, :cond_b

    div-int/lit8 v14, v8, 0x2

    invoke-static/range {v9 .. v14}, La/o;->w([BJIII)[I

    :goto_7
    add-int/lit8 v2, v2, 0x1

    move-object/from16 v0, p1

    move-wide v10, v6

    move-wide/from16 v13, v20

    move/from16 v15, v22

    const/16 v6, 0x10

    goto/16 :goto_5

    :cond_b
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Invalid Modbus register count"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_c
    :goto_8
    invoke-static/range {v9 .. v14}, La/o;->w([BJIII)[I

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    invoke-virtual {v3, v5}, Ljava/net/Socket;->setSoTimeout(I)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    :catch_2
    return-object v0

    :cond_d
    :try_start_5
    new-instance v0, La/W0;

    const-string v2, "SN \u0432\u0456\u0434\u043f\u043e\u0432\u0456\u0434\u0456 \u043d\u0435 \u0437\u0431\u0456\u0433\u0430\u0454\u0442\u044c\u0441\u044f \u0437\u0456 SN \u043b\u043e\u0433\u0435\u0440\u0430"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_e
    new-instance v0, Ljava/io/IOException;

    const-string v2, "No matching V5 response"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :goto_9
    :try_start_6
    invoke-virtual {v3, v5}, Ljava/net/Socket;->setSoTimeout(I)V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_3

    :catch_3
    throw v0

    :cond_f
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_10
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Invalid read parameters"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
