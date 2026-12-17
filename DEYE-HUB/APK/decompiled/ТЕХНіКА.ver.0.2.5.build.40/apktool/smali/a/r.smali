.class public final synthetic La/r;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:La/B;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:La/g0;

.field public final synthetic d:Z


# direct methods
.method public synthetic constructor <init>(La/B;Ljava/lang/String;La/g0;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/r;->a:La/B;

    iput-object p2, p0, La/r;->b:Ljava/lang/String;

    iput-object p3, p0, La/r;->c:La/g0;

    iput-boolean p4, p0, La/r;->d:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 24

    move-object/from16 v0, p0

    iget-object v1, v0, La/r;->a:La/B;

    iget-boolean v2, v1, La/B;->v:Z

    iget-object v3, v1, La/B;->k:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v4, v1, La/B;->w:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v5, v1, La/B;->b:Ljava/util/ArrayList;

    iget-object v6, v1, La/B;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v7, v0, La/r;->c:La/g0;

    const/4 v8, 0x1

    iget-object v10, v0, La/r;->b:Ljava/lang/String;

    iget-boolean v9, v0, La/r;->d:Z

    const/16 v16, 0x0

    iget v11, v1, La/B;->i:I

    const/4 v12, 0x2

    if-eqz v2, :cond_c

    if-eqz v9, :cond_0

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v4, v10, v2}, Ljava/util/concurrent/ConcurrentHashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x3

    :goto_0
    if-nez v9, :cond_1

    invoke-virtual {v1, v10}, La/B;->f(Ljava/lang/String;)V

    :cond_1
    move/from16 v13, v16

    move/from16 v17, v13

    move/from16 v18, v17

    :goto_1
    if-lt v13, v12, :cond_5

    if-nez v9, :cond_2

    if-eqz v17, :cond_2

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v4, v10, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    if-eqz v9, :cond_3

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    goto :goto_2

    :cond_3
    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v1

    :goto_2
    if-nez v18, :cond_4

    if-nez v9, :cond_17

    rem-int/lit8 v1, v1, 0x8

    if-nez v1, :cond_17

    :cond_4
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    invoke-virtual {v7}, La/g0;->a()V

    return-void

    :cond_5
    invoke-virtual {v1}, La/B;->k()Z

    move-result v14

    if-eqz v14, :cond_6

    goto/16 :goto_7

    :cond_6
    shl-int v14, v8, v13

    and-int v15, v2, v14

    if-nez v15, :cond_7

    move/from16 v20, v2

    move/from16 v23, v9

    move v0, v11

    move v2, v12

    move/from16 v22, v13

    goto/16 :goto_5

    :cond_7
    sget-object v15, La/B;->y:[I

    aget v15, v15, v13

    if-eqz v9, :cond_8

    const/16 v19, 0x352

    move/from16 v8, v19

    goto :goto_3

    :cond_8
    move v8, v11

    :goto_3
    invoke-virtual {v1, v10, v15, v8}, La/B;->e(Ljava/lang/String;II)I

    move-result v8

    if-ne v8, v12, :cond_a

    invoke-virtual {v1}, La/B;->k()Z

    move-result v20

    if-nez v20, :cond_a

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-static {v10}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v8, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v14, ":"

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    move v14, v9

    new-instance v9, La/A;

    move/from16 v20, v11

    const-string v11, ""

    move/from16 v21, v12

    const-string v12, "possible"

    move/from16 v22, v13

    const-string v13, ""

    move/from16 v23, v14

    const-string v14, "port"

    move/from16 v0, v20

    move/from16 v20, v2

    move/from16 v2, v21

    invoke-direct/range {v9 .. v15}, La/A;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v3, v8, v9}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-nez v8, :cond_9

    const/4 v8, 0x1

    goto :goto_4

    :cond_9
    move/from16 v8, v16

    :goto_4
    or-int v18, v18, v8

    goto :goto_5

    :cond_a
    move/from16 v20, v2

    move/from16 v23, v9

    move v0, v11

    move v2, v12

    move/from16 v22, v13

    if-gtz v8, :cond_b

    or-int v17, v17, v14

    :cond_b
    :goto_5
    add-int/lit8 v13, v22, 0x1

    move v11, v0

    move v12, v2

    move/from16 v2, v20

    move/from16 v9, v23

    const/4 v8, 0x1

    move-object/from16 v0, p0

    goto/16 :goto_1

    :cond_c
    move/from16 v23, v9

    move v0, v11

    move v2, v12

    const-string v8, "possible"

    const-string v9, ""

    iget v11, v1, La/B;->e:I

    if-eqz v23, :cond_f

    invoke-virtual {v1}, La/B;->k()Z

    move-result v4

    if-eqz v4, :cond_d

    goto/16 :goto_7

    :cond_d
    invoke-virtual {v3, v10}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La/A;

    if-eqz v3, :cond_e

    invoke-virtual {v3}, La/A;->a()Z

    move-result v3

    if-eqz v3, :cond_e

    goto/16 :goto_7

    :cond_e
    mul-int/2addr v0, v2

    const/16 v3, 0x1f4

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {v1, v10, v11, v0}, La/B;->e(Ljava/lang/String;II)I

    move-result v0

    if-ne v0, v2, :cond_17

    invoke-virtual {v1}, La/B;->k()Z

    move-result v0

    if-nez v0, :cond_17

    new-instance v0, La/A;

    invoke-direct {v0, v10, v9, v8}, La/A;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, La/B;->c(La/A;)Z

    move-result v0

    if-eqz v0, :cond_17

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    invoke-virtual {v7}, La/g0;->a()V

    return-void

    :cond_f
    invoke-virtual {v1}, La/B;->k()Z

    move-result v3

    if-eqz v3, :cond_10

    goto :goto_7

    :cond_10
    invoke-virtual {v1, v10}, La/B;->f(Ljava/lang/String;)V

    invoke-virtual {v1, v10, v11, v0}, La/B;->e(Ljava/lang/String;II)I

    move-result v3

    if-ne v3, v2, :cond_11

    new-instance v0, La/A;

    invoke-direct {v0, v10, v9, v8}, La/A;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, La/B;->c(La/A;)Z

    move-result v16

    goto :goto_6

    :cond_11
    const-string v2, "device"

    const/4 v8, 0x1

    if-ne v3, v8, :cond_12

    new-instance v0, La/A;

    invoke-direct {v0, v10, v9, v2}, La/A;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, La/B;->c(La/A;)Z

    move-result v16

    goto :goto_6

    :cond_12
    iget v8, v1, La/B;->g:I

    invoke-virtual {v1, v10, v8, v0}, La/B;->e(Ljava/lang/String;II)I

    move-result v8

    if-gtz v8, :cond_13

    iget v8, v1, La/B;->h:I

    invoke-virtual {v1, v10, v8, v0}, La/B;->e(Ljava/lang/String;II)I

    move-result v0

    if-lez v0, :cond_14

    :cond_13
    new-instance v0, La/A;

    invoke-direct {v0, v10, v9, v2}, La/A;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, La/B;->c(La/A;)Z

    move-result v16

    :cond_14
    :goto_6
    if-gez v3, :cond_16

    invoke-virtual {v1}, La/B;->k()Z

    move-result v0

    if-nez v0, :cond_16

    if-nez v16, :cond_15

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0xc

    if-gt v0, v1, :cond_16

    :cond_15
    const/16 v19, 0x1

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v4, v10, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_16
    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    if-nez v16, :cond_18

    rem-int/lit8 v0, v0, 0x8

    if-nez v0, :cond_17

    goto :goto_8

    :cond_17
    :goto_7
    return-void

    :cond_18
    :goto_8
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    invoke-virtual {v7}, La/g0;->a()V

    return-void
.end method
