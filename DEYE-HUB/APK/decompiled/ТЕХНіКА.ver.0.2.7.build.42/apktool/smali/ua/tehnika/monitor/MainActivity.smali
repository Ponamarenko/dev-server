.class public final Lua/tehnika/monitor/MainActivity;
.super Landroid/app/Activity;
.source "SourceFile"


# static fields
.field public static final synthetic T:I


# instance fields
.field public A:La/i0;

.field public B:La/j0;

.field public final C:Ljava/util/concurrent/CopyOnWriteArraySet;

.field public D:Z

.field public final E:La/p0;

.field public volatile F:J

.field public G:I

.field public H:Z

.field public I:La/I;

.field public J:Z

.field public final K:La/I;

.field public L:Landroid/app/AlertDialog;

.field public M:Landroid/view/View;

.field public N:Z

.field public volatile O:La/a;

.field public volatile P:La/a;

.field public Q:La/a;

.field public R:La/e;

.field public S:Z

.field public final a:Landroid/os/Handler;

.field public b:Landroid/webkit/WebView;

.field public c:Lorg/json/JSONObject;

.field public d:Landroid/content/SharedPreferences;

.field public e:La/O0;

.field public f:La/F0;

.field public g:La/P0;

.field public h:Z

.field public i:Z

.field public j:Z

.field public k:Z

.field public l:Z

.field public m:Ljava/lang/String;

.field public n:J

.field public final o:La/b;

.field public final p:La/a1;

.field public final q:La/Y0;

.field public final r:Ljava/util/concurrent/ExecutorService;

.field public s:La/Z0;

.field public t:J

.field public final u:Ljava/util/concurrent/ExecutorService;

.field public volatile v:La/D;

.field public volatile w:La/i1;

.field public volatile x:La/h1;

.field public final y:Ljava/util/concurrent/ExecutorService;

.field public z:La/g1;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    const-string v0, ""

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->m:Ljava/lang/String;

    new-instance v1, La/b;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v0, v1, La/b;->a:Ljava/lang/String;

    iput-object v1, p0, Lua/tehnika/monitor/MainActivity;->o:La/b;

    new-instance v1, La/a1;

    invoke-direct {v1}, La/a1;-><init>()V

    iput-object v1, p0, Lua/tehnika/monitor/MainActivity;->p:La/a1;

    new-instance v1, La/Y0;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v0, v1, La/Y0;->a:Ljava/lang/String;

    iput-object v1, p0, Lua/tehnika/monitor/MainActivity;->q:La/Y0;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->r:Ljava/util/concurrent/ExecutorService;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->u:Ljava/util/concurrent/ExecutorService;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->y:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->C:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v0, La/p0;

    const/4 v1, 0x7

    invoke-direct {v0, p0, v1}, La/p0;-><init>(Ljava/lang/Object;I)V

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->E:La/p0;

    const/16 v0, 0x22c3

    iput v0, p0, Lua/tehnika/monitor/MainActivity;->G:I

    new-instance v0, La/I;

    invoke-direct {v0}, La/I;-><init>()V

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->K:La/I;

    return-void
.end method

.method public static D(Ljava/lang/String;)La/a;
    .locals 11

    const-string v0, "\u041d\u0435\u043a\u043e\u0440\u0435\u043a\u0442\u043d\u0456 \u043f\u0430\u0440\u0430\u043c\u0435\u0442\u0440\u0438 \u043f\u0456\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u043d\u044f"

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x800

    if-gt v1, v2, :cond_2

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "transport"

    const-string v2, "v5"

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v3, "host"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v3, "profile"

    const-string v4, "auto"

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v3, "port"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    const-string v3, "unit"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    const-string v3, "modbus-tcp"

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    new-instance v4, La/a;

    const/4 v6, 0x0

    const/4 v10, 0x1

    invoke-direct/range {v4 .. v10}, La/a;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Z)V

    return-object v4

    :cond_0
    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    new-instance v4, La/a;

    const-string p0, "serial"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v10, 0x0

    invoke-direct/range {v4 .. v10}, La/a;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Z)V

    return-object v4

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static E(Lorg/json/JSONObject;)La/a;
    .locals 3

    const-string v0, "profile"

    const-string v1, "auto"

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "hint:[013]:[0-9]{1,6}:(lv|hv|unknown):(auto|p1-[012]|p3-[01])"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x3a

    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_0
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lua/tehnika/monitor/MainActivity;->D(Ljava/lang/String;)La/a;

    move-result-object p0

    return-object p0
.end method

.method public static H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    if-nez p2, :cond_0

    :try_start_0
    sget-object p2, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    :cond_0
    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public static L(La/I;)Lorg/json/JSONArray;
    .locals 4

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {p0}, La/I;->j()Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-lt v2, v1, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, La/a;

    invoke-static {v3}, Lua/tehnika/monitor/MainActivity;->n(La/a;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0
.end method

.method public static S([Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 4

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-lt v2, v1, :cond_0

    return-object v0

    :cond_0
    aget-object v3, p0, v2

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method public static a(Lua/tehnika/monitor/MainActivity;La/a;La/a;La/h1;La/F;)Ljava/net/Socket;
    .locals 9

    if-eqz p1, :cond_12

    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iget-object v1, p1, La/a;->a:Ljava/lang/String;

    invoke-static {v1}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v2

    const/4 v3, 0x4

    if-eqz p3, :cond_3

    const-string p1, "vpn"

    iget-object p2, p3, La/h1;->c:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v3, 0x5

    :cond_0
    iput v3, p4, La/F;->a:I

    iget-object p1, p3, La/h1;->d:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p3, p0}, La/h1;->a(Lua/tehnika/monitor/MainActivity;)Z

    move-result p0

    if-eqz p0, :cond_2

    iget-object p0, p3, La/h1;->b:La/g1;

    if-nez p0, :cond_1

    iget-object p0, p3, La/h1;->a:La/i1;

    invoke-virtual {p0}, La/i1;->e()Ljava/net/Socket;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-virtual {p0, p2}, La/g1;->d(Ljava/lang/String;)La/h0;

    move-result-object p0

    invoke-virtual {p0}, La/h0;->g()Ljava/net/Socket;

    move-result-object p0

    return-object p0

    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u041c\u0435\u0440\u0435\u0436\u0430 \u0437\u043c\u0456\u043d\u0438\u043b\u0430\u0441\u044f. \u041f\u043e\u0432\u0442\u043e\u0440\u0438 \u043f\u043e\u0448\u0443\u043a"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    invoke-static {v0}, Lua/tehnika/monitor/MainActivity;->g(Landroid/net/ConnectivityManager;)Z

    move-result p3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz p3, :cond_4

    if-ne p1, p2, :cond_4

    move p2, v5

    goto :goto_0

    :cond_4
    move p2, v4

    :goto_0
    const/4 p3, 0x6

    if-eqz p2, :cond_5

    iput p3, p4, La/F;->a:I

    new-instance p0, Ljava/net/Socket;

    invoke-direct {p0}, Ljava/net/Socket;-><init>()V

    return-object p0

    :cond_5
    invoke-static {v0}, Lua/tehnika/monitor/MainActivity;->g(Landroid/net/ConnectivityManager;)Z

    move-result p2

    if-eqz p2, :cond_8

    iget-object p2, p0, Lua/tehnika/monitor/MainActivity;->o:La/b;

    invoke-virtual {p2, p1, v4}, La/b;->d(La/a;Z)Z

    move-result p1

    if-eqz p1, :cond_6

    iput p3, p4, La/F;->a:I

    new-instance p0, Ljava/net/Socket;

    invoke-direct {p0}, Ljava/net/Socket;-><init>()V

    return-object p0

    :cond_6
    invoke-static {p0}, La/i1;->c(Landroid/content/Context;)La/i1;

    move-result-object p0

    iget-object p1, p0, La/i1;->c:La/E;

    invoke-virtual {p1, v1}, La/E;->a(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_7

    const/16 p1, 0x9

    iput p1, p4, La/F;->a:I

    invoke-virtual {p0}, La/i1;->e()Ljava/net/Socket;

    move-result-object p0

    return-object p0

    :cond_7
    new-instance p0, Ljava/io/IOException;

    const-string p1, "IP \u043f\u043e\u0437\u0430 \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u044e \u043f\u0456\u0434\u043c\u0435\u0440\u0435\u0436\u0435\u044e Wi-Fi"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_8
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object p0

    array-length p1, p0

    const/4 p2, 0x0

    const/4 p3, -0x1

    :goto_1
    if-lt v4, p1, :cond_c

    if-eqz p2, :cond_b

    if-gez p3, :cond_9

    goto :goto_2

    :cond_9
    if-nez p3, :cond_a

    const/4 v5, 0x3

    goto :goto_2

    :cond_a
    const/4 v5, 0x2

    :goto_2
    iput v5, p4, La/F;->a:I

    invoke-virtual {p2}, Landroid/net/Network;->getSocketFactory()Ljavax/net/SocketFactory;

    move-result-object p0

    invoke-virtual {p0}, Ljavax/net/SocketFactory;->createSocket()Ljava/net/Socket;

    move-result-object p0

    return-object p0

    :cond_b
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Wi-Fi \u043d\u0435 \u043f\u0456\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u043e. \u041f\u0456\u0434\u043a\u043b\u044e\u0447\u0438 \u0442\u0435\u043b\u0435\u0444\u043e\u043d \u0434\u043e \u043c\u0435\u0440\u0435\u0436\u0456 \u043b\u043e\u0433\u0435\u0440\u0430"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_c
    aget-object v1, p0, v4

    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v6

    if-eqz v6, :cond_11

    invoke-virtual {v6, v5}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v7

    if-eqz v7, :cond_11

    invoke-virtual {v6, v3}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v6

    if-eqz v6, :cond_d

    goto :goto_4

    :cond_d
    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v6

    if-nez v6, :cond_e

    goto :goto_4

    :cond_e
    invoke-virtual {v6}, Landroid/net/LinkProperties;->getRoutes()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_f
    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_10

    goto :goto_4

    :cond_10
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/net/RouteInfo;

    invoke-virtual {v7, v2}, Landroid/net/RouteInfo;->matches(Ljava/net/InetAddress;)Z

    move-result v8

    if-eqz v8, :cond_f

    invoke-virtual {v7}, Landroid/net/RouteInfo;->getDestination()Landroid/net/IpPrefix;

    move-result-object v8

    invoke-virtual {v8}, Landroid/net/IpPrefix;->getPrefixLength()I

    move-result v8

    if-le v8, p3, :cond_f

    invoke-virtual {v7}, Landroid/net/RouteInfo;->getDestination()Landroid/net/IpPrefix;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/IpPrefix;->getPrefixLength()I

    move-result p3

    move-object p2, v1

    goto :goto_3

    :cond_11
    :goto_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_12
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Cancelled"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static b(Lua/tehnika/monitor/MainActivity;La/a;Ljava/lang/String;I)Z
    .locals 4

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->i:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->N:Z

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v0, :cond_5

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-nez v0, :cond_5

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->j:Z

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->x:La/h1;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->x:La/h1;

    iget-object v0, v0, La/h1;->c:Ljava/lang/String;

    const-string v2, "vpn"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->X()I

    move-result v0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_2

    const/4 p1, 0x3

    if-ne v0, p1, :cond_5

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->m()V

    return v1

    :cond_2
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-static {p1}, Lua/tehnika/monitor/MainActivity;->n(La/a;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v3, "connection"

    invoke-static {v0, v3, v1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    if-nez p2, :cond_3

    iget-object p2, p0, Lua/tehnika/monitor/MainActivity;->o:La/b;

    invoke-virtual {p2, p1}, La/b;->a(La/a;)Ljava/lang/String;

    move-result-object p2

    const-string p3, "attempt"

    invoke-static {v0, p3, p2}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Lua/tehnika/monitor/MainActivity;->B(La/a;)Z

    move-result p1

    if-eqz p1, :cond_4

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string p2, "manualVpn"

    invoke-static {v0, p2, p1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    :cond_3
    const-string p1, "groupId"

    invoke-static {v0, p1, p2}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "member"

    invoke-static {v0, p2, p1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_4
    :goto_0
    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->K:La/I;

    const/16 p2, 0xf

    invoke-virtual {p1, p2}, La/I;->f(I)V

    iput-boolean v2, p0, Lua/tehnika/monitor/MainActivity;->S:Z

    const-string p1, "onWifiDisabled"

    invoke-virtual {p0, p1, v0}, Lua/tehnika/monitor/MainActivity;->s(Ljava/lang/String;Ljava/lang/Object;)V

    return v2

    :cond_5
    :goto_1
    return v1
.end method

.method public static c(La/a;La/T0;La/R0;Ljava/util/LinkedHashMap;J)Lorg/json/JSONObject;
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    invoke-static {p0}, Lua/tehnika/monitor/MainActivity;->n(La/a;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v2, "connection"

    invoke-static {v0, v2, p0}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object p0, p1, La/T0;->a:Ljava/lang/String;

    const-string v2, "profile"

    invoke-static {v0, v2, p0}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "profileLabel"

    iget-object p1, p1, La/T0;->b:Ljava/lang/String;

    invoke-static {v0, p0, p1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object p0, p2, La/R0;->d:Ljava/lang/String;

    const-string p1, "inverterSerial"

    invoke-static {v0, p1, p0}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "nominal"

    iget-object p1, p2, La/R0;->e:Ljava/lang/Double;

    invoke-static {v0, p0, p1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget p0, p2, La/R0;->b:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "mppts"

    invoke-static {v0, p1, p0}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    const-string p1, "at"

    invoke-static {v0, p1, p0}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {p3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_0

    const-string p0, "values"

    invoke-static {v0, p0, v1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map$Entry;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p2, p1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public static d(Lua/tehnika/monitor/MainActivity;)V
    .locals 5

    const/4 v0, 0x0

    iput-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->j:Z

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->f:La/F0;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, La/F0;->b()V

    :goto_0
    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    goto :goto_1

    :cond_0
    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->f:La/F0;

    iget-object v2, v1, La/F0;->c:[La/O0;

    aget-object v2, v2, v0

    iget-wide v2, v2, La/O0;->y:J

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v1, v4, v0, v2, v3}, La/F0;->c(Lorg/json/JSONObject;IJ)V

    const-string v2, "kind"

    const-string v3, "permission-denied"

    invoke-static {v4, v2, v3}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "message"

    const-string v3, "Android \u043d\u0435 \u043d\u0430\u0434\u0430\u0432 \u0434\u043e\u0441\u0442\u0443\u043f \u0434\u043e \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u0457 \u043c\u0435\u0440\u0435\u0436\u0456"

    invoke-static {v4, v2, v3}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v1, v1, La/F0;->f:Lua/tehnika/monitor/MainActivity;

    const-string v2, "onGroupStatus"

    invoke-virtual {v1, v2, v4}, Lua/tehnika/monitor/MainActivity;->s(Ljava/lang/String;Ljava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method public static e(Lua/tehnika/monitor/MainActivity;Landroid/net/Network;)V
    .locals 2

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->z:La/g1;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, La/g1;->a(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->A()V

    return-void

    :cond_0
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->w:La/i1;

    iget-boolean v1, p0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-eqz v1, :cond_2

    if-eqz v0, :cond_2

    iget-object v1, v0, La/i1;->a:Landroid/net/Network;

    invoke-virtual {p1, v1}, Landroid/net/Network;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v0, v0, La/i1;->b:Landroid/net/Network;

    invoke-virtual {p1, v0}, Landroid/net/Network;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->M()Z

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->A()V

    :cond_2
    return-void
.end method

.method public static f(Lua/tehnika/monitor/MainActivity;)V
    .locals 3

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    iget-object p0, p0, Lua/tehnika/monitor/MainActivity;->E:La/p0;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static g(Landroid/net/ConnectivityManager;)Z
    .locals 1

    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v0}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_1

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static n(La/a;)Lorg/json/JSONObject;
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iget-object v1, p0, La/a;->a:Ljava/lang/String;

    const-string v2, "host"

    invoke-static {v0, v2, v1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "serial"

    invoke-virtual {p0}, La/a;->d()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-boolean v1, p0, La/a;->c:Z

    if-eqz v1, :cond_0

    const-string v1, "modbus-tcp"

    goto :goto_0

    :cond_0
    const-string v1, "v5"

    :goto_0
    const-string v2, "transport"

    invoke-static {v0, v2, v1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget v1, p0, La/a;->e:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "port"

    invoke-static {v0, v2, v1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget v1, p0, La/a;->f:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "unit"

    invoke-static {v0, v2, v1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "profile"

    iget-object p0, p0, La/a;->b:Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method

.method public static w(La/a;La/a;)Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, La/a;->b()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, La/a;->b()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    const-string v1, "|"

    if-gez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0
.end method

.method public static x(La/a;)Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "indicator."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, La/a;->b()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static y(Ljava/util/Map;)Lorg/json/JSONObject;
    .locals 6

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La/n;

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    iget-boolean v4, v2, La/n;->d:Z

    if-eqz v4, :cond_2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const-string v5, "grid_l"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const-string v5, "load_ups_l"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const-string v5, "output_l"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const-string v5, "internal_ct"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    :cond_1
    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v5, "priorCycle"

    invoke-static {v3, v5, v4}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_2
    iget-object v4, v2, La/n;->a:Ljava/lang/Object;

    instance-of v5, v4, Ljava/util/List;

    if-eqz v5, :cond_3

    new-instance v5, Lorg/json/JSONArray;

    check-cast v4, Ljava/util/List;

    invoke-direct {v5, v4}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    move-object v4, v5

    :cond_3
    const-string v5, "value"

    invoke-static {v3, v5, v4}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-wide v4, v2, La/n;->b:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const-string v5, "at"

    invoke-static {v3, v5, v4}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v2, v2, La/n;->c:Ljava/lang/Integer;

    if-eqz v2, :cond_4

    const-string v4, "settingWord"

    invoke-static {v3, v4, v2}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_4
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v0, v1, v3}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    goto/16 :goto_0
.end method


# virtual methods
.method public final A()V
    .locals 3

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/16 v0, 0x14

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->K:La/I;

    invoke-virtual {v1, v0}, La/I;->f(I)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lua/tehnika/monitor/MainActivity;->k(Z)V

    const-string v0, "error"

    const/4 v1, 0x0

    const-string v2, "\u041c\u0435\u0440\u0435\u0436\u0430 \u0437\u043c\u0456\u043d\u0438\u043b\u0430\u0441\u044f. \u041f\u043e\u0432\u0442\u043e\u0440\u0438 \u043f\u043e\u0448\u0443\u043a"

    invoke-virtual {p0, v0, v2, v1, v1}, Lua/tehnika/monitor/MainActivity;->u(Ljava/lang/String;Ljava/lang/String;La/D;La/E;)V

    return-void
.end method

.method public final B(La/a;)Z
    .locals 4

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->o:La/b;

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->x:La/h1;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    invoke-virtual {v0, p1, v1}, La/b;->d(La/a;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "connectivity"

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    invoke-static {p1}, Lua/tehnika/monitor/MainActivity;->g(Landroid/net/ConnectivityManager;)Z

    move-result p1

    if-eqz p1, :cond_1

    return v3

    :cond_1
    return v2
.end method

.method public final C()V
    .locals 4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iget-boolean v1, p0, Lua/tehnika/monitor/MainActivity;->l:Z

    const-string v2, ""

    if-eqz v1, :cond_0

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->m:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    const-string v3, "requestId"

    invoke-static {v0, v3, v1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-boolean v1, p0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->o:La/b;

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->O:La/a;

    invoke-virtual {v1, v2}, La/b;->a(La/a;)Ljava/lang/String;

    move-result-object v2

    :goto_1
    const-string v1, "attempt"

    invoke-static {v0, v1, v2}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "onPermissionNeeded"

    invoke-virtual {p0, v1, v0}, Lua/tehnika/monitor/MainActivity;->s(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public final F()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->f:La/F0;

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->k:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->I:La/I;

    iget-object v0, v0, La/I;->b:Ljava/lang/Object;

    check-cast v0, La/a;

    :goto_0
    if-nez v0, :cond_1

    const-string v0, "default"

    return-object v0

    :cond_1
    invoke-virtual {v0}, La/a;->b()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_2
    const/4 v1, 0x0

    iget-object v0, v0, La/F0;->b:[La/a;

    aget-object v1, v0, v1

    const/4 v2, 0x1

    aget-object v0, v0, v2

    invoke-static {v1, v0}, Lua/tehnika/monitor/MainActivity;->w(La/a;La/a;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final G(Ljava/lang/String;)I
    .locals 4

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "poll."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    const-string v3, "default"

    invoke-virtual {v2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x8

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method public final I(JLa/a;)Z
    .locals 1

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->j:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->f:La/F0;

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->R()Z

    move-result v0

    if-nez v0, :cond_2

    if-eqz p3, :cond_2

    iget-boolean v0, p3, La/a;->c:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->O:La/a;

    if-ne v0, p3, :cond_2

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->e:La/O0;

    invoke-virtual {v0, p1, p2, p3}, La/O0;->b(JLa/a;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->v()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "connectivity"

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    invoke-static {p1}, Lua/tehnika/monitor/MainActivity;->g(Landroid/net/ConnectivityManager;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->I:La/I;

    invoke-virtual {p3}, La/a;->d()Ljava/lang/String;

    move-result-object p2

    iget v0, p3, La/a;->f:I

    invoke-virtual {p1, p2, v0}, La/I;->e(Ljava/lang/String;I)La/a;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p1}, La/a;->a()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3}, La/a;->a()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x1

    return p1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public final J(La/a;)V
    .locals 3

    invoke-virtual {p0, p1}, Lua/tehnika/monitor/MainActivity;->z(La/a;)[Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1}, Lua/tehnika/monitor/MainActivity;->W(La/a;)I

    move-result v1

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->f:La/F0;

    if-nez v1, :cond_0

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->e:La/O0;

    goto :goto_0

    :cond_0
    iget-object v1, v1, La/F0;->c:[La/O0;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    :goto_0
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, La/I;

    invoke-direct {v2, p1, v0}, La/I;-><init>(La/a;[Ljava/lang/String;)V

    iput-object v2, v1, La/O0;->q:La/I;

    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->f:La/F0;

    if-eqz p1, :cond_1

    iget-boolean v1, p1, La/F0;->e:Z

    if-eqz v1, :cond_1

    iget-object v1, p1, La/F0;->c:[La/O0;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    iget-object p1, p1, La/F0;->b:[La/a;

    aget-object p1, p1, v2

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, La/I;

    invoke-direct {v2, p1, v0}, La/I;-><init>(La/a;[Ljava/lang/String;)V

    iput-object v2, v1, La/O0;->q:La/I;

    :cond_1
    return-void
.end method

.method public final K(La/I;)Landroid/content/SharedPreferences$Editor;
    .locals 3

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {p1}, Lua/tehnika/monitor/MainActivity;->L(La/I;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "connections"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object p1, p1, La/I;->b:Ljava/lang/Object;

    check-cast p1, La/a;

    const-string v1, "connection"

    if-nez p1, :cond_0

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    return-object p1

    :cond_0
    invoke-static {p1}, Lua/tehnika/monitor/MainActivity;->n(La/a;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    return-object p1
.end method

.method public final M()Z
    .locals 5

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->z:La/g1;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, La/g1;->a(Landroid/content/Context;)Z

    move-result v0

    return v0

    :cond_0
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->w:La/i1;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    return v1

    :cond_1
    :try_start_0
    invoke-static {p0}, La/i1;->c(Landroid/content/Context;)La/i1;

    move-result-object v2

    invoke-virtual {v0, v2}, La/i1;->d(La/i1;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->p:La/a1;

    iget-object v3, v0, La/i1;->e:Ljava/lang/String;

    iget-object v0, v0, La/i1;->c:La/E;

    iget-object v4, v0, La/E;->a:Ljava/lang/String;

    iget v0, v0, La/E;->e:I

    invoke-virtual {v2, v3, v4, v0}, La/a1;->e(Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    return v0

    :catch_0
    :cond_2
    return v1
.end method

.method public final N(La/a;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V
    .locals 2

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-static {p1}, Lua/tehnika/monitor/MainActivity;->n(La/a;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v1, "connection"

    invoke-static {v0, v1, p1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "profile"

    invoke-static {v0, p1, p2}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "id"

    invoke-static {v0, p1, p3}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p4}, Lua/tehnika/monitor/MainActivity;->y(Ljava/util/Map;)Lorg/json/JSONObject;

    move-result-object p1

    const-string p2, "values"

    invoke-static {v0, p2, p1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string p2, "done"

    invoke-static {v0, p2, p1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "onIndicatorPreview"

    invoke-virtual {p0, p1, v0}, Lua/tehnika/monitor/MainActivity;->s(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public final O(La/a;La/e;Ljava/util/LinkedHashMap;Ljava/lang/String;J)V
    .locals 5

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    if-eqz p4, :cond_0

    const-string v1, "groupId"

    invoke-static {v0, v1, p4}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p5, p6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    const-string p5, "cycle"

    invoke-static {v0, p5, p4}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_0
    invoke-static {p1}, Lua/tehnika/monitor/MainActivity;->n(La/a;)Lorg/json/JSONObject;

    move-result-object p4

    const-string p5, "connection"

    invoke-static {v0, p5, p4}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object p4, p2, La/e;->a:Ljava/lang/String;

    const-string p5, "profile"

    invoke-static {v0, p5, p4}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Lua/tehnika/monitor/MainActivity;->z(La/a;)[Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Lua/tehnika/monitor/MainActivity;->S([Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p4

    const-string p5, "slots"

    invoke-static {v0, p5, p4}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object p4, p0, Lua/tehnika/monitor/MainActivity;->Q:La/a;

    if-ne p4, p1, :cond_1

    iget-object p4, p0, Lua/tehnika/monitor/MainActivity;->R:La/e;

    if-eqz p4, :cond_1

    invoke-virtual {p4}, La/e;->a()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2}, La/e;->a()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p4, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_2

    :cond_1
    new-instance p4, Lorg/json/JSONArray;

    invoke-direct {p4}, Lorg/json/JSONArray;-><init>()V

    iget-object p5, p2, La/e;->d:Ljava/util/Map;

    invoke-interface {p5}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p5

    invoke-interface {p5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p5

    :goto_0
    invoke-interface {p5}, Ljava/util/Iterator;->hasNext()Z

    move-result p6

    if-nez p6, :cond_3

    const-string p5, "catalog"

    invoke-static {v0, p5, p4}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_2
    iput-object p1, p0, Lua/tehnika/monitor/MainActivity;->Q:La/a;

    iput-object p2, p0, Lua/tehnika/monitor/MainActivity;->R:La/e;

    invoke-static {p3}, Lua/tehnika/monitor/MainActivity;->y(Ljava/util/Map;)Lorg/json/JSONObject;

    move-result-object p1

    const-string p2, "values"

    invoke-static {v0, p2, p1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "onIndicators"

    invoke-virtual {p0, p1, v0}, Lua/tehnika/monitor/MainActivity;->s(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_3
    invoke-interface {p5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p6

    check-cast p6, La/g;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    iget-object v2, p6, La/g;->b:Ljava/lang/String;

    const-string v3, "id"

    invoke-static {v1, v3, v2}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "name"

    iget-object v3, p6, La/g;->c:Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "group"

    iget-object v3, p6, La/g;->d:Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "unit"

    iget-object v3, p6, La/g;->e:Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-boolean v2, p6, La/g;->i:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "selectable"

    invoke-static {v1, v3, v2}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-wide v2, p6, La/g;->h:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-string v3, "period"

    invoke-static {v1, v3, v2}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v2, p6, La/g;->a:Ljava/util/Map;

    const-string v3, "range"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    instance-of v4, v2, Ljava/util/Map;

    if-eqz v4, :cond_4

    new-instance v4, Lorg/json/JSONObject;

    check-cast v2, Ljava/util/Map;

    invoke-direct {v4, v2}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-static {v1, v3, v4}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_4
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    iget-object p6, p6, La/g;->f:Ljava/util/Set;

    invoke-interface {p6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p6

    :goto_1
    invoke-interface {p6}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_5

    const-string p6, "registers"

    invoke-static {v1, p6, v2}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p4, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto/16 :goto_0

    :cond_5
    invoke-interface {p6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    goto :goto_1
.end method

.method public final P(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->O:La/a;

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->o:La/b;

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->O:La/a;

    invoke-virtual {v1, v2}, La/b;->a(La/a;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, p1, p2, v0, v1}, Lua/tehnika/monitor/MainActivity;->Q(Ljava/lang/String;Ljava/lang/String;La/a;Ljava/lang/String;)V

    return-void
.end method

.method public final Q(Ljava/lang/String;Ljava/lang/String;La/a;Ljava/lang/String;)V
    .locals 2

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->k:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "retrying-transport"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0, p3}, Lua/tehnika/monitor/MainActivity;->B(La/a;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->x:La/h1;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->x:La/h1;

    iget-object v0, v0, La/h1;->c:Ljava/lang/String;

    const-string v1, "vpn"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    const-string p2, "\u041b\u043e\u0433\u0435\u0440 \u043d\u0435 \u0432\u0456\u0434\u043f\u043e\u0432\u0456\u0432. \u041f\u0435\u0440\u0435\u0432\u0456\u0440 IP, \u043f\u043e\u0440\u0442 \u0456 \u0434\u043e\u0441\u0442\u0443\u043f VPN \u0434\u043e \u043c\u0435\u0440\u0435\u0436\u0456 \u043b\u043e\u0433\u0435\u0440\u0430."

    :cond_2
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->K:La/I;

    invoke-virtual {v0, p1}, La/I;->k(Ljava/lang/String;)V

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "kind"

    invoke-static {v0, v1, p1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "message"

    invoke-static {v0, p1, p2}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "attempt"

    invoke-static {v0, p1, p4}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    if-nez p3, :cond_3

    const/4 p1, 0x0

    goto :goto_0

    :cond_3
    invoke-static {p3}, Lua/tehnika/monitor/MainActivity;->n(La/a;)Lorg/json/JSONObject;

    move-result-object p1

    :goto_0
    const-string p2, "connection"

    invoke-static {v0, p2, p1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "onConnectionStatus"

    invoke-virtual {p0, p1, v0}, Lua/tehnika/monitor/MainActivity;->s(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public final R()Z
    .locals 3

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    const-string v1, "simpleMode"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public final T(La/a;)V
    .locals 22

    move-object/from16 v1, p0

    move-object/from16 v5, p1

    iget-object v0, v1, Lua/tehnika/monitor/MainActivity;->f:La/F0;

    const/16 v2, 0x3c

    const/4 v3, 0x5

    const/4 v4, 0x0

    const/4 v8, 0x1

    if-eqz v0, :cond_9

    iget-object v5, v0, La/F0;->f:Lua/tehnika/monitor/MainActivity;

    iget-object v9, v0, La/F0;->b:[La/a;

    aget-object v10, v9, v4

    aget-object v9, v9, v8

    invoke-static {v10, v9}, Lua/tehnika/monitor/MainActivity;->w(La/a;La/a;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Lua/tehnika/monitor/MainActivity;->G(Ljava/lang/String;)I

    move-result v5

    iget-object v9, v0, La/F0;->d:La/K0;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v10

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-lt v5, v3, :cond_8

    if-gt v5, v2, :cond_8

    sget-object v12, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    int-to-long v13, v5

    invoke-virtual {v12, v13, v14}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v2

    move/from16 p1, v5

    iget-wide v4, v9, La/K0;->d:J

    cmp-long v16, v2, v4

    if-eqz v16, :cond_1

    iget-boolean v12, v9, La/K0;->c:Z

    if-eqz v12, :cond_0

    iget-wide v6, v9, La/K0;->b:J

    sub-long v6, v10, v6

    move-object/from16 v19, v9

    const-wide/16 v8, 0x0

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    div-long/2addr v6, v4

    const-wide/16 v4, 0x1

    add-long/2addr v6, v4

    move-object/from16 v4, v19

    iput-wide v6, v4, La/K0;->a:J

    const/4 v12, 0x0

    iput-boolean v12, v4, La/K0;->c:Z

    goto :goto_0

    :cond_0
    move-object v4, v9

    :goto_0
    iput-wide v2, v4, La/K0;->d:J

    goto :goto_1

    :cond_1
    move-object v4, v9

    :goto_1
    iget-boolean v2, v4, La/K0;->c:Z

    if-nez v2, :cond_2

    iget-wide v2, v4, La/K0;->a:J

    iget-wide v5, v4, La/K0;->d:J

    mul-long/2addr v2, v5

    sub-long/2addr v10, v2

    iput-wide v10, v4, La/K0;->b:J

    const/4 v2, 0x1

    iput-boolean v2, v4, La/K0;->c:Z

    :cond_2
    iget-wide v2, v4, La/K0;->b:J

    iget-object v4, v0, La/F0;->f:Lua/tehnika/monitor/MainActivity;

    iget-object v5, v0, La/F0;->b:[La/a;

    const/4 v12, 0x0

    aget-object v5, v5, v12

    invoke-virtual {v4, v5}, Lua/tehnika/monitor/MainActivity;->J(La/a;)V

    const/4 v4, 0x0

    :goto_2
    const/4 v5, 0x2

    if-lt v4, v5, :cond_3

    return-void

    :cond_3
    iget-object v5, v0, La/F0;->c:[La/O0;

    aget-object v6, v5, v4

    iget-object v5, v0, La/F0;->b:[La/a;

    aget-object v9, v5, v4

    monitor-enter v6

    move/from16 v7, p1

    const/4 v5, 0x5

    if-lt v7, v5, :cond_4

    const/16 v15, 0x3c

    if-gt v7, v15, :cond_4

    const/16 v16, 0x1

    goto :goto_3

    :cond_4
    const/16 v16, 0x0

    :goto_3
    if-eqz v16, :cond_7

    :try_start_0
    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v5, v13, v14}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v10

    iget-boolean v5, v6, La/O0;->l:Z

    if-eqz v5, :cond_5

    iget-object v5, v6, La/O0;->n:La/a;

    if-ne v5, v9, :cond_5

    iget-boolean v5, v6, La/O0;->w:Z

    if-eqz v5, :cond_5

    move-wide/from16 v20, v13

    iget-wide v12, v6, La/O0;->x:J

    cmp-long v5, v12, v2

    if-nez v5, :cond_6

    iget-wide v12, v6, La/O0;->a:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long v5, v12, v10

    if-nez v5, :cond_6

    monitor-exit v6

    move v5, v7

    goto :goto_4

    :catchall_0
    move-exception v0

    goto :goto_5

    :cond_5
    move-wide/from16 v20, v13

    :cond_6
    :try_start_1
    invoke-virtual {v6}, La/O0;->k()V

    iput-wide v10, v6, La/O0;->a:J

    const/4 v5, 0x1

    iput-boolean v5, v6, La/O0;->w:Z

    iput-wide v2, v6, La/O0;->x:J

    iput-boolean v5, v6, La/O0;->l:Z

    iput-boolean v5, v6, La/O0;->m:Z

    iput-object v9, v6, La/O0;->n:La/a;

    move v5, v7

    iget-wide v7, v6, La/O0;->k:J

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v10

    sub-long v10, v2, v10

    const-wide/16 v12, 0x0

    invoke-static {v12, v13, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v10

    invoke-virtual/range {v6 .. v11}, La/O0;->i(JLa/a;J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v6

    :goto_4
    add-int/lit8 v4, v4, 0x1

    move/from16 p1, v5

    move-wide/from16 v13, v20

    goto :goto_2

    :cond_7
    :try_start_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "interval"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_5
    monitor-exit v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    :cond_8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "interval"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_9
    iget-object v0, v1, Lua/tehnika/monitor/MainActivity;->e:La/O0;

    invoke-virtual/range {p0 .. p1}, Lua/tehnika/monitor/MainActivity;->z(La/a;)[Ljava/lang/String;

    move-result-object v2

    invoke-virtual/range {p0 .. p1}, Lua/tehnika/monitor/MainActivity;->W(La/a;)I

    move-result v3

    invoke-static {v2, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, La/I;

    invoke-direct {v3, v5, v2}, La/I;-><init>(La/a;[Ljava/lang/String;)V

    iput-object v3, v0, La/O0;->q:La/I;

    iget-object v2, v1, Lua/tehnika/monitor/MainActivity;->e:La/O0;

    if-nez v5, :cond_a

    const-string v0, "default"

    goto :goto_6

    :cond_a
    invoke-virtual {v5}, La/a;->b()Ljava/lang/String;

    move-result-object v0

    :goto_6
    invoke-virtual {v1, v0}, Lua/tehnika/monitor/MainActivity;->G(Ljava/lang/String;)I

    move-result v0

    monitor-enter v2

    const/4 v3, 0x5

    if-lt v0, v3, :cond_b

    const/16 v15, 0x3c

    if-gt v0, v15, :cond_b

    const/4 v3, 0x1

    goto :goto_7

    :cond_b
    const/4 v3, 0x0

    :goto_7
    if-eqz v3, :cond_e

    :try_start_3
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    int-to-long v6, v0

    invoke-virtual {v3, v6, v7}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v3

    iget-boolean v0, v2, La/O0;->l:Z

    if-eqz v0, :cond_d

    iget-boolean v0, v2, La/O0;->m:Z

    if-eqz v0, :cond_d

    iget-boolean v0, v2, La/O0;->w:Z

    if-nez v0, :cond_d

    iget-object v0, v2, La/O0;->n:La/a;

    if-ne v0, v5, :cond_d

    iget-wide v6, v2, La/O0;->a:J

    cmp-long v0, v3, v6

    if-eqz v0, :cond_c

    iput-wide v3, v2, La/O0;->a:J

    iget-wide v6, v2, La/O0;->b:J

    const-wide/16 v17, 0x0

    cmp-long v0, v6, v17

    if-eqz v0, :cond_c

    iget-object v0, v2, La/O0;->u:Ljava/util/concurrent/ScheduledFuture;

    if-eqz v0, :cond_c

    const/4 v12, 0x0

    invoke-interface {v0, v12}, Ljava/util/concurrent/Future;->cancel(Z)Z

    move-wide v6, v3

    iget-wide v3, v2, La/O0;->k:J

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v8

    iget-wide v10, v2, La/O0;->b:J

    sub-long/2addr v8, v10

    sub-long/2addr v6, v8

    const-wide/16 v8, 0x0

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    invoke-virtual/range {v2 .. v7}, La/O0;->i(JLa/a;J)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_8

    :catchall_1
    move-exception v0

    goto :goto_9

    :cond_c
    :goto_8
    monitor-exit v2

    return-void

    :cond_d
    move-wide v6, v3

    :try_start_4
    invoke-virtual {v2}, La/O0;->k()V

    iput-wide v6, v2, La/O0;->a:J

    const-wide/16 v8, 0x0

    iput-wide v8, v2, La/O0;->b:J

    const/4 v0, 0x1

    iput-boolean v0, v2, La/O0;->l:Z

    iput-boolean v0, v2, La/O0;->m:Z

    iput-object v5, v2, La/O0;->n:La/a;

    iget-wide v3, v2, La/O0;->k:J

    const-wide/16 v6, 0x0

    invoke-virtual/range {v2 .. v7}, La/O0;->i(JLa/a;J)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    monitor-exit v2

    return-void

    :cond_e
    :try_start_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v3, "interval"

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_9
    monitor-exit v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw v0
.end method

.method public final U(JLjava/lang/String;)V
    .locals 12

    move-wide v2, p1

    move-object v4, p3

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->p:La/a1;

    invoke-virtual {v0, p1, p2, p3}, La/a1;->d(JLjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->v:La/D;

    if-nez v0, :cond_9

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->z:La/g1;

    if-eqz v0, :cond_0

    goto/16 :goto_7

    :cond_0
    const/4 v8, 0x0

    :try_start_0
    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    move-wide v1, v2

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v3

    if-nez v3, :cond_1

    move-object v0, v8

    goto :goto_0

    :cond_1
    invoke-virtual {v0, v3}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v0

    :goto_0
    iget-boolean v5, p0, Lua/tehnika/monitor/MainActivity;->H:Z

    if-nez v5, :cond_3

    if-eqz v0, :cond_3

    const/4 v5, 0x4

    invoke-virtual {v0, v5}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v1, La/g1;

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->I:La/I;

    invoke-virtual {v0}, La/I;->j()Ljava/util/ArrayList;

    move-result-object v4

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    const-string v2, "vpnLan"

    const-string v5, ""

    invoke-interface {v0, v2, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget v6, p0, Lua/tehnika/monitor/MainActivity;->G:I

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, La/g1;-><init>(Lua/tehnika/monitor/MainActivity;Landroid/net/Network;Ljava/util/ArrayList;Ljava/lang/String;I)V

    iput-object v1, p0, Lua/tehnika/monitor/MainActivity;->z:La/g1;

    iget-object v0, v1, La/g1;->c:La/i1;

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->w:La/i1;

    invoke-virtual {p0, v1}, Lua/tehnika/monitor/MainActivity;->t(La/g1;)V

    iget-object v0, v1, La/g1;->e:La/D;

    if-eqz v0, :cond_2

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->u:Ljava/util/concurrent/ExecutorService;

    new-instance v4, La/v;

    invoke-direct {v4, p0, v0, v1}, La/v;-><init>(Lua/tehnika/monitor/MainActivity;La/D;La/g1;)V

    invoke-interface {v2, v4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_1

    :catch_0
    move-exception v0

    goto/16 :goto_5

    :cond_2
    :goto_1
    iget-object v0, v1, La/g1;->f:La/D;

    if-eqz v0, :cond_9

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->y:Ljava/util/concurrent/ExecutorService;

    new-instance v4, La/v;

    invoke-direct {v4, p0, v0, v1}, La/v;-><init>(Lua/tehnika/monitor/MainActivity;La/D;La/g1;)V

    invoke-interface {v2, v4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    :cond_3
    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->X()I

    move-result v0

    const/4 v6, 0x1

    if-ne v0, v6, :cond_4

    const-string v0, "error"

    const-string v1, "Wi-Fi \u0432\u0438\u043c\u043a\u043d\u0435\u043d\u043e"

    invoke-virtual {p0, v0, v1, v8, v8}, Lua/tehnika/monitor/MainActivity;->u(Ljava/lang/String;Ljava/lang/String;La/D;La/E;)V

    return-void

    :cond_4
    invoke-static {p0}, La/i1;->c(Landroid/content/Context;)La/i1;

    move-result-object v5

    iput-object v5, p0, Lua/tehnika/monitor/MainActivity;->w:La/i1;

    iget-object v7, v5, La/i1;->c:La/E;

    iget-object v9, p0, Lua/tehnika/monitor/MainActivity;->p:La/a1;

    iget-object v0, v5, La/i1;->e:Ljava/lang/String;

    iget v10, p0, Lua/tehnika/monitor/MainActivity;->G:I

    monitor-enter v9
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {v9, p1, p2, p3}, La/a1;->d(JLjava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_7

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_7

    if-lt v10, v6, :cond_7

    const v11, 0xffff

    if-le v10, v11, :cond_5

    goto :goto_3

    :cond_5
    invoke-virtual {v9}, La/a1;->c()V

    iput-object v0, v9, La/a1;->c:Ljava/lang/String;

    iput-object v7, v9, La/a1;->f:La/E;

    iput v10, v9, La/a1;->g:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    monitor-exit v9

    iget-object v9, v5, La/i1;->d:Ljava/util/ArrayList;

    new-instance v0, La/h;

    move-wide v2, v1

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, La/h;-><init>(Lua/tehnika/monitor/MainActivity;JLjava/lang/String;La/i1;)V

    move-object v2, v5

    iget-boolean v3, p0, Lua/tehnika/monitor/MainActivity;->H:Z

    if-eqz v3, :cond_6

    new-instance v3, La/D;

    sget-object v4, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    const/16 v5, 0x22c3

    invoke-direct {v3, v7, v5, v4, v0}, La/D;-><init>(La/E;ILjava/util/List;La/C;)V

    iput-boolean v6, v3, La/D;->v:Z

    goto :goto_2

    :cond_6
    new-instance v3, La/D;

    iget v4, p0, Lua/tehnika/monitor/MainActivity;->G:I

    invoke-direct {v3, v7, v4, v9, v0}, La/D;-><init>(La/E;ILjava/util/List;La/C;)V

    :goto_2
    iput-object v3, p0, Lua/tehnika/monitor/MainActivity;->v:La/D;

    const-string v0, "scanning"

    const-string v4, "\u041f\u0435\u0440\u0435\u0432\u0456\u0440\u044f\u044e IP-\u0430\u0434\u0440\u0435\u0441\u0438\u2026"

    invoke-virtual {p0, v0, v4, v3, v7}, Lua/tehnika/monitor/MainActivity;->u(Ljava/lang/String;Ljava/lang/String;La/D;La/E;)V

    iget-object v9, p0, Lua/tehnika/monitor/MainActivity;->u:Ljava/util/concurrent/ExecutorService;

    new-instance v0, La/W;

    move-object v1, p0

    move-wide v4, p1

    move-object v6, p3

    invoke-direct/range {v0 .. v7}, La/W;-><init>(Lua/tehnika/monitor/MainActivity;La/i1;La/D;JLjava/lang/String;La/E;)V

    invoke-interface {v9, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    :catchall_0
    move-exception v0

    goto :goto_4

    :cond_7
    :goto_3
    monitor-exit v9
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    :goto_4
    :try_start_3
    monitor-exit v9
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :goto_5
    const-string v2, "error"

    instance-of v3, v0, Ljava/io/IOException;

    if-eqz v3, :cond_8

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    :cond_8
    const-string v0, "\u041d\u0435 \u0432\u0434\u0430\u043b\u043e\u0441\u044f \u043f\u043e\u0447\u0430\u0442\u0438 \u043f\u043e\u0448\u0443\u043a. \u041f\u0435\u0440\u0435\u0432\u0456\u0440 \u0434\u043e\u0437\u0432\u0456\u043b \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u0457 \u043c\u0435\u0440\u0435\u0436\u0456"

    :goto_6
    invoke-virtual {p0, v2, v0, v8, v8}, Lua/tehnika/monitor/MainActivity;->u(Ljava/lang/String;Ljava/lang/String;La/D;La/E;)V

    :cond_9
    :goto_7
    return-void
.end method

.method public final V()V
    .locals 4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->fontScale:F

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "system"

    invoke-static {v0, v2, v1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    const-string v2, "fontPercent"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "custom"

    invoke-static {v0, v2, v1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "onAppFontSize"

    invoke-virtual {p0, v1, v0}, Lua/tehnika/monitor/MainActivity;->s(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "uk"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "en"

    :goto_0
    const-string v0, "onSystemLanguage"

    invoke-virtual {p0, v0, v1}, Lua/tehnika/monitor/MainActivity;->s(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v1, 0x20

    if-ne v0, v1, :cond_1

    const/4 v3, 0x1

    :cond_1
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "onSystemTheme"

    invoke-virtual {p0, v1, v0}, Lua/tehnika/monitor/MainActivity;->s(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public final W(La/a;)I
    .locals 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "tiles."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez p1, :cond_0

    const-string v1, "default"

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, La/a;->b()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {v1, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x3

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1

    :cond_1
    move-object v0, v3

    :goto_1
    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    const-string v4, "tiles.default"

    invoke-interface {v1, v4}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {v1, v4, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    :cond_2
    iget-boolean v1, p0, Lua/tehnika/monitor/MainActivity;->J:Z

    invoke-virtual {p0, p1}, Lua/tehnika/monitor/MainActivity;->z(La/a;)[Ljava/lang/String;

    move-result-object p1

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    :cond_3
    array-length v0, p1

    add-int/lit8 v0, v0, -0x1

    :goto_2
    if-ge v0, v2, :cond_4

    move v0, v2

    goto :goto_3

    :cond_4
    aget-object v4, p1, v0

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_8

    div-int/2addr v0, v2

    add-int/lit8 v0, v0, 0x1

    mul-int/2addr v0, v2

    :goto_3
    const/16 p1, 0x9

    if-ne v0, p1, :cond_5

    return v0

    :cond_5
    if-eqz v3, :cond_6

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    :cond_6
    if-eqz v1, :cond_7

    const/4 v2, 0x6

    :cond_7
    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1

    :cond_8
    add-int/lit8 v0, v0, -0x1

    goto :goto_2
.end method

.method public final X()I
    .locals 3

    const/4 v0, 0x4

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "wifi"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    if-nez v1, :cond_0

    return v0

    :cond_0
    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->getWifiState()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return v0
.end method

.method public final h()V
    .locals 3

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    const-string v1, "fontPercent"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->fontScale:F

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    :cond_0
    invoke-virtual {v1, v0}, Landroid/webkit/WebSettings;->setTextZoom(I)V

    return-void
.end method

.method public final i()V
    .locals 2

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->j:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->O:La/a;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->v()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->O:La/a;

    invoke-virtual {p0, v0}, Lua/tehnika/monitor/MainActivity;->T(La/a;)V

    return-void

    :cond_1
    const-string v0, "permission"

    const-string v1, "\u041f\u043e\u0442\u0440\u0456\u0431\u0435\u043d \u0434\u043e\u0441\u0442\u0443\u043f \u0434\u043e \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u0457 \u043c\u0435\u0440\u0435\u0436\u0456"

    invoke-virtual {p0, v0, v1}, Lua/tehnika/monitor/MainActivity;->P(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->C()V

    :cond_2
    :goto_0
    return-void
.end method

.method public final j()V
    .locals 4

    iget-wide v0, p0, Lua/tehnika/monitor/MainActivity;->t:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lua/tehnika/monitor/MainActivity;->t:J

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->s:La/Z0;

    const/4 v1, 0x0

    iput-object v1, p0, Lua/tehnika/monitor/MainActivity;->s:La/Z0;

    if-eqz v0, :cond_0

    const/16 v1, 0x25

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->K:La/I;

    invoke-virtual {v2, v1}, La/I;->f(I)V

    invoke-virtual {v0}, La/Z0;->close()V

    :cond_0
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->q:La/Y0;

    const/4 v1, 0x0

    iput-boolean v1, v0, La/Y0;->d:Z

    iput v1, v0, La/Y0;->b:I

    return-void
.end method

.method public final k(Z)V
    .locals 5

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->j()V

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->l()V

    :cond_0
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->p:La/a1;

    monitor-enter v0

    :try_start_0
    iget-wide v1, v0, La/a1;->a:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, v0, La/a1;->a:J

    const/4 v1, 0x0

    iput-boolean v1, v0, La/a1;->d:Z

    const-string v2, ""

    iput-object v2, v0, La/a1;->b:Ljava/lang/String;

    invoke-virtual {v0}, La/a1;->c()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    iput-boolean v1, p0, Lua/tehnika/monitor/MainActivity;->l:Z

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->v:La/D;

    const/4 v2, 0x0

    iput-object v2, p0, Lua/tehnika/monitor/MainActivity;->v:La/D;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, La/D;->b()V

    :cond_1
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->z:La/g1;

    if-eqz v0, :cond_4

    iget-object v3, v0, La/g1;->e:La/D;

    if-eqz v3, :cond_2

    invoke-virtual {v3}, La/D;->b()V

    :cond_2
    iget-object v0, v0, La/g1;->f:La/D;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, La/D;->b()V

    :cond_3
    iput-object v2, p0, Lua/tehnika/monitor/MainActivity;->z:La/g1;

    :cond_4
    iput-object v2, p0, Lua/tehnika/monitor/MainActivity;->w:La/i1;

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->g:La/P0;

    iput-object v2, v0, La/P0;->c:Ljava/lang/Object;

    new-array v3, v1, [Ljava/lang/String;

    iput-object v3, v0, La/P0;->d:Ljava/lang/Object;

    if-eqz p1, :cond_8

    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->I:La/I;

    iget-object p1, p1, La/I;->b:Ljava/lang/Object;

    check-cast p1, La/a;

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->o:La/b;

    invoke-virtual {v0}, La/b;->c()V

    iput-object v2, p0, Lua/tehnika/monitor/MainActivity;->x:La/h1;

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->O:La/a;

    if-ne v0, p1, :cond_5

    if-nez p1, :cond_6

    :cond_5
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->e:La/O0;

    invoke-virtual {v0}, La/O0;->k()V

    :cond_6
    iput-object p1, p0, Lua/tehnika/monitor/MainActivity;->O:La/a;

    iput-object p1, p0, Lua/tehnika/monitor/MainActivity;->P:La/a;

    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->O:La/a;

    if-eqz p1, :cond_7

    const/4 v1, 0x1

    :cond_7
    iput-boolean v1, p0, Lua/tehnika/monitor/MainActivity;->j:Z

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->i()V

    :cond_8
    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final l()V
    .locals 5

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->f:La/F0;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    iput-object v1, p0, Lua/tehnika/monitor/MainActivity;->f:La/F0;

    iget-object v0, v0, La/F0;->c:[La/O0;

    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-lt v3, v2, :cond_1

    iput-object v1, p0, Lua/tehnika/monitor/MainActivity;->Q:La/a;

    iput-object v1, p0, Lua/tehnika/monitor/MainActivity;->R:La/e;

    return-void

    :cond_1
    aget-object v4, v0, v3

    invoke-virtual {v4}, La/O0;->close()V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method public final m()V
    .locals 2

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->S:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->N:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->X()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->S:Z

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v1, "onWifiEnabled"

    invoke-virtual {p0, v1, v0}, Lua/tehnika/monitor/MainActivity;->s(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final o()Z
    .locals 2

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->x:La/h1;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->v()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0, p0}, La/h1;->a(Lua/tehnika/monitor/MainActivity;)Z

    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_1

    :goto_0
    const/4 v0, 0x1

    return v0

    :catch_0
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public onBackPressed()V
    .locals 3

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    :cond_0
    new-instance v1, La/S;

    invoke-direct {v1, p0}, La/S;-><init>(Lua/tehnika/monitor/MainActivity;)V

    const-string v2, "window.handleBack ? window.handleBack() : false"

    invoke-virtual {v0, v2, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->h()V

    :cond_0
    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->V()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 10

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const-string p1, "monitor"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt p1, v1, :cond_0

    invoke-static {p0}, La/M;->d(Lua/tehnika/monitor/MainActivity;)V

    :cond_0
    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->K:La/I;

    const/4 v2, 0x1

    invoke-virtual {p1, v2}, La/I;->f(I)V

    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    const-string v3, "dashboard020.newInstall"

    if-eqz p1, :cond_1

    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v4, "install022.english"

    invoke-interface {p1, v4, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_1
    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    goto :goto_0

    :cond_2
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    :goto_0
    iput-boolean p1, p0, Lua/tehnika/monitor/MainActivity;->J:Z

    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {p1, v3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_3

    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-boolean v4, p0, Lua/tehnika/monitor/MainActivity;->J:Z

    invoke-interface {p1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_3
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    iget-object v4, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    const-string v5, "connection"

    const-string v6, ""

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Lua/tehnika/monitor/MainActivity;->E(Lorg/json/JSONObject;)La/a;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const/4 v3, 0x0

    :goto_1
    :try_start_1
    new-instance v4, Lorg/json/JSONArray;

    iget-object v5, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    const-string v6, "connections"

    const-string v7, "[]"

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    move v5, v0

    :goto_2
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-lt v5, v6, :cond_4

    goto :goto_3

    :cond_4
    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    if-eqz v6, :cond_5

    :try_start_2
    invoke-static {v6}, Lua/tehnika/monitor/MainActivity;->E(Lorg/json/JSONObject;)La/a;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    :cond_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :catch_2
    :goto_3
    new-instance v4, La/I;

    invoke-direct {v4, p1, v3}, La/I;-><init>(Ljava/util/ArrayList;La/a;)V

    iput-object v4, p0, Lua/tehnika/monitor/MainActivity;->I:La/I;

    invoke-virtual {v4}, La/I;->j()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->R()Z

    move-result p1

    if-eqz p1, :cond_6

    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v3, "simpleScope"

    invoke-interface {p1, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v3, "simpleMode"

    invoke-interface {p1, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_6
    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->I:La/I;

    iget-object p1, p1, La/I;->b:Ljava/lang/Object;

    check-cast p1, La/a;

    iput-object p1, p0, Lua/tehnika/monitor/MainActivity;->O:La/a;

    iput-object p1, p0, Lua/tehnika/monitor/MainActivity;->P:La/a;

    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->O:La/a;

    if-eqz p1, :cond_7

    move p1, v2

    goto :goto_4

    :cond_7
    move p1, v0

    :goto_4
    iput-boolean p1, p0, Lua/tehnika/monitor/MainActivity;->j:Z

    if-eqz p1, :cond_8

    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->K:La/I;

    const/4 v3, 0x6

    invoke-virtual {p1, v3}, La/I;->f(I)V

    :cond_8
    new-instance p1, La/O0;

    new-instance v3, La/h0;

    invoke-direct {v3, p0}, La/h0;-><init>(Ljava/lang/Object;)V

    new-instance v4, La/h0;

    invoke-direct {v4, p0}, La/h0;-><init>(Ljava/lang/Object;)V

    invoke-direct {p1, v3, v4}, La/O0;-><init>(La/L0;La/J0;)V

    iput-object p1, p0, Lua/tehnika/monitor/MainActivity;->e:La/O0;

    new-instance p1, La/P0;

    new-instance v3, La/h0;

    invoke-direct {v3, p0}, La/h0;-><init>(Ljava/lang/Object;)V

    invoke-direct {p1, v3}, La/P0;-><init>(La/h0;)V

    iput-object p1, p0, Lua/tehnika/monitor/MainActivity;->g:La/P0;

    const-string p1, "connectivity"

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    new-instance v3, La/i0;

    invoke-direct {v3, p0}, La/i0;-><init>(Lua/tehnika/monitor/MainActivity;)V

    iput-object v3, p0, Lua/tehnika/monitor/MainActivity;->A:La/i0;

    new-instance v3, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v3}, Landroid/net/NetworkRequest$Builder;-><init>()V

    const/16 v4, 0xe

    invoke-virtual {v3, v4}, Landroid/net/NetworkRequest$Builder;->removeCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v3

    const/16 v4, 0xf

    invoke-virtual {v3, v4}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v3

    iget-object v4, p0, Lua/tehnika/monitor/MainActivity;->A:La/i0;

    iget-object v5, p0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    invoke-virtual {p1, v3, v4, v5}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V

    new-instance v3, La/j0;

    invoke-direct {v3, p0}, La/j0;-><init>(Lua/tehnika/monitor/MainActivity;)V

    iput-object v3, p0, Lua/tehnika/monitor/MainActivity;->B:La/j0;

    invoke-static {p1}, Lua/tehnika/monitor/MainActivity;->g(Landroid/net/ConnectivityManager;)Z

    move-result v3

    iput-boolean v3, p0, Lua/tehnika/monitor/MainActivity;->D:Z

    iget-object v4, p0, Lua/tehnika/monitor/MainActivity;->K:La/I;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v3, :cond_9

    const/16 v3, 0x10

    goto :goto_5

    :cond_9
    const/16 v3, 0x11

    :goto_5
    invoke-virtual {v4, v3}, La/I;->f(I)V

    iget-object v3, p0, Lua/tehnika/monitor/MainActivity;->B:La/j0;

    iget-object v4, p0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    invoke-virtual {p1, v3, v4}, Landroid/net/ConnectivityManager;->registerDefaultNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V

    new-instance p1, Landroid/webkit/WebView;

    invoke-direct {p1, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    invoke-virtual {p1, v0}, Landroid/view/View;->setDefaultFocusHighlightEnabled(Z)V

    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iget-object v3, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v3, -0x1000000

    invoke-virtual {p1, v3}, Landroid/view/View;->setBackgroundColor(I)V

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    if-ge v4, v1, :cond_a

    new-instance v6, Landroid/view/View;

    invoke-direct {v6, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v6, p0, Lua/tehnika/monitor/MainActivity;->M:Landroid/view/View;

    const/16 v7, 0x1f

    const/16 v8, 0x1a

    const/16 v9, 0x22

    invoke-static {v8, v9, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v6, p0, Lua/tehnika/monitor/MainActivity;->M:Landroid/view/View;

    const/16 v7, 0x8

    invoke-virtual {v6, v7}, Landroid/view/View;->setVisibility(I)V

    iget-object v6, p0, Lua/tehnika/monitor/MainActivity;->M:Landroid/view/View;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v6, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_a
    invoke-virtual {p0, p1}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    iget-object v5, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    invoke-virtual {v5}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    invoke-virtual {v5, v2}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    invoke-virtual {v5, v0}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    invoke-virtual {v5, v0}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    invoke-virtual {v5, v0}, Landroid/webkit/WebSettings;->setSupportMultipleWindows(Z)V

    invoke-virtual {v5, v2}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    invoke-virtual {v5, v2}, Landroid/webkit/WebSettings;->setMixedContentMode(I)V

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->h()V

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    invoke-virtual {v2, v3}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    new-instance v3, La/y0;

    invoke-direct {v3, p0}, La/y0;-><init>(Lua/tehnika/monitor/MainActivity;)V

    const-string v5, "Native"

    invoke-virtual {v2, v3, v5}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    new-instance v3, La/k0;

    invoke-direct {v3, p0}, La/k0;-><init>(Lua/tehnika/monitor/MainActivity;)V

    invoke-virtual {v2, v3}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    const/16 v3, 0x1e

    if-lt v4, v3, :cond_b

    invoke-static {v2}, La/N;->e(Landroid/view/Window;)V

    goto :goto_6

    :cond_b
    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v3

    const/16 v5, 0x700

    invoke-virtual {v3, v5}, Landroid/view/View;->setSystemUiVisibility(I)V

    :goto_6
    invoke-virtual {v2, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    invoke-virtual {v2, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    const/16 v0, 0x1c

    if-lt v4, v0, :cond_c

    invoke-static {v2}, La/P;->b(Landroid/view/Window;)V

    :cond_c
    const/16 v0, 0x1d

    if-lt v4, v0, :cond_d

    invoke-static {v2}, La/O;->b(Landroid/view/Window;)V

    invoke-static {v2}, La/O;->d(Landroid/view/Window;)V

    :cond_d
    new-instance v0, La/T;

    invoke-direct {v0, p0}, La/T;-><init>(Lua/tehnika/monitor/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    invoke-virtual {p1}, Landroid/view/View;->requestApplyInsets()V

    if-lt v4, v1, :cond_e

    invoke-static {p0}, La/M;->b(Lua/tehnika/monitor/MainActivity;)Landroid/window/OnBackInvokedDispatcher;

    move-result-object p1

    new-instance v0, La/Q;

    invoke-direct {v0, p0}, La/Q;-><init>(Lua/tehnika/monitor/MainActivity;)V

    invoke-static {p1, v0}, La/M;->c(Landroid/window/OnBackInvokedDispatcher;La/Q;)V

    :cond_e
    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    const-string v0, "https://appassets.androidplatform.net/assets/index.html"

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method public onDestroy()V
    .locals 6

    const/4 v0, 0x0

    iput-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->i:Z

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->l()V

    invoke-virtual {p0, v0}, Lua/tehnika/monitor/MainActivity;->k(Z)V

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->u:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->r:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->y:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    const-string v1, "connectivity"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager;

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->A:La/i0;

    iget-object v3, p0, Lua/tehnika/monitor/MainActivity;->B:La/j0;

    const/4 v4, 0x2

    new-array v5, v4, [Landroid/net/ConnectivityManager$NetworkCallback;

    aput-object v2, v5, v0

    const/4 v2, 0x1

    aput-object v3, v5, v2

    :goto_0
    if-lt v0, v4, :cond_2

    const/4 v0, 0x0

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->B:La/j0;

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->A:La/i0;

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->e:La/O0;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, La/O0;->close()V

    :cond_0
    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    if-eqz v1, :cond_1

    const-string v2, "Native"

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->removeJavascriptInterface(Ljava/lang/String;)V

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->destroy()V

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    :cond_1
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void

    :cond_2
    aget-object v3, v5, v0

    if-eqz v3, :cond_3

    :try_start_0
    invoke-virtual {v1, v3}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_3
    add-int/2addr v0, v2

    goto :goto_0
.end method

.method public onPause()V
    .locals 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->N:Z

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->M:Landroid/view/View;

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->M:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->L:Landroid/app/AlertDialog;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_1
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 6

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/16 p2, 0x29

    if-ne p1, p2, :cond_6

    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->g:La/P0;

    const/4 p2, 0x0

    iput-boolean p2, p1, La/P0;->a:Z

    iget-object p3, p1, La/P0;->c:Ljava/lang/Object;

    check-cast p3, Ljava/lang/Runnable;

    const/4 v0, 0x0

    iput-object v0, p1, La/P0;->c:Ljava/lang/Object;

    if-nez p3, :cond_0

    goto :goto_2

    :cond_0
    iget-object v1, p1, La/P0;->d:Ljava/lang/Object;

    check-cast v1, [Ljava/lang/String;

    array-length v2, v1

    move v3, p2

    :goto_0
    if-lt v3, v2, :cond_1

    iget-object p2, p1, La/P0;->d:Ljava/lang/Object;

    check-cast p2, [Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, La/P0;->e([Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    :cond_1
    aget-object v4, v1, v3

    iget-object v5, p1, La/P0;->e:Ljava/lang/Object;

    check-cast v5, [Ljava/lang/String;

    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    iget-object v5, p1, La/P0;->b:Ljava/lang/Object;

    check-cast v5, La/h0;

    iget-object v5, v5, La/h0;->a:Ljava/lang/Object;

    check-cast v5, Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v5, v4}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v4

    if-nez v4, :cond_2

    goto :goto_1

    :cond_2
    iget-object p1, v5, Lua/tehnika/monitor/MainActivity;->f:La/F0;

    if-eqz p1, :cond_3

    invoke-static {v5}, Lua/tehnika/monitor/MainActivity;->d(Lua/tehnika/monitor/MainActivity;)V

    return-void

    :cond_3
    iget-boolean p1, v5, Lua/tehnika/monitor/MainActivity;->l:Z

    const-string p3, "permission-denied"

    if-eqz p1, :cond_4

    invoke-virtual {v5, p2}, Lua/tehnika/monitor/MainActivity;->k(Z)V

    const-string p1, "Android \u043d\u0435 \u043d\u0430\u0434\u0430\u0432 \u0434\u043e\u0441\u0442\u0443\u043f \u0434\u043e \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u0457 \u043c\u0435\u0440\u0435\u0436\u0456"

    invoke-virtual {v5, p3, p1, v0, v0}, Lua/tehnika/monitor/MainActivity;->u(Ljava/lang/String;Ljava/lang/String;La/D;La/E;)V

    return-void

    :cond_4
    iput-boolean p2, v5, Lua/tehnika/monitor/MainActivity;->j:Z

    const-string p1, "Android \u043d\u0435 \u043d\u0430\u0434\u0430\u0432 \u0434\u043e\u0441\u0442\u0443\u043f \u0434\u043e \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u0457 \u043c\u0435\u0440\u0435\u0436\u0456. \u041f\u043e\u0432\u0442\u043e\u0440\u0438 \u043f\u0456\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u043d\u044f"

    invoke-virtual {v5, p3, p1}, Lua/tehnika/monitor/MainActivity;->P(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_5
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_6
    :goto_2
    return-void
.end method

.method public onResume()V
    .locals 2

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->h:Z

    iput-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->N:Z

    const/4 v0, 0x2

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->K:La/I;

    invoke-virtual {v1, v0}, La/I;->f(I)V

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->M:Landroid/view/View;

    if-eqz v0, :cond_0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/webkit/WebView;->onResume()V

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->resumeTimers()V

    :cond_1
    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->V()V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "onAppResumed"

    invoke-virtual {p0, v1, v0}, Lua/tehnika/monitor/MainActivity;->s(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->m()V

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->g:La/P0;

    iget-boolean v0, v0, La/P0;->a:Z

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->i()V

    :cond_2
    return-void
.end method

.method public onStop()V
    .locals 4

    const/4 v0, 0x3

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->K:La/I;

    invoke-virtual {v1, v0}, La/I;->f(I)V

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->f:La/F0;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, La/F0;->b()V

    :cond_0
    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->l:Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {p0, v2}, Lua/tehnika/monitor/MainActivity;->k(Z)V

    const-string v0, "paused"

    const-string v3, "\u041f\u043e\u0448\u0443\u043a \u043f\u0440\u0438\u0437\u0443\u043f\u0438\u043d\u0435\u043d\u043e. \u041d\u0430\u0442\u0438\u0441\u043d\u0438 \u00ab\u041f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u0438 \u043f\u043e\u0448\u0443\u043a\u00bb"

    invoke-virtual {p0, v0, v3, v1, v1}, Lua/tehnika/monitor/MainActivity;->u(Ljava/lang/String;Ljava/lang/String;La/D;La/E;)V

    :cond_1
    iput-boolean v2, p0, Lua/tehnika/monitor/MainActivity;->h:Z

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->j()V

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->e:La/O0;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, La/O0;->k()V

    :cond_2
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->g:La/P0;

    if-eqz v0, :cond_3

    iput-object v1, v0, La/P0;->c:Ljava/lang/Object;

    new-array v1, v2, [Ljava/lang/String;

    iput-object v1, v0, La/P0;->d:Ljava/lang/Object;

    :cond_3
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v1, "onAppPaused"

    invoke-virtual {p0, v1, v0}, Lua/tehnika/monitor/MainActivity;->s(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/webkit/WebView;->onPause()V

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->pauseTimers()V

    :cond_4
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    return-void
.end method

.method public final p(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 7

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v0, :cond_6

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v0, :cond_6

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->R()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    :cond_0
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->K:La/I;

    if-eqz p3, :cond_1

    const/16 v1, 0x1a

    goto :goto_0

    :cond_1
    const/16 v1, 0x19

    :goto_0
    invoke-virtual {v0, v1}, La/I;->f(I)V

    if-eqz p2, :cond_6

    const-string v0, "[0-9]{1,15}"

    invoke-virtual {p2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    goto/16 :goto_1

    :cond_2
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, 0x1

    if-lt p1, v2, :cond_5

    const v3, 0xffff

    if-gt p1, v3, :cond_5

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->l()V

    invoke-virtual {p0, v0}, Lua/tehnika/monitor/MainActivity;->k(Z)V

    iget-object v3, p0, Lua/tehnika/monitor/MainActivity;->o:La/b;

    invoke-virtual {v3}, La/b;->c()V

    iput-object v1, p0, Lua/tehnika/monitor/MainActivity;->x:La/h1;

    iget-object v3, p0, Lua/tehnika/monitor/MainActivity;->I:La/I;

    iget-object v3, v3, La/I;->b:Ljava/lang/Object;

    check-cast v3, La/a;

    iput-object v3, p0, Lua/tehnika/monitor/MainActivity;->O:La/a;

    iput-object v3, p0, Lua/tehnika/monitor/MainActivity;->P:La/a;

    iget-object v3, p0, Lua/tehnika/monitor/MainActivity;->O:La/a;

    if-eqz v3, :cond_3

    move v0, v2

    :cond_3
    iput-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->j:Z

    iput-boolean v2, p0, Lua/tehnika/monitor/MainActivity;->l:Z

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->e:La/O0;

    invoke-virtual {v0}, La/O0;->k()V

    iput-object p2, p0, Lua/tehnika/monitor/MainActivity;->m:Ljava/lang/String;

    iput p1, p0, Lua/tehnika/monitor/MainActivity;->G:I

    iput-boolean p3, p0, Lua/tehnika/monitor/MainActivity;->H:Z

    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->p:La/a1;

    monitor-enter p1

    :try_start_1
    iget-wide v3, p1, La/a1;->a:J

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    iput-wide v3, p1, La/a1;->a:J

    iput-object p2, p1, La/a1;->b:Ljava/lang/String;

    iput-boolean v2, p1, La/a1;->d:Z

    invoke-virtual {p1}, La/a1;->c()V

    iget-wide v2, p1, La/a1;->a:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p1

    iput-wide v2, p0, Lua/tehnika/monitor/MainActivity;->F:J

    const-string p1, "scanning"

    const-string p3, "\u0412\u0438\u0437\u043d\u0430\u0447\u0430\u044e \u043f\u0456\u0434\u043c\u0435\u0440\u0435\u0436\u0443\u2026"

    invoke-virtual {p0, p1, p3, v1, v1}, Lua/tehnika/monitor/MainActivity;->u(Ljava/lang/String;Ljava/lang/String;La/D;La/E;)V

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->v()Z

    move-result p1

    if-eqz p1, :cond_4

    iget-wide v0, p0, Lua/tehnika/monitor/MainActivity;->F:J

    invoke-virtual {p0, v0, v1, p2}, Lua/tehnika/monitor/MainActivity;->U(JLjava/lang/String;)V

    return-void

    :cond_4
    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->C()V

    return-void

    :catchall_0
    move-exception p2

    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p2

    :cond_5
    :try_start_3
    new-instance p1, Ljava/lang/NumberFormatException;

    invoke-direct {p1}, Ljava/lang/NumberFormatException;-><init>()V

    throw p1
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    :catch_0
    invoke-virtual {p0, v0}, Lua/tehnika/monitor/MainActivity;->k(Z)V

    iput-object p2, p0, Lua/tehnika/monitor/MainActivity;->m:Ljava/lang/String;

    iput-boolean p3, p0, Lua/tehnika/monitor/MainActivity;->H:Z

    const-string p1, "error"

    const-string p2, "\u041f\u043e\u0440\u0442 \u043c\u0430\u0454 \u0431\u0443\u0442\u0438 \u0432\u0456\u0434 1 \u0434\u043e 65535"

    invoke-virtual {p0, p1, p2, v1, v1}, Lua/tehnika/monitor/MainActivity;->u(Ljava/lang/String;Ljava/lang/String;La/D;La/E;)V

    :cond_6
    :goto_1
    return-void
.end method

.method public final q(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->r()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "action"

    invoke-static {v0, v1, p1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "error"

    invoke-static {v0, p1, p2}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "onDisplayPreferences"

    invoke-virtual {p0, p1, v0}, Lua/tehnika/monitor/MainActivity;->s(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public final r()Lorg/json/JSONObject;
    .locals 9

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    iget-object v3, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x6

    if-nez v4, :cond_5

    iget-object v3, p0, Lua/tehnika/monitor/MainActivity;->I:La/I;

    invoke-virtual {v3}, La/I;->j()Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v3, 0x0

    :goto_1
    const-string v7, "default"

    if-lt v3, v6, :cond_3

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2

    iget-boolean v3, p0, Lua/tehnika/monitor/MainActivity;->J:Z

    if-eqz v3, :cond_1

    goto :goto_2

    :cond_1
    const/4 v5, 0x3

    :goto_2
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v7, v3}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_2
    const-string v3, "poll"

    invoke-static {v0, v3, v1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "counts"

    invoke-static {v0, v1, v2}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->R()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "simple"

    invoke-static {v0, v2, v1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0

    :cond_3
    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v3, v3, 0x1

    check-cast v8, La/a;

    if-nez v8, :cond_4

    goto :goto_3

    :cond_4
    invoke-virtual {v8}, La/a;->b()Ljava/lang/String;

    move-result-object v7

    :goto_3
    invoke-virtual {p0, v8}, Lua/tehnika/monitor/MainActivity;->W(La/a;)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v2, v7, v8}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_1

    :cond_5
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    const-string v7, "poll."

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_6

    const/4 v7, 0x5

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v1, v7, v8}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_6
    const-string v7, "tiles."

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-virtual {v6, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v2, v5, v4}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    goto/16 :goto_0
.end method

.method public final s(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 3

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_3

    :cond_0
    instance-of v0, p2, Lorg/json/JSONObject;

    if-nez v0, :cond_5

    instance-of v0, p2, Lorg/json/JSONArray;

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    instance-of v0, p2, Ljava/lang/Boolean;

    if-nez v0, :cond_4

    instance-of v0, p2, Ljava/lang/Number;

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    if-nez p2, :cond_3

    const-string p2, "null"

    goto :goto_2

    :cond_3
    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_2

    :cond_4
    :goto_0
    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    goto :goto_2

    :cond_5
    :goto_1
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_2
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "window."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " && window."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "("

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u2028"

    const-string v2, "\\u2028"

    invoke-virtual {p2, p1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "\u2029"

    const-string v2, "\\u2029"

    invoke-virtual {p1, p2, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {v0, p1, p2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_6
    :goto_3
    return-void
.end method

.method public final t(La/g1;)V
    .locals 8

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "requestId"

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->m:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "transport"

    const-string v2, "v5"

    invoke-static {v0, v1, v2}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-boolean v1, p1, La/g1;->h:Z

    if-eqz v1, :cond_0

    const-string v1, "done"

    goto :goto_0

    :cond_0
    const-string v1, "scanning"

    :goto_0
    const-string v2, "phase"

    invoke-static {v0, v2, v1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v1, p1, La/g1;->c:La/i1;

    iget-object v2, p1, La/g1;->f:La/D;

    if-nez v1, :cond_1

    const-string v1, "VPN"

    goto :goto_1

    :cond_1
    if-nez v2, :cond_2

    const-string v1, "Wi-Fi"

    goto :goto_1

    :cond_2
    const-string v1, "Wi-Fi + VPN"

    :goto_1
    const-string v3, "network"

    invoke-static {v0, v3, v1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const/4 v1, 0x0

    iget-object v3, p1, La/g1;->e:La/D;

    if-nez v3, :cond_3

    move v4, v1

    goto :goto_2

    :cond_3
    iget-object v4, v3, La/D;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v4

    :goto_2
    if-nez v2, :cond_4

    move v5, v1

    goto :goto_3

    :cond_4
    iget-object v5, v2, La/D;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v5

    :goto_3
    add-int/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "checked"

    invoke-static {v0, v5, v4}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    if-nez v3, :cond_5

    move v3, v1

    goto :goto_4

    :cond_5
    iget-object v3, v3, La/D;->b:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    :goto_4
    if-nez v2, :cond_6

    move v4, v1

    goto :goto_5

    :cond_6
    iget-object v4, v2, La/D;->b:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    :goto_5
    add-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "total"

    invoke-static {v0, v4, v3}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v4, "vpn"

    invoke-static {v0, v4, v3}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v3, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    const-string v4, "vpnLan"

    const-string v5, ""

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "subnet"

    invoke-static {v0, v4, v3}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-boolean v3, p1, La/g1;->h:Z

    iget-object v4, p1, La/g1;->d:La/P0;

    if-nez v3, :cond_7

    const-string v2, "\u0428\u0443\u043a\u0430\u044e \u043b\u043e\u0433\u0435\u0440\u0438\u2026"

    goto :goto_7

    :cond_7
    if-nez v2, :cond_8

    const-string v2, "VPN \u043d\u0435 \u043d\u0430\u0434\u0430\u0432 \u043e\u043a\u0440\u0435\u043c\u043e\u0457 \u043f\u0456\u0434\u043c\u0435\u0440\u0435\u0436\u0456."

    goto :goto_7

    :cond_8
    iget-boolean v2, p1, La/g1;->i:Z

    if-nez v2, :cond_a

    iget-boolean v2, v4, La/P0;->a:Z

    if-eqz v2, :cond_9

    goto :goto_6

    :cond_9
    const-string v2, "\u041f\u043e\u0448\u0443\u043a \u0437\u0430\u0432\u0435\u0440\u0448\u0435\u043d\u043e"

    goto :goto_7

    :cond_a
    :goto_6
    const-string v2, "\u041f\u0435\u0440\u0435\u0432\u0456\u0440\u0435\u043d\u043e \u0447\u0430\u0441\u0442\u0438\u043d\u0443 \u0430\u0434\u0440\u0435\u0441."

    :goto_7
    const-string v3, "text"

    invoke-static {v0, v3, v2}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {p1}, La/g1;->b()Ljava/util/ArrayList;

    move-result-object v3

    iget-boolean v5, p1, La/g1;->h:Z

    if-eqz v5, :cond_f

    iget-boolean p1, p1, La/g1;->i:Z

    if-nez p1, :cond_b

    iget-boolean p1, v4, La/P0;->a:Z

    if-nez p1, :cond_b

    move p1, v1

    goto :goto_8

    :cond_b
    const/4 p1, 0x1

    :goto_8
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    iget-object v5, p0, Lua/tehnika/monitor/MainActivity;->K:La/I;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p1, :cond_d

    if-nez v4, :cond_c

    const/16 p1, 0x20

    goto :goto_9

    :cond_c
    const/16 p1, 0x1f

    goto :goto_9

    :cond_d
    if-nez v4, :cond_e

    const/16 p1, 0x1e

    goto :goto_9

    :cond_e
    const/16 p1, 0x1d

    :goto_9
    invoke-virtual {v5, p1}, La/I;->f(I)V

    :cond_f
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result p1

    :goto_a
    if-lt v1, p1, :cond_10

    const-string p1, "items"

    invoke-static {v0, p1, v2}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "onLanScan"

    invoke-virtual {p0, p1, v0}, Lua/tehnika/monitor/MainActivity;->s(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_10
    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v1, v1, 0x1

    check-cast v4, La/f1;

    iget-object v5, v4, La/f1;->b:La/A;

    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    const-string v7, "route"

    iget-object v4, v4, La/f1;->a:Ljava/lang/String;

    invoke-static {v6, v7, v4}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v4, v5, La/A;->a:Ljava/lang/String;

    const-string v7, "host"

    invoke-static {v6, v7, v4}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v4, "source"

    iget-object v7, v5, La/A;->e:Ljava/lang/String;

    invoke-static {v6, v4, v7}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v4, "serial"

    iget-object v7, v5, La/A;->b:Ljava/lang/String;

    invoke-static {v6, v4, v7}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v4, "kind"

    iget-object v7, v5, La/A;->c:Ljava/lang/String;

    invoke-static {v6, v4, v7}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v4, "name"

    iget-object v7, v5, La/A;->d:Ljava/lang/String;

    invoke-static {v6, v4, v7}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v5}, La/A;->a()Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    const-string v5, "early"

    invoke-static {v6, v5, v4}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_a
.end method

.method public final u(Ljava/lang/String;Ljava/lang/String;La/D;La/E;)V
    .locals 6

    const-string v0, "error"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->X()I

    move-result v1

    if-ne v1, v3, :cond_1

    iget-boolean v1, p0, Lua/tehnika/monitor/MainActivity;->H:Z

    if-nez v1, :cond_0

    const-string v1, "connectivity"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager;

    invoke-static {v1}, Lua/tehnika/monitor/MainActivity;->g(Landroid/net/ConnectivityManager;)Z

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    move v1, v3

    goto :goto_0

    :cond_1
    move v1, v2

    :goto_0
    if-eqz v1, :cond_2

    iget-object p2, p0, Lua/tehnika/monitor/MainActivity;->K:La/I;

    const/16 v4, 0xf

    invoke-virtual {p2, v4}, La/I;->f(I)V

    iput-boolean v3, p0, Lua/tehnika/monitor/MainActivity;->S:Z

    const-string p2, "Wi-Fi \u0432\u0438\u043c\u043a\u043d\u0435\u043d\u043e"

    :cond_2
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->K:La/I;

    const/16 v4, 0x1b

    invoke-virtual {v0, v4}, La/I;->f(I)V

    goto :goto_2

    :cond_3
    const-string v0, "done"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    if-eqz p3, :cond_7

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->K:La/I;

    iget-boolean v4, p3, La/D;->r:Z

    invoke-virtual {p3}, La/D;->j()Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v4, :cond_5

    if-nez v5, :cond_4

    const/16 v4, 0x20

    goto :goto_1

    :cond_4
    const/16 v4, 0x1f

    goto :goto_1

    :cond_5
    if-nez v5, :cond_6

    const/16 v4, 0x1e

    goto :goto_1

    :cond_6
    const/16 v4, 0x1d

    :goto_1
    invoke-virtual {v0, v4}, La/I;->f(I)V

    goto :goto_2

    :cond_7
    const-string v0, "cancelled"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->K:La/I;

    const/16 v4, 0x1c

    invoke-virtual {v0, v4}, La/I;->f(I)V

    goto :goto_2

    :cond_8
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->K:La/I;

    invoke-virtual {v0, p1}, La/I;->k(Ljava/lang/String;)V

    :goto_2
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "requestId"

    iget-object v5, p0, Lua/tehnika/monitor/MainActivity;->m:Ljava/lang/String;

    invoke-static {v0, v4, v5}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-boolean v4, p0, Lua/tehnika/monitor/MainActivity;->H:Z

    if-eqz v4, :cond_9

    const-string v4, "modbus-tcp"

    goto :goto_3

    :cond_9
    const-string v4, "v5"

    :goto_3
    const-string v5, "transport"

    invoke-static {v0, v5, v4}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget v4, p0, Lua/tehnika/monitor/MainActivity;->G:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "port"

    invoke-static {v0, v5, v4}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v4, "phase"

    invoke-static {v0, v4, p1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    if-eqz v1, :cond_a

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v1, "wifiDisabled"

    invoke-static {v0, v1, p1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_a
    const-string p1, "text"

    invoke-static {v0, p1, p2}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    if-nez p4, :cond_b

    const-string p1, ""

    goto :goto_4

    :cond_b
    iget-object p1, p4, La/E;->b:Ljava/lang/String;

    :goto_4
    const-string p2, "network"

    invoke-static {v0, p2, p1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    if-nez p3, :cond_c

    move p1, v2

    goto :goto_5

    :cond_c
    iget-object p1, p3, La/D;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p1

    :goto_5
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "checked"

    invoke-static {v0, p2, p1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    if-nez p3, :cond_d

    move p1, v2

    goto :goto_6

    :cond_d
    iget-object p1, p3, La/D;->b:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    :goto_6
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "total"

    invoke-static {v0, p2, p1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    if-eqz p4, :cond_e

    iget-boolean p1, p4, La/E;->f:Z

    if-eqz p1, :cond_e

    move p1, v3

    goto :goto_7

    :cond_e
    move p1, v2

    :goto_7
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string p2, "limited"

    invoke-static {v0, p2, p1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    if-eqz p3, :cond_f

    iget-boolean p1, p3, La/D;->r:Z

    if-eqz p1, :cond_f

    goto :goto_8

    :cond_f
    move v3, v2

    :goto_8
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string p2, "timeLimited"

    invoke-static {v0, p2, p1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    if-eqz p3, :cond_13

    invoke-virtual {p3}, La/D;->j()Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p3

    :goto_9
    if-lt v2, p3, :cond_10

    goto :goto_a

    :cond_10
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p4

    add-int/lit8 v2, v2, 0x1

    check-cast p4, La/A;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    iget-object v3, p4, La/A;->a:Ljava/lang/String;

    const-string v4, "host"

    invoke-static {v1, v4, v3}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v3, "serial"

    iget-object v4, p4, La/A;->b:Ljava/lang/String;

    invoke-static {v1, v3, v4}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v3, "kind"

    iget-object v4, p4, La/A;->c:Ljava/lang/String;

    invoke-static {v1, v3, v4}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v3, "name"

    iget-object v4, p4, La/A;->d:Ljava/lang/String;

    invoke-static {v1, v3, v4}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v3, "source"

    iget-object v4, p4, La/A;->e:Ljava/lang/String;

    invoke-static {v1, v3, v4}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-boolean v3, p0, Lua/tehnika/monitor/MainActivity;->H:Z

    if-nez v3, :cond_11

    invoke-virtual {p4}, La/A;->a()Z

    move-result v3

    if-eqz v3, :cond_11

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v4, "early"

    invoke-static {v1, v4, v3}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_11
    iget-boolean v3, p0, Lua/tehnika/monitor/MainActivity;->H:Z

    if-eqz v3, :cond_12

    iget p4, p4, La/A;->f:I

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-static {v1, v5, p4}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_12
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_9

    :cond_13
    :goto_a
    const-string p2, "items"

    invoke-static {v0, p2, p1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "onLanScan"

    invoke-virtual {p0, p1, v0}, Lua/tehnika/monitor/MainActivity;->s(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public final v()Z
    .locals 5

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    invoke-static {v0, v1}, La/P0;->d(II)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-lt v3, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    aget-object v4, v0, v3

    invoke-virtual {p0, v4}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v4

    if-eqz v4, :cond_1

    return v2

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method public final z(La/a;)[Ljava/lang/String;
    .locals 6

    const-string v0, ""

    const/16 v1, 0x9

    if-eqz p1, :cond_3

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-static {p1}, Lua/tehnika/monitor/MainActivity;->x(La/a;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_2

    :cond_0
    new-array v2, v1, [Ljava/lang/String;

    invoke-static {v2, v0}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    :try_start_0
    new-instance v3, Lorg/json/JSONArray;

    iget-object v4, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-static {p1}, Lua/tehnika/monitor/MainActivity;->x(La/a;)Ljava/lang/String;

    move-result-object p1

    const-string v5, "[]"

    invoke-interface {v4, p1, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v3, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    :goto_0
    if-lt p1, v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v3, p1, v0}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, La/o;->j(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    aput-object v4, v2, p1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :catch_0
    :goto_1
    return-object v2

    :cond_3
    :goto_2
    new-array p1, v1, [Ljava/lang/String;

    invoke-static {p1, v0}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1
.end method
