.class public final synthetic La/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:I

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;

.field public final synthetic f:J


# direct methods
.method public synthetic constructor <init>(La/l0;IJLa/y;La/i0;)V
    .locals 1

    .line 2
    const/4 v0, 0x4

    iput v0, p0, La/c;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/c;->b:Ljava/lang/Object;

    iput p2, p0, La/c;->c:I

    iput-wide p3, p0, La/c;->f:J

    iput-object p5, p0, La/c;->d:Ljava/lang/Object;

    iput-object p6, p0, La/c;->e:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(La/l;ILa/e0;Ljava/lang/String;JI)V
    .locals 0

    .line 1
    iput p7, p0, La/c;->a:I

    iput-object p1, p0, La/c;->b:Ljava/lang/Object;

    iput p2, p0, La/c;->c:I

    iput-object p3, p0, La/c;->d:Ljava/lang/Object;

    iput-object p4, p0, La/c;->e:Ljava/lang/Object;

    iput-wide p5, p0, La/c;->f:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 17

    move-object/from16 v0, p0

    iget v1, v0, La/c;->a:I

    packed-switch v1, :pswitch_data_0

    iget-object v1, v0, La/c;->b:Ljava/lang/Object;

    check-cast v1, La/l0;

    iget-object v1, v1, La/l0;->b:Ljava/lang/Object;

    check-cast v1, La/d1;

    iget-wide v2, v0, La/c;->f:J

    iget v4, v0, La/c;->c:I

    invoke-virtual {v1, v4, v2, v3}, La/d1;->a(IJ)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v1, v1, La/d1;->f:Lua/tehnika/monitor/MainActivity;

    if-nez v4, :cond_0

    const/4 v2, 0x2

    goto :goto_0

    :cond_0
    const/4 v2, 0x3

    :goto_0
    iget-object v3, v0, La/c;->d:Ljava/lang/Object;

    check-cast v3, La/y;

    iget-boolean v3, v3, La/y;->c:Z

    iget-object v4, v0, La/c;->e:Ljava/lang/Object;

    check-cast v4, La/i0;

    iget-object v1, v1, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    invoke-virtual {v1, v2, v3, v4}, La/k0;->b(IZLa/i0;)V

    :cond_1
    return-void

    :pswitch_0
    iget-object v1, v0, La/c;->b:Ljava/lang/Object;

    move-object v2, v1

    check-cast v2, La/l;

    iget v3, v0, La/c;->c:I

    invoke-virtual {v2, v3}, La/l;->k(I)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, v2, La/l;->D:La/e0;

    iget-object v4, v0, La/c;->d:Ljava/lang/Object;

    check-cast v4, La/e0;

    if-ne v4, v1, :cond_2

    invoke-virtual {v4}, La/e0;->b()V

    const-string v8, "partial"

    iget-object v1, v0, La/c;->e:Ljava/lang/Object;

    move-object v5, v1

    check-cast v5, Ljava/lang/String;

    iget-wide v6, v0, La/c;->f:J

    invoke-virtual/range {v2 .. v8}, La/l;->y(ILa/e0;Ljava/lang/String;JLjava/lang/String;)V

    :cond_2
    return-void

    :pswitch_1
    iget v11, v0, La/c;->c:I

    iget-object v1, v0, La/c;->d:Ljava/lang/Object;

    move-object v12, v1

    check-cast v12, La/e0;

    iget-object v1, v0, La/c;->e:Ljava/lang/Object;

    move-object v13, v1

    check-cast v13, Ljava/lang/String;

    iget-wide v14, v0, La/c;->f:J

    iget-object v1, v0, La/c;->b:Ljava/lang/Object;

    move-object v10, v1

    check-cast v10, La/l;

    iget-object v1, v10, La/l;->i:Landroid/os/Handler;

    :try_start_0
    invoke-virtual {v10, v11}, La/l;->k(I)Z

    move-result v2

    if-nez v2, :cond_3

    goto :goto_1

    :cond_3
    new-instance v2, La/k;

    invoke-direct {v2, v10, v12, v11, v13}, La/k;-><init>(La/l;La/e0;ILjava/lang/String;)V

    invoke-virtual {v12, v2}, La/e0;->q(La/c0;)V

    new-instance v9, La/c;

    const/16 v16, 0x0

    invoke-direct/range {v9 .. v16}, La/c;-><init>(La/l;ILa/e0;Ljava/lang/String;JI)V

    invoke-virtual {v1, v9}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    new-instance v9, La/c;

    const/16 v16, 0x1

    invoke-direct/range {v9 .. v16}, La/c;-><init>(La/l;ILa/e0;Ljava/lang/String;JI)V

    invoke-virtual {v1, v9}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_1
    return-void

    :pswitch_2
    const-string v8, "route"

    iget-object v1, v0, La/c;->b:Ljava/lang/Object;

    move-object v2, v1

    check-cast v2, La/l;

    iget v3, v0, La/c;->c:I

    iget-object v1, v0, La/c;->d:Ljava/lang/Object;

    move-object v4, v1

    check-cast v4, La/e0;

    iget-object v1, v0, La/c;->e:Ljava/lang/Object;

    move-object v5, v1

    check-cast v5, Ljava/lang/String;

    iget-wide v6, v0, La/c;->f:J

    invoke-virtual/range {v2 .. v8}, La/l;->y(ILa/e0;Ljava/lang/String;JLjava/lang/String;)V

    return-void

    :pswitch_3
    iget-object v1, v0, La/c;->b:Ljava/lang/Object;

    move-object v2, v1

    check-cast v2, La/l;

    iget v3, v0, La/c;->c:I

    iget-object v1, v0, La/c;->d:Ljava/lang/Object;

    move-object v4, v1

    check-cast v4, La/e0;

    iget-object v1, v0, La/c;->e:Ljava/lang/Object;

    move-object v5, v1

    check-cast v5, Ljava/lang/String;

    iget-wide v6, v0, La/c;->f:J

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v4}, La/e0;->p()Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "route"

    :goto_2
    move-object v8, v1

    goto :goto_3

    :cond_4
    iget-boolean v1, v4, La/e0;->r:Z

    if-eqz v1, :cond_5

    const-string v1, "partial"

    goto :goto_2

    :cond_5
    const-string v1, "ok"

    goto :goto_2

    :goto_3
    invoke-virtual/range {v2 .. v8}, La/l;->y(ILa/e0;Ljava/lang/String;JLjava/lang/String;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
