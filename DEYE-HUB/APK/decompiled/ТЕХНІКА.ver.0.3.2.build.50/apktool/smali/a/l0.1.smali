.class public final La/l0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements La/j1;


# instance fields
.field public final a:I

.field public final b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    iput-object p1, p0, La/l0;->b:Ljava/lang/Object;

    iput p2, p0, La/l0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(JLa/y;La/B;Ljava/util/LinkedHashMap;)V
    .locals 11

    iget-object v0, p0, La/l0;->b:Ljava/lang/Object;

    check-cast v0, La/d1;

    iget-object v0, v0, La/d1;->c:[La/m1;

    iget v1, p0, La/l0;->a:I

    aget-object v0, v0, v1

    iget-wide v6, v0, La/m1;->E:J

    iget-object v0, p0, La/l0;->b:Ljava/lang/Object;

    check-cast v0, La/d1;

    iget-object v0, v0, La/d1;->f:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    iget v3, p0, La/l0;->a:I

    new-instance v1, La/c1;

    move-object v2, p0

    move-wide v4, p1

    move-object v8, p3

    move-object v9, p4

    move-object/from16 v10, p5

    invoke-direct/range {v1 .. v10}, La/c1;-><init>(La/l0;IJJLa/y;La/B;Ljava/util/LinkedHashMap;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public d(JLa/y;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V
    .locals 11

    iget v2, p0, La/l0;->a:I

    if-nez v2, :cond_0

    iget-object v0, p0, La/l0;->b:Ljava/lang/Object;

    check-cast v0, La/d1;

    iget-object v0, v0, La/d1;->f:Lua/tehnika/monitor/MainActivity;

    iget-object v10, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v0, La/Y0;

    move-object v1, p0

    move-wide v3, p1

    move-object v5, p3

    move-object v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move/from16 v9, p7

    invoke-direct/range {v0 .. v9}, La/Y0;-><init>(La/l0;IJLa/y;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    invoke-virtual {v10, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public f(JLa/y;Z)V
    .locals 6

    if-nez p4, :cond_0

    iget-object p4, p0, La/l0;->b:Ljava/lang/Object;

    check-cast p4, La/d1;

    iget-object p4, p4, La/d1;->f:Lua/tehnika/monitor/MainActivity;

    iget-object p4, p4, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v0, La/b1;

    iget v2, p0, La/l0;->a:I

    move-object v1, p0

    move-wide v3, p1

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, La/b1;-><init>(La/l0;IJLa/y;)V

    invoke-virtual {p4, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public h(JLa/y;La/i0;)V
    .locals 8

    iget-object v0, p0, La/l0;->b:Ljava/lang/Object;

    check-cast v0, La/d1;

    iget-object v0, v0, La/d1;->f:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/c;

    iget v3, p0, La/l0;->a:I

    move-object v2, p0

    move-wide v4, p1

    move-object v6, p3

    move-object v7, p4

    invoke-direct/range {v1 .. v7}, La/c;-><init>(La/l0;IJLa/y;La/i0;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public i(JLa/y;Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    iget-object p3, p0, La/l0;->b:Ljava/lang/Object;

    check-cast p3, La/d1;

    iget-object p3, p3, La/d1;->c:[La/m1;

    iget v0, p0, La/l0;->a:I

    aget-object p3, p3, v0

    iget-wide v5, p3, La/m1;->E:J

    iget-object p3, p0, La/l0;->b:Ljava/lang/Object;

    check-cast p3, La/d1;

    iget-object p3, p3, La/d1;->f:Lua/tehnika/monitor/MainActivity;

    iget-object p3, p3, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    iget v2, p0, La/l0;->a:I

    new-instance v0, La/Z0;

    move-object v1, p0

    move-wide v3, p1

    move-object v7, p4

    move-object v8, p5

    invoke-direct/range {v0 .. v8}, La/Z0;-><init>(La/l0;IJJLjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p3, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public k(JLa/y;La/s1;La/q1;Ljava/util/LinkedHashMap;J)V
    .locals 18

    move-object/from16 v1, p0

    iget-object v0, v1, La/l0;->b:Ljava/lang/Object;

    check-cast v0, La/d1;

    iget-object v0, v0, La/d1;->c:[La/m1;

    iget v2, v1, La/l0;->a:I

    aget-object v0, v0, v2

    iget-wide v11, v0, La/m1;->E:J

    iget-object v0, v1, La/l0;->b:Ljava/lang/Object;

    check-cast v0, La/d1;

    iget-object v0, v0, La/d1;->c:[La/m1;

    iget v2, v1, La/l0;->a:I

    aget-object v0, v0, v2

    iget-boolean v2, v0, La/m1;->C:Z

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v2, :cond_0

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    iget-wide v9, v0, La/m1;->D:J

    iget-wide v13, v0, La/m1;->a:J

    sub-long/2addr v7, v9

    invoke-static {v3, v4, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    div-long/2addr v7, v13

    iget-wide v9, v0, La/m1;->E:J

    cmp-long v0, v7, v9

    if-nez v0, :cond_0

    move v13, v6

    goto :goto_0

    :cond_0
    move v13, v5

    :goto_0
    if-nez v13, :cond_2

    iget-object v0, v1, La/l0;->b:Ljava/lang/Object;

    check-cast v0, La/d1;

    iget-object v0, v0, La/d1;->c:[La/m1;

    iget v2, v1, La/l0;->a:I

    aget-object v0, v0, v2

    iget-boolean v2, v0, La/m1;->C:Z

    if-eqz v2, :cond_1

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    iget-wide v9, v0, La/m1;->D:J

    iget-wide v14, v0, La/m1;->a:J

    move-wide/from16 v16, v3

    iget-wide v3, v0, La/m1;->E:J

    sub-long/2addr v7, v9

    mul-long/2addr v3, v14

    sub-long/2addr v7, v3

    cmp-long v0, v7, v16

    if-ltz v0, :cond_1

    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x2

    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v2

    const-wide/16 v9, 0x4

    div-long v9, v14, v9

    invoke-static {v2, v3, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    add-long/2addr v2, v14

    cmp-long v0, v7, v2

    if-gez v0, :cond_1

    goto :goto_1

    :cond_1
    move v14, v5

    goto :goto_2

    :cond_2
    :goto_1
    move v14, v6

    :goto_2
    iget-object v0, v1, La/l0;->b:Ljava/lang/Object;

    check-cast v0, La/d1;

    iget-object v0, v0, La/d1;->f:Lua/tehnika/monitor/MainActivity;

    iget-object v15, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    iget v2, v1, La/l0;->a:I

    new-instance v0, La/a1;

    move-wide/from16 v3, p1

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-wide/from16 v9, p7

    invoke-direct/range {v0 .. v14}, La/a1;-><init>(La/l0;IJLa/y;La/s1;La/q1;Ljava/util/LinkedHashMap;JJZZ)V

    invoke-virtual {v15, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
