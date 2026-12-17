.class public final synthetic La/e0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:La/h0;

.field public final synthetic b:J

.field public final synthetic c:La/a;

.field public final synthetic d:Z


# direct methods
.method public synthetic constructor <init>(La/h0;JLa/a;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/e0;->a:La/h0;

    iput-wide p2, p0, La/e0;->b:J

    iput-object p4, p0, La/e0;->c:La/a;

    iput-boolean p5, p0, La/e0;->d:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 14

    iget-object v0, p0, La/e0;->a:La/h0;

    iget-wide v8, p0, La/e0;->b:J

    iget-object v4, p0, La/e0;->c:La/a;

    iget-boolean v1, p0, La/e0;->d:Z

    iget-object v2, v0, La/h0;->a:Ljava/lang/Object;

    check-cast v2, Lua/tehnika/monitor/MainActivity;

    iget-object v2, v2, Lua/tehnika/monitor/MainActivity;->e:La/O0;

    invoke-virtual {v2, v8, v9, v4}, La/O0;->b(JLa/a;)Z

    move-result v2

    if-eqz v2, :cond_8

    iget-object v2, v0, La/h0;->a:Ljava/lang/Object;

    check-cast v2, Lua/tehnika/monitor/MainActivity;

    iget-object v2, v2, Lua/tehnika/monitor/MainActivity;->O:La/a;

    if-ne v2, v4, :cond_8

    iget-object v2, v0, La/h0;->a:Ljava/lang/Object;

    check-cast v2, Lua/tehnika/monitor/MainActivity;

    iget-object v3, v2, Lua/tehnika/monitor/MainActivity;->f:La/F0;

    if-nez v3, :cond_8

    iget-boolean v3, v2, Lua/tehnika/monitor/MainActivity;->l:Z

    if-eqz v3, :cond_0

    goto/16 :goto_2

    :cond_0
    if-nez v1, :cond_1

    const/4 v3, 0x0

    const/4 v5, -0x1

    invoke-static {v2, v4, v3, v5}, Lua/tehnika/monitor/MainActivity;->b(Lua/tehnika/monitor/MainActivity;La/a;Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_2

    :cond_1
    iget-object v0, v0, La/h0;->a:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lua/tehnika/monitor/MainActivity;

    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->K:La/I;

    invoke-virtual {v2, v8, v9, v4}, Lua/tehnika/monitor/MainActivity;->I(JLa/a;)Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iget-object v3, v2, Lua/tehnika/monitor/MainActivity;->q:La/Y0;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v4, :cond_8

    iget-boolean v7, v4, La/a;->c:Z

    if-eqz v7, :cond_2

    goto/16 :goto_2

    :cond_2
    iget-object v7, v3, La/Y0;->a:Ljava/lang/String;

    invoke-virtual {v4}, La/a;->a()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const/4 v10, 0x0

    if-nez v7, :cond_3

    invoke-virtual {v4}, La/a;->a()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v3, La/Y0;->a:Ljava/lang/String;

    iput v10, v3, La/Y0;->b:I

    :cond_3
    iget v7, v3, La/Y0;->b:I

    const/4 v11, 0x1

    add-int/2addr v7, v11

    iput v7, v3, La/Y0;->b:I

    iget-boolean v12, v3, La/Y0;->d:Z

    if-nez v12, :cond_8

    iget-wide v12, v3, La/Y0;->c:J

    cmp-long v12, v5, v12

    if-ltz v12, :cond_8

    if-nez v1, :cond_4

    const/4 v1, 0x3

    if-ge v7, v1, :cond_4

    goto :goto_2

    :cond_4
    iput-boolean v11, v3, La/Y0;->d:Z

    const-wide/32 v11, 0xea60

    add-long/2addr v5, v11

    iput-wide v5, v3, La/Y0;->c:J

    const/16 v1, 0x24

    :try_start_0
    invoke-static {v2}, La/i1;->c(Landroid/content/Context;)La/i1;

    move-result-object v5
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v6, v5, La/i1;->b:Landroid/net/Network;

    if-nez v6, :cond_6

    :try_start_1
    iget-object v7, v5, La/i1;->c:La/E;

    iget-object v11, v4, La/a;->a:Ljava/lang/String;

    invoke-virtual {v7, v11}, La/E;->a(Ljava/lang/String;)Z

    move-result v7
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    if-nez v7, :cond_5

    goto :goto_0

    :cond_5
    const/16 v1, 0x22

    invoke-virtual {v0, v1}, La/I;->f(I)V

    iget-wide v0, v2, Lua/tehnika/monitor/MainActivity;->t:J

    const-wide/16 v6, 0x1

    add-long/2addr v6, v0

    iput-wide v6, v2, Lua/tehnika/monitor/MainActivity;->t:J

    new-instance v3, La/Z0;

    new-instance v0, La/b0;

    invoke-direct {v0, v5}, La/b0;-><init>(La/i1;)V

    invoke-direct {v3, v0}, La/Z0;-><init>(La/b0;)V

    iput-object v3, v2, Lua/tehnika/monitor/MainActivity;->s:La/Z0;

    new-instance v1, La/c0;

    invoke-direct/range {v1 .. v9}, La/c0;-><init>(Lua/tehnika/monitor/MainActivity;La/Z0;La/a;La/i1;JJ)V

    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->r:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    :cond_6
    :goto_0
    if-eqz v6, :cond_7

    move v2, v1

    goto :goto_1

    :cond_7
    const/16 v2, 0x23

    :goto_1
    :try_start_2
    invoke-virtual {v0, v2}, La/I;->f(I)V

    iput-boolean v10, v3, La/Y0;->d:Z
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    :catch_0
    invoke-virtual {v0, v1}, La/I;->f(I)V

    iput-boolean v10, v3, La/Y0;->d:Z

    :cond_8
    :goto_2
    return-void
.end method
