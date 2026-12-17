.class public final synthetic La/Z;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:La/c0;

.field public final synthetic b:J

.field public final synthetic c:La/a;

.field public final synthetic d:Z


# direct methods
.method public synthetic constructor <init>(La/c0;JLa/a;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/Z;->a:La/c0;

    iput-wide p2, p0, La/Z;->b:J

    iput-object p4, p0, La/Z;->c:La/a;

    iput-boolean p5, p0, La/Z;->d:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 12

    iget-object v0, p0, La/Z;->a:La/c0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget v1, Lua/tehnika/monitor/MainActivity;->Q:I

    iget-object v0, v0, La/c0;->a:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lua/tehnika/monitor/MainActivity;

    iget-wide v8, p0, La/Z;->b:J

    iget-object v4, p0, La/Z;->c:La/a;

    invoke-virtual {v2, v8, v9, v4}, Lua/tehnika/monitor/MainActivity;->C(JLa/a;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-object v3, v2, Lua/tehnika/monitor/MainActivity;->q:La/R0;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v4, :cond_5

    iget-boolean v5, v4, La/a;->c:Z

    if-eqz v5, :cond_0

    goto :goto_1

    :cond_0
    iget-object v5, v3, La/R0;->a:Ljava/lang/String;

    invoke-virtual {v4}, La/a;->a()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/4 v6, 0x0

    if-nez v5, :cond_1

    invoke-virtual {v4}, La/a;->a()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v3, La/R0;->a:Ljava/lang/String;

    iput v6, v3, La/R0;->b:I

    :cond_1
    iget v5, v3, La/R0;->b:I

    const/4 v7, 0x1

    add-int/2addr v5, v7

    iput v5, v3, La/R0;->b:I

    iget-boolean v10, v3, La/R0;->d:Z

    if-nez v10, :cond_5

    iget-wide v10, v3, La/R0;->c:J

    cmp-long v10, v0, v10

    if-ltz v10, :cond_5

    iget-boolean v10, p0, La/Z;->d:Z

    if-nez v10, :cond_2

    const/4 v10, 0x3

    if-ge v5, v10, :cond_2

    goto :goto_1

    :cond_2
    iput-boolean v7, v3, La/R0;->d:Z

    const-wide/32 v10, 0xea60

    add-long/2addr v0, v10

    iput-wide v0, v3, La/R0;->c:J

    :try_start_0
    invoke-static {v2}, La/W0;->c(Landroid/content/Context;)La/W0;

    move-result-object v5

    iget-object v0, v5, La/W0;->b:Landroid/net/Network;

    if-nez v0, :cond_4

    iget-object v0, v5, La/W0;->c:La/C;

    iget-object v1, v4, La/a;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, La/C;->a(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    iget-wide v0, v2, Lua/tehnika/monitor/MainActivity;->t:J

    const-wide/16 v6, 0x1

    add-long/2addr v6, v0

    iput-wide v6, v2, Lua/tehnika/monitor/MainActivity;->t:J

    new-instance v3, La/S0;

    new-instance v0, La/X;

    invoke-direct {v0, v5}, La/X;-><init>(La/W0;)V

    invoke-direct {v3, v0}, La/S0;-><init>(La/X;)V

    iput-object v3, v2, Lua/tehnika/monitor/MainActivity;->s:La/S0;

    new-instance v1, La/Y;

    invoke-direct/range {v1 .. v9}, La/Y;-><init>(Lua/tehnika/monitor/MainActivity;La/S0;La/a;La/W0;JJ)V

    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->r:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    :cond_4
    :goto_0
    :try_start_1
    iput-boolean v6, v3, La/R0;->d:Z
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    iput-boolean v6, v3, La/R0;->d:Z

    :cond_5
    :goto_1
    return-void
.end method
