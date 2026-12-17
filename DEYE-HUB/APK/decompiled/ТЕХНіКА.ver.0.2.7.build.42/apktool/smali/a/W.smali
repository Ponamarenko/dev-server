.class public final synthetic La/W;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lua/tehnika/monitor/MainActivity;

.field public final synthetic b:La/i1;

.field public final synthetic c:La/D;

.field public final synthetic d:J

.field public final synthetic e:Ljava/lang/String;

.field public final synthetic f:La/E;


# direct methods
.method public synthetic constructor <init>(Lua/tehnika/monitor/MainActivity;La/i1;La/D;JLjava/lang/String;La/E;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/W;->a:Lua/tehnika/monitor/MainActivity;

    iput-object p2, p0, La/W;->b:La/i1;

    iput-object p3, p0, La/W;->c:La/D;

    iput-wide p4, p0, La/W;->d:J

    iput-object p6, p0, La/W;->e:Ljava/lang/String;

    iput-object p7, p0, La/W;->f:La/E;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 15

    iget-object v0, p0, La/W;->b:La/i1;

    iget-object v6, p0, La/W;->c:La/D;

    iget-wide v3, p0, La/W;->d:J

    iget-object v5, p0, La/W;->e:Ljava/lang/String;

    iget-object v7, p0, La/W;->f:La/E;

    iget-object v2, p0, La/W;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v14, v2, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    :try_start_0
    invoke-virtual {v0}, La/i1;->g()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    move-wide v9, v3

    :try_start_1
    new-instance v3, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v3}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    new-instance v1, La/m0;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-object v8, v7

    move-object v7, v6

    move-object v6, v5

    move-wide v4, v9

    :try_start_2
    invoke-direct/range {v1 .. v8}, La/m0;-><init>(Lua/tehnika/monitor/MainActivity;Ljava/util/concurrent/atomic/AtomicLong;JLjava/lang/String;La/D;La/E;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    move-wide v9, v4

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    :try_start_3
    invoke-virtual {v6, v1}, La/D;->k(La/B;)V

    new-instance v1, La/Z;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    const/4 v8, 0x0

    move-wide v3, v9

    :try_start_4
    invoke-direct/range {v1 .. v8}, La/Z;-><init>(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    :try_start_5
    invoke-virtual {v14, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    return-void

    :catch_0
    move-exception v0

    :goto_0
    move-object v12, v0

    goto :goto_1

    :catch_1
    move-exception v0

    move-wide v9, v3

    goto :goto_0

    :catch_2
    move-exception v0

    move-wide v9, v4

    move-object v5, v6

    goto :goto_0

    :goto_1
    new-instance v7, La/a0;

    const/4 v13, 0x0

    move-object v8, v2

    move-object v11, v5

    invoke-direct/range {v7 .. v13}, La/a0;-><init>(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v14, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
