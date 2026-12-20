.class public final La/x1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field public final a:La/y;

.field public final b:Ljava/net/Socket;

.field public final c:Ljava/util/function/BooleanSupplier;

.field public d:I

.field public e:J

.field public f:La/q1;

.field public g:La/s1;

.field public h:Ljava/util/ArrayList;

.field public i:La/J;

.field public final j:La/m;

.field public final k:La/o1;

.field public l:Ljava/util/List;

.field public m:La/v1;

.field public n:Z

.field public o:I


# direct methods
.method public constructor <init>(La/y;Ljava/net/Socket;Ljava/util/function/BooleanSupplier;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, La/m;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const-wide/high16 v1, -0x8000000000000000L

    iput-wide v1, v0, La/m;->d:J

    iput-object v0, p0, La/x1;->j:La/m;

    new-instance v0, La/o1;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v1, -0x1

    iput-wide v1, v0, La/o1;->a:J

    iput-object v0, p0, La/x1;->k:La/o1;

    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iput-object v0, p0, La/x1;->l:Ljava/util/List;

    iput-object p1, p0, La/x1;->a:La/y;

    iput-object p2, p0, La/x1;->b:Ljava/net/Socket;

    iput-object p3, p0, La/x1;->c:Ljava/util/function/BooleanSupplier;

    return-void
.end method

.method public static b(La/v1;I)Z
    .locals 1

    iget v0, p0, La/v1;->a:I

    if-gt v0, p1, :cond_0

    iget p0, p0, La/v1;->b:I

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

    const-wide/32 v0, 0x743aa380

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

    iget-object v0, p0, La/x1;->g:La/s1;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    if-nez p1, :cond_2

    const/16 p1, 0x17

    if-ne p2, p1, :cond_2

    return v2

    :cond_0
    iget-object v0, p0, La/x1;->h:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    move v4, v1

    :cond_1
    if-lt v4, v3, :cond_3

    iget-object v0, p0, La/x1;->m:La/v1;

    if-eqz v0, :cond_2

    iget v3, v0, La/v1;->a:I

    if-ne v3, p1, :cond_2

    iget p1, v0, La/v1;->b:I

    if-ne p1, p2, :cond_2

    return v2

    :cond_2
    return v1

    :cond_3
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, La/v1;

    iget v6, v5, La/v1;->a:I

    if-ne v6, p1, :cond_1

    iget v5, v5, La/v1;->b:I

    if-ne v5, p2, :cond_1

    return v2
.end method

.method public final c()V
    .locals 4

    iget-boolean v0, p0, La/x1;->n:Z

    if-nez v0, :cond_1

    iget-object v0, p0, La/x1;->c:Ljava/util/function/BooleanSupplier;

    invoke-interface {v0}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, La/x1;->b:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->isClosed()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/net/Socket;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ljava/net/Socket;->getPort()I

    move-result v1

    iget-object v2, p0, La/x1;->a:La/y;

    iget v3, v2, La/y;->e:I

    if-ne v1, v3, :cond_0

    invoke-virtual {v0}, Ljava/net/Socket;->getInetAddress()Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v0

    iget-object v1, v2, La/y;->a:Ljava/lang/String;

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
    iget-object v0, p0, La/x1;->b:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public final declared-synchronized e()La/q1;
    .locals 15

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, La/x1;->g:La/s1;

    if-nez v0, :cond_7

    new-instance v0, La/v1;

    const/16 v1, 0x17

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, La/v1;-><init>(II)V

    const-wide v3, 0x165a0bc00L

    invoke-virtual {p0, v0, v3, v4}, La/x1;->m(La/v1;J)[I

    move-result-object v0

    iget-object v1, p0, La/x1;->a:La/y;

    iget-object v1, v1, La/y;->b:Ljava/lang/String;

    invoke-static {v0, v1}, La/L;->l([ILjava/lang/String;)La/q1;

    move-result-object v1

    const-string v3, "auto"

    iget-object v4, p0, La/x1;->a:La/y;

    iget-object v4, v4, La/y;->b:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v3, v1, La/q1;->c:Ljava/lang/String;

    goto :goto_0

    :catchall_0
    move-exception v0

    goto/16 :goto_4

    :cond_0
    iget-object v3, p0, La/x1;->a:La/y;

    iget-object v3, v3, La/y;->b:Ljava/lang/String;

    :goto_0
    if-eqz v3, :cond_6

    invoke-static {v3}, La/L;->h(Ljava/lang/String;)La/s1;

    move-result-object v3

    iget v4, v1, La/q1;->a:I

    iget-boolean v5, v3, La/s1;->a:Z

    const/4 v6, 0x1

    if-eqz v5, :cond_1

    const/4 v5, 0x3

    goto :goto_1

    :cond_1
    move v5, v6

    :goto_1
    if-ne v4, v5, :cond_5

    iput-object v3, p0, La/x1;->g:La/s1;

    iput-object v1, p0, La/x1;->f:La/q1;

    iget v5, v1, La/q1;->b:I

    invoke-virtual {v3, v4, v5}, La/s1;->c(II)Ljava/util/ArrayList;

    move-result-object v4

    iput-object v4, p0, La/x1;->h:Ljava/util/ArrayList;

    iget v4, v1, La/q1;->b:I

    const/4 v5, 0x4

    if-nez v4, :cond_2

    iget v4, v1, La/q1;->a:I

    new-instance v7, Ljava/util/TreeSet;

    invoke-direct {v7}, Ljava/util/TreeSet;-><init>()V

    iget-object v8, v3, La/s1;->d:Ljava/util/HashMap;

    check-cast v8, Ljava/util/LinkedHashMap;

    const-string v9, "pv"

    invoke-virtual {v8, v9}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, La/p1;

    invoke-virtual {v8, v7, v4, v5}, La/p1;->a(Ljava/util/TreeSet;II)V

    invoke-static {v7, v6}, La/s1;->b(Ljava/util/TreeSet;I)Ljava/util/ArrayList;

    move-result-object v4

    iput-object v4, p0, La/x1;->l:Ljava/util/List;

    :cond_2
    new-instance v4, La/J;

    new-instance v7, La/B;

    iget-object v3, v3, La/s1;->b:Ljava/lang/Object;

    move-object v8, v3

    check-cast v8, Ljava/lang/String;

    iget v9, v1, La/q1;->a:I

    iget v3, v1, La/q1;->b:I

    if-nez v3, :cond_3

    move v10, v5

    goto :goto_2

    :cond_3
    move v10, v3

    :goto_2
    invoke-static {v0}, La/M;->a([I)Ljava/lang/String;

    move-result-object v11

    iget-object v12, v1, La/q1;->d:Ljava/lang/String;

    invoke-static {v0}, La/L;->H([I)Z

    move-result v13

    iget v1, v1, La/q1;->b:I

    if-lez v1, :cond_4

    move v14, v6

    goto :goto_3

    :cond_4
    move v14, v2

    :goto_3
    invoke-direct/range {v7 .. v14}, La/B;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;ZZ)V

    invoke-direct {v4, v7}, La/J;-><init>(La/B;)V

    iput-object v4, p0, La/x1;->i:La/J;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v4, v2, v0, v5, v6}, La/J;->a(I[IJ)V

    iget-object v0, p0, La/x1;->f:La/q1;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_5
    :try_start_1
    new-instance v0, La/t1;

    const-string v1, "\u0424\u0430\u0437\u043d\u0456\u0441\u0442\u044c \u043d\u0435 \u0432\u0456\u0434\u043f\u043e\u0432\u0456\u0434\u0430\u0454 \u043f\u0440\u043e\u0444\u0456\u043b\u044e"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6
    new-instance v0, La/t1;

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

    iget-object v0, p0, La/x1;->i:La/J;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    iget-object v5, v0, La/J;->a:La/B;

    iget-object v6, v5, La/B;->d:Ljava/util/Map;

    invoke-interface {v6}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_0
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_3

    iget-object v5, v5, La/B;->d:Ljava/util/Map;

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

    check-cast v5, La/D;

    iget-object v6, v5, La/D;->b:Ljava/lang/String;

    invoke-interface {v4, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    invoke-virtual {v0, v5, v3, v1, v2}, La/J;->n(La/D;Ljava/util/HashMap;J)La/K;

    move-result-object v6

    if-eqz v6, :cond_1

    iget-object v8, v6, La/K;->a:Ljava/lang/Object;

    iget-object v5, v5, La/D;->b:Ljava/lang/String;

    invoke-virtual {v3, v5, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_3
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, La/D;

    iget-object v8, v7, La/D;->a:Ljava/util/Map;

    const-string v9, "enabled_lookup"

    invoke-interface {v8, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_0

    iget-object v8, v7, La/D;->a:Ljava/util/Map;

    const-string v9, "validation"

    invoke-interface {v8, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_0

    invoke-virtual {v0, v7, v3, v1, v2}, La/J;->n(La/D;Ljava/util/HashMap;J)La/K;

    move-result-object v8

    if-eqz v8, :cond_0

    iget-object v9, v8, La/K;->a:Ljava/lang/Object;

    iget-object v7, v7, La/D;->b:Ljava/lang/String;

    invoke-virtual {v3, v7, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v4, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method

.method public final declared-synchronized g()Ljava/util/LinkedHashMap;
    .locals 17

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-boolean v0, v1, La/x1;->n:Z

    if-nez v0, :cond_17

    iget-object v0, v1, La/x1;->g:La/s1;

    if-eqz v0, :cond_16

    iget-object v0, v1, La/x1;->h:Ljava/util/ArrayList;

    if-eqz v0, :cond_16

    iget-object v0, v1, La/x1;->i:La/J;

    iget-object v2, v0, La/J;->f:Ljava/util/HashSet;

    invoke-virtual {v2}, Ljava/util/HashSet;->clear()V

    iget-object v0, v0, La/J;->j:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    iget-object v0, v1, La/x1;->j:La/m;

    iget-boolean v2, v0, La/m;->e:Z

    if-eqz v2, :cond_0

    invoke-virtual {v0}, La/m;->b()V

    :cond_0
    const/4 v2, 0x1

    iput-boolean v2, v0, La/m;->e:Z

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iget-object v0, v1, La/x1;->g:La/s1;

    iget-boolean v0, v0, La/s1;->a:Z

    const/4 v4, 0x0

    if-nez v0, :cond_2

    iget-object v0, v1, La/x1;->h:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    :goto_0
    if-lt v4, v2, :cond_1

    goto/16 :goto_a

    :cond_1
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, La/v1;

    invoke-virtual {v1, v5, v3}, La/x1;->l(La/v1;Ljava/util/HashMap;)V

    goto :goto_0

    :catchall_0
    move-exception v0

    goto/16 :goto_10

    :cond_2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    iget-object v7, v1, La/x1;->h:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v8

    move v9, v4

    :goto_1
    const/16 v10, 0x2bb

    const/16 v11, 0x2b2

    if-lt v9, v8, :cond_e

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v7

    move v8, v4

    :goto_2
    if-lt v8, v7, :cond_d

    move v7, v4

    :goto_3
    const/4 v8, 0x2

    const/4 v9, 0x3

    if-lt v7, v9, :cond_3

    goto :goto_6

    :cond_3
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v3, v12}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v3, v13}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v14

    move v15, v4

    :goto_4
    if-lt v15, v14, :cond_c

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v14

    move v15, v4

    :goto_5
    if-lt v15, v14, :cond_b

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v3, v14}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    if-ne v12, v14, :cond_9

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v3, v12}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    if-ne v13, v12, :cond_9

    :goto_6
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v5

    move v0, v4

    :goto_7
    if-lt v0, v5, :cond_4

    goto :goto_a

    :cond_4
    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v10, v0, 0x1

    check-cast v7, La/v1;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/32 v11, 0x59682f00

    :try_start_1
    invoke-virtual {v1, v7, v11, v12}, La/x1;->m(La/v1;J)[I

    move-result-object v0

    move v11, v4

    :goto_8
    array-length v12, v0

    if-lt v11, v12, :cond_5

    :goto_9
    move v0, v10

    goto :goto_7

    :cond_5
    iget v12, v7, La/v1;->a:I

    add-int/2addr v12, v11

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    aget v13, v0, v11

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v3, v12, v13}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch La/M1; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/EOFException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/lit8 v11, v11, 0x1

    goto :goto_8

    :catch_0
    move-exception v0

    goto :goto_b

    :catch_1
    :try_start_2
    iget-object v0, v1, La/x1;->i:La/J;

    invoke-virtual {v0, v7}, La/J;->p(La/v1;)V

    iput-boolean v2, v1, La/x1;->n:Z

    invoke-virtual {v1}, La/x1;->close()V

    :goto_a
    iget-object v0, v1, La/x1;->c:Ljava/util/function/BooleanSupplier;

    invoke-interface {v0}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, v1, La/x1;->i:La/J;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v0, v3, v4, v5}, La/J;->b(Ljava/util/HashMap;J)V

    iget-object v0, v1, La/x1;->g:La/s1;

    iget-object v2, v1, La/x1;->f:La/q1;

    iget v4, v2, La/q1;->a:I

    iget v2, v2, La/q1;->b:I

    invoke-virtual {v0, v3, v4, v2}, La/s1;->a(Ljava/util/HashMap;II)Ljava/util/LinkedHashMap;

    move-result-object v0

    iget-object v2, v1, La/x1;->i:La/J;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v0, v3, v4}, La/J;->i(Ljava/util/LinkedHashMap;J)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_6
    :try_start_3
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Cancelled"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_b
    iget v11, v0, La/M1;->a:I

    if-eq v11, v8, :cond_8

    if-eq v11, v9, :cond_8

    const/4 v12, 0x6

    if-ne v11, v12, :cond_7

    goto :goto_c

    :cond_7
    throw v0

    :cond_8
    :goto_c
    iget-object v0, v1, La/x1;->i:La/J;

    invoke-virtual {v0, v7}, La/J;->p(La/v1;)V

    goto :goto_9

    :cond_9
    if-eq v7, v8, :cond_a

    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_3

    :cond_a
    new-instance v0, La/r1;

    const-string v2, "Unstable GRID/LOAD"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_b
    invoke-virtual {v0, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v16

    add-int/lit8 v15, v15, 0x1

    move-object/from16 v2, v16

    check-cast v2, La/v1;

    invoke-virtual {v1, v2, v3}, La/x1;->l(La/v1;Ljava/util/HashMap;)V

    const/4 v2, 0x1

    goto/16 :goto_5

    :cond_c
    invoke-virtual {v5, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v15, v15, 0x1

    check-cast v2, La/v1;

    invoke-virtual {v1, v2, v3}, La/x1;->l(La/v1;Ljava/util/HashMap;)V

    const/4 v2, 0x1

    goto/16 :goto_4

    :cond_d
    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v8, v8, 0x1

    check-cast v2, La/v1;

    invoke-virtual {v1, v2, v3}, La/x1;->l(La/v1;Ljava/util/HashMap;)V

    const/4 v2, 0x1

    goto/16 :goto_2

    :cond_e
    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v9, v9, 0x1

    check-cast v2, La/v1;

    invoke-static {v2, v11}, La/x1;->b(La/v1;I)Z

    move-result v11

    if-nez v11, :cond_15

    invoke-static {v2, v10}, La/x1;->b(La/v1;I)Z

    move-result v10

    if-eqz v10, :cond_f

    goto :goto_f

    :cond_f
    const/16 v10, 0x271

    invoke-static {v2, v10}, La/x1;->b(La/v1;I)Z

    move-result v10

    if-nez v10, :cond_14

    const/16 v10, 0x283

    invoke-static {v2, v10}, La/x1;->b(La/v1;I)Z

    move-result v10

    if-eqz v10, :cond_10

    goto :goto_e

    :cond_10
    iget v10, v2, La/v1;->a:I

    const/16 v11, 0x2a0

    const/4 v12, 0x4

    if-ne v10, v11, :cond_11

    iget v11, v2, La/v1;->b:I

    if-le v11, v12, :cond_12

    :cond_11
    const/16 v11, 0x2d7

    if-ne v10, v11, :cond_13

    iget v10, v2, La/v1;->b:I

    if-gt v10, v12, :cond_13

    :cond_12
    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_d
    const/4 v2, 0x1

    goto/16 :goto_1

    :cond_13
    invoke-virtual {v1, v2, v3}, La/x1;->l(La/v1;Ljava/util/HashMap;)V

    goto :goto_d

    :cond_14
    :goto_e
    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_15
    :goto_f
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_16
    new-instance v0, Ljava/io/IOException;

    const-string v2, "\u0421\u043f\u043e\u0447\u0430\u0442\u043a\u0443 \u0432\u0438\u0437\u043d\u0430\u0447 \u043f\u0440\u043e\u0444\u0456\u043b\u044c"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_17
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Discard incomplete PV stream"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_10
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method

.method public final declared-synchronized h([Ljava/lang/String;La/F;La/A0;J)V
    .locals 9

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, La/x1;->i:La/J;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, p2, v1, v2}, La/J;->k(La/F;J)Ljava/util/ArrayList;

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

    check-cast v4, La/v1;

    invoke-static {p4, p5}, La/x1;->d(J)Z

    move-result v5

    if-nez v5, :cond_e

    :goto_1
    iget-object v0, p0, La/x1;->c:Ljava/util/function/BooleanSupplier;

    invoke-interface {v0}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p3}, La/A0;->run()V

    goto :goto_2

    :catchall_0
    move-exception p1

    goto/16 :goto_b

    :cond_1
    :goto_2
    invoke-static {p4, p5}, La/x1;->d(J)Z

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

    iget-object v1, p0, La/x1;->i:La/J;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v1, p1, p2, v3, v4}, La/J;->l([Ljava/lang/String;La/F;J)Ljava/util/ArrayList;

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

    check-cast v3, La/v1;

    invoke-static {p4, p5}, La/x1;->d(J)Z

    move-result v4

    if-nez v4, :cond_5

    goto :goto_4

    :cond_5
    invoke-virtual {p0, v3, p2}, La/x1;->k(La/v1;La/F;)V

    iget v3, v3, La/v1;->a:I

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
    iget-object p1, p0, La/x1;->i:La/J;

    invoke-virtual {p1}, La/J;->f()V

    goto :goto_5

    :catchall_1
    move-exception p1

    iget-object p2, p0, La/x1;->i:La/J;

    invoke-virtual {p2}, La/J;->f()V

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

    check-cast p3, La/v1;

    iget p3, p3, La/v1;->a:I

    iget v1, p0, La/x1;->o:I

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

    iput v2, p0, La/x1;->o:I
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

    check-cast v1, La/v1;

    invoke-static {p4, p5}, La/x1;->d(J)Z

    move-result v3

    if-nez v3, :cond_a

    iget p1, v1, La/v1;->a:I

    iput p1, p0, La/x1;->o:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit p0

    return-void

    :cond_a
    :try_start_5
    invoke-virtual {p0, v1, p2}, La/x1;->k(La/v1;La/F;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_8

    :cond_b
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, La/v1;

    iget-object v5, p0, La/x1;->i:La/J;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move v6, v2

    :goto_9
    iget v7, v4, La/v1;->b:I

    if-lt v6, v7, :cond_c

    move-object v5, v0

    goto :goto_a

    :cond_c
    iget-object v7, v5, La/J;->k:Ljava/util/TreeSet;

    iget v8, v4, La/v1;->a:I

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
    invoke-virtual {p0, v4, p2}, La/x1;->k(La/v1;La/F;)V

    goto/16 :goto_0

    :goto_b
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p1
.end method

.method public final declared-synchronized i(La/F;)Ljava/lang/Double;
    .locals 10

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, La/x1;->l:Ljava/util/List;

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

    iget-object v0, p0, La/x1;->l:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_6

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iget-object v4, p0, La/x1;->l:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v5, :cond_3

    :try_start_2
    iget-object p1, p0, La/x1;->g:La/s1;

    iget-object v2, p0, La/x1;->f:La/q1;

    iget v2, v2, La/q1;->a:I

    iget-object p1, p1, La/s1;->d:Ljava/util/HashMap;

    check-cast p1, Ljava/util/LinkedHashMap;

    const-string v3, "pv"

    invoke-virtual {p1, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, La/p1;

    const/4 v3, 0x4

    invoke-virtual {p1, v0, v2, v3}, La/p1;->b(Ljava/util/HashMap;II)Ljava/lang/Double;

    move-result-object p1
    :try_end_2
    .catch La/r1; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p1, :cond_2

    :try_start_3
    iget-object v1, p0, La/x1;->i:La/J;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v0, v2, v3}, La/J;->b(Ljava/util/HashMap;J)V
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

    check-cast v5, La/v1;

    iput-object v5, p0, La/x1;->m:La/v1;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    const-wide/32 v6, 0x59682f00

    :try_start_5
    invoke-virtual {p0, v5, v6, v7}, La/x1;->m(La/v1;J)[I

    move-result-object v6

    const/4 v7, 0x0

    :goto_2
    array-length v8, v6
    :try_end_5
    .catch La/M1; {:try_start_5 .. :try_end_5} :catch_2
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    if-lt v7, v8, :cond_4

    :try_start_6
    iput-object v1, p0, La/x1;->m:La/v1;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_0

    :cond_4
    :try_start_7
    aget v8, v6, v7

    const v9, 0xffff

    if-ne v8, v9, :cond_5

    iget-object v0, p0, La/x1;->i:La/J;

    invoke-virtual {v0, v5}, La/J;->p(La/v1;)V
    :try_end_7
    .catch La/M1; {:try_start_7 .. :try_end_7} :catch_2
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_1
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :try_start_8
    iput-object v1, p0, La/x1;->m:La/v1;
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
    iget v8, v5, La/v1;->a:I

    add-int/2addr v8, v7

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aget v9, v6, v7

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v0, v8, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_9
    .catch La/M1; {:try_start_9 .. :try_end_9} :catch_2
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_1
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :goto_3
    :try_start_a
    invoke-static {p1, v5, v2, v3}, La/J;->c(Ljava/util/HashMap;La/v1;J)V

    throw v0

    :catch_2
    invoke-static {p1, v5, v2, v3}, La/J;->c(Ljava/util/HashMap;La/v1;J)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    :try_start_b
    iput-object v1, p0, La/x1;->m:La/v1;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    monitor-exit p0

    return-object v1

    :goto_4
    :try_start_c
    iput-object v1, p0, La/x1;->m:La/v1;

    throw p1

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La/v1;

    iget v4, v4, La/v1;->a:I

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

.method public final declared-synchronized j(La/E;Ljava/util/HashMap;)Z
    .locals 7

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, La/x1;->i:La/J;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, p1, p2, v1, v2}, La/J;->m(La/E;Ljava/util/HashMap;J)La/v1;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    monitor-exit p0

    const/4 p1, 0x0

    return p1

    :cond_0
    :try_start_1
    iput-object v0, p0, La/x1;->m:La/v1;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v1, 0x0

    :try_start_2
    iget-object v2, p0, La/x1;->i:La/J;

    iget v3, v0, La/v1;->a:I

    const-wide/32 v4, 0x59682f00

    invoke-virtual {p0, v0, v4, v5}, La/x1;->m(La/v1;J)[I

    move-result-object v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v2, v3, v4, v5, v6}, La/J;->a(I[IJ)V

    invoke-virtual {p1, v0}, La/E;->a(La/v1;)V
    :try_end_2
    .catch La/M1; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :goto_0
    :try_start_3
    iput-object v1, p0, La/x1;->m:La/v1;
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
    invoke-virtual {p1, v0}, La/E;->a(La/v1;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {p2, v0, v3, v4}, La/J;->c(Ljava/util/HashMap;La/v1;J)V

    throw v2

    :goto_2
    iget p2, p2, La/M1;->a:I

    const/4 v2, 0x2

    if-eq p2, v2, :cond_1

    const/4 v3, 0x3

    if-ne p2, v3, :cond_2

    :cond_1
    iget p2, v0, La/v1;->b:I

    if-ge p2, v2, :cond_3

    :cond_2
    invoke-virtual {p1, v0}, La/E;->a(La/v1;)V

    goto :goto_0

    :cond_3
    div-int/2addr p2, v2

    iget-object p1, p1, La/E;->d:Ljava/lang/Object;

    check-cast p1, Ljava/util/HashMap;

    iget v2, v0, La/v1;->a:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p1, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/2addr v2, p2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v0, v0, La/v1;->b:I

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
    iput-object v1, p0, La/x1;->m:La/v1;

    throw p1

    :goto_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p1
.end method

.method public final k(La/v1;La/F;)V
    .locals 6

    iput-object p1, p0, La/x1;->m:La/v1;

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, La/x1;->i:La/J;

    iget v2, p1, La/v1;->a:I

    const-wide/32 v3, 0x59682f00

    invoke-virtual {p0, p1, v3, v4}, La/x1;->m(La/v1;J)[I

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v1, v2, v3, v4, v5}, La/J;->a(I[IJ)V

    if-eqz p2, :cond_0

    invoke-virtual {p2, p1}, La/F;->a(La/v1;)V
    :try_end_0
    .catch La/M1; {:try_start_0 .. :try_end_0} :catch_1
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
    iput-object v0, p0, La/x1;->m:La/v1;

    return-void

    :goto_1
    :try_start_1
    iget-object v2, p0, La/x1;->i:La/J;

    invoke-virtual {v2, p1}, La/J;->p(La/v1;)V

    iget-object v2, p0, La/x1;->c:Ljava/util/function/BooleanSupplier;

    invoke-interface {v2}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {p2, p1, v2, v3}, La/J;->c(Ljava/util/HashMap;La/v1;J)V

    :cond_1
    throw v1

    :catch_1
    iget-object v1, p0, La/x1;->i:La/J;

    invoke-virtual {v1, p1}, La/J;->p(La/v1;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {p2, p1, v1, v2}, La/J;->c(Ljava/util/HashMap;La/v1;J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iput-object v0, p0, La/x1;->m:La/v1;

    return-void

    :goto_2
    iput-object v0, p0, La/x1;->m:La/v1;

    throw p1
.end method

.method public final l(La/v1;Ljava/util/HashMap;)V
    .locals 4

    const-wide v0, 0x165a0bc00L

    invoke-virtual {p0, p1, v0, v1}, La/x1;->m(La/v1;J)[I

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    array-length v2, v0

    if-lt v1, v2, :cond_0

    return-void

    :cond_0
    iget v2, p1, La/v1;->a:I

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

.method public final m(La/v1;J)[I
    .locals 32

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    iget v2, v1, La/x1;->d:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    iput v2, v1, La/x1;->d:I

    iget-object v4, v1, La/x1;->a:La/y;

    iget-boolean v5, v4, La/y;->c:Z

    const v6, 0xffff

    if-eqz v5, :cond_0

    move v8, v6

    goto :goto_0

    :cond_0
    const/16 v8, 0xff

    :goto_0
    and-int v12, v2, v8

    iget v9, v4, La/y;->f:I

    iget-wide v10, v4, La/y;->d:J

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

    iget v3, v0, La/v1;->a:I

    ushr-int/lit8 v6, v3, 0x8

    int-to-byte v6, v6

    aput-byte v6, v5, v25

    const/16 v6, 0x9

    int-to-byte v3, v3

    aput-byte v3, v5, v6

    iget v3, v0, La/v1;->b:I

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
    iget v5, v0, La/v1;->a:I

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

    iget v6, v0, La/v1;->b:I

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

    invoke-static {v13, v10, v11, v3}, La/L;->o(IJ[B)V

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

    invoke-static {v3, v15, v14}, La/L;->g([BII)I

    move-result v5

    const/16 v6, 0x20

    int-to-byte v8, v5

    aput-byte v8, v3, v6

    ushr-int/lit8 v5, v5, 0x8

    int-to-byte v5, v5

    const/16 v6, 0x21

    aput-byte v5, v3, v6

    invoke-static {v3}, La/L;->d([B)I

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
    iget-wide v13, v1, La/x1;->e:J

    const-wide/32 v28, 0x5f5e100

    add-long v13, v13, v28

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v28

    sub-long v13, v13, v28

    iget-wide v6, v1, La/x1;->e:J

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
    invoke-virtual {v1}, La/x1;->c()V

    iget-boolean v6, v4, La/y;->c:Z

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

    invoke-static {v5, v2}, La/L;->F([BI)I

    move-result v2

    move/from16 v3, v24

    invoke-static {v5, v3}, La/L;->F([BI)I

    move-result v3

    invoke-virtual {v1, v2, v3}, La/x1;->a(II)Z

    move-result v2

    if-eqz v2, :cond_4

    move/from16 v2, v19

    invoke-static {v5, v2}, La/L;->F([BI)I

    move-result v3

    if-ne v3, v12, :cond_4

    move/from16 v3, v17

    invoke-static {v5, v3}, La/L;->F([BI)I

    move-result v13

    if-nez v13, :cond_4

    move/from16 v3, v23

    invoke-static {v5, v3}, La/L;->F([BI)I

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

    invoke-static {v5, v3}, La/L;->F([BI)I

    move-result v3

    move/from16 v14, v20

    invoke-static {v5, v14}, La/L;->F([BI)I

    move-result v14

    invoke-virtual {v1, v3, v14}, La/x1;->a(II)Z

    move-result v3

    if-eqz v3, :cond_f

    aget-byte v3, v5, v15

    and-int/2addr v3, v8

    if-ne v3, v9, :cond_f

    invoke-static {v5}, La/L;->n([B)J

    move-result-wide v19

    cmp-long v3, v19, v10

    if-nez v3, :cond_f

    aget-byte v3, v5, v26

    and-int/2addr v3, v8

    and-int/lit16 v14, v12, 0xff

    if-ne v3, v14, :cond_f

    const/16 v3, 0x8

    invoke-static {v5, v15, v3}, La/L;->g([BII)I

    move-result v3

    if-nez v3, :cond_f

    :goto_4
    invoke-virtual {v1}, La/x1;->c()V

    iget-object v3, v1, La/x1;->b:Ljava/net/Socket;

    invoke-virtual {v3}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {v3}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/OutputStream;->flush()V

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v13

    iput-wide v13, v1, La/x1;->e:J

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v13

    add-long v13, v13, p2

    invoke-virtual {v3}, Ljava/net/Socket;->getSoTimeout()I

    move-result v5

    if-eqz v6, :cond_6

    :try_start_1
    new-instance v2, La/L1;

    invoke-direct {v2, v3, v13, v14, v5}, La/L1;-><init>(Ljava/net/Socket;JI)V

    iget v0, v0, La/v1;->b:I

    invoke-static {v2, v12, v9, v0}, La/L;->y(La/L1;III)[I

    move-result-object v0

    invoke-virtual {v1}, La/x1;->c()V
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
    iget-object v7, v1, La/x1;->c:Ljava/util/function/BooleanSupplier;

    invoke-interface {v7}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v7

    if-eqz v7, :cond_e

    new-instance v7, La/L1;

    invoke-direct {v7, v3, v13, v14, v5}, La/L1;-><init>(Ljava/net/Socket;JI)V

    invoke-static {v7}, La/L;->x(Ljava/io/InputStream;)[B

    move-result-object v9

    invoke-virtual {v1}, La/x1;->c()V

    invoke-static {v9}, La/L;->n([B)J

    move-result-wide v19

    move-wide/from16 v21, v10

    iget-wide v10, v4, La/y;->d:J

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

    invoke-static/range {v9 .. v14}, La/L;->f([BJIJ)[B

    move-result-object v10

    if-eqz v10, :cond_7

    invoke-virtual {v1}, La/x1;->c()V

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
    invoke-static {v12, v6, v7, v9}, La/L;->q(IJ[B)Z

    move-result v10

    if-nez v10, :cond_8

    goto :goto_6

    :cond_8
    iget-wide v10, v4, La/y;->d:J

    iget v13, v4, La/y;->f:I

    iget v14, v0, La/v1;->b:I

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

    invoke-static/range {v9 .. v14}, La/L;->z([BJIII)[I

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
    invoke-static/range {v9 .. v14}, La/L;->z([BJIII)[I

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
    new-instance v0, La/w1;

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
