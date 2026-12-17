.class public final synthetic La/v;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p4, p0, La/v;->a:I

    iput-object p1, p0, La/v;->b:Ljava/lang/Object;

    iput-object p2, p0, La/v;->c:Ljava/lang/Object;

    iput-object p3, p0, La/v;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lua/tehnika/monitor/MainActivity;La/D;La/d1;)V
    .locals 1

    .line 2
    const/4 v0, 0x1

    iput v0, p0, La/v;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/v;->c:Ljava/lang/Object;

    iput-object p2, p0, La/v;->b:Ljava/lang/Object;

    iput-object p3, p0, La/v;->d:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 10

    const/4 v0, 0x0

    iget-object v1, p0, La/v;->d:Ljava/lang/Object;

    iget-object v2, p0, La/v;->c:Ljava/lang/Object;

    iget-object v3, p0, La/v;->b:Ljava/lang/Object;

    iget v4, p0, La/v;->a:I

    packed-switch v4, :pswitch_data_0

    check-cast v3, La/u0;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget v4, Lua/tehnika/monitor/MainActivity;->T:I

    iget-object v3, v3, La/u0;->a:Lua/tehnika/monitor/MainActivity;

    check-cast v2, Ljava/lang/String;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v3, v2, v1, v0}, Lua/tehnika/monitor/MainActivity;->o(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void

    :pswitch_0
    check-cast v3, La/D;

    check-cast v1, La/d1;

    sget v4, Lua/tehnika/monitor/MainActivity;->T:I

    check-cast v2, Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_0
    new-instance v4, La/j0;

    invoke-direct {v4, v2, v1}, La/j0;-><init>(Lua/tehnika/monitor/MainActivity;La/d1;)V

    invoke-virtual {v3, v4}, La/D;->k(La/B;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x1

    :goto_0
    iget-object v4, v2, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v5, La/r;

    invoke-direct {v5, v2, v1, v3, v0}, La/r;-><init>(Lua/tehnika/monitor/MainActivity;La/d1;La/D;Z)V

    invoke-virtual {v4, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :pswitch_1
    check-cast v1, La/B;

    :catch_1
    :cond_0
    :goto_1
    move-object v0, v3

    check-cast v0, La/D;

    invoke-virtual {v0}, La/D;->m()Z

    move-result v4

    if-nez v4, :cond_3

    move-object v4, v2

    check-cast v4, Ljava/net/DatagramSocket;

    invoke-virtual {v4}, Ljava/net/DatagramSocket;->isClosed()Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_2

    :cond_1
    const/16 v5, 0x400

    :try_start_1
    new-array v6, v5, [B

    new-instance v7, Ljava/net/DatagramPacket;

    invoke-direct {v7, v6, v5}, Ljava/net/DatagramPacket;-><init>([BI)V

    invoke-virtual {v4, v7}, Ljava/net/DatagramSocket;->receive(Ljava/net/DatagramPacket;)V

    invoke-virtual {v7}, Ljava/net/DatagramPacket;->getAddress()Ljava/net/InetAddress;

    move-result-object v4

    invoke-virtual {v4}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v0, La/D;->c:Ljava/util/HashSet;

    invoke-virtual {v5, v4}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    iget-object v5, v0, La/D;->t:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    :cond_2
    new-instance v5, Ljava/lang/String;

    invoke-virtual {v7}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v6

    invoke-virtual {v7}, Ljava/net/DatagramPacket;->getOffset()I

    move-result v8

    invoke-virtual {v7}, Ljava/net/DatagramPacket;->getLength()I

    move-result v7

    sget-object v9, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v6, v8, v7, v9}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {v0, v5, v4}, La/D;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    iget-object v4, v0, La/D;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v4

    iget-object v0, v0, La/D;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-interface {v1, v4, v0}, La/B;->b(II)V
    :try_end_1
    .catch Ljava/net/SocketTimeoutException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_1

    :catch_2
    :cond_3
    :goto_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
