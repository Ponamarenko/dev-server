.class public final synthetic La/x0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lua/tehnika/monitor/MainActivity;

.field public final synthetic c:J

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:La/e0;

.field public final synthetic f:La/f0;


# direct methods
.method public synthetic constructor <init>(Lua/tehnika/monitor/MainActivity;JLjava/lang/String;La/e0;La/f0;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    iput v0, p0, La/x0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/x0;->b:Lua/tehnika/monitor/MainActivity;

    iput-wide p2, p0, La/x0;->c:J

    iput-object p4, p0, La/x0;->d:Ljava/lang/String;

    iput-object p5, p0, La/x0;->e:La/e0;

    iput-object p6, p0, La/x0;->f:La/f0;

    return-void
.end method

.method public synthetic constructor <init>(Lua/tehnika/monitor/MainActivity;La/e0;JLjava/lang/String;La/f0;)V
    .locals 1

    .line 2
    const/4 v0, 0x0

    iput v0, p0, La/x0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/x0;->b:Lua/tehnika/monitor/MainActivity;

    iput-object p2, p0, La/x0;->e:La/e0;

    iput-wide p3, p0, La/x0;->c:J

    iput-object p5, p0, La/x0;->d:Ljava/lang/String;

    iput-object p6, p0, La/x0;->f:La/f0;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 17

    move-object/from16 v1, p0

    iget v0, v1, La/x0;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, v1, La/x0;->b:Lua/tehnika/monitor/MainActivity;

    iget-wide v2, v1, La/x0;->c:J

    iget-object v4, v1, La/x0;->d:Ljava/lang/String;

    iget-object v5, v1, La/x0;->e:La/e0;

    iget-object v6, v1, La/x0;->f:La/f0;

    iget-object v7, v0, Lua/tehnika/monitor/MainActivity;->r:La/G1;

    invoke-virtual {v7, v2, v3, v4}, La/G1;->d(JLjava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_a

    iget-boolean v7, v0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-nez v7, :cond_0

    goto/16 :goto_5

    :cond_0
    const/4 v7, 0x0

    iput-object v7, v0, Lua/tehnika/monitor/MainActivity;->z:La/e0;

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->V()Z

    move-result v7

    if-nez v7, :cond_1

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->F()V

    goto/16 :goto_5

    :cond_1
    iget-object v7, v0, Lua/tehnika/monitor/MainActivity;->r:La/G1;

    invoke-virtual {v5}, La/e0;->o()Ljava/util/ArrayList;

    move-result-object v8

    monitor-enter v7

    :try_start_0
    invoke-virtual {v7, v2, v3, v4}, La/G1;->d(JLjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_9

    iget-object v2, v7, La/G1;->f:La/f0;

    if-eqz v2, :cond_9

    iget-boolean v2, v7, La/G1;->e:Z

    if-eqz v2, :cond_2

    goto/16 :goto_3

    :cond_2
    const/4 v2, 0x1

    iput-boolean v2, v7, La/G1;->e:Z

    new-instance v2, Ljava/util/HashSet;

    iget-object v3, v7, La/G1;->f:La/f0;

    invoke-virtual {v3}, La/f0;->e()Ljava/util/ArrayList;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v4, 0x0

    :cond_3
    :goto_0
    if-lt v4, v3, :cond_7

    monitor-exit v7

    invoke-virtual {v5}, La/e0;->p()Z

    move-result v2

    if-eqz v2, :cond_4

    const-string v2, "error"

    const-string v3, "\u041d\u0435 \u0432\u0434\u0430\u043b\u043e\u0441\u044f \u043f\u0435\u0440\u0435\u0432\u0456\u0440\u0438\u0442\u0438 \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u0443 \u043c\u0435\u0440\u0435\u0436\u0443"

    :goto_1
    invoke-virtual {v0, v2, v3, v5, v6}, Lua/tehnika/monitor/MainActivity;->z(Ljava/lang/String;Ljava/lang/String;La/e0;La/f0;)V

    goto :goto_5

    :cond_4
    const-string v2, "done"

    iget-boolean v3, v5, La/e0;->r:Z

    if-eqz v3, :cond_6

    invoke-virtual {v5}, La/e0;->o()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_5

    const-string v3, "\u041f\u043e\u0448\u0443\u043a \u043e\u0431\u043c\u0435\u0436\u0435\u043d\u043e \u0447\u0430\u0441\u043e\u043c. \u0420\u0435\u0437\u0443\u043b\u044c\u0442\u0430\u0442\u0438 \u043d\u0435\u043f\u043e\u0432\u043d\u0456."

    goto :goto_1

    :cond_5
    const-string v3, "\u041f\u043e\u0448\u0443\u043a \u0437\u0430\u0432\u0435\u0440\u0448\u0435\u043d\u043e \u0447\u0430\u0441\u0442\u043a\u043e\u0432\u043e. \u041c\u043e\u0436\u043d\u0430 \u043e\u0431\u0440\u0430\u0442\u0438 \u0437\u043d\u0430\u0439\u0434\u0435\u043d\u0438\u0439 \u043f\u0440\u0438\u0441\u0442\u0440\u0456\u0439."

    goto :goto_1

    :cond_6
    const-string v3, "\u041f\u043e\u0448\u0443\u043a \u0437\u0430\u0432\u0435\u0440\u0448\u0435\u043d\u043e"

    goto :goto_1

    :cond_7
    :try_start_1
    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v4, v4, 0x1

    check-cast v9, La/b0;

    iget-object v10, v9, La/b0;->a:Ljava/lang/String;

    invoke-virtual {v2, v10}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3

    iget-object v10, v7, La/G1;->h:Ljava/util/HashSet;

    new-instance v11, Ljava/lang/StringBuilder;

    iget-object v12, v9, La/b0;->a:Ljava/lang/String;

    invoke-static {v12}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v12, ":"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, v9, La/b0;->f:I

    if-nez v9, :cond_8

    iget v9, v7, La/G1;->g:I

    goto :goto_2

    :catchall_0
    move-exception v0

    goto :goto_4

    :cond_8
    :goto_2
    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_9
    :goto_3
    monitor-exit v7

    goto :goto_5

    :goto_4
    :try_start_2
    monitor-exit v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    :cond_a
    :goto_5
    return-void

    :pswitch_0
    iget-object v13, v1, La/x0;->e:La/e0;

    iget-wide v4, v1, La/x0;->c:J

    iget-object v6, v1, La/x0;->d:Ljava/lang/String;

    iget-object v15, v1, La/x0;->f:La/f0;

    iget-object v9, v1, La/x0;->b:Lua/tehnika/monitor/MainActivity;

    iget-object v2, v9, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    :try_start_3
    new-instance v10, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v10}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    new-instance v8, La/O0;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    move-wide v11, v4

    move-object v14, v13

    move-object v13, v6

    :try_start_4
    invoke-direct/range {v8 .. v15}, La/O0;-><init>(Lua/tehnika/monitor/MainActivity;Ljava/util/concurrent/atomic/AtomicLong;JLjava/lang/String;La/e0;La/f0;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    move-wide v4, v11

    move-object v6, v13

    move-object v13, v14

    :try_start_5
    invoke-virtual {v13, v8}, La/e0;->q(La/c0;)V

    new-instance v8, La/x0;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    move-wide v10, v4

    move-object v12, v6

    move-object v14, v15

    :try_start_6
    invoke-direct/range {v8 .. v14}, La/x0;-><init>(Lua/tehnika/monitor/MainActivity;JLjava/lang/String;La/e0;La/f0;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    move-wide v4, v10

    move-object v6, v12

    :try_start_7
    invoke-virtual {v2, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0

    goto :goto_8

    :catch_0
    move-exception v0

    :goto_6
    move-object v7, v0

    move-object v3, v2

    goto :goto_7

    :catch_1
    move-exception v0

    move-wide v4, v10

    move-object v6, v12

    goto :goto_6

    :catch_2
    move-exception v0

    move-wide v4, v11

    move-object v6, v13

    goto :goto_6

    :goto_7
    new-instance v2, La/A0;

    const/4 v8, 0x0

    move-object/from16 v16, v9

    move-object v9, v3

    move-object/from16 v3, v16

    invoke-direct/range {v2 .. v8}, La/A0;-><init>(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v9, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_8
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
