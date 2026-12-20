.class public final synthetic La/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:La/l;

.field public final synthetic b:I

.field public final synthetic c:La/V1;

.field public final synthetic d:La/E1;

.field public final synthetic e:Z


# direct methods
.method public synthetic constructor <init>(La/l;ILa/V1;La/E1;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/i;->a:La/l;

    iput p2, p0, La/i;->b:I

    iput-object p3, p0, La/i;->c:La/V1;

    iput-object p4, p0, La/i;->d:La/E1;

    iput-boolean p5, p0, La/i;->e:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 12

    iget-object v4, p0, La/i;->c:La/V1;

    iget-object v3, p0, La/i;->d:La/E1;

    iget-object v0, v3, La/E1;->c:La/y;

    iget-object v1, p0, La/i;->a:La/l;

    iget-object v6, v1, La/l;->i:Landroid/os/Handler;

    iget-object v7, v1, La/l;->j:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    iget v2, p0, La/i;->b:I

    invoke-virtual {v1, v2}, La/l;->k(I)Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_3

    :cond_0
    const/4 v5, 0x0

    :try_start_0
    iget-object v8, v1, La/l;->a:La/F0;

    iget-object v8, v8, La/F0;->a:Ljava/lang/Object;

    check-cast v8, Lua/tehnika/monitor/MainActivity;

    iget-object v9, v0, La/y;->a:Ljava/lang/String;

    invoke-virtual {v4, v8, v9}, La/V1;->b(Landroid/content/Context;Ljava/lang/String;)Ljava/net/Socket;

    move-result-object v8
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {v7, v8}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->add(Ljava/lang/Object;)Z

    new-instance v9, La/d;

    const/4 v10, 0x0

    invoke-direct {v9, v1, v2, v10}, La/d;-><init>(La/l;II)V

    new-instance v10, La/e;

    invoke-direct {v10, v1, v2, v3}, La/e;-><init>(La/l;ILa/E1;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iget-boolean v11, p0, La/i;->e:Z

    if-eqz v11, :cond_1

    move-object v5, v3

    :cond_1
    :try_start_2
    invoke-static {v0, v8, v9, v10, v5}, La/L;->w(La/y;Ljava/net/Socket;La/d;La/e;La/E1;)V

    new-instance v0, La/f;

    invoke-direct {v0, v1, v2, v4, v3}, La/f;-><init>(La/l;ILa/V1;La/E1;)V

    invoke-virtual {v6, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    invoke-virtual {v7, v8}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->remove(Ljava/lang/Object;)Z

    :try_start_3
    invoke-virtual {v8}, Ljava/net/Socket;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    return-void

    :catchall_0
    move-exception v0

    move-object v5, v8

    goto :goto_4

    :catch_0
    move-exception v0

    goto :goto_0

    :catchall_1
    move-exception v0

    goto :goto_4

    :catch_1
    move-exception v0

    move-object v8, v5

    :goto_0
    :try_start_4
    instance-of v5, v0, La/u1;

    if-eqz v5, :cond_2

    const-string v0, "PASSPORT_CHANGED"

    :goto_1
    move-object v5, v0

    goto :goto_2

    :cond_2
    invoke-static {v0}, La/k0;->d(Ljava/lang/Exception;)I

    move-result v0

    invoke-static {v0}, La/g0;->b(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :goto_2
    new-instance v0, La/g;

    invoke-direct/range {v0 .. v5}, La/g;-><init>(La/l;ILa/E1;La/V1;Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v8, :cond_3

    invoke-virtual {v7, v8}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->remove(Ljava/lang/Object;)Z

    :try_start_5
    invoke-virtual {v8}, Ljava/net/Socket;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2

    :catch_2
    :cond_3
    :goto_3
    return-void

    :goto_4
    if-eqz v5, :cond_4

    invoke-virtual {v7, v5}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->remove(Ljava/lang/Object;)Z

    :try_start_6
    invoke-virtual {v5}, Ljava/net/Socket;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_3

    :catch_3
    :cond_4
    throw v0
.end method
