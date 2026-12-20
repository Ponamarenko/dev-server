.class public final synthetic La/T;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:La/e0;

.field public final synthetic c:Z

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(La/e0;Ljava/lang/String;La/c0;Z)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    iput v0, p0, La/T;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/T;->b:La/e0;

    iput-object p2, p0, La/T;->d:Ljava/lang/Object;

    iput-object p3, p0, La/T;->e:Ljava/lang/Object;

    iput-boolean p4, p0, La/T;->c:Z

    return-void
.end method

.method public synthetic constructor <init>(Lua/tehnika/monitor/MainActivity;La/U1;La/e0;Z)V
    .locals 1

    .line 2
    const/4 v0, 0x1

    iput v0, p0, La/T;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/T;->d:Ljava/lang/Object;

    iput-object p2, p0, La/T;->e:Ljava/lang/Object;

    iput-object p3, p0, La/T;->b:La/e0;

    iput-boolean p4, p0, La/T;->c:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 21

    move-object/from16 v0, p0

    iget v1, v0, La/T;->a:I

    packed-switch v1, :pswitch_data_0

    iget-object v1, v0, La/T;->d:Ljava/lang/Object;

    check-cast v1, Lua/tehnika/monitor/MainActivity;

    iget-object v2, v0, La/T;->e:Ljava/lang/Object;

    check-cast v2, La/U1;

    iget-object v3, v0, La/T;->b:La/e0;

    iget-boolean v4, v0, La/T;->c:Z

    iget-boolean v5, v1, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v5, :cond_5

    iget-object v5, v1, Lua/tehnika/monitor/MainActivity;->D:La/U1;

    if-eq v5, v2, :cond_0

    goto :goto_3

    :cond_0
    invoke-virtual {v2, v1}, La/U1;->a(Landroid/content/Context;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-virtual {v1}, Lua/tehnika/monitor/MainActivity;->F()V

    goto :goto_3

    :cond_1
    const/4 v5, 0x1

    const/4 v6, 0x0

    if-nez v4, :cond_2

    invoke-virtual {v3}, La/e0;->p()Z

    move-result v4

    if-nez v4, :cond_2

    move v4, v6

    goto :goto_0

    :cond_2
    move v4, v5

    :goto_0
    iget-boolean v7, v2, La/U1;->i:Z

    if-nez v4, :cond_3

    iget-boolean v3, v3, La/e0;->r:Z

    if-nez v3, :cond_3

    move v3, v6

    goto :goto_1

    :cond_3
    move v3, v5

    :goto_1
    or-int/2addr v3, v7

    iput-boolean v3, v2, La/U1;->i:Z

    iget v3, v2, La/U1;->j:I

    sub-int/2addr v3, v5

    iput v3, v2, La/U1;->j:I

    if-nez v3, :cond_4

    goto :goto_2

    :cond_4
    move v5, v6

    :goto_2
    iput-boolean v5, v2, La/U1;->h:Z

    invoke-virtual {v1, v2}, Lua/tehnika/monitor/MainActivity;->y(La/U1;)V

    :cond_5
    :goto_3
    return-void

    :pswitch_0
    iget-object v6, v0, La/T;->b:La/e0;

    iget-object v1, v0, La/T;->d:Ljava/lang/Object;

    move-object v8, v1

    check-cast v8, Ljava/lang/String;

    iget-object v1, v0, La/T;->e:Ljava/lang/Object;

    check-cast v1, La/c0;

    iget-boolean v2, v0, La/T;->c:Z

    iget-object v3, v6, La/e0;->N:La/x;

    if-eqz v3, :cond_6

    iget-wide v9, v6, La/e0;->q:J

    const/16 v11, 0x157c

    move-object v7, v8

    move-object v8, v1

    invoke-virtual/range {v6 .. v11}, La/e0;->n(Ljava/lang/String;La/c0;JI)V

    goto/16 :goto_c

    :cond_6
    iget-boolean v3, v6, La/e0;->G:Z

    const/4 v4, 0x1

    const/4 v5, 0x3

    const/4 v14, 0x0

    const/4 v15, 0x2

    if-eqz v3, :cond_13

    iget-object v3, v6, La/e0;->O:Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz v2, :cond_7

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v8, v5}, Ljava/util/concurrent/ConcurrentHashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    :cond_7
    move/from16 v16, v5

    if-nez v2, :cond_8

    invoke-virtual {v6, v8}, La/e0;->l(Ljava/lang/String;)V

    :cond_8
    move v5, v14

    move/from16 v17, v5

    move/from16 v18, v17

    :goto_4
    if-lt v5, v15, :cond_c

    if-nez v2, :cond_9

    if-eqz v17, :cond_9

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v8, v4}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_9
    iget-object v3, v6, La/e0;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    if-eqz v2, :cond_a

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v3

    goto :goto_5

    :cond_a
    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v3

    :goto_5
    if-nez v18, :cond_b

    if-nez v2, :cond_20

    rem-int/lit8 v3, v3, 0x8

    if-nez v3, :cond_20

    :cond_b
    iget-object v2, v6, La/e0;->b:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-interface {v1, v2}, La/c0;->a(I)V

    goto/16 :goto_c

    :cond_c
    invoke-virtual {v6}, La/e0;->s()Z

    move-result v7

    if-eqz v7, :cond_d

    goto/16 :goto_c

    :cond_d
    shl-int v7, v4, v5

    and-int v9, v16, v7

    if-nez v9, :cond_e

    goto :goto_8

    :cond_e
    sget-object v9, La/e0;->Q:[I

    aget v13, v9, v5

    if-eqz v2, :cond_f

    const/16 v9, 0x352

    goto :goto_6

    :cond_f
    iget v9, v6, La/e0;->i:I

    :goto_6
    invoke-virtual {v6, v8, v13, v9}, La/e0;->k(Ljava/lang/String;II)I

    move-result v9

    if-ne v9, v15, :cond_11

    invoke-virtual {v6}, La/e0;->s()Z

    move-result v10

    if-nez v10, :cond_11

    iget-object v7, v6, La/e0;->k:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v10, ":"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    move-object v10, v7

    new-instance v7, La/b0;

    move-object v11, v9

    const-string v9, ""

    move-object v12, v10

    const-string v10, "possible"

    move-object/from16 v19, v11

    const-string v11, ""

    move-object/from16 v20, v12

    const-string v12, "port"

    move-object/from16 v4, v19

    move-object/from16 v14, v20

    invoke-direct/range {v7 .. v13}, La/b0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v14, v4, v7}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_10

    const/4 v4, 0x1

    goto :goto_7

    :cond_10
    const/4 v4, 0x0

    :goto_7
    or-int v18, v18, v4

    goto :goto_8

    :cond_11
    if-gtz v9, :cond_12

    or-int v17, v17, v7

    :cond_12
    :goto_8
    add-int/lit8 v5, v5, 0x1

    const/4 v4, 0x1

    const/4 v14, 0x0

    goto/16 :goto_4

    :cond_13
    if-eqz v2, :cond_17

    invoke-virtual {v6}, La/e0;->s()Z

    move-result v2

    if-eqz v2, :cond_14

    goto/16 :goto_c

    :cond_14
    iget-object v2, v6, La/e0;->k:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, v8}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La/b0;

    if-eqz v2, :cond_15

    invoke-virtual {v2}, La/b0;->a()Z

    move-result v2

    if-eqz v2, :cond_15

    goto/16 :goto_c

    :cond_15
    iget-boolean v2, v6, La/e0;->H:Z

    if-eqz v2, :cond_16

    const/16 v2, 0x1f4

    goto :goto_9

    :cond_16
    iget v2, v6, La/e0;->i:I

    mul-int/2addr v2, v5

    const/16 v3, 0x2ee

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    :goto_9
    iget v3, v6, La/e0;->e:I

    invoke-virtual {v6, v8, v3, v2}, La/e0;->k(Ljava/lang/String;II)I

    move-result v2

    if-ne v2, v15, :cond_20

    invoke-virtual {v6}, La/e0;->s()Z

    move-result v2

    if-nez v2, :cond_20

    new-instance v7, La/b0;

    iget v13, v6, La/e0;->e:I

    const-string v9, ""

    const-string v12, ""

    const-string v10, "possible"

    const-string v11, ""

    invoke-direct/range {v7 .. v13}, La/b0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v6, v7}, La/e0;->g(La/b0;)Z

    move-result v2

    if-eqz v2, :cond_20

    iget-object v2, v6, La/e0;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    iget-object v2, v6, La/e0;->b:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-interface {v1, v2}, La/c0;->a(I)V

    goto/16 :goto_c

    :cond_17
    invoke-virtual {v6}, La/e0;->s()Z

    move-result v2

    if-eqz v2, :cond_18

    goto/16 :goto_c

    :cond_18
    invoke-virtual {v6, v8}, La/e0;->l(Ljava/lang/String;)V

    iget v2, v6, La/e0;->e:I

    iget v3, v6, La/e0;->i:I

    invoke-virtual {v6, v8, v2, v3}, La/e0;->k(Ljava/lang/String;II)I

    move-result v2

    iget-object v4, v6, La/e0;->E:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    if-ne v2, v15, :cond_19

    new-instance v7, La/b0;

    iget v13, v6, La/e0;->e:I

    const-string v9, ""

    const-string v12, ""

    const-string v10, "possible"

    const-string v11, ""

    invoke-direct/range {v7 .. v13}, La/b0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v6, v7}, La/e0;->g(La/b0;)Z

    move-result v14

    const/4 v10, 0x1

    goto :goto_a

    :cond_19
    iget-boolean v5, v6, La/e0;->H:Z

    const-string v7, "device"

    const-string v9, ""

    const/4 v10, 0x1

    if-nez v5, :cond_1a

    if-ne v2, v10, :cond_1a

    new-instance v3, La/b0;

    invoke-direct {v3, v8, v9, v7}, La/b0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v6, v3}, La/e0;->g(La/b0;)Z

    move-result v14

    goto :goto_a

    :cond_1a
    if-nez v5, :cond_1c

    invoke-virtual {v4, v8}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1c

    iget v5, v6, La/e0;->g:I

    invoke-virtual {v6, v8, v5, v3}, La/e0;->k(Ljava/lang/String;II)I

    move-result v5

    if-gtz v5, :cond_1b

    iget v5, v6, La/e0;->h:I

    invoke-virtual {v6, v8, v5, v3}, La/e0;->k(Ljava/lang/String;II)I

    move-result v3

    if-lez v3, :cond_1c

    :cond_1b
    new-instance v3, La/b0;

    invoke-direct {v3, v8, v9, v7}, La/b0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v6, v3}, La/e0;->g(La/b0;)Z

    move-result v14

    goto :goto_a

    :cond_1c
    const/4 v14, 0x0

    :goto_a
    if-gez v2, :cond_1e

    invoke-virtual {v6}, La/e0;->s()Z

    move-result v2

    if-nez v2, :cond_1e

    invoke-virtual {v4, v8}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1e

    iget-object v2, v6, La/e0;->O:Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz v14, :cond_1d

    move v4, v15

    goto :goto_b

    :cond_1d
    move v4, v10

    :goto_b
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v8, v3}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1e
    iget-object v2, v6, La/e0;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v2

    if-nez v14, :cond_1f

    rem-int/lit8 v2, v2, 0x8

    if-nez v2, :cond_20

    :cond_1f
    iget-object v2, v6, La/e0;->b:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-interface {v1, v2}, La/c0;->a(I)V

    :cond_20
    :goto_c
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
