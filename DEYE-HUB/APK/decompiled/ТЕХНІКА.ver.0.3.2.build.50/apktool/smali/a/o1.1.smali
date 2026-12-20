.class public final La/o1;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:J

.field public b:Z

.field public c:Z


# virtual methods
.method public final a(Ljava/util/LinkedHashMap;J)I
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    const-string v4, "today_production_sensor"

    invoke-virtual {v1, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La/K;

    const-string v5, "total_production_sensor"

    invoke-virtual {v1, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/K;

    const/4 v5, 0x0

    if-eqz v4, :cond_9

    if-eqz v1, :cond_9

    iget-object v6, v4, La/K;->a:Ljava/lang/Object;

    instance-of v7, v6, Ljava/lang/Number;

    if-eqz v7, :cond_9

    iget-object v7, v1, La/K;->a:Ljava/lang/Object;

    instance-of v8, v7, Ljava/lang/Number;

    if-nez v8, :cond_0

    goto/16 :goto_0

    :cond_0
    iget-wide v8, v4, La/K;->b:J

    iget-wide v10, v1, La/K;->b:J

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v12

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    const-wide/16 v10, 0x0

    cmp-long v1, v12, v10

    if-ltz v1, :cond_9

    cmp-long v1, v8, v2

    if-gtz v1, :cond_9

    sub-long v14, v2, v12

    const-wide/16 v16, 0x3a98

    cmp-long v1, v14, v16

    if-gtz v1, :cond_9

    invoke-static {v12, v13, v2, v3}, La/J;->o(JJ)Z

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_0

    :cond_1
    iget-wide v14, v0, La/o1;->a:J

    cmp-long v1, v14, v2

    if-gtz v1, :cond_2

    cmp-long v1, v14, v10

    if-ltz v1, :cond_3

    invoke-static {v14, v15, v2, v3}, La/J;->o(JJ)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-wide v10, v0, La/o1;->a:J

    sub-long v1, v2, v10

    const-wide/32 v3, 0xdbba0

    cmp-long v1, v1, v3

    if-lez v1, :cond_3

    :cond_2
    const-wide/16 v1, -0x1

    iput-wide v1, v0, La/o1;->a:J

    iput-boolean v5, v0, La/o1;->c:Z

    iput-boolean v5, v0, La/o1;->b:Z

    :cond_3
    iget-wide v1, v0, La/o1;->a:J

    cmp-long v1, v12, v1

    if-gtz v1, :cond_4

    return v5

    :cond_4
    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    invoke-static {v1, v2}, Ljava/lang/Double;->isFinite(D)Z

    move-result v6

    if-eqz v6, :cond_9

    invoke-static {v3, v4}, Ljava/lang/Double;->isFinite(D)Z

    move-result v6

    if-eqz v6, :cond_9

    const-wide/16 v6, 0x0

    cmpg-double v10, v1, v6

    if-ltz v10, :cond_9

    cmpg-double v6, v3, v6

    if-gez v6, :cond_5

    goto :goto_0

    :cond_5
    iput-wide v8, v0, La/o1;->a:J

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    add-double/2addr v6, v3

    cmpl-double v6, v1, v6

    if-lez v6, :cond_8

    iget-boolean v1, v0, La/o1;->c:Z

    if-eqz v1, :cond_6

    return v5

    :cond_6
    iget-boolean v1, v0, La/o1;->b:Z

    const/4 v2, 0x1

    if-nez v1, :cond_7

    iput-boolean v2, v0, La/o1;->b:Z

    return v5

    :cond_7
    iput-boolean v5, v0, La/o1;->b:Z

    iput-boolean v2, v0, La/o1;->c:Z

    const/16 v1, 0x47

    return v1

    :cond_8
    iput-boolean v5, v0, La/o1;->b:Z

    iget-boolean v6, v0, La/o1;->c:Z

    if-eqz v6, :cond_9

    cmpg-double v1, v1, v3

    if-gtz v1, :cond_9

    iput-boolean v5, v0, La/o1;->c:Z

    const/16 v1, 0x48

    return v1

    :cond_9
    :goto_0
    return v5
.end method
