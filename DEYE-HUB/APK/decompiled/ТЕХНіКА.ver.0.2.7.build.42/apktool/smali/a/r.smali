.class public final synthetic La/r;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:La/D;

.field public final synthetic c:Z

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(La/D;Ljava/lang/String;La/B;Z)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    iput v0, p0, La/r;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/r;->b:La/D;

    iput-object p2, p0, La/r;->d:Ljava/lang/Object;

    iput-object p3, p0, La/r;->e:Ljava/lang/Object;

    iput-boolean p4, p0, La/r;->c:Z

    return-void
.end method

.method public synthetic constructor <init>(Lua/tehnika/monitor/MainActivity;La/g1;La/D;Z)V
    .locals 1

    .line 2
    const/4 v0, 0x1

    iput v0, p0, La/r;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/r;->d:Ljava/lang/Object;

    iput-object p2, p0, La/r;->e:Ljava/lang/Object;

    iput-object p3, p0, La/r;->b:La/D;

    iput-boolean p4, p0, La/r;->c:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 24

    move-object/from16 v0, p0

    iget v1, v0, La/r;->a:I

    packed-switch v1, :pswitch_data_0

    iget-object v1, v0, La/r;->d:Ljava/lang/Object;

    check-cast v1, Lua/tehnika/monitor/MainActivity;

    iget-object v2, v0, La/r;->e:Ljava/lang/Object;

    check-cast v2, La/g1;

    iget-object v3, v0, La/r;->b:La/D;

    iget-boolean v4, v0, La/r;->c:Z

    iget-boolean v5, v1, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v5, :cond_4

    iget-object v5, v1, Lua/tehnika/monitor/MainActivity;->z:La/g1;

    if-eq v5, v2, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v2, v1}, La/g1;->a(Landroid/content/Context;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-virtual {v1}, Lua/tehnika/monitor/MainActivity;->A()V

    goto :goto_1

    :cond_1
    iget-boolean v5, v2, La/g1;->i:Z

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-nez v4, :cond_2

    iget-boolean v3, v3, La/D;->r:Z

    if-nez v3, :cond_2

    move v3, v6

    goto :goto_0

    :cond_2
    move v3, v7

    :goto_0
    or-int/2addr v3, v5

    iput-boolean v3, v2, La/g1;->i:Z

    iget v3, v2, La/g1;->j:I

    sub-int/2addr v3, v7

    iput v3, v2, La/g1;->j:I

    if-nez v3, :cond_3

    move v6, v7

    :cond_3
    iput-boolean v6, v2, La/g1;->h:Z

    invoke-virtual {v1, v2}, Lua/tehnika/monitor/MainActivity;->t(La/g1;)V

    :cond_4
    :goto_1
    return-void

    :pswitch_0
    iget-object v1, v0, La/r;->b:La/D;

    iget-boolean v2, v1, La/D;->v:Z

    iget-object v3, v1, La/D;->k:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v4, v1, La/D;->x:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v5, v1, La/D;->b:Ljava/util/ArrayList;

    iget-object v6, v1, La/D;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v7, v0, La/r;->e:Ljava/lang/Object;

    check-cast v7, La/B;

    const/4 v8, 0x1

    iget-object v9, v0, La/r;->d:Ljava/lang/Object;

    move-object v11, v9

    check-cast v11, Ljava/lang/String;

    iget-boolean v9, v0, La/r;->c:Z

    const/16 v17, 0x0

    iget v10, v1, La/D;->i:I

    const/4 v12, 0x2

    if-eqz v2, :cond_11

    if-eqz v9, :cond_5

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v4, v11, v2}, Ljava/util/concurrent/ConcurrentHashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_2

    :cond_5
    const/4 v2, 0x3

    :goto_2
    if-nez v9, :cond_6

    invoke-virtual {v1, v11}, La/D;->h(Ljava/lang/String;)V

    :cond_6
    move/from16 v13, v17

    move/from16 v18, v13

    move/from16 v19, v18

    :goto_3
    if-lt v13, v12, :cond_a

    if-nez v9, :cond_7

    if-eqz v18, :cond_7

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v4, v11, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    if-eqz v9, :cond_8

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    goto :goto_4

    :cond_8
    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v1

    :goto_4
    if-nez v19, :cond_9

    if-nez v9, :cond_1d

    rem-int/lit8 v1, v1, 0x8

    if-nez v1, :cond_1d

    :cond_9
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    invoke-interface {v7}, La/B;->a()V

    goto/16 :goto_9

    :cond_a
    invoke-virtual {v1}, La/D;->m()Z

    move-result v14

    if-eqz v14, :cond_b

    goto/16 :goto_9

    :cond_b
    shl-int v14, v8, v13

    and-int v15, v2, v14

    if-nez v15, :cond_c

    move/from16 v21, v2

    move v0, v10

    move v2, v12

    move/from16 v22, v13

    goto/16 :goto_7

    :cond_c
    sget-object v15, La/D;->z:[I

    aget v15, v15, v13

    if-eqz v9, :cond_d

    const/16 v16, 0x352

    move/from16 v8, v16

    goto :goto_5

    :cond_d
    move v8, v10

    :goto_5
    invoke-virtual {v1, v11, v15, v8}, La/D;->g(Ljava/lang/String;II)I

    move-result v8

    if-ne v8, v12, :cond_f

    invoke-virtual {v1}, La/D;->m()Z

    move-result v16

    if-nez v16, :cond_f

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v8, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v14, ":"

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    move v14, v10

    new-instance v10, La/A;

    move/from16 v16, v12

    const-string v12, ""

    move/from16 v21, v13

    const-string v13, "possible"

    move/from16 v22, v14

    const-string v14, ""

    move/from16 v23, v16

    move/from16 v16, v15

    const-string v15, "port"

    move/from16 v0, v22

    move/from16 v22, v21

    move/from16 v21, v2

    move/from16 v2, v23

    invoke-direct/range {v10 .. v16}, La/A;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v3, v8, v10}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-nez v8, :cond_e

    const/4 v8, 0x1

    goto :goto_6

    :cond_e
    move/from16 v8, v17

    :goto_6
    or-int v19, v19, v8

    goto :goto_7

    :cond_f
    move/from16 v21, v2

    move v0, v10

    move v2, v12

    move/from16 v22, v13

    if-gtz v8, :cond_10

    or-int v18, v18, v14

    :cond_10
    :goto_7
    add-int/lit8 v13, v22, 0x1

    move v10, v0

    move v12, v2

    move/from16 v2, v21

    const/4 v8, 0x1

    move-object/from16 v0, p0

    goto/16 :goto_3

    :cond_11
    move v0, v10

    move v2, v12

    const-string v8, "possible"

    const-string v10, ""

    iget v12, v1, La/D;->e:I

    if-eqz v9, :cond_14

    invoke-virtual {v1}, La/D;->m()Z

    move-result v4

    if-eqz v4, :cond_12

    goto/16 :goto_9

    :cond_12
    invoke-virtual {v3, v11}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La/A;

    if-eqz v3, :cond_13

    invoke-virtual {v3}, La/A;->a()Z

    move-result v3

    if-eqz v3, :cond_13

    goto/16 :goto_9

    :cond_13
    mul-int/2addr v0, v2

    const/16 v3, 0x1f4

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {v1, v11, v12, v0}, La/D;->g(Ljava/lang/String;II)I

    move-result v0

    if-ne v0, v2, :cond_1d

    invoke-virtual {v1}, La/D;->m()Z

    move-result v0

    if-nez v0, :cond_1d

    new-instance v0, La/A;

    invoke-direct {v0, v11, v10, v8}, La/A;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, La/D;->e(La/A;)Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    invoke-interface {v7}, La/B;->a()V

    goto/16 :goto_9

    :cond_14
    invoke-virtual {v1}, La/D;->m()Z

    move-result v3

    if-eqz v3, :cond_15

    goto :goto_9

    :cond_15
    invoke-virtual {v1, v11}, La/D;->h(Ljava/lang/String;)V

    invoke-virtual {v1, v11, v12, v0}, La/D;->g(Ljava/lang/String;II)I

    move-result v3

    if-ne v3, v2, :cond_16

    new-instance v0, La/A;

    invoke-direct {v0, v11, v10, v8}, La/A;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, La/D;->e(La/A;)Z

    move-result v17

    goto :goto_8

    :cond_16
    const-string v2, "device"

    const/4 v8, 0x1

    if-ne v3, v8, :cond_17

    new-instance v0, La/A;

    invoke-direct {v0, v11, v10, v2}, La/A;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, La/D;->e(La/A;)Z

    move-result v17

    goto :goto_8

    :cond_17
    iget v8, v1, La/D;->g:I

    invoke-virtual {v1, v11, v8, v0}, La/D;->g(Ljava/lang/String;II)I

    move-result v8

    if-gtz v8, :cond_18

    iget v8, v1, La/D;->h:I

    invoke-virtual {v1, v11, v8, v0}, La/D;->g(Ljava/lang/String;II)I

    move-result v0

    if-lez v0, :cond_19

    :cond_18
    new-instance v0, La/A;

    invoke-direct {v0, v11, v10, v2}, La/A;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, La/D;->e(La/A;)Z

    move-result v17

    :cond_19
    :goto_8
    if-gez v3, :cond_1b

    invoke-virtual {v1}, La/D;->m()Z

    move-result v0

    if-nez v0, :cond_1b

    if-nez v17, :cond_1a

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0xc

    if-gt v0, v1, :cond_1b

    :cond_1a
    const/16 v20, 0x1

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v4, v11, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1b
    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    if-nez v17, :cond_1c

    rem-int/lit8 v0, v0, 0x8

    if-nez v0, :cond_1d

    :cond_1c
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    invoke-interface {v7}, La/B;->a()V

    :cond_1d
    :goto_9
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
