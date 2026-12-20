.class public final synthetic La/e1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:La/m1;

.field public final synthetic b:J

.field public final synthetic c:J

.field public final synthetic d:La/y;


# direct methods
.method public synthetic constructor <init>(La/m1;JJLa/y;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/e1;->a:La/m1;

    iput-wide p2, p0, La/e1;->b:J

    iput-wide p4, p0, La/e1;->c:J

    iput-object p6, p0, La/e1;->d:La/y;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 33

    move-object/from16 v1, p0

    iget-object v2, v1, La/e1;->a:La/m1;

    iget-wide v3, v1, La/e1;->b:J

    iget-wide v6, v1, La/e1;->c:J

    iget-object v5, v1, La/e1;->d:La/y;

    monitor-enter v2

    :try_start_0
    iget-wide v8, v2, La/m1;->B:J

    cmp-long v0, v3, v8

    if-nez v0, :cond_4e

    invoke-virtual {v2, v6, v7, v5}, La/m1;->b(JLa/y;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_43

    :cond_0
    const/4 v14, 0x0

    iput-object v14, v2, La/m1;->A:Ljava/util/concurrent/ScheduledFuture;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    iput-wide v3, v2, La/m1;->b:J

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    invoke-virtual {v2, v6, v7, v5}, La/m1;->b(JLa/y;)Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_3f

    :cond_1
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v15

    iget-object v0, v2, La/m1;->i:La/h0;

    iget v3, v5, La/y;->e:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 v4, 0x22c3

    const/4 v11, 0x3

    if-ne v3, v4, :cond_2

    const/4 v3, 0x1

    goto :goto_0

    :cond_2
    const/16 v4, 0x1f6

    if-ne v3, v4, :cond_3

    const/4 v3, 0x2

    goto :goto_0

    :cond_3
    move v3, v11

    :goto_0
    iput v3, v0, La/h0;->f:I

    const-wide/16 v3, -0x1

    iput-wide v3, v0, La/h0;->i:J

    iput-wide v3, v0, La/h0;->h:J

    iput-wide v3, v0, La/h0;->g:J

    const/4 v8, 0x0

    iput v8, v0, La/h0;->e:I

    iget-wide v3, v2, La/m1;->j:J

    cmp-long v0, v3, v6

    if-eqz v0, :cond_4

    iput-wide v6, v2, La/m1;->j:J

    iput-boolean v8, v2, La/m1;->k:Z

    iput-boolean v8, v2, La/m1;->l:Z

    iput-boolean v8, v2, La/m1;->e:Z

    iput-boolean v8, v2, La/m1;->c:Z

    iput v8, v2, La/m1;->d:I

    :cond_4
    iget-boolean v0, v2, La/m1;->C:Z

    const-wide/16 v9, 0x0

    if-eqz v0, :cond_5

    iget-wide v3, v2, La/m1;->D:J

    iget-wide v12, v2, La/m1;->a:J

    sub-long v3, v15, v3

    invoke-static {v9, v10, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    div-long/2addr v3, v12

    iput-wide v3, v2, La/m1;->E:J

    :cond_5
    const/16 v19, 0x4

    const/4 v12, 0x7

    const/4 v3, 0x5

    :try_start_1
    iget-object v0, v2, La/m1;->u:La/x1;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_15

    if-nez v0, :cond_7

    move-wide/from16 v30, v6

    move v7, v3

    move-wide/from16 v3, v30

    const/16 v6, 0x3c

    move/from16 v20, v7

    const/4 v7, 0x0

    :try_start_2
    invoke-virtual/range {v2 .. v7}, La/m1;->c(JLa/y;ILjava/lang/Exception;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_4

    move-object v6, v5

    :try_start_3
    iget-object v5, v2, La/m1;->n:La/j1;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    move-wide/from16 v22, v9

    :try_start_4
    const-string v9, "connecting"

    const-string v10, "\u041f\u0456\u0434\u043a\u043b\u044e\u0447\u0430\u044e\u0441\u044c\u2026"
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    move v13, v8

    move-object v8, v6

    move-wide v6, v3

    move v3, v13

    move-wide/from16 v13, v22

    :try_start_5
    invoke-interface/range {v5 .. v10}, La/j1;->i(JLa/y;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    move-object v5, v8

    :try_start_6
    invoke-virtual {v2, v6, v7, v5}, La/m1;->e(JLa/y;)Ljava/util/LinkedHashMap;

    move-result-object v0

    iget-object v4, v2, La/m1;->u:La/x1;

    if-eqz v4, :cond_4d

    invoke-virtual {v2, v6, v7, v5}, La/m1;->b(JLa/y;)Z

    move-result v8

    if-nez v8, :cond_6

    goto/16 :goto_3f

    :cond_6
    move-object v8, v4

    move v9, v11

    move-object v11, v0

    goto :goto_6

    :catch_0
    move-exception v0

    :goto_1
    move v14, v3

    move-wide v3, v6

    :goto_2
    const/4 v11, 0x1

    :goto_3
    const/16 v18, 0x2

    goto/16 :goto_21

    :catch_1
    move-exception v0

    move-object v5, v8

    goto :goto_1

    :catch_2
    move-exception v0

    move-object v5, v6

    move-wide/from16 v13, v22

    :goto_4
    move-wide v6, v3

    move v3, v8

    goto :goto_1

    :catch_3
    move-exception v0

    move-object v5, v6

    move-wide v13, v9

    goto :goto_4

    :catch_4
    move-exception v0

    move-wide v6, v3

    move v3, v8

    move-wide v13, v9

    goto :goto_1

    :cond_7
    move v3, v8

    move-wide v13, v9

    iget-object v4, v0, La/x1;->g:La/s1;

    if-nez v4, :cond_8

    iget-object v4, v2, La/m1;->i:La/h0;

    invoke-virtual {v4, v11}, La/h0;->a(I)V

    invoke-virtual {v0}, La/x1;->e()La/q1;

    :cond_8
    iget-object v4, v2, La/m1;->i:La/h0;

    iget-boolean v8, v2, La/m1;->k:Z

    if-eqz v8, :cond_9

    const/4 v8, 0x5

    goto :goto_5

    :cond_9
    move/from16 v8, v19

    :goto_5
    invoke-virtual {v4, v8}, La/h0;->a(I)V

    invoke-virtual {v0}, La/x1;->g()Ljava/util/LinkedHashMap;

    move-result-object v4

    move-object v8, v0

    move v9, v11

    move-object v11, v4

    :goto_6
    invoke-virtual {v2, v6, v7, v5}, La/m1;->b(JLa/y;)Z

    move-result v0

    if-nez v0, :cond_a

    goto/16 :goto_3f

    :cond_a
    iget-object v0, v2, La/m1;->x:La/y;

    if-eq v0, v5, :cond_b

    iput-object v5, v2, La/m1;->x:La/y;

    iget-object v0, v2, La/m1;->z:La/F;

    invoke-virtual {v0}, La/F;->clear()V

    iput-wide v13, v2, La/m1;->y:J

    :cond_b
    iget-object v0, v2, La/m1;->z:La/F;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    new-instance v4, La/C;

    const/4 v10, 0x1

    invoke-direct {v4, v10}, La/C;-><init>(I)V

    invoke-interface {v0, v4}, Ljava/util/Collection;->removeIf(Ljava/util/function/Predicate;)Z

    iget-boolean v0, v2, La/m1;->k:Z

    if-eqz v0, :cond_d

    iget-boolean v4, v2, La/m1;->l:Z

    if-eqz v4, :cond_c

    goto :goto_7

    :cond_c
    const/4 v10, 0x0

    goto :goto_9

    :cond_d
    :goto_7
    iget-boolean v4, v2, La/m1;->l:Z

    if-nez v4, :cond_e

    const/16 v0, 0x3d

    goto :goto_8

    :cond_e
    if-eqz v0, :cond_f

    const/16 v0, 0x3f

    goto :goto_8

    :cond_f
    const/16 v0, 0x3e

    :goto_8
    iget-object v4, v2, La/m1;->i:La/h0;

    const/4 v10, 0x0

    invoke-virtual {v4, v0, v10}, La/h0;->d(ILjava/lang/Exception;)La/i0;

    move-result-object v0

    move-object v10, v0

    :goto_9
    iget-boolean v0, v8, La/x1;->n:Z
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    if-eqz v0, :cond_10

    move-wide/from16 v30, v6

    move v7, v3

    move-wide/from16 v3, v30

    const/16 v6, 0x42

    move/from16 v23, v7

    const/4 v7, 0x0

    move/from16 v14, v23

    :try_start_7
    invoke-virtual/range {v2 .. v7}, La/m1;->c(JLa/y;ILjava/lang/Exception;)V

    goto :goto_a

    :cond_10
    move v14, v3

    move-wide v3, v6

    :goto_a
    iget-object v6, v8, La/x1;->f:La/q1;

    iget v6, v6, La/q1;->b:I
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_5

    if-nez v6, :cond_11

    :try_start_8
    iget-object v6, v2, La/m1;->i:La/h0;
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_8

    const/4 v13, 0x6

    :try_start_9
    invoke-virtual {v6, v13}, La/h0;->a(I)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_5

    :try_start_a
    const-string v6, "pvPartial"

    iget-object v7, v2, La/m1;->z:La/F;

    invoke-virtual {v8, v7}, La/x1;->i(La/F;)Ljava/lang/Double;

    move-result-object v7

    invoke-interface {v11, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a
    .catch La/w1; {:try_start_a .. :try_end_a} :catch_7
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_6
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_5

    goto :goto_d

    :catch_5
    move-exception v0

    goto/16 :goto_2

    :catch_6
    move-exception v0

    move-object v7, v0

    goto :goto_b

    :catch_7
    move-exception v0

    goto :goto_c

    :goto_b
    const/16 v6, 0x41

    :try_start_b
    invoke-virtual/range {v2 .. v7}, La/m1;->c(JLa/y;ILjava/lang/Exception;)V

    const/16 v22, 0x1

    goto :goto_e

    :goto_c
    throw v0

    :catch_8
    move-exception v0

    const/4 v13, 0x6

    goto/16 :goto_2

    :cond_11
    const/4 v13, 0x6

    :goto_d
    move/from16 v22, v0

    :goto_e
    invoke-virtual {v2, v3, v4, v5}, La/m1;->b(JLa/y;)Z

    move-result v0

    if-nez v0, :cond_12

    goto/16 :goto_3f

    :cond_12
    monitor-enter v2
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_5

    :try_start_c
    invoke-virtual {v2, v3, v4, v5}, La/m1;->b(JLa/y;)Z

    move-result v0

    if-nez v0, :cond_13

    monitor-exit v2

    goto/16 :goto_3f

    :catchall_0
    move-exception v0

    const/4 v11, 0x1

    const/16 v18, 0x2

    goto/16 :goto_20

    :cond_13
    iget-object v0, v2, La/m1;->o:La/h1;

    invoke-interface {v0}, La/h1;->g()J

    move-result-wide v6

    iput-wide v6, v2, La/m1;->h:J

    iput-boolean v14, v2, La/m1;->f:Z

    iput-boolean v14, v2, La/m1;->g:Z

    monitor-exit v2
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    :try_start_d
    iput-boolean v14, v2, La/m1;->e:Z

    iput-boolean v14, v2, La/m1;->c:Z

    iput v14, v2, La/m1;->d:I

    if-eqz v10, :cond_14

    iget-object v0, v2, La/m1;->n:La/j1;

    invoke-interface {v0, v3, v4, v5, v10}, La/j1;->h(JLa/y;La/i0;)V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_5

    :cond_14
    const/4 v6, 0x1

    :try_start_e
    iput-boolean v6, v2, La/m1;->k:Z

    iput-boolean v14, v2, La/m1;->l:Z
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_14

    move-object v7, v5

    :try_start_f
    iget-object v5, v2, La/m1;->n:La/j1;

    move v10, v9

    iget-object v9, v8, La/x1;->g:La/s1;

    move/from16 v17, v10

    iget-object v10, v8, La/x1;->f:La/q1;

    move/from16 v23, v12

    move/from16 v26, v13

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_13

    move/from16 v17, v6

    const/16 v18, 0x2

    move-object/from16 v30, v8

    move-object v8, v7

    move-wide v6, v3

    move-object/from16 v3, v30

    move/from16 v4, v23

    :try_start_10
    invoke-interface/range {v5 .. v13}, La/j1;->k(JLa/y;La/s1;La/q1;Ljava/util/LinkedHashMap;J)V

    iget-object v5, v2, La/m1;->n:La/j1;

    const-string v9, "connected"

    const-string v10, "\u041f\u0456\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u043e"

    invoke-interface/range {v5 .. v10}, La/j1;->i(JLa/y;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_12

    move-object v5, v8

    if-eqz v22, :cond_16

    :try_start_11
    monitor-enter v2
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_9

    :try_start_12
    invoke-virtual {v2, v6, v7, v5}, La/m1;->b(JLa/y;)Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, v2, La/m1;->u:La/x1;

    if-ne v0, v3, :cond_15

    invoke-virtual {v2}, La/m1;->a()V

    goto :goto_f

    :catchall_1
    move-exception v0

    goto :goto_10

    :cond_15
    :goto_f
    monitor-exit v2

    goto :goto_12

    :goto_10
    monitor-exit v2
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_1

    :try_start_13
    throw v0

    :catch_9
    move-exception v0

    move-wide v3, v6

    :goto_11
    move/from16 v11, v17

    goto/16 :goto_21

    :cond_16
    :goto_12
    iget-object v0, v2, La/m1;->v:La/w;

    if-nez v22, :cond_1b

    invoke-virtual {v2, v6, v7, v5}, La/m1;->b(JLa/y;)Z

    move-result v8

    if-eqz v8, :cond_1b

    iget-object v8, v2, La/m1;->o:La/h1;

    invoke-interface {v8}, La/h1;->g()J

    move-result-wide v8

    iget-wide v10, v2, La/m1;->y:J

    cmp-long v8, v8, v10

    if-gez v8, :cond_17

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v8

    :goto_13
    move-wide/from16 v27, v8

    goto :goto_15

    :cond_17
    iget-boolean v8, v2, La/m1;->C:Z

    if-eqz v8, :cond_18

    iget-wide v8, v2, La/m1;->D:J

    iget-wide v10, v2, La/m1;->E:J

    iget-wide v12, v2, La/m1;->a:J

    mul-long/2addr v10, v12

    add-long/2addr v10, v8

    goto :goto_14

    :cond_18
    move-wide v10, v15

    :goto_14
    iget-wide v8, v2, La/m1;->a:J

    add-long/2addr v8, v10

    goto :goto_13

    :goto_15
    iget-object v8, v2, La/m1;->i:La/h0;

    invoke-virtual {v8, v4}, La/h0;->a(I)V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_9

    if-eqz v0, :cond_19

    :try_start_14
    iget-object v8, v0, La/w;->a:Ljava/lang/Object;

    check-cast v8, La/y;

    if-ne v8, v5, :cond_19

    iget-object v0, v0, La/w;->b:Ljava/lang/Object;

    check-cast v0, [Ljava/lang/String;
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_14} :catch_e
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_9

    :goto_16
    move-object/from16 v24, v0

    goto :goto_19

    :goto_17
    move-object v8, v3

    move v12, v4

    move-wide v3, v6

    move/from16 v11, v17

    const/4 v13, 0x3

    :goto_18
    move-object v7, v0

    goto :goto_1b

    :cond_19
    :try_start_15
    new-array v0, v14, [Ljava/lang/String;

    goto :goto_16

    :goto_19
    iget-object v0, v2, La/m1;->z:La/F;

    new-instance v26, La/A0;
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_15} :catch_e
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_d

    const/4 v8, 0x2

    move v12, v4

    move/from16 v11, v17

    const/4 v13, 0x3

    move-object/from16 v30, v3

    move-object v3, v2

    move-object/from16 v2, v26

    move-wide/from16 v31, v6

    move-object/from16 v7, v30

    move-object v6, v5

    move-wide/from16 v4, v31

    :try_start_16
    invoke-direct/range {v2 .. v8}, La/A0;-><init>(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;I)V
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_16} :catch_c
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_b

    move-object v2, v3

    move-wide v3, v4

    move-object v5, v6

    move-object/from16 v25, v0

    move-object/from16 v23, v7

    :try_start_17
    invoke-virtual/range {v23 .. v28}, La/x1;->h([Ljava/lang/String;La/F;La/A0;J)V
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_17} :catch_a
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_17} :catch_f

    move-object/from16 v8, v23

    goto :goto_1e

    :catch_a
    move-exception v0

    move-object/from16 v8, v23

    goto :goto_18

    :catch_b
    move-exception v0

    move-object v2, v3

    move-wide v3, v4

    :goto_1a
    move-object v5, v6

    goto/16 :goto_21

    :catch_c
    move-exception v0

    move-object v2, v3

    move-wide v3, v4

    move-object v5, v6

    move-object v8, v7

    goto :goto_18

    :catch_d
    move-exception v0

    move v12, v4

    move-wide v3, v6

    move/from16 v11, v17

    const/4 v13, 0x3

    goto/16 :goto_21

    :catch_e
    move-exception v0

    goto :goto_17

    :goto_1b
    const/16 v6, 0x41

    :try_start_18
    invoke-virtual/range {v2 .. v7}, La/m1;->c(JLa/y;ILjava/lang/Exception;)V

    iget-object v0, v2, La/m1;->o:La/h1;

    invoke-interface {v0}, La/h1;->g()J

    move-result-wide v6

    iget-wide v9, v2, La/m1;->a:J

    const-wide/32 v23, 0xf4240

    div-long v9, v9, v23

    const-wide/16 v23, 0x3e8

    add-long v9, v9, v23

    const-wide/16 v12, 0x2ee0

    invoke-static {v12, v13, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    add-long/2addr v6, v9

    iput-wide v6, v2, La/m1;->y:J

    monitor-enter v2
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_18} :catch_f

    :try_start_19
    invoke-virtual {v2, v3, v4, v5}, La/m1;->b(JLa/y;)Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-virtual {v2}, La/m1;->a()V

    goto :goto_1c

    :catchall_2
    move-exception v0

    goto :goto_1d

    :cond_1a
    :goto_1c
    monitor-exit v2

    goto :goto_1e

    :goto_1d
    monitor-exit v2
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_2

    :try_start_1a
    throw v0

    :catch_f
    move-exception v0

    goto/16 :goto_21

    :cond_1b
    move-object v8, v3

    move-wide v3, v6

    move/from16 v11, v17

    :goto_1e
    invoke-virtual {v2, v3, v4, v5}, La/m1;->b(JLa/y;)Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-virtual {v8}, La/x1;->f()Ljava/util/LinkedHashMap;

    move-result-object v10

    if-nez v22, :cond_1d

    iget-object v0, v2, La/m1;->u:La/x1;

    if-ne v0, v8, :cond_1d

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iget-object v0, v8, La/x1;->j:La/m;

    iget-object v9, v8, La/x1;->f:La/q1;

    iget-object v9, v9, La/q1;->e:Ljava/lang/Double;

    invoke-virtual {v0, v10, v6, v7, v9}, La/m;->a(Ljava/util/LinkedHashMap;JLjava/lang/Double;)I

    move-result v0

    iget-object v9, v8, La/x1;->k:La/o1;

    invoke-virtual {v9, v10, v6, v7}, La/o1;->a(Ljava/util/LinkedHashMap;J)I

    move-result v9

    if-eqz v0, :cond_1c

    const/4 v7, 0x0

    move v6, v0

    invoke-virtual/range {v2 .. v7}, La/m1;->c(JLa/y;ILjava/lang/Exception;)V

    :cond_1c
    if-eqz v9, :cond_1d

    const/4 v7, 0x0

    move v6, v9

    invoke-virtual/range {v2 .. v7}, La/m1;->c(JLa/y;ILjava/lang/Exception;)V

    :cond_1d
    invoke-virtual {v2, v3, v4, v5}, La/m1;->b(JLa/y;)Z

    move-result v0
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_1a} :catch_f

    if-eqz v0, :cond_1e

    move-object v6, v5

    :try_start_1b
    iget-object v5, v2, La/m1;->n:La/j1;

    iget-object v0, v8, La/x1;->i:La/J;

    iget-object v9, v0, La/J;->a:La/B;
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_1b} :catch_11

    move-object v8, v6

    move-wide v6, v3

    :try_start_1c
    invoke-interface/range {v5 .. v10}, La/j1;->a(JLa/y;La/B;Ljava/util/LinkedHashMap;)V
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_1c} :catch_10

    move-wide v3, v6

    move-object v5, v8

    goto :goto_1f

    :catch_10
    move-exception v0

    move-wide v3, v6

    move-object v5, v8

    goto :goto_21

    :catch_11
    move-exception v0

    goto/16 :goto_1a

    :cond_1e
    :goto_1f
    :try_start_1d
    iget-object v0, v2, La/m1;->w:La/k1;

    if-eqz v0, :cond_1f

    iput v14, v0, La/k1;->h:I

    :cond_1f
    invoke-virtual {v2}, La/m1;->o()V
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_1d} :catch_f

    move-wide v6, v3

    move v3, v11

    move v8, v14

    move v12, v8

    move/from16 v17, v12

    goto/16 :goto_3d

    :catch_12
    move-exception v0

    move-wide v3, v6

    move-object v5, v8

    goto/16 :goto_11

    :catch_13
    move-exception v0

    move v11, v6

    move-object v5, v7

    goto/16 :goto_3

    :catch_14
    move-exception v0

    move v11, v6

    goto/16 :goto_3

    :goto_20
    :try_start_1e
    monitor-exit v2
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_3

    :try_start_1f
    throw v0
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_1f} :catch_f

    :catchall_3
    move-exception v0

    goto :goto_20

    :catch_15
    move-exception v0

    move-wide v3, v6

    move v14, v8

    goto/16 :goto_2

    :goto_21
    invoke-virtual {v2, v3, v4, v5}, La/m1;->b(JLa/y;)Z

    move-result v6

    if-nez v6, :cond_20

    goto/16 :goto_3f

    :cond_20
    iget-object v6, v2, La/m1;->i:La/h0;

    invoke-virtual {v6, v0}, La/h0;->c(Ljava/lang/Exception;)V

    instance-of v6, v0, La/r1;

    if-nez v6, :cond_21

    instance-of v6, v0, La/M1;

    if-nez v6, :cond_21

    move v13, v14

    goto :goto_22

    :cond_21
    move v13, v11

    :goto_22
    instance-of v6, v0, La/t1;

    if-nez v6, :cond_23

    instance-of v7, v0, La/w1;

    if-nez v7, :cond_23

    instance-of v7, v0, Ljava/lang/SecurityException;

    if-nez v7, :cond_23

    instance-of v7, v0, La/M1;

    if-eqz v7, :cond_22

    move-object v7, v0

    check-cast v7, La/M1;

    iget v7, v7, La/M1;->a:I

    if-lt v7, v11, :cond_22

    const/4 v9, 0x3

    if-gt v7, v9, :cond_22

    goto :goto_23

    :cond_22
    move/from16 v22, v14

    goto :goto_24

    :cond_23
    :goto_23
    move/from16 v22, v11

    :goto_24
    monitor-enter v2

    :try_start_20
    invoke-virtual {v2, v3, v4, v5}, La/m1;->b(JLa/y;)Z

    move-result v7

    if-nez v7, :cond_24

    monitor-exit v2

    goto/16 :goto_3f

    :catchall_4
    move-exception v0

    goto/16 :goto_42

    :cond_24
    if-eqz v13, :cond_25

    if-eqz v22, :cond_26

    :cond_25
    invoke-virtual {v2}, La/m1;->a()V

    :cond_26
    if-eqz v22, :cond_27

    iput-boolean v14, v2, La/m1;->r:Z

    :cond_27
    iget-object v7, v2, La/m1;->w:La/k1;

    if-eqz v7, :cond_28

    if-nez v22, :cond_29

    iget-object v7, v2, La/m1;->w:La/k1;

    iget v8, v7, La/k1;->h:I

    add-int/2addr v8, v11

    iput v8, v7, La/k1;->h:I

    const/4 v9, 0x3

    if-lt v8, v9, :cond_28

    goto :goto_25

    :cond_28
    const/4 v10, 0x0

    goto :goto_26

    :cond_29
    :goto_25
    iget-object v7, v2, La/m1;->w:La/k1;

    const/4 v10, 0x0

    iput-object v10, v2, La/m1;->w:La/k1;

    goto :goto_27

    :goto_26
    move-object v7, v10

    :goto_27
    monitor-exit v2
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_4

    if-eqz v7, :cond_2a

    move-object v8, v5

    iget-object v5, v2, La/m1;->n:La/j1;

    iget-object v9, v7, La/k1;->b:Ljava/lang/String;

    iget-object v10, v7, La/k1;->c:Ljava/lang/String;

    move v7, v11

    sget-object v11, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    const/4 v12, 0x1

    move/from16 v30, v18

    move/from16 v18, v6

    move-wide/from16 v31, v3

    move v3, v7

    move-wide/from16 v6, v31

    move/from16 v4, v30

    invoke-interface/range {v5 .. v12}, La/j1;->d(JLa/y;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    move-object v5, v8

    goto :goto_28

    :cond_2a
    move/from16 v30, v18

    move/from16 v18, v6

    move-wide v6, v3

    move/from16 v4, v30

    move v3, v11

    :goto_28
    iget-object v8, v2, La/m1;->i:La/h0;

    iget v8, v8, La/h0;->c:I

    iget-boolean v9, v5, La/y;->c:Z

    instance-of v10, v0, La/l1;

    if-nez v10, :cond_2b

    if-nez v18, :cond_2b

    instance-of v10, v0, La/w1;

    if-eqz v10, :cond_2c

    :cond_2b
    move/from16 v23, v3

    move/from16 v20, v4

    goto/16 :goto_2f

    :cond_2c
    instance-of v10, v0, La/M1;

    if-eqz v10, :cond_2e

    move-object v8, v0

    check-cast v8, La/M1;

    iget v8, v8, La/M1;->a:I

    const/4 v10, 0x6

    if-ne v8, v10, :cond_2d

    const-string v8, "\u041b\u043e\u0433\u0435\u0440 \u0437\u0430\u0439\u043d\u044f\u0442\u0438\u0439. \u041f\u043e\u0432\u0442\u043e\u0440\u044e \u0447\u0438\u0442\u0430\u043d\u043d\u044f \u043d\u0430\u0441\u0442\u0443\u043f\u043d\u0438\u043c \u0446\u0438\u043a\u043b\u043e\u043c"

    :goto_29
    move/from16 v23, v3

    move/from16 v20, v4

    :goto_2a
    move-object v10, v8

    goto/16 :goto_30

    :cond_2d
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "\u041b\u043e\u0433\u0435\u0440 \u0432\u0456\u0434\u0445\u0438\u043b\u0438\u0432 \u0447\u0438\u0442\u0430\u043d\u043d\u044f: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_29

    :cond_2e
    const/4 v10, 0x6

    if-eq v8, v3, :cond_2f

    if-eq v8, v4, :cond_2f

    move v12, v14

    goto :goto_2b

    :cond_2f
    move v12, v3

    :goto_2b
    sget-object v11, La/m1;->F:[I

    if-eqz v11, :cond_30

    move/from16 v23, v3

    move/from16 v20, v4

    move/from16 v26, v10

    const/4 v4, 0x5

    const/4 v10, 0x7

    goto :goto_2c

    :cond_30
    const/16 v11, 0x18

    move/from16 v20, v4

    new-array v4, v11, [I

    move/from16 v23, v3

    sget-object v3, La/g0;->a:[I

    move/from16 v26, v10

    const/4 v10, 0x0

    invoke-static {v3, v10, v4, v10, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    new-array v3, v11, [I

    invoke-static {v4, v14, v3, v14, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    new-array v3, v11, [I

    const/16 v4, 0xf

    const/16 v10, 0xe

    :try_start_21
    aput v4, v3, v10
    :try_end_21
    .catch Ljava/lang/NoSuchFieldError; {:try_start_21 .. :try_end_21} :catch_16

    :catch_16
    const/16 v24, 0xa

    const/16 v25, 0x9

    :try_start_22
    aput v24, v3, v25
    :try_end_22
    .catch Ljava/lang/NoSuchFieldError; {:try_start_22 .. :try_end_22} :catch_17

    :catch_17
    move/from16 v27, v4

    const/4 v4, 0x5

    :try_start_23
    aput v4, v3, v19
    :try_end_23
    .catch Ljava/lang/NoSuchFieldError; {:try_start_23 .. :try_end_23} :catch_18

    :catch_18
    :try_start_24
    aput v26, v3, v4
    :try_end_24
    .catch Ljava/lang/NoSuchFieldError; {:try_start_24 .. :try_end_24} :catch_19

    :catch_19
    const/16 v17, 0x3

    :try_start_25
    aput v19, v3, v17
    :try_end_25
    .catch Ljava/lang/NoSuchFieldError; {:try_start_25 .. :try_end_25} :catch_1a

    :catch_1a
    :try_start_26
    aput v17, v3, v20
    :try_end_26
    .catch Ljava/lang/NoSuchFieldError; {:try_start_26 .. :try_end_26} :catch_1b

    :catch_1b
    const/16 v17, 0xb

    :try_start_27
    aput v17, v3, v24
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_27} :catch_1c

    :catch_1c
    const/16 v19, 0x10

    :try_start_28
    aput v19, v3, v27
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_28} :catch_1d

    :catch_1d
    const/16 v21, 0x17

    const/16 v24, 0x16

    :try_start_29
    aput v21, v3, v24
    :try_end_29
    .catch Ljava/lang/NoSuchFieldError; {:try_start_29 .. :try_end_29} :catch_1e

    :catch_1e
    const/16 v27, 0x12

    const/16 v28, 0x11

    :try_start_2a
    aput v27, v3, v28
    :try_end_2a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2a .. :try_end_2a} :catch_1f

    :catch_1f
    const/16 v29, 0x13

    :try_start_2b
    aput v29, v3, v27
    :try_end_2b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2b .. :try_end_2b} :catch_20

    :catch_20
    const/16 v27, 0x15

    :try_start_2c
    aput v24, v3, v27
    :try_end_2c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2c .. :try_end_2c} :catch_21

    :catch_21
    :try_start_2d
    aput v20, v3, v23
    :try_end_2d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2d .. :try_end_2d} :catch_22

    :catch_22
    :try_start_2e
    aput v11, v3, v21
    :try_end_2e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2e .. :try_end_2e} :catch_23

    :catch_23
    const/16 v11, 0x14

    :try_start_2f
    aput v27, v3, v11
    :try_end_2f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2f .. :try_end_2f} :catch_24

    :catch_24
    const/16 v21, 0x8

    move/from16 v24, v10

    const/4 v10, 0x7

    :try_start_30
    aput v21, v3, v10
    :try_end_30
    .catch Ljava/lang/NoSuchFieldError; {:try_start_30 .. :try_end_30} :catch_25

    :catch_25
    :try_start_31
    aput v28, v3, v19
    :try_end_31
    .catch Ljava/lang/NoSuchFieldError; {:try_start_31 .. :try_end_31} :catch_26

    :catch_26
    const/16 v19, 0xd

    :try_start_32
    aput v24, v3, v19
    :try_end_32
    .catch Ljava/lang/NoSuchFieldError; {:try_start_32 .. :try_end_32} :catch_27

    :catch_27
    :try_start_33
    aput v10, v3, v26
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_33 .. :try_end_33} :catch_28

    :catch_28
    :try_start_34
    aput v23, v3, v14
    :try_end_34
    .catch Ljava/lang/NoSuchFieldError; {:try_start_34 .. :try_end_34} :catch_29

    :catch_29
    :try_start_35
    aput v25, v3, v21
    :try_end_35
    .catch Ljava/lang/NoSuchFieldError; {:try_start_35 .. :try_end_35} :catch_2a

    :catch_2a
    const/16 v21, 0xc

    :try_start_36
    aput v21, v3, v17
    :try_end_36
    .catch Ljava/lang/NoSuchFieldError; {:try_start_36 .. :try_end_36} :catch_2b

    :catch_2b
    :try_start_37
    aput v11, v3, v29
    :try_end_37
    .catch Ljava/lang/NoSuchFieldError; {:try_start_37 .. :try_end_37} :catch_2c

    :catch_2c
    :try_start_38
    aput v19, v3, v21
    :try_end_38
    .catch Ljava/lang/NoSuchFieldError; {:try_start_38 .. :try_end_38} :catch_2d

    :catch_2d
    sput-object v3, La/m1;->F:[I

    move-object v11, v3

    :goto_2c
    invoke-static {v0}, La/k0;->d(Ljava/lang/Exception;)I

    move-result v3

    if-eqz v3, :cond_37

    add-int/lit8 v3, v3, -0x1

    aget v3, v11, v3

    packed-switch v3, :pswitch_data_0

    :pswitch_0
    if-eqz v12, :cond_31

    const-string v8, "\u041d\u0435 \u0432\u0434\u0430\u043b\u043e\u0441\u044f \u043f\u0456\u0434\u043a\u043b\u044e\u0447\u0438\u0442\u0438\u0441\u044f. \u041f\u0435\u0440\u0435\u0432\u0456\u0440 IP, \u043f\u043e\u0440\u0442 \u0456 \u043c\u0435\u0440\u0435\u0436\u0443"

    goto/16 :goto_2a

    :cond_31
    if-eqz v9, :cond_32

    const-string v3, "\u0417\u0432\u2019\u044f\u0437\u043e\u043a \u043f\u0435\u0440\u0435\u0440\u0432\u0430\u043d\u043e. \u041f\u0435\u0440\u0435\u0432\u0456\u0440 IP, \u043f\u043e\u0440\u0442 \u0456 Unit ID"

    :goto_2d
    move-object v8, v3

    goto/16 :goto_2a

    :cond_32
    const-string v3, "\u0417\u0432\u2019\u044f\u0437\u043e\u043a \u043f\u0435\u0440\u0435\u0440\u0432\u0430\u043d\u043e. \u041f\u0435\u0440\u0435\u0432\u0456\u0440 IP, SN \u0456 Wi-Fi"

    goto :goto_2d

    :pswitch_1
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v8

    goto/16 :goto_2a

    :pswitch_2
    const-string v8, "\u041d\u0435\u043a\u043e\u0440\u0435\u043a\u0442\u043d\u0438\u0439 \u0432\u0438\u043c\u0456\u0440. \u041e\u0447\u0456\u043a\u0443\u044e \u043d\u0430\u0441\u0442\u0443\u043f\u043d\u0435 \u043e\u043d\u043e\u0432\u043b\u0435\u043d\u043d\u044f"

    goto/16 :goto_2a

    :pswitch_3
    const-string v8, "Android \u043d\u0435 \u043d\u0430\u0434\u0430\u0432 \u0434\u043e\u0441\u0442\u0443\u043f \u0434\u043e \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u0457 \u043c\u0435\u0440\u0435\u0436\u0456"

    goto/16 :goto_2a

    :pswitch_4
    const-string v8, "\u041d\u0435\u043a\u043e\u0440\u0435\u043a\u0442\u043d\u0430 \u0430\u0434\u0440\u0435\u0441\u0430 \u0443 \u0432\u0456\u0434\u043f\u043e\u0432\u0456\u0434\u0456. \u041f\u0435\u0440\u0435\u0432\u0456\u0440 Unit ID"

    goto/16 :goto_2a

    :pswitch_5
    const-string v8, "\u041d\u0435\u043a\u043e\u0440\u0435\u043a\u0442\u043d\u0430 \u0432\u0456\u0434\u043f\u043e\u0432\u0456\u0434\u044c. \u041f\u0435\u0440\u0435\u0432\u0456\u0440 \u043f\u0440\u043e\u0442\u043e\u043a\u043e\u043b \u0456 \u043f\u043e\u0440\u0442"

    goto/16 :goto_2a

    :pswitch_6
    const-string v8, "\u041b\u043e\u0433\u0435\u0440 \u0437\u0430\u043a\u0440\u0438\u0432 \u0437\u2019\u0454\u0434\u043d\u0430\u043d\u043d\u044f. \u041f\u0435\u0440\u0435\u0432\u0456\u0440 \u0456\u043d\u0448\u0456 \u043f\u0456\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u043d\u044f \u0434\u043e \u043d\u044c\u043e\u0433\u043e"

    goto/16 :goto_2a

    :pswitch_7
    const-string v8, "\u0417\u2019\u0454\u0434\u043d\u0430\u043d\u043d\u044f \u0441\u043a\u0438\u043d\u0443\u0442\u043e. \u041f\u0435\u0440\u0435\u0432\u0456\u0440 \u043c\u0435\u0440\u0435\u0436\u0443 \u0439 \u0434\u043e\u0441\u0442\u0443\u043f \u0434\u043e \u043b\u043e\u0433\u0435\u0440\u0430"

    goto/16 :goto_2a

    :pswitch_8
    const-string v8, "\u0417\u2019\u0454\u0434\u043d\u0430\u043d\u043d\u044f \u043f\u0435\u0440\u0435\u0440\u0432\u0430\u043d\u043e. \u041f\u0435\u0440\u0435\u0432\u0456\u0440 \u043c\u0435\u0440\u0435\u0436\u0443 \u0439 \u043f\u043e\u0432\u0442\u043e\u0440\u0438 \u0441\u043f\u0440\u043e\u0431\u0443"

    goto/16 :goto_2a

    :pswitch_9
    const-string v8, "\u041f\u0456\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u043d\u044f \u0432\u0456\u0434\u0445\u0438\u043b\u0435\u043d\u043e. \u041f\u0435\u0440\u0435\u0432\u0456\u0440 IP, \u043f\u043e\u0440\u0442 \u0456 \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u0438\u0439 \u0434\u043e\u0441\u0442\u0443\u043f \u0434\u043e \u043b\u043e\u0433\u0435\u0440\u0430"

    goto/16 :goto_2a

    :pswitch_a
    const-string v8, "\u041d\u0435\u043c\u0430\u0454 \u043c\u0430\u0440\u0448\u0440\u0443\u0442\u0443 \u0434\u043e \u043b\u043e\u0433\u0435\u0440\u0430. \u041f\u0435\u0440\u0435\u0432\u0456\u0440 Wi-Fi \u0430\u0431\u043e VPN"

    goto/16 :goto_2a

    :pswitch_b
    if-eqz v12, :cond_33

    const-string v8, "\u0427\u0430\u0441 \u043f\u0456\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u043d\u044f \u0432\u0438\u0447\u0435\u0440\u043f\u0430\u043d\u043e. \u041f\u0435\u0440\u0435\u0432\u0456\u0440 IP, \u043f\u043e\u0440\u0442 \u0456 \u043c\u0435\u0440\u0435\u0436\u0443"

    goto/16 :goto_2a

    :cond_33
    if-eq v8, v4, :cond_36

    move/from16 v3, v26

    if-eq v8, v3, :cond_36

    if-ne v8, v10, :cond_34

    goto :goto_2e

    :cond_34
    if-eqz v9, :cond_35

    const-string v3, "\u041b\u043e\u0433\u0435\u0440 \u043d\u0435 \u0432\u0456\u0434\u043f\u043e\u0432\u0456\u0432 \u0432\u0447\u0430\u0441\u043d\u043e. \u041f\u0435\u0440\u0435\u0432\u0456\u0440 \u043f\u0440\u043e\u0442\u043e\u043a\u043e\u043b \u0456 Unit ID"

    goto :goto_2d

    :cond_35
    const-string v3, "\u041b\u043e\u0433\u0435\u0440 \u043d\u0435 \u0432\u0456\u0434\u043f\u043e\u0432\u0456\u0432 \u0432\u0447\u0430\u0441\u043d\u043e. \u041f\u0435\u0440\u0435\u0432\u0456\u0440 \u043f\u0440\u043e\u0442\u043e\u043a\u043e\u043b \u0456 SN \u043b\u043e\u0433\u0435\u0440\u0430"

    goto :goto_2d

    :cond_36
    :goto_2e
    const-string v8, "\u041b\u043e\u0433\u0435\u0440 \u043f\u0435\u0440\u0435\u0441\u0442\u0430\u0432 \u0432\u0456\u0434\u043f\u043e\u0432\u0456\u0434\u0430\u0442\u0438. \u041f\u0435\u0440\u0435\u0432\u0456\u0440 \u043c\u0435\u0440\u0435\u0436\u0443 \u0439 \u0434\u043e\u0441\u0442\u0443\u043f \u0434\u043e \u043b\u043e\u0433\u0435\u0440\u0430"

    goto/16 :goto_2a

    :cond_37
    const/4 v0, 0x0

    throw v0

    :goto_2f
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v8

    goto/16 :goto_2a

    :goto_30
    const-string v3, "error"

    if-eqz v18, :cond_39

    const-string v3, "profile-required"

    :cond_38
    :goto_31
    move-object v9, v3

    goto :goto_32

    :cond_39
    if-nez v22, :cond_38

    if-nez v13, :cond_38

    instance-of v4, v0, Ljava/io/IOException;

    if-eqz v4, :cond_38

    const-string v4, "Wi-Fi"

    invoke-virtual {v10, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_38

    const-string v4, "\u041c\u0435\u0440\u0435\u0436\u0430 \u0437\u043c\u0456\u043d\u0438\u043b\u0430\u0441\u044f"

    invoke-virtual {v10, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_38

    const-string v3, "retrying-transport"

    goto :goto_31

    :goto_32
    if-nez v22, :cond_3a

    if-nez v13, :cond_3a

    instance-of v3, v0, Ljava/io/IOException;

    if-eqz v3, :cond_3a

    const-string v3, "\u041c\u0435\u0440\u0435\u0436\u0430 \u0437\u043c\u0456\u043d\u0438\u043b\u0430\u0441\u044f"

    invoke-virtual {v10, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3a

    move/from16 v12, v23

    goto :goto_33

    :cond_3a
    move v12, v14

    :goto_33
    monitor-enter v2

    :try_start_39
    invoke-virtual {v2, v6, v7, v5}, La/m1;->b(JLa/y;)Z

    move-result v3

    if-nez v3, :cond_3b

    monitor-exit v2

    goto/16 :goto_3f

    :catchall_5
    move-exception v0

    goto/16 :goto_41

    :cond_3b
    const-string v3, "retrying-transport"

    invoke-virtual {v9, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3c

    instance-of v3, v0, La/l1;

    if-nez v3, :cond_3c

    move/from16 v3, v23

    goto :goto_34

    :cond_3c
    move v3, v14

    :goto_34
    iget-boolean v4, v2, La/m1;->C:Z

    if-nez v4, :cond_3f

    if-eqz v12, :cond_3f

    if-eqz v3, :cond_3e

    iget-boolean v3, v2, La/m1;->c:Z

    if-eqz v3, :cond_3d

    goto :goto_36

    :cond_3d
    :goto_35
    move/from16 v3, v23

    goto :goto_37

    :cond_3e
    :goto_36
    iget-boolean v3, v2, La/m1;->f:Z

    if-eqz v3, :cond_3f

    goto :goto_35

    :goto_37
    iput-boolean v3, v2, La/m1;->c:Z

    const/4 v11, 0x1

    goto :goto_38

    :cond_3f
    move v11, v14

    :goto_38
    iput-boolean v14, v2, La/m1;->f:Z

    monitor-exit v2
    :try_end_39
    .catchall {:try_start_39 .. :try_end_39} :catchall_5

    iget-boolean v3, v2, La/m1;->C:Z

    if-nez v3, :cond_40

    iget-boolean v3, v5, La/y;->c:Z

    if-nez v3, :cond_40

    if-eqz v12, :cond_40

    iget-object v3, v2, La/m1;->i:La/h0;

    iget v4, v3, La/h0;->c:I

    move/from16 v8, v20

    if-ne v4, v8, :cond_40

    iget v4, v3, La/h0;->a:I

    if-ne v4, v8, :cond_40

    iget v3, v3, La/h0;->b:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_40

    invoke-static {v0}, La/k0;->d(Ljava/lang/Exception;)I

    move-result v3

    if-ne v3, v8, :cond_40

    iget v3, v2, La/m1;->d:I

    add-int/lit8 v8, v3, 0x1

    goto :goto_39

    :cond_40
    move v8, v14

    :goto_39
    iput v8, v2, La/m1;->d:I

    iget-boolean v3, v2, La/m1;->e:Z

    if-nez v3, :cond_41

    const/4 v4, 0x2

    if-ne v8, v4, :cond_41

    const/4 v3, 0x1

    iput-boolean v3, v2, La/m1;->e:Z

    xor-int/lit8 v8, v11, 0x1

    move/from16 v17, v8

    goto :goto_3a

    :cond_41
    const/4 v3, 0x1

    move/from16 v17, v14

    :goto_3a
    iput-boolean v3, v2, La/m1;->l:Z

    if-eqz v22, :cond_42

    const/16 v4, 0x4b

    :goto_3b
    move/from16 v23, v3

    move-wide/from16 v30, v6

    move-object v7, v0

    move v6, v4

    move-wide/from16 v3, v30

    goto :goto_3c

    :cond_42
    if-eqz v11, :cond_43

    const/16 v4, 0x49

    goto :goto_3b

    :cond_43
    if-eqz v17, :cond_44

    const/16 v4, 0x37

    goto :goto_3b

    :cond_44
    const/16 v4, 0x4a

    goto :goto_3b

    :goto_3c
    invoke-virtual/range {v2 .. v7}, La/m1;->c(JLa/y;ILjava/lang/Exception;)V

    move-object v0, v7

    iget-object v6, v2, La/m1;->n:La/j1;

    move-object v8, v5

    move-object v5, v6

    move-wide v6, v3

    move/from16 v3, v23

    invoke-interface/range {v5 .. v10}, La/j1;->i(JLa/y;Ljava/lang/String;Ljava/lang/String;)V

    move-object v5, v8

    instance-of v4, v0, La/w1;

    if-nez v4, :cond_45

    instance-of v0, v0, Ljava/io/IOException;

    if-eqz v0, :cond_46

    if-nez v13, :cond_46

    if-nez v22, :cond_46

    :cond_45
    iget-object v0, v2, La/m1;->n:La/j1;

    invoke-interface {v0, v6, v7, v5, v4}, La/j1;->f(JLa/y;Z)V

    :cond_46
    if-eqz v22, :cond_47

    goto :goto_3f

    :cond_47
    move v8, v12

    move v12, v11

    :goto_3d
    monitor-enter v2

    :try_start_3a
    invoke-virtual {v2, v6, v7, v5}, La/m1;->b(JLa/y;)Z

    move-result v0

    if-eqz v0, :cond_4c

    iget-boolean v0, v2, La/m1;->r:Z

    if-eqz v0, :cond_4c

    iget-boolean v0, v2, La/m1;->C:Z

    if-nez v0, :cond_48

    if-eqz v8, :cond_48

    iget-boolean v0, v2, La/m1;->f:Z

    if-eqz v0, :cond_48

    iput-boolean v3, v2, La/m1;->c:Z

    move v12, v3

    goto :goto_3e

    :catchall_6
    move-exception v0

    goto :goto_40

    :cond_48
    :goto_3e
    iput-boolean v14, v2, La/m1;->f:Z

    iput-boolean v8, v2, La/m1;->g:Z

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    iget-boolean v0, v2, La/m1;->C:Z

    if-eqz v0, :cond_49

    iget-wide v8, v2, La/m1;->D:J

    move-wide v15, v8

    :cond_49
    sub-long/2addr v3, v15

    iget-wide v8, v2, La/m1;->a:J

    const-wide/16 v13, 0x0

    invoke-static {v13, v14, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    rem-long/2addr v3, v8

    sub-long/2addr v8, v3

    if-eqz v17, :cond_4a

    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x2

    invoke-virtual {v0, v3, v4}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v3

    invoke-static {v8, v9, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    :cond_4a
    if-eqz v12, :cond_4b

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x1c2

    invoke-virtual {v0, v3, v4}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v8

    :cond_4b
    move-wide v3, v6

    move-wide v6, v8

    invoke-virtual/range {v2 .. v7}, La/m1;->k(JLa/y;J)V

    :cond_4c
    monitor-exit v2

    :cond_4d
    :goto_3f
    return-void

    :goto_40
    monitor-exit v2
    :try_end_3a
    .catchall {:try_start_3a .. :try_end_3a} :catchall_6

    throw v0

    :goto_41
    :try_start_3b
    monitor-exit v2
    :try_end_3b
    .catchall {:try_start_3b .. :try_end_3b} :catchall_5

    throw v0

    :goto_42
    :try_start_3c
    monitor-exit v2
    :try_end_3c
    .catchall {:try_start_3c .. :try_end_3c} :catchall_4

    throw v0

    :catchall_7
    move-exception v0

    goto :goto_44

    :cond_4e
    :goto_43
    :try_start_3d
    monitor-exit v2

    return-void

    :goto_44
    monitor-exit v2
    :try_end_3d
    .catchall {:try_start_3d .. :try_end_3d} :catchall_7

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_0
        :pswitch_8
        :pswitch_7
        :pswitch_0
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_a
        :pswitch_1
    .end packed-switch
.end method
