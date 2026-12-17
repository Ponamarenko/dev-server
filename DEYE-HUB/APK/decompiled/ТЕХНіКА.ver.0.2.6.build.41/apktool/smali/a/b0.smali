.class public final synthetic La/b0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:La/e0;

.field public final synthetic b:J

.field public final synthetic c:La/a;

.field public final synthetic d:Z


# direct methods
.method public synthetic constructor <init>(La/e0;JLa/a;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/b0;->a:La/e0;

    iput-wide p2, p0, La/b0;->b:J

    iput-object p4, p0, La/b0;->c:La/a;

    iput-boolean p5, p0, La/b0;->d:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 13

    iget-object v0, p0, La/b0;->a:La/e0;

    iget-wide v8, p0, La/b0;->b:J

    iget-object v4, p0, La/b0;->c:La/a;

    iget-boolean v1, p0, La/b0;->d:Z

    iget-object v2, v0, La/e0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v2, v2, Lua/tehnika/monitor/MainActivity;->e:La/L0;

    invoke-virtual {v2, v8, v9, v4}, La/L0;->b(JLa/a;)Z

    move-result v2

    if-eqz v2, :cond_7

    iget-object v2, v0, La/e0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v2, v2, Lua/tehnika/monitor/MainActivity;->O:La/a;

    if-ne v2, v4, :cond_7

    iget-object v2, v0, La/e0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v3, v2, Lua/tehnika/monitor/MainActivity;->f:La/B0;

    if-nez v3, :cond_7

    iget-boolean v3, v2, Lua/tehnika/monitor/MainActivity;->l:Z

    if-eqz v3, :cond_0

    goto/16 :goto_1

    :cond_0
    if-nez v1, :cond_1

    const/4 v3, 0x0

    const/4 v5, -0x1

    invoke-static {v2, v4, v3, v5}, Lua/tehnika/monitor/MainActivity;->a(Lua/tehnika/monitor/MainActivity;La/a;Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_1

    :cond_1
    iget-object v2, v0, La/e0;->a:Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v2, v8, v9, v4}, Lua/tehnika/monitor/MainActivity;->H(JLa/a;)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->q:La/V0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v4, :cond_7

    iget-boolean v3, v4, La/a;->c:Z

    if-eqz v3, :cond_2

    goto :goto_1

    :cond_2
    iget-object v3, v0, La/V0;->a:Ljava/lang/String;

    invoke-virtual {v4}, La/a;->a()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v7, 0x0

    if-nez v3, :cond_3

    invoke-virtual {v4}, La/a;->a()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, La/V0;->a:Ljava/lang/String;

    iput v7, v0, La/V0;->b:I

    :cond_3
    iget v3, v0, La/V0;->b:I

    const/4 v10, 0x1

    add-int/2addr v3, v10

    iput v3, v0, La/V0;->b:I

    iget-boolean v11, v0, La/V0;->d:Z

    if-nez v11, :cond_7

    iget-wide v11, v0, La/V0;->c:J

    cmp-long v11, v5, v11

    if-ltz v11, :cond_7

    if-nez v1, :cond_4

    const/4 v1, 0x3

    if-ge v3, v1, :cond_4

    goto :goto_1

    :cond_4
    iput-boolean v10, v0, La/V0;->d:Z

    const-wide/32 v10, 0xea60

    add-long/2addr v5, v10

    iput-wide v5, v0, La/V0;->c:J

    :try_start_0
    invoke-static {v2}, La/f1;->c(Landroid/content/Context;)La/f1;

    move-result-object v5

    iget-object v1, v5, La/f1;->b:Landroid/net/Network;

    if-nez v1, :cond_6

    iget-object v1, v5, La/f1;->c:La/E;

    iget-object v3, v4, La/a;->a:Ljava/lang/String;

    invoke-virtual {v1, v3}, La/E;->a(Ljava/lang/String;)Z

    move-result v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v1, :cond_5

    goto :goto_0

    :cond_5
    iget-wide v0, v2, Lua/tehnika/monitor/MainActivity;->t:J

    const-wide/16 v6, 0x1

    add-long/2addr v6, v0

    iput-wide v6, v2, Lua/tehnika/monitor/MainActivity;->t:J

    new-instance v3, La/W0;

    new-instance v0, La/Z;

    invoke-direct {v0, v5}, La/Z;-><init>(La/f1;)V

    invoke-direct {v3, v0}, La/W0;-><init>(La/Z;)V

    iput-object v3, v2, Lua/tehnika/monitor/MainActivity;->s:La/W0;

    new-instance v1, La/a0;

    invoke-direct/range {v1 .. v9}, La/a0;-><init>(Lua/tehnika/monitor/MainActivity;La/W0;La/a;La/f1;JJ)V

    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->r:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    :cond_6
    :goto_0
    :try_start_1
    iput-boolean v7, v0, La/V0;->d:Z
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    iput-boolean v7, v0, La/V0;->d:Z

    :cond_7
    :goto_1
    return-void
.end method
