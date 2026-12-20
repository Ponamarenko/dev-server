.class public final synthetic La/I0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:La/F0;

.field public final synthetic b:J

.field public final synthetic c:La/y;

.field public final synthetic d:Z


# direct methods
.method public synthetic constructor <init>(La/F0;JLa/y;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/I0;->a:La/F0;

    iput-wide p2, p0, La/I0;->b:J

    iput-object p4, p0, La/I0;->c:La/y;

    iput-boolean p5, p0, La/I0;->d:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 16

    move-object/from16 v0, p0

    iget-object v1, v0, La/I0;->a:La/F0;

    iget-wide v9, v0, La/I0;->b:J

    iget-object v5, v0, La/I0;->c:La/y;

    iget-boolean v2, v0, La/I0;->d:Z

    iget-object v3, v1, La/F0;->a:Ljava/lang/Object;

    check-cast v3, Lua/tehnika/monitor/MainActivity;

    iget-object v3, v3, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    invoke-virtual {v3, v9, v10, v5}, La/m1;->b(JLa/y;)Z

    move-result v3

    if-eqz v3, :cond_d

    iget-object v3, v1, La/F0;->a:Ljava/lang/Object;

    check-cast v3, Lua/tehnika/monitor/MainActivity;

    iget-object v3, v3, Lua/tehnika/monitor/MainActivity;->X:La/y;

    if-ne v3, v5, :cond_d

    iget-object v3, v1, La/F0;->a:Ljava/lang/Object;

    check-cast v3, Lua/tehnika/monitor/MainActivity;

    iget-object v4, v3, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    if-nez v4, :cond_d

    iget-boolean v4, v3, Lua/tehnika/monitor/MainActivity;->l:Z

    if-eqz v4, :cond_0

    goto/16 :goto_4

    :cond_0
    if-nez v2, :cond_1

    const/4 v4, 0x0

    const/4 v6, -0x1

    invoke-static {v3, v5, v4, v6}, Lua/tehnika/monitor/MainActivity;->c(Lua/tehnika/monitor/MainActivity;La/y;Ljava/lang/String;I)Z

    move-result v3

    if-eqz v3, :cond_1

    goto/16 :goto_4

    :cond_1
    iget-object v1, v1, La/F0;->a:Ljava/lang/Object;

    move-object v3, v1

    check-cast v3, Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v3, v9, v10, v5}, Lua/tehnika/monitor/MainActivity;->O(JLa/y;)Z

    move-result v1

    iget-object v4, v3, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    const/16 v6, 0x33

    if-nez v1, :cond_2

    iget-object v1, v3, Lua/tehnika/monitor/MainActivity;->M:La/w;

    iget-object v1, v1, La/w;->a:Ljava/lang/Object;

    check-cast v1, La/y;

    if-ne v5, v1, :cond_d

    iget-boolean v1, v5, La/y;->c:Z

    if-nez v1, :cond_d

    const-string v1, "connectivity"

    invoke-virtual {v3, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager;

    invoke-static {v1}, Lua/tehnika/monitor/MainActivity;->l(Landroid/net/ConnectivityManager;)Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-virtual {v4, v6}, La/k0;->c(I)V

    return-void

    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    iget-object v1, v3, Lua/tehnika/monitor/MainActivity;->s:La/z1;

    const/16 v11, 0x26

    iput v11, v1, La/z1;->e:I

    if-eqz v5, :cond_c

    iget-boolean v12, v5, La/y;->c:Z

    if-eqz v12, :cond_3

    goto/16 :goto_3

    :cond_3
    iget-object v12, v1, La/z1;->a:Ljava/lang/String;

    invoke-virtual {v5}, La/y;->a()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    const/4 v13, 0x0

    if-nez v12, :cond_4

    invoke-virtual {v5}, La/y;->a()Ljava/lang/String;

    move-result-object v12

    iput-object v12, v1, La/z1;->a:Ljava/lang/String;

    iput v13, v1, La/z1;->b:I

    :cond_4
    iget v12, v1, La/z1;->b:I

    const/4 v14, 0x1

    add-int/2addr v12, v14

    const/4 v15, 0x3

    invoke-static {v15, v12}, Ljava/lang/Math;->min(II)I

    move-result v12

    iput v12, v1, La/z1;->b:I

    iget-boolean v6, v1, La/z1;->d:Z

    if-eqz v6, :cond_5

    const/16 v2, 0x34

    iput v2, v1, La/z1;->e:I

    goto/16 :goto_3

    :cond_5
    iget-wide v13, v1, La/z1;->c:J

    cmp-long v13, v7, v13

    if-gez v13, :cond_6

    const/16 v2, 0x32

    iput v2, v1, La/z1;->e:I

    goto/16 :goto_3

    :cond_6
    if-nez v2, :cond_8

    if-ge v12, v15, :cond_8

    const/4 v2, 0x1

    if-ne v12, v2, :cond_7

    const/16 v2, 0x30

    goto :goto_0

    :cond_7
    const/16 v2, 0x31

    :goto_0
    iput v2, v1, La/z1;->e:I

    goto :goto_3

    :cond_8
    const/4 v2, 0x1

    iput-boolean v2, v1, La/z1;->d:Z

    const-wide/32 v12, 0xea60

    add-long/2addr v7, v12

    iput-wide v7, v1, La/z1;->c:J

    const-wide/16 v7, 0x0

    const/4 v2, 0x0

    :try_start_0
    invoke-static {v3}, La/W1;->d(Landroid/content/Context;)La/W1;

    move-result-object v6
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v12, v6, La/W1;->b:Landroid/net/Network;

    if-nez v12, :cond_a

    :try_start_1
    iget-object v13, v6, La/W1;->c:La/f0;

    iget-object v14, v5, La/y;->a:Ljava/lang/String;

    invoke-virtual {v13, v14}, La/f0;->a(Ljava/lang/String;)Z

    move-result v13
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    if-nez v13, :cond_9

    goto :goto_1

    :cond_9
    const/16 v1, 0x24

    invoke-virtual {v4, v1}, La/k0;->c(I)V

    iget-wide v1, v3, Lua/tehnika/monitor/MainActivity;->v:J

    const-wide/16 v7, 0x1

    add-long/2addr v7, v1

    iput-wide v7, v3, Lua/tehnika/monitor/MainActivity;->v:J

    new-instance v4, La/A1;

    new-instance v1, La/B0;

    invoke-direct {v1, v6}, La/B0;-><init>(La/W1;)V

    invoke-direct {v4, v1}, La/A1;-><init>(La/B0;)V

    iput-object v4, v3, Lua/tehnika/monitor/MainActivity;->u:La/A1;

    new-instance v2, La/C0;

    invoke-direct/range {v2 .. v10}, La/C0;-><init>(Lua/tehnika/monitor/MainActivity;La/A1;La/y;La/W1;JJ)V

    iget-object v1, v3, Lua/tehnika/monitor/MainActivity;->t:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    :cond_a
    :goto_1
    if-eqz v12, :cond_b

    const/16 v6, 0x33

    goto :goto_2

    :cond_b
    const/16 v6, 0x25

    :goto_2
    :try_start_2
    invoke-virtual {v4, v6}, La/k0;->c(I)V

    iget-boolean v3, v1, La/z1;->d:Z

    if-eqz v3, :cond_d

    move v6, v2

    iput-boolean v6, v1, La/z1;->d:Z

    iput-wide v7, v1, La/z1;->c:J
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    :catch_0
    invoke-virtual {v4, v11}, La/k0;->c(I)V

    iget-boolean v2, v1, La/z1;->d:Z

    if-eqz v2, :cond_d

    const/4 v6, 0x0

    iput-boolean v6, v1, La/z1;->d:Z

    iput-wide v7, v1, La/z1;->c:J

    goto :goto_4

    :cond_c
    :goto_3
    iget v1, v1, La/z1;->e:I

    invoke-virtual {v4, v1}, La/k0;->c(I)V

    :cond_d
    :goto_4
    return-void
.end method
