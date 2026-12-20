.class public final La/w;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements La/h1;
.implements La/d0;


# static fields
.field public static final c:[[I


# instance fields
.field public a:Ljava/lang/Object;

.field public final b:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    const/4 v0, 0x2

    new-array v1, v0, [I

    const/4 v2, 0x1

    const/16 v3, 0x8

    aput v3, v1, v2

    const/16 v4, 0xf

    filled-new-array {v3, v4}, [I

    move-result-object v4

    const/16 v5, 0x56

    filled-new-array {v5, v0}, [I

    move-result-object v5

    const/16 v6, 0x6d

    filled-new-array {v6, v3}, [I

    move-result-object v3

    const/16 v6, 0x49

    filled-new-array {v6, v2}, [I

    move-result-object v6

    const/16 v7, 0x4c

    filled-new-array {v7, v2}, [I

    move-result-object v7

    const/16 v8, 0x4f

    filled-new-array {v8, v2}, [I

    move-result-object v8

    const/16 v9, 0x3b

    filled-new-array {v9, v0}, [I

    move-result-object v9

    const/16 v10, 0x3f

    filled-new-array {v10, v0}, [I

    move-result-object v0

    const/16 v10, 0x5a

    filled-new-array {v10, v2}, [I

    move-result-object v10

    move-object v2, v4

    move-object v4, v3

    move-object v3, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v9

    move-object v9, v0

    filled-new-array/range {v1 .. v10}, [[I

    move-result-object v0

    sput-object v0, La/w;->c:[[I

    return-void
.end method

.method public constructor <init>(La/y;Ljava/util/ArrayList;)V
    .locals 5

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, La/w;->b:Ljava/lang/Object;

    .line 4
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    if-lt v1, v0, :cond_2

    if-eqz p1, :cond_1

    .line 5
    invoke-virtual {p1}, La/y;->b()Ljava/lang/String;

    move-result-object p2

    .line 6
    iget-object v0, p0, La/w;->b:Ljava/lang/Object;

    check-cast v0, Ljava/util/LinkedHashMap;

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, La/w;->a:Ljava/lang/Object;

    :cond_1
    return-void

    .line 7
    :cond_2
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    check-cast v2, La/y;

    if-eqz v2, :cond_0

    iget-object v3, p0, La/w;->b:Ljava/lang/Object;

    check-cast v3, Ljava/util/LinkedHashMap;

    .line 8
    invoke-virtual {v2}, La/y;->b()Ljava/lang/String;

    move-result-object v4

    .line 9
    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method

.method public constructor <init>(La/y;[Ljava/lang/String;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/w;->a:Ljava/lang/Object;

    invoke-virtual {p2}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    iput-object p1, p0, La/w;->b:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 1
    iput-object p1, p0, La/w;->a:Ljava/lang/Object;

    iput-object p2, p0, La/w;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/util/HashMap;)V
    .locals 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, La/w;->b:Ljava/lang/Object;

    .line 12
    iput-object p1, p0, La/w;->a:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;I)La/y;
    .locals 2

    iget-object v0, p0, La/w;->b:Ljava/lang/Object;

    check-cast v0, Ljava/util/LinkedHashMap;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, ":"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, La/y;

    return-object p1
.end method

.method public b(La/y;)Z
    .locals 1

    iget-object v0, p0, La/w;->b:Ljava/lang/Object;

    check-cast v0, La/y;

    if-ne p1, v0, :cond_0

    iget-boolean p1, p1, La/y;->c:Z

    if-nez p1, :cond_0

    iget-object p1, p0, La/w;->a:Ljava/lang/Object;

    check-cast p1, La/d1;

    iget-object p1, p1, La/d1;->f:Lua/tehnika/monitor/MainActivity;

    const-string v0, "connectivity"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    invoke-static {p1}, Lua/tehnika/monitor/MainActivity;->l(Landroid/net/ConnectivityManager;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public c(La/y;Z)Ljava/net/Socket;
    .locals 1

    iget-object v0, p0, La/w;->b:Ljava/lang/Object;

    check-cast v0, La/y;

    if-ne p1, v0, :cond_0

    iget-object v0, p0, La/w;->a:Ljava/lang/Object;

    check-cast v0, La/d1;

    iget-object v0, v0, La/d1;->f:Lua/tehnika/monitor/MainActivity;

    invoke-static {v0, p1, p2}, Lua/tehnika/monitor/MainActivity;->e(Lua/tehnika/monitor/MainActivity;La/y;Z)Ljava/net/Socket;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public d(Ljava/lang/String;IJ)V
    .locals 4

    invoke-virtual {p0, p2}, La/w;->k(I)I

    move-result v0

    add-int/lit8 p2, p2, 0x1

    invoke-virtual {p0, p2}, La/w;->k(I)I

    move-result p2

    if-ltz v0, :cond_1

    if-ltz p2, :cond_1

    const v1, 0xffff

    if-ne p2, v1, :cond_0

    goto :goto_0

    :cond_0
    int-to-long v0, v0

    int-to-long v2, p2

    const/16 p2, 0x10

    shl-long/2addr v2, p2

    add-long/2addr v0, v2

    cmp-long p2, v0, p3

    if-gtz p2, :cond_1

    iget-object p2, p0, La/w;->b:Ljava/lang/Object;

    check-cast p2, Ljava/util/LinkedHashMap;

    long-to-double p3, v0

    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    div-double/2addr p3, v0

    invoke-static {p3, p4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p3

    invoke-interface {p2, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    :goto_0
    return-void
.end method

.method public e(Ljava/lang/String;)Z
    .locals 0

    invoke-virtual {p0, p1}, La/w;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public f(Ljava/lang/String;III)V
    .locals 2

    invoke-virtual {p0, p2}, La/w;->k(I)I

    move-result p2

    if-ltz p2, :cond_0

    if-gt p2, p4, :cond_0

    const p4, 0xffff

    if-eq p2, p4, :cond_0

    iget-object p4, p0, La/w;->b:Ljava/lang/Object;

    check-cast p4, Ljava/util/LinkedHashMap;

    int-to-double v0, p2

    int-to-double p2, p3

    div-double/2addr v0, p2

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    invoke-interface {p4, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public g()J
    .locals 2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    return-wide v0
.end method

.method public h()Ljava/util/ArrayList;
    .locals 2

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, La/w;->b:Ljava/lang/Object;

    check-cast v1, Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public i(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    iget-object v0, p0, La/w;->a:Ljava/lang/Object;

    check-cast v0, La/U1;

    iget-object v1, v0, La/U1;->c:La/W1;

    if-eqz v1, :cond_1

    const/16 v2, 0x22c3

    iget v3, v0, La/U1;->g:I

    if-ne v3, v2, :cond_1

    iget-object v1, v1, La/W1;->c:La/f0;

    invoke-virtual {v1, p1}, La/f0;->a(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, v0, La/U1;->d:La/x;

    iget-object v2, v1, La/x;->c:Ljava/lang/Object;

    check-cast v2, Ljava/util/LinkedHashSet;

    invoke-interface {v2, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p1, v3}, La/L;->C(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    iget-object v0, v0, La/U1;->c:La/W1;

    iget-object v0, v0, La/W1;->c:La/f0;

    iget-object v0, v0, La/f0;->a:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, v1, La/x;->d:Ljava/lang/Object;

    check-cast v0, Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-object p1

    :cond_1
    :goto_0
    const-string p1, ""

    return-object p1
.end method

.method public j(La/h0;)Ljava/net/Socket;
    .locals 3

    iget-object v0, p0, La/w;->a:Ljava/lang/Object;

    check-cast v0, La/d1;

    iget-object v0, v0, La/d1;->f:Lua/tehnika/monitor/MainActivity;

    iget-object v1, p0, La/w;->b:Ljava/lang/Object;

    check-cast v1, La/y;

    const/4 v2, 0x0

    invoke-static {v0, v1, v1, v2, p1}, Lua/tehnika/monitor/MainActivity;->b(Lua/tehnika/monitor/MainActivity;La/y;La/y;La/V1;La/h0;)Ljava/net/Socket;

    move-result-object p1

    return-object p1
.end method

.method public k(I)I
    .locals 2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, La/w;->a:Ljava/lang/Object;

    check-cast v1, Ljava/util/HashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public l(Ljava/lang/String;)Ljava/net/Socket;
    .locals 1

    iget-object v0, p0, La/w;->a:Ljava/lang/Object;

    check-cast v0, La/U1;

    iget-object v0, v0, La/U1;->d:La/x;

    iget-object v0, v0, La/x;->c:Ljava/lang/Object;

    check-cast v0, Ljava/util/LinkedHashSet;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, p1}, La/w;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p0, La/w;->b:Ljava/lang/Object;

    check-cast p1, Landroid/net/Network;

    invoke-virtual {p1}, Landroid/net/Network;->getSocketFactory()Ljavax/net/SocketFactory;

    move-result-object p1

    invoke-virtual {p1}, Ljavax/net/SocketFactory;->createSocket()Ljava/net/Socket;

    move-result-object p1

    return-object p1

    :cond_0
    new-instance v0, La/J1;

    invoke-direct {v0, p1}, La/J1;-><init>(Ljava/lang/String;)V

    return-object v0

    :cond_1
    new-instance p1, Ljava/net/NoRouteToHostException;

    const-string v0, "Outside VPN plan"

    invoke-direct {p1, v0}, Ljava/net/NoRouteToHostException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public m()Ljava/net/DatagramSocket;
    .locals 2

    new-instance v0, Ljava/net/DatagramSocket;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/net/DatagramSocket;-><init>(Ljava/net/SocketAddress;)V

    :try_start_0
    iget-object v1, p0, La/w;->b:Ljava/lang/Object;

    check-cast v1, Landroid/net/Network;

    invoke-virtual {v1, v0}, Landroid/net/Network;->bindSocket(Ljava/net/DatagramSocket;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v1

    goto :goto_0

    :catch_1
    move-exception v1

    :goto_0
    invoke-virtual {v0}, Ljava/net/DatagramSocket;->close()V

    throw v1
.end method
