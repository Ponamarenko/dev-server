.class public final La/W1;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/net/Network;

.field public final b:Landroid/net/Network;

.field public final c:La/f0;

.field public final d:Ljava/util/ArrayList;

.field public final e:Ljava/lang/String;

.field public final f:Z

.field public final g:Ljava/util/ArrayList;

.field public final h:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final i:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final j:Ljava/util/concurrent/atomic/AtomicInteger;

.field public k:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/net/Network;Landroid/net/Network;La/f0;Landroid/net/LinkProperties;Z)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, La/W1;->g:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, La/W1;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, La/W1;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, La/W1;->j:Ljava/util/concurrent/atomic/AtomicInteger;

    const-string v0, ""

    iput-object v0, p0, La/W1;->k:Ljava/lang/String;

    iput-boolean p5, p0, La/W1;->f:Z

    iput-object p1, p0, La/W1;->a:Landroid/net/Network;

    iput-object p2, p0, La/W1;->b:Landroid/net/Network;

    iput-object p3, p0, La/W1;->c:La/f0;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, "/"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, La/W1;->e:Ljava/lang/String;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, La/W1;->d:Ljava/util/ArrayList;

    if-eqz p4, :cond_3

    invoke-virtual {p4}, Landroid/net/LinkProperties;->getDnsServers()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-nez p2, :cond_2

    invoke-virtual {p4}, Landroid/net/LinkProperties;->getRoutes()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_2

    :cond_1
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/RouteInfo;

    invoke-virtual {p1}, Landroid/net/RouteInfo;->isDefaultRoute()Z

    move-result p3

    if-eqz p3, :cond_0

    invoke-virtual {p1}, Landroid/net/RouteInfo;->getGateway()Ljava/net/InetAddress;

    move-result-object p1

    invoke-virtual {p0, p1}, La/W1;->a(Ljava/net/InetAddress;)V

    goto :goto_1

    :cond_2
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/net/InetAddress;

    invoke-virtual {p0, p2}, La/W1;->a(Ljava/net/InetAddress;)V

    goto :goto_0

    :cond_3
    :goto_2
    return-void
.end method

.method public static b(Landroid/content/Context;Landroid/net/LinkProperties;)La/f0;
    .locals 5

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "wifi"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/WifiManager;

    if-eqz p0, :cond_7

    :try_start_0
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getDhcpInfo()Landroid/net/DhcpInfo;

    move-result-object p0

    if-eqz p0, :cond_7

    iget v1, p0, Landroid/net/DhcpInfo;->ipAddress:I

    if-eqz v1, :cond_7

    iget v2, p0, Landroid/net/DhcpInfo;->gateway:I

    if-nez v2, :cond_1

    goto/16 :goto_0

    :cond_1
    invoke-static {v1}, La/f0;->f(I)Ljava/net/InetAddress;

    move-result-object v1

    invoke-static {v1}, Ljava/net/NetworkInterface;->getByInetAddress(Ljava/net/InetAddress;)Ljava/net/NetworkInterface;

    move-result-object v2

    if-eqz v2, :cond_7

    invoke-virtual {v2}, Ljava/net/NetworkInterface;->isUp()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-virtual {v2}, Ljava/net/NetworkInterface;->isLoopback()Z

    move-result v3

    if-nez v3, :cond_7

    invoke-virtual {v2}, Ljava/net/NetworkInterface;->isPointToPoint()Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v2}, Ljava/net/NetworkInterface;->getName()Ljava/lang/String;

    move-result-object v3

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_3

    invoke-virtual {p1}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    :cond_3
    const-string p1, "wlan"

    invoke-virtual {v3, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_4

    invoke-virtual {v3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_4

    const-string p1, "swlan"

    invoke-virtual {v3, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    invoke-virtual {v2}, Ljava/net/NetworkInterface;->getInterfaceAddresses()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_6

    goto :goto_0

    :cond_6
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/net/InterfaceAddress;

    invoke-virtual {v0}, Ljava/net/InterfaceAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/net/InetAddress;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    iget p1, p0, Landroid/net/DhcpInfo;->ipAddress:I

    iget v1, p0, Landroid/net/DhcpInfo;->netmask:I

    iget p0, p0, Landroid/net/DhcpInfo;->gateway:I

    invoke-virtual {v0}, Ljava/net/InterfaceAddress;->getNetworkPrefixLength()S

    move-result v0

    invoke-static {p1, v1, p0, v0}, La/f0;->d(IIII)La/f0;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    :cond_7
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static d(Landroid/content/Context;)La/W1;
    .locals 17

    move-object/from16 v0, p0

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager;

    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v4

    const/4 v2, 0x0

    if-nez v4, :cond_0

    move-object v3, v2

    goto :goto_0

    :cond_0
    invoke-virtual {v1, v4}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v3

    :goto_0
    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v3, :cond_1

    invoke-virtual {v3, v5}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v8

    if-eqz v8, :cond_1

    move v8, v7

    goto :goto_1

    :cond_1
    move v8, v6

    :goto_1
    new-instance v9, Ljava/util/LinkedHashSet;

    invoke-direct {v9}, Ljava/util/LinkedHashSet;-><init>()V

    if-eqz v4, :cond_2

    if-nez v8, :cond_2

    invoke-virtual {v9, v4}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    :cond_2
    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object v10

    invoke-static {v9, v10}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    if-eqz v3, :cond_3

    invoke-virtual {v3, v7}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v3

    if-eqz v3, :cond_3

    move v3, v7

    goto :goto_2

    :cond_3
    move v3, v6

    :goto_2
    if-eqz v8, :cond_4

    if-nez v3, :cond_4

    move v15, v7

    goto :goto_3

    :cond_4
    move v15, v6

    :goto_3
    if-eqz v8, :cond_5

    invoke-virtual {v1, v4}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v6

    move-object v10, v6

    goto :goto_4

    :cond_5
    move-object v10, v2

    :goto_4
    invoke-virtual {v9}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_5
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_8

    if-eqz v8, :cond_6

    invoke-static {v0, v2}, La/W1;->b(Landroid/content/Context;Landroid/net/LinkProperties;)La/f0;

    move-result-object v5

    if-eqz v5, :cond_6

    new-instance v2, La/W1;

    const/4 v3, 0x0

    const/4 v6, 0x0

    move v7, v15

    invoke-direct/range {v2 .. v7}, La/W1;-><init>(Landroid/net/Network;Landroid/net/Network;La/f0;Landroid/net/LinkProperties;Z)V

    invoke-virtual {v2, v10}, La/W1;->c(Landroid/net/LinkProperties;)V

    return-object v2

    :cond_6
    new-instance v0, Ljava/io/IOException;

    if-eqz v3, :cond_7

    const-string v1, "Wi-Fi \u043f\u0456\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u043e. \u041d\u0435 \u0432\u0434\u0430\u043b\u043e\u0441\u044f \u0432\u0438\u0437\u043d\u0430\u0447\u0438\u0442\u0438 \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u0443 \u043f\u0456\u0434\u043c\u0435\u0440\u0435\u0436\u0443. \u0412\u0432\u0435\u0434\u0438 IP \u0432\u0440\u0443\u0447\u043d\u0443"

    goto :goto_6

    :cond_7
    const-string v1, "Wi-Fi \u043d\u0435 \u043f\u0456\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u043e. \u041f\u0456\u0434\u043a\u043b\u044e\u0447\u0438 \u0442\u0435\u043b\u0435\u0444\u043e\u043d \u0434\u043e \u043c\u0435\u0440\u0435\u0436\u0456 \u043b\u043e\u0433\u0435\u0440\u0430"

    :goto_6
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v11, v9

    check-cast v11, Landroid/net/Network;

    invoke-virtual {v1, v11}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v9

    if-eqz v9, :cond_9

    invoke-virtual {v9, v7}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v12

    if-eqz v12, :cond_9

    invoke-virtual {v9, v5}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v9

    if-eqz v9, :cond_a

    :cond_9
    move-object v2, v10

    goto/16 :goto_d

    :cond_a
    invoke-virtual {v1, v11}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v14

    if-eqz v14, :cond_b

    invoke-virtual {v14}, Landroid/net/LinkProperties;->getLinkAddresses()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_7
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_c

    :cond_b
    move-object v2, v10

    goto :goto_a

    :cond_c
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/net/LinkAddress;

    move-object v12, v10

    :try_start_0
    new-instance v10, La/W1;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1

    move-object v13, v12

    if-eqz v8, :cond_d

    move-object v12, v4

    goto :goto_8

    :cond_d
    move-object v12, v2

    :goto_8
    :try_start_1
    invoke-virtual {v9}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v2

    invoke-virtual {v9}, Landroid/net/LinkAddress;->getPrefixLength()I

    move-result v9

    invoke-static {v2, v9}, La/f0;->c(Ljava/net/InetAddress;I)La/f0;

    move-result-object v2
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0

    move-object/from16 v16, v13

    move-object v13, v2

    move-object/from16 v2, v16

    :try_start_2
    invoke-direct/range {v10 .. v15}, La/W1;-><init>(Landroid/net/Network;Landroid/net/Network;La/f0;Landroid/net/LinkProperties;Z)V

    invoke-virtual {v10, v2}, La/W1;->c(Landroid/net/LinkProperties;)V
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_2

    return-object v10

    :catch_0
    move-object v2, v13

    goto :goto_9

    :catch_1
    move-object v2, v12

    :catch_2
    :goto_9
    move-object v10, v2

    const/4 v2, 0x0

    goto :goto_7

    :goto_a
    invoke-static {v0, v14}, La/W1;->b(Landroid/content/Context;Landroid/net/LinkProperties;)La/f0;

    move-result-object v13

    if-eqz v13, :cond_f

    new-instance v10, La/W1;

    if-eqz v8, :cond_e

    move-object v12, v4

    goto :goto_b

    :cond_e
    const/4 v12, 0x0

    :goto_b
    invoke-direct/range {v10 .. v15}, La/W1;-><init>(Landroid/net/Network;Landroid/net/Network;La/f0;Landroid/net/LinkProperties;Z)V

    invoke-virtual {v10, v2}, La/W1;->c(Landroid/net/LinkProperties;)V

    return-object v10

    :cond_f
    move-object v10, v2

    move v3, v7

    :goto_c
    const/4 v2, 0x0

    goto/16 :goto_5

    :goto_d
    move-object v10, v2

    goto :goto_c
.end method


# virtual methods
.method public final a(Ljava/net/InetAddress;)V
    .locals 3

    instance-of v0, p1, Ljava/net/Inet4Address;

    if-eqz v0, :cond_0

    iget-object v0, p0, La/W1;->c:La/f0;

    invoke-virtual {p1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, La/f0;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, La/W1;->d:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x3

    if-ge v1, v2, :cond_0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public final c(Landroid/net/LinkProperties;)V
    .locals 10

    iget-object v0, p0, La/W1;->b:Landroid/net/Network;

    if-eqz v0, :cond_6

    if-nez p1, :cond_0

    goto/16 :goto_2

    :cond_0
    new-instance v0, La/O1;

    iget-object v1, p0, La/W1;->c:La/f0;

    iget-object v2, v1, La/f0;->a:Ljava/lang/String;

    iget v1, v1, La/f0;->d:I

    const/4 v3, 0x1

    invoke-direct {v0, v2, v1, v3}, La/O1;-><init>(Ljava/lang/String;IZ)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1}, Landroid/net/LinkProperties;->getRoutes()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, La/W1;->k:Ljava/lang/String;

    return-void

    :cond_2
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/RouteInfo;

    invoke-virtual {v2}, Landroid/net/RouteInfo;->getDestination()Landroid/net/IpPrefix;

    move-result-object v4

    invoke-virtual {v4}, Landroid/net/IpPrefix;->getAddress()Ljava/net/InetAddress;

    move-result-object v5

    instance-of v5, v5, Ljava/net/Inet4Address;

    if-nez v5, :cond_3

    goto :goto_0

    :cond_3
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x21

    if-lt v5, v6, :cond_4

    invoke-static {v2}, La/o0;->a(Landroid/net/RouteInfo;)I

    move-result v2

    if-eq v2, v3, :cond_4

    const/4 v2, 0x0

    goto :goto_1

    :cond_4
    move v2, v3

    :goto_1
    new-instance v5, La/O1;

    invoke-virtual {v4}, Landroid/net/IpPrefix;->getAddress()Ljava/net/InetAddress;

    move-result-object v6

    invoke-virtual {v6}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4}, Landroid/net/IpPrefix;->getPrefixLength()I

    move-result v4

    invoke-direct {v5, v6, v4, v2}, La/O1;-><init>(Ljava/lang/String;IZ)V

    iget-wide v6, v5, La/O1;->a:J

    iget-wide v8, v0, La/O1;->b:J

    cmp-long v2, v6, v8

    if-gtz v2, :cond_1

    iget-wide v6, v5, La/O1;->b:J

    iget-wide v8, v0, La/O1;->a:J

    cmp-long v2, v6, v8

    if-gez v2, :cond_5

    goto :goto_0

    :cond_5
    invoke-virtual {v5}, La/O1;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v2, p0, La/W1;->g:Ljava/util/ArrayList;

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_6
    :goto_2
    return-void
.end method

.method public final e(La/W1;)Z
    .locals 3

    iget-object v0, p0, La/W1;->e:Ljava/lang/String;

    iget-object v1, p1, La/W1;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, La/W1;->k:Ljava/lang/String;

    iget-object v1, p1, La/W1;->k:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, La/W1;->c:La/f0;

    iget-object v1, v0, La/f0;->a:Ljava/lang/String;

    iget-object p1, p1, La/W1;->c:La/f0;

    iget-object v2, p1, La/f0;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget v0, v0, La/f0;->e:I

    iget p1, p1, La/f0;->e:I

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final f(Ljava/lang/String;)Ljava/net/Socket;
    .locals 4

    iget-object v0, p0, La/W1;->c:La/f0;

    invoke-virtual {v0, p1}, La/f0;->a(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, p0, La/W1;->b:Landroid/net/Network;

    iget-object v2, p0, La/W1;->a:Landroid/net/Network;

    if-eqz v1, :cond_3

    iget-object v0, v0, La/f0;->a:Ljava/lang/String;

    iget-boolean v1, p0, La/W1;->f:Z

    if-nez v1, :cond_0

    iget-object v3, p0, La/W1;->g:Ljava/util/ArrayList;

    invoke-static {v3, p1}, La/x;->h(Ljava/util/ArrayList;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    const/16 v3, 0x22c3

    invoke-static {p1, v3}, La/L;->C(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    :goto_0
    iget-object p1, p0, La/W1;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    new-instance p1, La/J1;

    invoke-direct {p1, v0}, La/J1;-><init>(Ljava/lang/String;)V

    return-object p1

    :cond_1
    if-nez v1, :cond_2

    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    new-instance p1, Ljava/net/NoRouteToHostException;

    const-string v0, "Wi-Fi not confirmed"

    invoke-direct {p1, v0}, Ljava/net/NoRouteToHostException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    :goto_1
    :try_start_0
    invoke-virtual {v2}, Landroid/net/Network;->getSocketFactory()Ljavax/net/SocketFactory;

    move-result-object p1

    invoke-virtual {p1}, Ljavax/net/SocketFactory;->createSocket()Ljava/net/Socket;

    move-result-object p1

    iget-object v0, p0, La/W1;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    goto :goto_2

    :catch_1
    move-exception p1

    :goto_2
    iget-object v0, p0, La/W1;->j:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    throw p1

    :cond_4
    new-instance p1, Ljava/net/NoRouteToHostException;

    const-string v0, "Outside LAN"

    invoke-direct {p1, v0}, Ljava/net/NoRouteToHostException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final g()Ljava/net/DatagramSocket;
    .locals 5

    iget-object v0, p0, La/W1;->c:La/f0;

    const/4 v1, 0x0

    iget-object v2, p0, La/W1;->a:Landroid/net/Network;

    iget-object v3, p0, La/W1;->b:Landroid/net/Network;

    if-eqz v3, :cond_2

    iget-boolean v4, p0, La/W1;->f:Z

    if-nez v4, :cond_1

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    iget-object v4, p0, La/W1;->g:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    new-instance v0, Ljava/net/DatagramSocket;

    invoke-direct {v0, v1}, Ljava/net/DatagramSocket;-><init>(Ljava/net/SocketAddress;)V

    return-object v0

    :cond_1
    :goto_0
    iget-object v0, v0, La/f0;->a:Ljava/lang/String;

    new-instance v1, La/K1;

    invoke-direct {v1, v0}, La/K1;-><init>(Ljava/lang/String;)V

    return-object v1

    :cond_2
    new-instance v4, Ljava/net/DatagramSocket;

    invoke-direct {v4, v1}, Ljava/net/DatagramSocket;-><init>(Ljava/net/SocketAddress;)V

    :try_start_0
    invoke-virtual {v2, v4}, Landroid/net/Network;->bindSocket(Ljava/net/DatagramSocket;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v4

    :catch_0
    move-exception v0

    invoke-virtual {v4}, Ljava/net/DatagramSocket;->close()V

    throw v0

    :catch_1
    move-exception v1

    goto :goto_1

    :catch_2
    move-exception v1

    :goto_1
    invoke-virtual {v4}, Ljava/net/DatagramSocket;->close()V

    iget-object v2, p0, La/W1;->j:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    if-eqz v3, :cond_3

    iget-object v0, v0, La/f0;->a:Ljava/lang/String;

    new-instance v1, La/K1;

    invoke-direct {v1, v0}, La/K1;-><init>(Ljava/lang/String;)V

    return-object v1

    :cond_3
    throw v1
.end method
