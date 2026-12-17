.class public final synthetic La/G0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:La/O0;

.field public final synthetic b:J

.field public final synthetic c:J

.field public final synthetic d:La/a;


# direct methods
.method public synthetic constructor <init>(La/O0;JJLa/a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/G0;->a:La/O0;

    iput-wide p2, p0, La/G0;->b:J

    iput-wide p4, p0, La/G0;->c:J

    iput-object p6, p0, La/G0;->d:La/a;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 29

    move-object/from16 v1, p0

    iget-object v2, v1, La/G0;->a:La/O0;

    iget-wide v3, v1, La/G0;->b:J

    iget-wide v6, v1, La/G0;->c:J

    iget-object v5, v1, La/G0;->d:La/a;

    monitor-enter v2

    :try_start_0
    iget-wide v8, v2, La/O0;->v:J

    cmp-long v0, v3, v8

    if-nez v0, :cond_3e

    invoke-virtual {v2, v6, v7, v5}, La/O0;->b(JLa/a;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_33

    :cond_0
    const/4 v14, 0x0

    iput-object v14, v2, La/O0;->u:Ljava/util/concurrent/ScheduledFuture;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    iput-wide v3, v2, La/O0;->b:J

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    invoke-virtual {v2, v6, v7, v5}, La/O0;->b(JLa/a;)Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_30

    :cond_1
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v15

    iget-wide v3, v2, La/O0;->e:J

    cmp-long v0, v3, v6

    const/4 v11, 0x0

    if-eqz v0, :cond_2

    iput-wide v6, v2, La/O0;->e:J

    iput-boolean v11, v2, La/O0;->f:Z

    iput-boolean v11, v2, La/O0;->g:Z

    :cond_2
    iget-boolean v0, v2, La/O0;->w:Z

    const-wide/16 v12, 0x0

    if-eqz v0, :cond_3

    iget-wide v3, v2, La/O0;->x:J

    iget-wide v8, v2, La/O0;->a:J

    sub-long v3, v15, v3

    invoke-static {v12, v13, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    div-long/2addr v3, v8

    iput-wide v3, v2, La/O0;->y:J

    :cond_3
    const/4 v8, 0x6

    const/4 v9, 0x3

    const/4 v10, 0x1

    :try_start_1
    iget-object v0, v2, La/O0;->p:La/X0;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1a

    if-nez v0, :cond_5

    move-wide v3, v6

    const/16 v6, 0x29

    const/4 v7, 0x0

    :try_start_2
    invoke-virtual/range {v2 .. v7}, La/O0;->c(JLa/a;ILjava/lang/Exception;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_5

    move-object v6, v5

    :try_start_3
    iget-object v5, v2, La/O0;->i:La/L0;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_4

    move v7, v9

    :try_start_4
    const-string v9, "connecting"
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    move/from16 v17, v10

    :try_start_5
    const-string v10, "\u041f\u0456\u0434\u043a\u043b\u044e\u0447\u0430\u044e\u0441\u044c\u2026"
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    move/from16 v26, v8

    move-object v8, v6

    move-wide/from16 v27, v3

    move v4, v7

    move-wide/from16 v6, v27

    move/from16 v3, v26

    :try_start_6
    invoke-interface/range {v5 .. v10}, La/L0;->h(JLa/a;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    move-object v5, v8

    :try_start_7
    invoke-virtual {v2, v6, v7, v5}, La/O0;->e(JLa/a;)Ljava/util/LinkedHashMap;

    move-result-object v0

    iget-object v8, v2, La/O0;->p:La/X0;

    if-eqz v8, :cond_3d

    invoke-virtual {v2, v6, v7, v5}, La/O0;->b(JLa/a;)Z

    move-result v9

    if-nez v9, :cond_4

    goto/16 :goto_30

    :cond_4
    move-object v9, v0

    goto/16 :goto_4

    :catch_0
    move-exception v0

    :goto_0
    move-wide v3, v6

    move v13, v11

    :goto_1
    move-wide/from16 v24, v15

    move/from16 v11, v17

    goto/16 :goto_1d

    :catch_1
    move-exception v0

    move-object v5, v8

    goto :goto_0

    :catch_2
    move-exception v0

    move-object v5, v6

    :goto_2
    move-wide/from16 v26, v3

    move v4, v7

    move-wide/from16 v6, v26

    move v3, v8

    goto :goto_0

    :catch_3
    move-exception v0

    move-object v5, v6

    move/from16 v17, v10

    goto :goto_2

    :catch_4
    move-exception v0

    move-object v5, v6

    move/from16 v17, v10

    move-wide v6, v3

    move v3, v8

    move v4, v9

    goto :goto_0

    :catch_5
    move-exception v0

    move-wide v6, v3

    move v3, v8

    move v4, v9

    move/from16 v17, v10

    goto :goto_0

    :cond_5
    move v3, v8

    move v4, v9

    move/from16 v17, v10

    iget-object v8, v0, La/X0;->g:La/T0;

    if-nez v8, :cond_6

    iget-object v8, v2, La/O0;->d:La/F;

    invoke-virtual {v8, v4}, La/F;->a(I)V

    invoke-virtual {v0}, La/X0;->e()V

    :cond_6
    iget-object v8, v2, La/O0;->d:La/F;

    iget-boolean v9, v2, La/O0;->f:Z

    if-eqz v9, :cond_7

    const/4 v9, 0x5

    goto :goto_3

    :cond_7
    const/4 v9, 0x4

    :goto_3
    invoke-virtual {v8, v9}, La/F;->a(I)V

    invoke-virtual {v0}, La/X0;->g()Ljava/util/LinkedHashMap;

    move-result-object v8

    move-object v9, v8

    move-object v8, v0

    :goto_4
    invoke-virtual {v2, v6, v7, v5}, La/O0;->b(JLa/a;)Z

    move-result v0

    if-nez v0, :cond_8

    goto/16 :goto_30

    :cond_8
    iget-object v0, v2, La/O0;->s:La/a;

    if-eq v0, v5, :cond_9

    iput-object v5, v2, La/O0;->s:La/a;

    iget-object v0, v2, La/O0;->t:La/i;

    invoke-virtual {v0}, La/i;->clear()V

    :cond_9
    iget-object v0, v2, La/O0;->t:La/i;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    new-instance v10, La/f;

    const/4 v3, 0x1

    invoke-direct {v10, v3}, La/f;-><init>(I)V

    invoke-interface {v0, v10}, Ljava/util/Collection;->removeIf(Ljava/util/function/Predicate;)Z

    iget-boolean v0, v2, La/O0;->f:Z

    if-eqz v0, :cond_b

    iget-boolean v3, v2, La/O0;->g:Z

    if-eqz v3, :cond_a

    goto :goto_5

    :cond_a
    move-object v10, v14

    goto :goto_7

    :cond_b
    :goto_5
    iget-boolean v3, v2, La/O0;->g:Z

    if-nez v3, :cond_c

    const/16 v0, 0x2a

    goto :goto_6

    :cond_c
    if-eqz v0, :cond_d

    const/16 v0, 0x2c

    goto :goto_6

    :cond_d
    const/16 v0, 0x2b

    :goto_6
    iget-object v3, v2, La/O0;->d:La/F;

    invoke-virtual {v3, v0, v14}, La/F;->b(ILjava/lang/Exception;)La/G;

    move-result-object v0

    move-object v10, v0

    :goto_7
    iget-boolean v0, v8, La/X0;->l:Z
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0

    if-eqz v0, :cond_e

    move-wide/from16 v26, v6

    move v7, v4

    move-wide/from16 v3, v26

    const/16 v6, 0x2f

    move/from16 v19, v7

    const/4 v7, 0x0

    move/from16 v11, v17

    const/4 v14, 0x6

    :try_start_8
    invoke-virtual/range {v2 .. v7}, La/O0;->c(JLa/a;ILjava/lang/Exception;)V

    goto :goto_9

    :goto_8
    move-wide/from16 v24, v15

    const/4 v13, 0x0

    goto/16 :goto_1d

    :cond_e
    move-wide v3, v6

    move/from16 v11, v17

    const/4 v14, 0x6

    :goto_9
    iget-object v6, v8, La/X0;->f:La/R0;

    iget v6, v6, La/R0;->b:I

    if-nez v6, :cond_f

    iget-object v6, v2, La/O0;->d:La/F;

    invoke-virtual {v6, v14}, La/F;->a(I)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_6

    :try_start_9
    const-string v6, "pvPartial"

    iget-object v7, v2, La/O0;->t:La/i;

    invoke-virtual {v8, v7}, La/X0;->i(La/i;)Ljava/lang/Double;

    move-result-object v7

    invoke-interface {v9, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_9
    .catch La/W0; {:try_start_9 .. :try_end_9} :catch_8
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_7
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_6

    goto :goto_c

    :catch_6
    move-exception v0

    goto :goto_8

    :catch_7
    move-exception v0

    move-object v7, v0

    goto :goto_a

    :catch_8
    move-exception v0

    goto :goto_b

    :goto_a
    const/16 v6, 0x2e

    :try_start_a
    invoke-virtual/range {v2 .. v7}, La/O0;->c(JLa/a;ILjava/lang/Exception;)V

    move v0, v11

    goto :goto_c

    :goto_b
    throw v0

    :cond_f
    :goto_c
    invoke-virtual {v2, v3, v4, v5}, La/O0;->b(JLa/a;)Z

    move-result v6

    if-nez v6, :cond_10

    goto/16 :goto_30

    :cond_10
    iput-wide v3, v2, La/O0;->c:J

    if-eqz v10, :cond_11

    iget-object v6, v2, La/O0;->i:La/L0;

    invoke-interface {v6, v3, v4, v5, v10}, La/L0;->f(JLa/a;La/G;)V

    :cond_11
    iput-boolean v11, v2, La/O0;->f:Z
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_6

    const/4 v6, 0x0

    :try_start_b
    iput-boolean v6, v2, La/O0;->g:Z
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_19

    move-object v7, v5

    :try_start_c
    iget-object v5, v2, La/O0;->i:La/L0;
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_18

    move/from16 v17, v11

    move-object v11, v9

    :try_start_d
    iget-object v9, v8, La/X0;->g:La/T0;

    iget-object v10, v8, La/X0;->f:La/R0;

    move-wide/from16 v18, v12

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_17

    move-wide/from16 v26, v3

    move v3, v6

    move-object v4, v8

    move-object v8, v7

    move-wide/from16 v6, v26

    :try_start_e
    invoke-interface/range {v5 .. v13}, La/L0;->j(JLa/a;La/T0;La/R0;Ljava/util/LinkedHashMap;J)V

    iget-object v5, v2, La/O0;->i:La/L0;

    const-string v9, "connected"

    const-string v10, "\u041f\u0456\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u043e"

    invoke-interface/range {v5 .. v10}, La/L0;->h(JLa/a;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_16

    move-object v5, v8

    if-eqz v0, :cond_13

    :try_start_f
    monitor-enter v2
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_9

    :try_start_10
    invoke-virtual {v2, v6, v7, v5}, La/O0;->b(JLa/a;)Z

    move-result v8

    if-eqz v8, :cond_12

    iget-object v8, v2, La/O0;->p:La/X0;

    if-ne v8, v4, :cond_12

    invoke-virtual {v2}, La/O0;->a()V

    goto :goto_d

    :catchall_0
    move-exception v0

    goto :goto_e

    :cond_12
    :goto_d
    monitor-exit v2

    goto :goto_f

    :goto_e
    monitor-exit v2
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_0

    :try_start_11
    throw v0

    :catch_9
    move-exception v0

    move v13, v3

    move-wide v3, v6

    goto/16 :goto_1

    :cond_13
    :goto_f
    iget-object v8, v2, La/O0;->q:La/I;

    if-nez v0, :cond_17

    invoke-virtual {v2, v6, v7, v5}, La/O0;->b(JLa/a;)Z

    move-result v0

    if-eqz v0, :cond_17

    iget-object v0, v2, La/O0;->d:La/F;

    const/4 v9, 0x7

    invoke-virtual {v0, v9}, La/F;->a(I)V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_9

    if-eqz v8, :cond_14

    :try_start_12
    iget-object v0, v8, La/I;->a:Ljava/lang/Object;

    check-cast v0, La/a;

    if-ne v0, v5, :cond_14

    iget-object v0, v8, La/I;->b:Ljava/lang/Object;

    check-cast v0, [Ljava/lang/String;

    :goto_10
    move-object/from16 v19, v0

    goto :goto_13

    :goto_11
    move v13, v3

    move-object v8, v4

    move-wide v3, v6

    move-wide/from16 v24, v15

    move/from16 v11, v17

    :goto_12
    move-object v7, v0

    goto/16 :goto_18

    :cond_14
    new-array v0, v3, [Ljava/lang/String;

    goto :goto_10

    :goto_13
    iget-object v0, v2, La/O0;->t:La/i;

    new-instance v21, La/a0;
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_12} :catch_13
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_9

    const/4 v8, 0x2

    move v13, v3

    move/from16 v11, v17

    move-object v3, v2

    move-object/from16 v2, v21

    move-wide/from16 v26, v6

    move-object v7, v4

    move-object v6, v5

    move-wide/from16 v4, v26

    :try_start_13
    invoke-direct/range {v2 .. v8}, La/a0;-><init>(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;I)V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_13} :catch_12
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_11

    move-object v2, v3

    move-wide v3, v4

    move-object v5, v6

    move-object/from16 v18, v7

    :try_start_14
    iget-boolean v6, v2, La/O0;->w:Z
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_14} :catch_10
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_c

    if-eqz v6, :cond_15

    :try_start_15
    iget-wide v6, v2, La/O0;->x:J

    iget-wide v8, v2, La/O0;->y:J
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_15} :catch_d
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_c

    move-wide/from16 v24, v15

    :try_start_16
    iget-wide v14, v2, La/O0;->a:J
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_16} :catch_b
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_a

    mul-long/2addr v8, v14

    add-long/2addr v8, v6

    goto :goto_16

    :catch_a
    move-exception v0

    goto/16 :goto_1d

    :catch_b
    move-exception v0

    :goto_14
    move-object v7, v0

    move-object/from16 v8, v18

    goto :goto_18

    :catch_c
    move-exception v0

    :goto_15
    move-wide/from16 v24, v15

    goto/16 :goto_1d

    :catch_d
    move-exception v0

    move-wide/from16 v24, v15

    goto :goto_14

    :cond_15
    move-wide/from16 v24, v15

    move-wide/from16 v8, v24

    :goto_16
    :try_start_17
    iget-wide v6, v2, La/O0;->a:J
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_17} :catch_f
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_17} :catch_a

    add-long v22, v8, v6

    move-object/from16 v20, v0

    :try_start_18
    invoke-virtual/range {v18 .. v23}, La/X0;->h([Ljava/lang/String;La/i;La/a0;J)V
    :try_end_18
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_18} :catch_e
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_18} :catch_a

    move-object/from16 v8, v18

    goto :goto_1b

    :catch_e
    move-exception v0

    goto :goto_17

    :catch_f
    move-exception v0

    :goto_17
    move-object/from16 v8, v18

    goto :goto_12

    :catch_10
    move-exception v0

    move-wide/from16 v24, v15

    goto :goto_17

    :catch_11
    move-exception v0

    move-object v2, v3

    move-wide v3, v4

    move-object v5, v6

    goto :goto_15

    :catch_12
    move-exception v0

    move-object v2, v3

    move-wide v3, v4

    move-object v5, v6

    move-object v8, v7

    move-wide/from16 v24, v15

    goto :goto_12

    :catch_13
    move-exception v0

    goto :goto_11

    :goto_18
    const/16 v6, 0x2e

    :try_start_19
    invoke-virtual/range {v2 .. v7}, La/O0;->c(JLa/a;ILjava/lang/Exception;)V

    monitor-enter v2
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_19} :catch_a

    :try_start_1a
    invoke-virtual {v2, v3, v4, v5}, La/O0;->b(JLa/a;)Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-virtual {v2}, La/O0;->a()V

    goto :goto_19

    :catchall_1
    move-exception v0

    goto :goto_1a

    :cond_16
    :goto_19
    monitor-exit v2

    goto :goto_1b

    :goto_1a
    monitor-exit v2
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_1

    :try_start_1b
    throw v0

    :cond_17
    move v13, v3

    move-object v8, v4

    move-wide v3, v6

    move-wide/from16 v24, v15

    move/from16 v11, v17

    :goto_1b
    invoke-virtual {v2, v3, v4, v5}, La/O0;->b(JLa/a;)Z

    move-result v0
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_1b} :catch_a

    if-eqz v0, :cond_18

    move-object v6, v5

    :try_start_1c
    iget-object v5, v2, La/O0;->i:La/L0;

    iget-object v0, v8, La/X0;->i:La/m;

    iget-object v9, v0, La/m;->a:La/e;

    invoke-virtual {v8}, La/X0;->f()Ljava/util/LinkedHashMap;

    move-result-object v10
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_1c} :catch_15

    move-object v8, v6

    move-wide v6, v3

    :try_start_1d
    invoke-interface/range {v5 .. v10}, La/L0;->a(JLa/a;La/e;Ljava/util/LinkedHashMap;)V
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_1d} :catch_14

    move-wide v3, v6

    move-object v5, v8

    goto :goto_1c

    :catch_14
    move-exception v0

    move-wide v3, v6

    move-object v5, v8

    goto :goto_1d

    :catch_15
    move-exception v0

    move-object v5, v6

    goto :goto_1d

    :cond_18
    :goto_1c
    :try_start_1e
    iget-object v0, v2, La/O0;->r:La/M0;

    if-eqz v0, :cond_19

    iput v13, v0, La/M0;->h:I

    :cond_19
    invoke-virtual {v2}, La/O0;->l()V
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_1e} :catch_a

    move v11, v13

    goto/16 :goto_2d

    :catch_16
    move-exception v0

    move v13, v3

    move-wide v3, v6

    move-object v5, v8

    goto/16 :goto_1

    :catch_17
    move-exception v0

    move v13, v6

    move-object v5, v7

    goto/16 :goto_1

    :catch_18
    move-exception v0

    move v13, v6

    move-object v5, v7

    goto/16 :goto_15

    :catch_19
    move-exception v0

    move v13, v6

    goto/16 :goto_15

    :catch_1a
    move-exception v0

    move-wide v3, v6

    move v13, v11

    move-wide/from16 v24, v15

    move v11, v10

    :goto_1d
    invoke-virtual {v2, v3, v4, v5}, La/O0;->b(JLa/a;)Z

    move-result v6

    if-nez v6, :cond_1a

    goto/16 :goto_30

    :cond_1a
    instance-of v14, v0, La/S0;

    if-nez v14, :cond_1b

    instance-of v6, v0, La/c1;

    if-nez v6, :cond_1b

    move v15, v13

    goto :goto_1e

    :cond_1b
    move v15, v11

    :goto_1e
    instance-of v6, v0, La/U0;

    if-nez v6, :cond_1e

    instance-of v7, v0, La/W0;

    if-nez v7, :cond_1e

    instance-of v7, v0, Ljava/lang/SecurityException;

    if-nez v7, :cond_1e

    instance-of v7, v0, La/c1;

    if-eqz v7, :cond_1c

    move-object v7, v0

    check-cast v7, La/c1;

    iget v7, v7, La/c1;->a:I

    if-lt v7, v11, :cond_1c

    const/4 v8, 0x3

    if-gt v7, v8, :cond_1d

    goto :goto_1f

    :cond_1c
    const/4 v8, 0x3

    :cond_1d
    move/from16 v17, v13

    goto :goto_20

    :cond_1e
    const/4 v8, 0x3

    :goto_1f
    move/from16 v17, v11

    :goto_20
    monitor-enter v2

    :try_start_1f
    invoke-virtual {v2, v3, v4, v5}, La/O0;->b(JLa/a;)Z

    move-result v7

    if-nez v7, :cond_1f

    monitor-exit v2

    goto/16 :goto_30

    :catchall_2
    move-exception v0

    goto/16 :goto_32

    :cond_1f
    if-eqz v15, :cond_20

    if-eqz v17, :cond_21

    :cond_20
    invoke-virtual {v2}, La/O0;->a()V

    :cond_21
    if-eqz v17, :cond_22

    iput-boolean v13, v2, La/O0;->m:Z

    :cond_22
    iget-object v7, v2, La/O0;->r:La/M0;

    if-eqz v7, :cond_23

    if-nez v17, :cond_24

    iget-object v7, v2, La/O0;->r:La/M0;

    iget v9, v7, La/M0;->h:I

    add-int/2addr v9, v11

    iput v9, v7, La/M0;->h:I

    if-lt v9, v8, :cond_23

    goto :goto_21

    :cond_23
    const/4 v8, 0x0

    goto :goto_22

    :cond_24
    :goto_21
    iget-object v7, v2, La/O0;->r:La/M0;

    const/4 v8, 0x0

    iput-object v8, v2, La/O0;->r:La/M0;

    goto :goto_23

    :goto_22
    move-object v7, v8

    :goto_23
    monitor-exit v2
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_2

    if-eqz v7, :cond_25

    move-object v8, v5

    iget-object v5, v2, La/O0;->i:La/L0;

    iget-object v9, v7, La/M0;->b:Ljava/lang/String;

    iget-object v10, v7, La/M0;->c:Ljava/lang/String;

    move v7, v11

    sget-object v11, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    const/4 v12, 0x1

    move-wide/from16 v26, v3

    move v4, v6

    move v3, v7

    move-wide/from16 v6, v26

    invoke-interface/range {v5 .. v12}, La/L0;->d(JLa/a;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    move-object v5, v8

    goto :goto_24

    :cond_25
    move-wide/from16 v26, v3

    move v4, v6

    move-wide/from16 v6, v26

    move v3, v11

    :goto_24
    instance-of v8, v0, La/N0;

    if-nez v8, :cond_31

    if-nez v4, :cond_31

    instance-of v9, v0, La/W0;

    if-eqz v9, :cond_26

    goto/16 :goto_27

    :cond_26
    instance-of v9, v0, Ljava/lang/SecurityException;

    if-eqz v9, :cond_27

    const-string v9, "Android \u043d\u0435 \u043d\u0430\u0434\u0430\u0432 \u0434\u043e\u0441\u0442\u0443\u043f \u0434\u043e \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u0457 \u043c\u0435\u0440\u0435\u0436\u0456"

    :goto_25
    move-object v10, v9

    goto/16 :goto_28

    :cond_27
    if-eqz v14, :cond_28

    const-string v9, "\u041d\u0435\u043a\u043e\u0440\u0435\u043a\u0442\u043d\u0438\u0439 \u0432\u0438\u043c\u0456\u0440. \u041e\u0447\u0456\u043a\u0443\u044e \u043d\u0430\u0441\u0442\u0443\u043f\u043d\u0435 \u043e\u043d\u043e\u0432\u043b\u0435\u043d\u043d\u044f"

    goto :goto_25

    :cond_28
    instance-of v9, v0, La/c1;

    if-eqz v9, :cond_2a

    move-object v9, v0

    check-cast v9, La/c1;

    iget v9, v9, La/c1;->a:I

    const/4 v14, 0x6

    if-ne v9, v14, :cond_29

    const-string v9, "\u041b\u043e\u0433\u0435\u0440 \u0437\u0430\u0439\u043d\u044f\u0442\u0438\u0439. \u041f\u043e\u0432\u0442\u043e\u0440\u044e \u0447\u0438\u0442\u0430\u043d\u043d\u044f \u043d\u0430\u0441\u0442\u0443\u043f\u043d\u0438\u043c \u0446\u0438\u043a\u043b\u043e\u043c"

    goto :goto_25

    :cond_29
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "\u041b\u043e\u0433\u0435\u0440 \u0432\u0456\u0434\u0445\u0438\u043b\u0438\u0432 \u0447\u0438\u0442\u0430\u043d\u043d\u044f: "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_25

    :cond_2a
    instance-of v9, v0, Ljava/net/SocketTimeoutException;

    if-eqz v9, :cond_2c

    iget-boolean v9, v5, La/a;->c:Z

    if-eqz v9, :cond_2b

    const-string v9, "\u041b\u043e\u0433\u0435\u0440 \u043d\u0435 \u0432\u0456\u0434\u043f\u043e\u0432\u0456\u0434\u0430\u0454. \u041f\u0435\u0440\u0435\u0432\u0456\u0440 IP, \u043f\u043e\u0440\u0442 \u0456 Unit ID"

    goto :goto_25

    :cond_2b
    const-string v9, "\u041b\u043e\u0433\u0435\u0440 \u043d\u0435 \u0432\u0456\u0434\u043f\u043e\u0432\u0456\u0434\u0430\u0454. \u041f\u0435\u0440\u0435\u0432\u0456\u0440 IP, SN \u0456 Wi-Fi"

    goto :goto_25

    :cond_2c
    instance-of v9, v0, Ljava/net/ConnectException;

    if-eqz v9, :cond_2d

    iget-boolean v9, v5, La/a;->c:Z

    if-eqz v9, :cond_2d

    const-string v9, "\u041f\u043e\u0440\u0442 \u043d\u0435 \u0432\u0456\u0434\u043f\u043e\u0432\u0456\u0434\u0430\u0454. \u041f\u0435\u0440\u0435\u0432\u0456\u0440, \u0447\u0438 \u0432\u0432\u0456\u043c\u043a\u043d\u0435\u043d\u043e Modbus TCP"

    goto :goto_25

    :cond_2d
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "Wi-Fi"

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_30

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "\u041c\u0435\u0440\u0435\u0436\u0430 \u0437\u043c\u0456\u043d\u0438\u043b\u0430\u0441\u044f"

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_2e

    goto :goto_26

    :cond_2e
    iget-boolean v9, v5, La/a;->c:Z

    if-eqz v9, :cond_2f

    const-string v9, "\u0417\u0432\u2019\u044f\u0437\u043e\u043a \u043f\u0435\u0440\u0435\u0440\u0432\u0430\u043d\u043e. \u041f\u0435\u0440\u0435\u0432\u0456\u0440 IP, \u043f\u043e\u0440\u0442 \u0456 Unit ID"

    goto :goto_25

    :cond_2f
    const-string v9, "\u0417\u0432\u2019\u044f\u0437\u043e\u043a \u043f\u0435\u0440\u0435\u0440\u0432\u0430\u043d\u043e. \u041f\u0435\u0440\u0435\u0432\u0456\u0440 IP, SN \u0456 Wi-Fi"

    goto :goto_25

    :cond_30
    :goto_26
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v9

    goto :goto_25

    :cond_31
    :goto_27
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v9

    goto :goto_25

    :goto_28
    const-string v9, "error"

    if-eqz v4, :cond_32

    const-string v9, "profile-required"

    goto :goto_29

    :cond_32
    if-nez v17, :cond_33

    if-nez v15, :cond_33

    instance-of v4, v0, Ljava/io/IOException;

    if-eqz v4, :cond_33

    const-string v4, "Wi-Fi"

    invoke-virtual {v10, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_33

    const-string v4, "\u041c\u0435\u0440\u0435\u0436\u0430 \u0437\u043c\u0456\u043d\u0438\u043b\u0430\u0441\u044f"

    invoke-virtual {v10, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_33

    const-string v9, "retrying-transport"

    :cond_33
    :goto_29
    iget-boolean v4, v2, La/O0;->w:Z

    if-nez v4, :cond_34

    iget-wide v11, v2, La/O0;->c:J

    cmp-long v4, v11, v6

    if-eqz v4, :cond_34

    const-string v4, "retrying-transport"

    invoke-virtual {v9, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_34

    if-nez v8, :cond_34

    const-string v4, "\u041c\u0435\u0440\u0435\u0436\u0430 \u0437\u043c\u0456\u043d\u0438\u043b\u0430\u0441\u044f"

    invoke-virtual {v10, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_34

    iput-wide v6, v2, La/O0;->c:J

    move v11, v3

    goto :goto_2a

    :cond_34
    move v11, v13

    :goto_2a
    iput-boolean v3, v2, La/O0;->g:Z

    if-eqz v17, :cond_35

    const/16 v3, 0x32

    :goto_2b
    move-wide/from16 v26, v6

    move v6, v3

    move-wide/from16 v3, v26

    move-object v7, v0

    goto :goto_2c

    :cond_35
    if-eqz v11, :cond_36

    const/16 v3, 0x30

    goto :goto_2b

    :cond_36
    const/16 v3, 0x31

    goto :goto_2b

    :goto_2c
    invoke-virtual/range {v2 .. v7}, La/O0;->c(JLa/a;ILjava/lang/Exception;)V

    move-object v0, v7

    iget-object v6, v2, La/O0;->i:La/L0;

    move-object v8, v5

    move-object v5, v6

    move-wide v6, v3

    invoke-interface/range {v5 .. v10}, La/L0;->h(JLa/a;Ljava/lang/String;Ljava/lang/String;)V

    move-object v5, v8

    instance-of v6, v0, La/W0;

    if-nez v6, :cond_37

    instance-of v0, v0, Ljava/io/IOException;

    if-eqz v0, :cond_38

    if-nez v15, :cond_38

    if-nez v17, :cond_38

    :cond_37
    iget-object v0, v2, La/O0;->i:La/L0;

    invoke-interface {v0, v3, v4, v5, v6}, La/L0;->e(JLa/a;Z)V

    :cond_38
    if-eqz v17, :cond_39

    goto :goto_30

    :cond_39
    :goto_2d
    monitor-enter v2

    :try_start_20
    invoke-virtual {v2, v3, v4, v5}, La/O0;->b(JLa/a;)Z

    move-result v0

    if-eqz v0, :cond_3c

    iget-boolean v0, v2, La/O0;->m:Z

    if-eqz v0, :cond_3c

    if-eqz v11, :cond_3a

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v6, 0x1c2

    invoke-virtual {v0, v6, v7}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v6

    goto :goto_2f

    :catchall_3
    move-exception v0

    goto :goto_31

    :cond_3a
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    iget-boolean v0, v2, La/O0;->w:Z

    if-eqz v0, :cond_3b

    iget-wide v8, v2, La/O0;->x:J

    move-wide v15, v8

    goto :goto_2e

    :cond_3b
    move-wide/from16 v15, v24

    :goto_2e
    sub-long/2addr v6, v15

    iget-wide v8, v2, La/O0;->a:J

    const-wide/16 v10, 0x0

    invoke-static {v10, v11, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    rem-long/2addr v6, v8

    sub-long v6, v8, v6

    :goto_2f
    invoke-virtual/range {v2 .. v7}, La/O0;->i(JLa/a;J)V

    :cond_3c
    monitor-exit v2

    :cond_3d
    :goto_30
    return-void

    :goto_31
    monitor-exit v2
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_3

    throw v0

    :goto_32
    :try_start_21
    monitor-exit v2
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_2

    throw v0

    :catchall_4
    move-exception v0

    goto :goto_34

    :cond_3e
    :goto_33
    :try_start_22
    monitor-exit v2

    return-void

    :goto_34
    monitor-exit v2
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_4

    throw v0
.end method
