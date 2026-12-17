.class public final synthetic La/y0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:La/H0;

.field public final synthetic b:J

.field public final synthetic c:J

.field public final synthetic d:La/a;


# direct methods
.method public synthetic constructor <init>(La/H0;JJLa/a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/y0;->a:La/H0;

    iput-wide p2, p0, La/y0;->b:J

    iput-wide p4, p0, La/y0;->c:J

    iput-object p6, p0, La/y0;->d:La/a;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 28

    move-object/from16 v1, p0

    iget-object v2, v1, La/y0;->a:La/H0;

    iget-wide v3, v1, La/y0;->b:J

    iget-wide v6, v1, La/y0;->c:J

    iget-object v8, v1, La/y0;->d:La/a;

    monitor-enter v2

    :try_start_0
    iget-wide v9, v2, La/H0;->r:J

    cmp-long v0, v3, v9

    if-nez v0, :cond_34

    invoke-virtual {v2, v6, v7, v8}, La/H0;->b(JLa/a;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_28

    :cond_0
    const/4 v14, 0x0

    iput-object v14, v2, La/H0;->q:Ljava/util/concurrent/ScheduledFuture;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    iput-wide v3, v2, La/H0;->b:J

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    invoke-virtual {v2, v6, v7, v8}, La/H0;->b(JLa/a;)Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_25

    :cond_1
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v15

    iget-boolean v0, v2, La/H0;->s:Z

    const-wide/16 v3, 0x0

    if-eqz v0, :cond_2

    iget-wide v9, v2, La/H0;->t:J

    iget-wide v11, v2, La/H0;->a:J

    sub-long v9, v15, v9

    invoke-static {v3, v4, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    div-long/2addr v9, v11

    iput-wide v9, v2, La/H0;->u:J

    :cond_2
    const/4 v11, 0x1

    const/4 v12, 0x0

    :try_start_1
    iget-object v0, v2, La/H0;->l:La/Q0;

    if-nez v0, :cond_4

    iget-object v5, v2, La/H0;->e:La/E0;

    const-string v9, "connecting"

    const-string v10, "\u041f\u0456\u0434\u043a\u043b\u044e\u0447\u0430\u044e\u0441\u044c\u2026"

    invoke-interface/range {v5 .. v10}, La/E0;->f(JLa/a;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v6, v7, v8}, La/H0;->d(JLa/a;)Ljava/util/LinkedHashMap;

    move-result-object v0

    iget-object v5, v2, La/H0;->l:La/Q0;

    if-eqz v5, :cond_33

    invoke-virtual {v2, v6, v7, v8}, La/H0;->b(JLa/a;)Z

    move-result v9

    if-nez v9, :cond_3

    goto/16 :goto_25

    :cond_3
    move/from16 v26, v11

    move-object v11, v0

    move-object v0, v5

    :goto_0
    move/from16 v5, v26

    goto :goto_1

    :catch_0
    move-exception v0

    move-wide/from16 v24, v15

    goto/16 :goto_10

    :cond_4
    iget-object v5, v0, La/Q0;->g:La/M0;

    if-nez v5, :cond_5

    invoke-virtual {v0}, La/Q0;->e()V

    :cond_5
    invoke-virtual {v0}, La/Q0;->g()Ljava/util/LinkedHashMap;

    move-result-object v5

    move/from16 v26, v11

    move-object v11, v5

    goto :goto_0

    :goto_1
    invoke-virtual {v2, v6, v7, v8}, La/H0;->b(JLa/a;)Z

    move-result v9

    if-nez v9, :cond_6

    goto/16 :goto_25

    :cond_6
    iget-object v9, v2, La/H0;->o:La/a;

    if-eq v9, v8, :cond_7

    iput-object v8, v2, La/H0;->o:La/a;

    iget-object v9, v2, La/H0;->p:La/i;

    invoke-virtual {v9}, La/i;->clear()V

    :cond_7
    iget-object v9, v2, La/H0;->p:La/i;

    invoke-virtual {v9}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v9

    new-instance v10, La/f;

    const/4 v13, 0x1

    invoke-direct {v10, v13}, La/f;-><init>(I)V

    invoke-interface {v9, v10}, Ljava/util/Collection;->removeIf(Ljava/util/function/Predicate;)Z

    iget-boolean v9, v0, La/Q0;->l:Z

    iget-object v10, v0, La/Q0;->f:La/K0;

    iget v10, v10, La/K0;->b:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    if-nez v10, :cond_8

    :try_start_2
    const-string v10, "pvPartial"

    iget-object v13, v2, La/H0;->p:La/i;

    invoke-virtual {v0, v13}, La/Q0;->i(La/i;)Ljava/lang/Double;

    move-result-object v13

    invoke-interface {v11, v10, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catch La/P0; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_3

    :catch_1
    move-exception v0

    goto :goto_2

    :catch_2
    move/from16 v17, v5

    goto :goto_4

    :goto_2
    :try_start_3
    throw v0

    :cond_8
    :goto_3
    move/from16 v17, v9

    :goto_4
    invoke-virtual {v2, v6, v7, v8}, La/H0;->b(JLa/a;)Z

    move-result v9

    if-nez v9, :cond_9

    goto/16 :goto_25

    :cond_9
    iput-wide v6, v2, La/H0;->c:J

    move v9, v5

    iget-object v5, v2, La/H0;->e:La/E0;

    move v10, v9

    iget-object v9, v0, La/Q0;->g:La/M0;

    move v13, v10

    iget-object v10, v0, La/Q0;->f:La/K0;

    move/from16 v19, v12

    move/from16 v18, v13

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    move/from16 v14, v19

    invoke-interface/range {v5 .. v13}, La/E0;->g(JLa/a;La/M0;La/K0;Ljava/util/LinkedHashMap;J)V

    iget-object v5, v2, La/H0;->e:La/E0;

    const-string v9, "connected"

    const-string v10, "\u041f\u0456\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u043e"

    invoke-interface/range {v5 .. v10}, La/E0;->f(JLa/a;Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v17, :cond_b

    monitor-enter v2
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    :try_start_4
    invoke-virtual {v2, v6, v7, v8}, La/H0;->b(JLa/a;)Z

    move-result v5

    if-eqz v5, :cond_a

    iget-object v5, v2, La/H0;->l:La/Q0;

    if-ne v5, v0, :cond_a

    invoke-virtual {v2}, La/H0;->a()V

    goto :goto_5

    :catchall_0
    move-exception v0

    goto :goto_6

    :cond_a
    :goto_5
    monitor-exit v2

    goto :goto_7

    :goto_6
    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    throw v0

    :cond_b
    :goto_7
    iget-object v5, v2, La/H0;->m:La/D0;

    if-nez v17, :cond_f

    invoke-virtual {v2, v6, v7, v8}, La/H0;->b(JLa/a;)Z

    move-result v9
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    if-eqz v9, :cond_f

    if-eqz v5, :cond_c

    :try_start_6
    iget-object v9, v5, La/D0;->a:La/a;

    if-ne v9, v8, :cond_c

    iget-object v5, v5, La/D0;->b:Ljava/lang/Object;

    check-cast v5, [Ljava/lang/String;

    :goto_8
    move-object/from16 v18, v5

    goto :goto_9

    :catch_3
    move-wide/from16 v24, v15

    goto/16 :goto_c

    :cond_c
    new-array v5, v14, [Ljava/lang/String;

    goto :goto_8

    :goto_9
    iget-object v9, v2, La/H0;->p:La/i;

    new-instance v20, La/W;
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_3
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    move-object v5, v8

    const/4 v8, 0x1

    move-wide v11, v3

    move-object v3, v2

    move-object/from16 v2, v20

    move-wide/from16 v26, v6

    move-object v7, v0

    move-object v6, v5

    move-wide/from16 v4, v26

    :try_start_7
    invoke-direct/range {v2 .. v8}, La/W;-><init>(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;I)V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_8
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_7

    move-object v2, v3

    move-object v8, v6

    move-object/from16 v17, v7

    move-wide v6, v4

    :try_start_8
    iget-boolean v0, v2, La/H0;->s:Z

    if-eqz v0, :cond_d

    iget-wide v3, v2, La/H0;->t:J

    iget-wide v11, v2, La/H0;->u:J
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_6
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    move-wide/from16 v24, v15

    :try_start_9
    iget-wide v14, v2, La/H0;->a:J

    mul-long/2addr v11, v14

    add-long/2addr v11, v3

    goto :goto_b

    :catch_4
    move-exception v0

    goto/16 :goto_10

    :catch_5
    :goto_a
    move-object/from16 v0, v17

    goto :goto_c

    :catch_6
    move-wide/from16 v24, v15

    goto :goto_a

    :cond_d
    move-wide/from16 v24, v15

    move-wide/from16 v11, v24

    :goto_b
    iget-wide v3, v2, La/H0;->a:J

    add-long v21, v11, v3

    move-object/from16 v19, v9

    invoke-virtual/range {v17 .. v22}, La/Q0;->h([Ljava/lang/String;La/i;La/W;J)V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_5
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_4

    move-object/from16 v0, v17

    goto :goto_f

    :catch_7
    move-exception v0

    move-object v2, v3

    move-object v8, v6

    move-wide/from16 v24, v15

    move-wide v6, v4

    goto :goto_10

    :catch_8
    move-object v2, v3

    move-object v8, v6

    move-object v0, v7

    move-wide/from16 v24, v15

    move-wide v6, v4

    :goto_c
    :try_start_a
    monitor-enter v2
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_4

    :try_start_b
    invoke-virtual {v2, v6, v7, v8}, La/H0;->b(JLa/a;)Z

    move-result v3

    if-eqz v3, :cond_e

    invoke-virtual {v2}, La/H0;->a()V

    goto :goto_d

    :catchall_1
    move-exception v0

    goto :goto_e

    :cond_e
    :goto_d
    monitor-exit v2

    goto :goto_f

    :goto_e
    monitor-exit v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    :try_start_c
    throw v0

    :cond_f
    move-wide/from16 v24, v15

    :goto_f
    invoke-virtual {v2, v6, v7, v8}, La/H0;->b(JLa/a;)Z

    move-result v3

    if-eqz v3, :cond_10

    iget-object v5, v2, La/H0;->e:La/E0;

    iget-object v3, v0, La/Q0;->i:La/m;

    iget-object v9, v3, La/m;->a:La/e;

    invoke-virtual {v0}, La/Q0;->f()Ljava/util/LinkedHashMap;

    move-result-object v10

    invoke-interface/range {v5 .. v10}, La/E0;->a(JLa/a;La/e;Ljava/util/LinkedHashMap;)V

    :cond_10
    iget-object v0, v2, La/H0;->n:La/F0;

    if-eqz v0, :cond_11

    const/4 v13, 0x0

    iput v13, v0, La/F0;->h:I

    :cond_11
    invoke-virtual {v2}, La/H0;->k()V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_4

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    goto/16 :goto_21

    :goto_10
    invoke-virtual {v2, v6, v7, v8}, La/H0;->b(JLa/a;)Z

    move-result v3

    if-nez v3, :cond_12

    goto/16 :goto_25

    :cond_12
    instance-of v3, v0, La/L0;

    if-nez v3, :cond_13

    instance-of v4, v0, La/V0;

    if-nez v4, :cond_13

    const/4 v4, 0x0

    goto :goto_11

    :cond_13
    const/4 v4, 0x1

    :goto_11
    instance-of v14, v0, La/N0;

    const/4 v5, 0x3

    if-nez v14, :cond_15

    instance-of v9, v0, La/P0;

    if-nez v9, :cond_15

    instance-of v9, v0, Ljava/lang/SecurityException;

    if-nez v9, :cond_15

    instance-of v9, v0, La/V0;

    if-eqz v9, :cond_14

    move-object v9, v0

    check-cast v9, La/V0;

    iget v9, v9, La/V0;->a:I

    const/4 v10, 0x1

    if-lt v9, v10, :cond_14

    if-gt v9, v5, :cond_14

    goto :goto_12

    :cond_14
    const/4 v15, 0x0

    goto :goto_13

    :cond_15
    :goto_12
    const/4 v15, 0x1

    :goto_13
    monitor-enter v2

    :try_start_d
    invoke-virtual {v2, v6, v7, v8}, La/H0;->b(JLa/a;)Z

    move-result v9

    if-nez v9, :cond_16

    monitor-exit v2

    goto/16 :goto_25

    :catchall_2
    move-exception v0

    goto/16 :goto_27

    :cond_16
    if-eqz v4, :cond_17

    if-eqz v15, :cond_18

    :cond_17
    invoke-virtual {v2}, La/H0;->a()V

    :cond_18
    if-eqz v15, :cond_19

    const/4 v13, 0x0

    iput-boolean v13, v2, La/H0;->i:Z

    goto :goto_14

    :cond_19
    const/4 v13, 0x0

    :goto_14
    iget-object v9, v2, La/H0;->n:La/F0;

    if-eqz v9, :cond_1c

    if-nez v15, :cond_1b

    iget-object v9, v2, La/H0;->n:La/F0;

    iget v10, v9, La/F0;->h:I

    const/16 v23, 0x1

    add-int/lit8 v10, v10, 0x1

    iput v10, v9, La/F0;->h:I

    if-lt v10, v5, :cond_1a

    goto :goto_16

    :cond_1a
    :goto_15
    const/4 v9, 0x0

    goto :goto_17

    :cond_1b
    const/16 v23, 0x1

    :goto_16
    iget-object v5, v2, La/H0;->n:La/F0;

    const/4 v9, 0x0

    iput-object v9, v2, La/H0;->n:La/F0;

    goto :goto_18

    :cond_1c
    const/16 v23, 0x1

    goto :goto_15

    :goto_17
    move-object v5, v9

    :goto_18
    monitor-exit v2
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    if-eqz v5, :cond_1d

    iget-object v9, v2, La/H0;->e:La/E0;

    move-object v10, v9

    iget-object v9, v5, La/F0;->b:Ljava/lang/String;

    iget-object v5, v5, La/F0;->c:Ljava/lang/String;

    sget-object v11, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    const/4 v12, 0x1

    move-object v13, v10

    move-object v10, v5

    move-object v5, v13

    move/from16 v16, v14

    const-wide/16 v13, 0x0

    invoke-interface/range {v5 .. v12}, La/E0;->d(JLa/a;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    goto :goto_19

    :cond_1d
    move/from16 v16, v14

    const-wide/16 v13, 0x0

    :goto_19
    instance-of v5, v0, La/G0;

    if-nez v5, :cond_29

    if-nez v16, :cond_29

    instance-of v9, v0, La/P0;

    if-eqz v9, :cond_1e

    goto/16 :goto_1c

    :cond_1e
    instance-of v9, v0, Ljava/lang/SecurityException;

    if-eqz v9, :cond_1f

    const-string v3, "Android \u043d\u0435 \u043d\u0430\u0434\u0430\u0432 \u0434\u043e\u0441\u0442\u0443\u043f \u0434\u043e \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u0457 \u043c\u0435\u0440\u0435\u0436\u0456"

    :goto_1a
    move-object v10, v3

    goto/16 :goto_1d

    :cond_1f
    if-eqz v3, :cond_20

    const-string v3, "\u041d\u0435\u043a\u043e\u0440\u0435\u043a\u0442\u043d\u0438\u0439 \u0432\u0438\u043c\u0456\u0440. \u041e\u0447\u0456\u043a\u0443\u044e \u043d\u0430\u0441\u0442\u0443\u043f\u043d\u0435 \u043e\u043d\u043e\u0432\u043b\u0435\u043d\u043d\u044f"

    goto :goto_1a

    :cond_20
    instance-of v3, v0, La/V0;

    if-eqz v3, :cond_22

    move-object v3, v0

    check-cast v3, La/V0;

    iget v3, v3, La/V0;->a:I

    const/4 v9, 0x6

    if-ne v3, v9, :cond_21

    const-string v3, "\u041b\u043e\u0433\u0435\u0440 \u0437\u0430\u0439\u043d\u044f\u0442\u0438\u0439. \u041f\u043e\u0432\u0442\u043e\u0440\u044e \u0447\u0438\u0442\u0430\u043d\u043d\u044f \u043d\u0430\u0441\u0442\u0443\u043f\u043d\u0438\u043c \u0446\u0438\u043a\u043b\u043e\u043c"

    goto :goto_1a

    :cond_21
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v9, "\u041b\u043e\u0433\u0435\u0440 \u0432\u0456\u0434\u0445\u0438\u043b\u0438\u0432 \u0447\u0438\u0442\u0430\u043d\u043d\u044f: "

    invoke-direct {v3, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1a

    :cond_22
    instance-of v3, v0, Ljava/net/SocketTimeoutException;

    if-eqz v3, :cond_24

    iget-boolean v3, v8, La/a;->c:Z

    if-eqz v3, :cond_23

    const-string v3, "\u041b\u043e\u0433\u0435\u0440 \u043d\u0435 \u0432\u0456\u0434\u043f\u043e\u0432\u0456\u0434\u0430\u0454. \u041f\u0435\u0440\u0435\u0432\u0456\u0440 IP, \u043f\u043e\u0440\u0442 \u0456 Unit ID"

    goto :goto_1a

    :cond_23
    const-string v3, "\u041b\u043e\u0433\u0435\u0440 \u043d\u0435 \u0432\u0456\u0434\u043f\u043e\u0432\u0456\u0434\u0430\u0454. \u041f\u0435\u0440\u0435\u0432\u0456\u0440 IP, SN \u0456 Wi-Fi"

    goto :goto_1a

    :cond_24
    instance-of v3, v0, Ljava/net/ConnectException;

    if-eqz v3, :cond_25

    iget-boolean v3, v8, La/a;->c:Z

    if-eqz v3, :cond_25

    const-string v3, "\u041f\u043e\u0440\u0442 \u043d\u0435 \u0432\u0456\u0434\u043f\u043e\u0432\u0456\u0434\u0430\u0454. \u041f\u0435\u0440\u0435\u0432\u0456\u0440, \u0447\u0438 \u0432\u0432\u0456\u043c\u043a\u043d\u0435\u043d\u043e Modbus TCP"

    goto :goto_1a

    :cond_25
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v9, "Wi-Fi"

    invoke-virtual {v3, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_28

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v9, "\u041c\u0435\u0440\u0435\u0436\u0430 \u0437\u043c\u0456\u043d\u0438\u043b\u0430\u0441\u044f"

    invoke-virtual {v3, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_26

    goto :goto_1b

    :cond_26
    iget-boolean v3, v8, La/a;->c:Z

    if-eqz v3, :cond_27

    const-string v3, "\u0417\u0432\u2019\u044f\u0437\u043e\u043a \u043f\u0435\u0440\u0435\u0440\u0432\u0430\u043d\u043e. \u041f\u0435\u0440\u0435\u0432\u0456\u0440 IP, \u043f\u043e\u0440\u0442 \u0456 Unit ID"

    goto :goto_1a

    :cond_27
    const-string v3, "\u0417\u0432\u2019\u044f\u0437\u043e\u043a \u043f\u0435\u0440\u0435\u0440\u0432\u0430\u043d\u043e. \u041f\u0435\u0440\u0435\u0432\u0456\u0440 IP, SN \u0456 Wi-Fi"

    goto :goto_1a

    :cond_28
    :goto_1b
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    goto :goto_1a

    :cond_29
    :goto_1c
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    goto :goto_1a

    :goto_1d
    const-string v3, "error"

    if-eqz v16, :cond_2b

    const-string v3, "profile-required"

    :cond_2a
    :goto_1e
    move-object v9, v3

    goto :goto_1f

    :cond_2b
    if-nez v15, :cond_2a

    if-nez v4, :cond_2a

    instance-of v9, v0, Ljava/io/IOException;

    if-eqz v9, :cond_2a

    const-string v9, "Wi-Fi"

    invoke-virtual {v10, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_2a

    const-string v9, "\u041c\u0435\u0440\u0435\u0436\u0430 \u0437\u043c\u0456\u043d\u0438\u043b\u0430\u0441\u044f"

    invoke-virtual {v10, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_2a

    const-string v3, "retrying-transport"

    goto :goto_1e

    :goto_1f
    iget-boolean v3, v2, La/H0;->s:Z

    if-nez v3, :cond_2c

    iget-wide v11, v2, La/H0;->c:J

    cmp-long v3, v11, v6

    if-eqz v3, :cond_2c

    const-string v3, "retrying-transport"

    invoke-virtual {v9, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c

    if-nez v5, :cond_2c

    const-string v3, "\u041c\u0435\u0440\u0435\u0436\u0430 \u0437\u043c\u0456\u043d\u0438\u043b\u0430\u0441\u044f"

    invoke-virtual {v10, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2c

    iput-wide v6, v2, La/H0;->c:J

    move/from16 v11, v23

    goto :goto_20

    :cond_2c
    const/4 v11, 0x0

    :goto_20
    iget-object v5, v2, La/H0;->e:La/E0;

    invoke-interface/range {v5 .. v10}, La/E0;->f(JLa/a;Ljava/lang/String;Ljava/lang/String;)V

    instance-of v3, v0, La/P0;

    if-nez v3, :cond_2d

    instance-of v0, v0, Ljava/io/IOException;

    if-eqz v0, :cond_2e

    if-nez v4, :cond_2e

    if-nez v15, :cond_2e

    :cond_2d
    iget-object v0, v2, La/H0;->e:La/E0;

    invoke-interface {v0, v6, v7, v8, v3}, La/E0;->e(JLa/a;Z)V

    :cond_2e
    if-eqz v15, :cond_2f

    goto :goto_25

    :cond_2f
    move v12, v11

    :goto_21
    monitor-enter v2

    :try_start_e
    invoke-virtual {v2, v6, v7, v8}, La/H0;->b(JLa/a;)Z

    move-result v0

    if-eqz v0, :cond_32

    iget-boolean v0, v2, La/H0;->i:Z

    if-eqz v0, :cond_32

    if-eqz v12, :cond_30

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x1c2

    invoke-virtual {v0, v3, v4}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v3

    :goto_22
    move-wide/from16 v26, v6

    move-wide v6, v3

    move-wide/from16 v3, v26

    move-object v5, v8

    goto :goto_24

    :catchall_3
    move-exception v0

    goto :goto_26

    :cond_30
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    iget-boolean v0, v2, La/H0;->s:Z

    if-eqz v0, :cond_31

    iget-wide v9, v2, La/H0;->t:J

    move-wide v15, v9

    goto :goto_23

    :cond_31
    move-wide/from16 v15, v24

    :goto_23
    sub-long/2addr v3, v15

    iget-wide v9, v2, La/H0;->a:J

    invoke-static {v13, v14, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    rem-long/2addr v3, v9

    sub-long v3, v9, v3

    goto :goto_22

    :goto_24
    invoke-virtual/range {v2 .. v7}, La/H0;->h(JLa/a;J)V

    :cond_32
    monitor-exit v2

    :cond_33
    :goto_25
    return-void

    :goto_26
    monitor-exit v2
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_3

    throw v0

    :goto_27
    :try_start_f
    monitor-exit v2
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_2

    throw v0

    :catchall_4
    move-exception v0

    goto :goto_29

    :cond_34
    :goto_28
    :try_start_10
    monitor-exit v2

    return-void

    :goto_29
    monitor-exit v2
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_4

    throw v0
.end method
