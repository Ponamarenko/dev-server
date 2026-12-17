.class public final synthetic La/T;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    iput p3, p0, La/T;->a:I

    iput-object p1, p0, La/T;->b:Ljava/lang/Object;

    iput-object p2, p0, La/T;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 12

    iget v0, p0, La/T;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, La/T;->b:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, La/L0;

    iget-object v0, p0, La/T;->c:Ljava/lang/Object;

    check-cast v0, La/J0;

    monitor-enter v1

    const/4 v2, 0x0

    :try_start_0
    iput-boolean v2, v0, La/J0;->f:Z

    iget-object v3, v1, La/L0;->n:La/J0;

    if-ne v3, v0, :cond_8

    iget-wide v3, v0, La/J0;->d:J

    iget-object v5, v0, La/J0;->a:La/a;

    invoke-virtual {v1, v3, v4, v5}, La/L0;->b(JLa/a;)Z

    move-result v3

    if-nez v3, :cond_0

    goto/16 :goto_8

    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    iget-object v3, v1, La/L0;->l:La/U0;

    if-eqz v3, :cond_9

    iget-object v4, v3, La/U0;->g:La/Q0;

    if-nez v4, :cond_1

    goto/16 :goto_9

    :cond_1
    sget-object v5, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    iget-object v4, v4, La/Q0;->a:Ljava/lang/String;

    iget-object v6, v0, La/J0;->b:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v6, 0x1

    if-eqz v4, :cond_4

    :try_start_1
    iget-object v4, v0, La/J0;->e:La/h;

    iget-object v5, v1, La/L0;->p:La/i;

    invoke-virtual {v3, v4, v5}, La/U0;->j(La/h;La/i;)Z

    move-result v2
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    xor-int/2addr v2, v6

    :goto_0
    move v6, v2

    goto :goto_2

    :catch_0
    iget v4, v0, La/J0;->g:I

    add-int/2addr v4, v6

    iput v4, v0, La/J0;->g:I

    const/4 v5, 0x3

    if-lt v4, v5, :cond_2

    move v2, v6

    :cond_2
    monitor-enter v1

    :try_start_2
    iget-wide v4, v0, La/J0;->d:J

    iget-object v6, v0, La/J0;->a:La/a;

    invoke-virtual {v1, v4, v5, v6}, La/L0;->b(JLa/a;)Z

    move-result v4

    if-eqz v4, :cond_3

    iget-object v4, v1, La/L0;->l:La/U0;

    if-ne v4, v3, :cond_3

    invoke-virtual {v1}, La/L0;->a()V

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_3

    :cond_3
    :goto_1
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :goto_2
    invoke-virtual {v3}, La/U0;->f()Ljava/util/LinkedHashMap;

    move-result-object v5

    :cond_4
    move-object v10, v5

    move v11, v6

    goto :goto_4

    :goto_3
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0

    :goto_4
    monitor-enter v1

    :try_start_4
    iget-object v2, v1, La/L0;->n:La/J0;

    if-ne v2, v0, :cond_7

    iget-wide v4, v0, La/J0;->d:J

    iget-object v2, v0, La/J0;->a:La/a;

    invoke-virtual {v1, v4, v5, v2}, La/L0;->b(JLa/a;)Z

    move-result v2

    if-nez v2, :cond_5

    goto :goto_6

    :cond_5
    if-eqz v11, :cond_6

    const/4 v2, 0x0

    iput-object v2, v1, La/L0;->n:La/J0;

    goto :goto_5

    :catchall_1
    move-exception v0

    goto :goto_7

    :cond_6
    :goto_5
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    iget-object v4, v1, La/L0;->e:La/I0;

    iget-wide v5, v0, La/J0;->d:J

    iget-object v7, v0, La/J0;->a:La/a;

    iget-object v8, v0, La/J0;->b:Ljava/lang/String;

    iget-object v9, v0, La/J0;->c:Ljava/lang/String;

    invoke-interface/range {v4 .. v11}, La/I0;->d(JLa/a;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    if-nez v11, :cond_9

    iget-object v0, v1, La/L0;->l:La/U0;

    if-ne v0, v3, :cond_9

    invoke-virtual {v1}, La/L0;->k()V

    goto :goto_9

    :cond_7
    :goto_6
    :try_start_5
    monitor-exit v1

    goto :goto_9

    :goto_7
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw v0

    :catchall_2
    move-exception v0

    goto :goto_a

    :cond_8
    :goto_8
    :try_start_6
    monitor-exit v1

    :cond_9
    :goto_9
    return-void

    :goto_a
    monitor-exit v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    throw v0

    :pswitch_0
    iget-object v0, p0, La/T;->b:Ljava/lang/Object;

    check-cast v0, La/j0;

    iget-object v0, v0, La/j0;->b:Lua/tehnika/monitor/MainActivity;

    iget-boolean v1, v0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v1, :cond_a

    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->z:La/d1;

    iget-object v2, p0, La/T;->c:Ljava/lang/Object;

    check-cast v2, La/d1;

    if-ne v1, v2, :cond_a

    iget-boolean v1, v2, La/d1;->h:Z

    if-nez v1, :cond_a

    invoke-virtual {v0, v2}, Lua/tehnika/monitor/MainActivity;->s(La/d1;)V

    :cond_a
    return-void

    :pswitch_1
    iget-object v0, p0, La/T;->b:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    iget-object v1, p0, La/T;->c:Ljava/lang/Object;

    check-cast v1, La/a;

    iget-boolean v2, v0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v2, :cond_b

    iget-boolean v2, v0, Lua/tehnika/monitor/MainActivity;->j:Z

    if-eqz v2, :cond_b

    iget-object v2, v0, Lua/tehnika/monitor/MainActivity;->O:La/a;

    if-ne v2, v1, :cond_b

    invoke-virtual {v0, v1}, Lua/tehnika/monitor/MainActivity;->S(La/a;)V

    :cond_b
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
