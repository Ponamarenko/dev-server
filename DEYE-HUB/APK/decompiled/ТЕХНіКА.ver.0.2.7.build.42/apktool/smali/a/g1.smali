.class public final La/g1;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/net/Network;

.field public final b:Landroid/net/LinkProperties;

.field public final c:La/i1;

.field public final d:La/P0;

.field public final e:La/D;

.field public final f:La/D;

.field public final g:I

.field public h:Z

.field public i:Z

.field public j:I


# direct methods
.method public constructor <init>(Lua/tehnika/monitor/MainActivity;Landroid/net/Network;Ljava/util/ArrayList;Ljava/lang/String;I)V
    .locals 13

    move/from16 v3, p5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput v3, p0, La/g1;->g:I

    iput-object p2, p0, La/g1;->a:Landroid/net/Network;

    const-string v1, "connectivity"

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager;

    invoke-virtual {v1, p2}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v0

    iput-object v0, p0, La/g1;->b:Landroid/net/LinkProperties;

    const/4 v0, 0x0

    :try_start_0
    invoke-static {p1}, La/i1;->c(Landroid/content/Context;)La/i1;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-object p1, v0

    :goto_0
    if-eqz p1, :cond_0

    iget-object v1, p1, La/i1;->a:Landroid/net/Network;

    if-eqz v1, :cond_0

    iget-object v1, p0, La/g1;->a:Landroid/net/Network;

    iget-object v2, p1, La/i1;->b:Landroid/net/Network;

    invoke-virtual {v1, v2}, Landroid/net/Network;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    move-object p1, v0

    :goto_1
    iput-object p1, p0, La/g1;->c:La/i1;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    iget-object p1, p0, La/g1;->b:Landroid/net/LinkProperties;

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Landroid/net/LinkProperties;->getLinkAddresses()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_4

    iget-object p1, p0, La/g1;->b:Landroid/net/LinkProperties;

    invoke-virtual {p1}, Landroid/net/LinkProperties;->getRoutes()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_5

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/RouteInfo;

    invoke-virtual {p1}, Landroid/net/RouteInfo;->getDestination()Landroid/net/IpPrefix;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/IpPrefix;->getAddress()Ljava/net/InetAddress;

    move-result-object v4

    instance-of v4, v4, Ljava/net/Inet4Address;

    if-nez v4, :cond_2

    goto :goto_3

    :cond_2
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x21

    if-lt v4, v7, :cond_3

    invoke-static {p1}, La/M;->a(Landroid/net/RouteInfo;)I

    move-result p1

    if-eq p1, v11, :cond_3

    move p1, v10

    goto :goto_4

    :cond_3
    move p1, v11

    :goto_4
    new-instance v4, La/e1;

    invoke-virtual {v2}, Landroid/net/IpPrefix;->getAddress()Ljava/net/InetAddress;

    move-result-object v7

    invoke-virtual {v7}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2}, Landroid/net/IpPrefix;->getPrefixLength()I

    move-result v2

    invoke-direct {v4, v7, v2, p1}, La/e1;-><init>(Ljava/lang/String;IZ)V

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_4
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/LinkAddress;

    invoke-virtual {v1}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_5
    :goto_5
    new-instance v4, La/P0;

    iget-object p1, p0, La/g1;->c:La/i1;

    if-nez p1, :cond_6

    move-object v9, v0

    :goto_6
    move-object/from16 v7, p3

    move-object/from16 v8, p4

    goto :goto_7

    :cond_6
    iget-object p1, p1, La/i1;->c:La/E;

    move-object v9, p1

    goto :goto_6

    :goto_7
    invoke-direct/range {v4 .. v9}, La/P0;-><init>(Ljava/util/ArrayList;Ljava/util/HashSet;Ljava/util/ArrayList;Ljava/lang/String;La/E;)V

    move-object p1, v4

    iput-object p1, p0, La/g1;->d:La/P0;

    iget-object v1, p0, La/g1;->c:La/i1;

    if-nez v1, :cond_7

    move-object v12, v0

    goto :goto_8

    :cond_7
    new-instance v2, La/D;

    iget-object v4, v1, La/i1;->c:La/E;

    iget-object v1, v1, La/i1;->d:Ljava/util/ArrayList;

    const-string v5, "wifi"

    invoke-virtual {p0, v5}, La/g1;->d(Ljava/lang/String;)La/h0;

    move-result-object v5

    invoke-direct {v2, v4, v3, v1, v5}, La/D;-><init>(La/E;ILjava/util/List;La/C;)V

    move-object v12, v2

    :goto_8
    iput-object v12, p0, La/g1;->e:La/D;

    iget-object v1, p1, La/P0;->c:Ljava/lang/Object;

    check-cast v1, Ljava/util/LinkedHashSet;

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_8

    goto :goto_9

    :cond_8
    const-string v0, "vpn"

    invoke-virtual {p0, v0}, La/g1;->d(Ljava/lang/String;)La/h0;

    move-result-object v9

    new-instance v0, La/D;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v8, La/K;

    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-direct {v8, v1, v9}, La/K;-><init>(Ljava/util/List;La/C;)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, v2

    const/4 v2, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v0 .. v9}, La/D;-><init>(Ljava/util/ArrayList;Ljava/lang/String;IIIIILa/K;La/C;)V

    iput-object p1, v0, La/D;->w:La/P0;

    :goto_9
    iput-object v0, p0, La/g1;->f:La/D;

    if-nez v12, :cond_9

    move p1, v10

    goto :goto_a

    :cond_9
    move p1, v11

    :goto_a
    if-nez v0, :cond_a

    move v0, v10

    goto :goto_b

    :cond_a
    move v0, v11

    :goto_b
    add-int/2addr p1, v0

    iput p1, p0, La/g1;->j:I

    if-nez p1, :cond_b

    move v10, v11

    :cond_b
    iput-boolean v10, p0, La/g1;->h:Z

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;)Z
    .locals 4

    iget-object v0, p0, La/g1;->a:Landroid/net/Network;

    const/4 v1, 0x0

    :try_start_0
    const-string v2, "connectivity"

    invoke-virtual {p1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/ConnectivityManager;

    invoke-virtual {v2}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/net/Network;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, La/g1;->b:Landroid/net/LinkProperties;

    invoke-virtual {v2, v0}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v0

    invoke-static {v3, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, La/g1;->c:La/i1;

    if-eqz v0, :cond_1

    invoke-static {p1}, La/i1;->c(Landroid/content/Context;)La/i1;

    move-result-object p1

    invoke-virtual {v0, p1}, La/i1;->d(La/i1;)Z

    move-result p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :cond_1
    const/4 p1, 0x1

    return p1

    :catch_0
    :cond_2
    :goto_0
    return v1
.end method

.method public final b()Ljava/util/ArrayList;
    .locals 7

    iget-object v0, p0, La/g1;->e:La/D;

    if-nez v0, :cond_0

    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, La/D;->j()Ljava/util/ArrayList;

    move-result-object v0

    :goto_0
    iget-object v1, p0, La/g1;->f:La/D;

    if-nez v1, :cond_1

    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, La/D;->j()Ljava/util/ArrayList;

    move-result-object v1

    :goto_1
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_4

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2
    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_3

    return-object v2

    :cond_3
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/A;

    invoke-virtual {v0}, La/A;->a()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, v0, La/A;->b:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, La/f1;

    const-string v5, "vpn"

    invoke-direct {v1, v5, v0}, La/f1;-><init>(Ljava/lang/String;La/A;)V

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_4
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La/A;

    invoke-virtual {v4}, La/A;->a()Z

    move-result v5

    if-eqz v5, :cond_5

    iget-object v5, v4, La/A;->b:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    goto :goto_2

    :cond_5
    new-instance v5, La/f1;

    const-string v6, "wifi"

    invoke-direct {v5, v6, v4}, La/f1;-><init>(Ljava/lang/String;La/A;)V

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2
.end method

.method public final c(Ljava/lang/String;La/a;)La/h1;
    .locals 9

    const-string v0, "wifi"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iget-object v1, p0, La/g1;->e:La/D;

    goto :goto_0

    :cond_0
    const-string v1, "vpn"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, La/g1;->f:La/D;

    goto :goto_0

    :cond_1
    move-object v1, v2

    :goto_0
    if-nez v1, :cond_2

    goto/16 :goto_3

    :cond_2
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, La/D;->j()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    move v6, v5

    :goto_1
    if-lt v6, v4, :cond_9

    iget-boolean v1, p0, La/g1;->h:Z

    iget-boolean v4, p2, La/a;->c:Z

    if-nez v4, :cond_8

    iget v4, p2, La/a;->e:I

    iget v6, p0, La/g1;->g:I

    if-eq v4, v6, :cond_3

    goto :goto_3

    :cond_3
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    :cond_4
    if-lt v5, v4, :cond_5

    goto :goto_3

    :cond_5
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, La/f1;

    iget-object v7, v6, La/f1;->b:La/A;

    iget-object v6, v6, La/f1;->a:Ljava/lang/String;

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    iget-object v6, v7, La/A;->a:Ljava/lang/String;

    iget-object v8, p2, La/a;->a:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-virtual {v7}, La/A;->a()Z

    move-result v6

    iget-object v7, v7, La/A;->b:Ljava/lang/String;

    if-eqz v6, :cond_6

    invoke-virtual {p2}, La/a;->d()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    goto :goto_2

    :cond_6
    if-eqz v1, :cond_4

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_7

    invoke-virtual {p2}, La/a;->d()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    :cond_7
    :goto_2
    new-instance p2, La/h1;

    invoke-direct {p2, p0, p1, v8}, La/h1;-><init>(La/g1;Ljava/lang/String;Ljava/lang/String;)V

    return-object p2

    :cond_8
    :goto_3
    return-object v2

    :cond_9
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, La/A;

    new-instance v8, La/f1;

    invoke-direct {v8, p1, v7}, La/f1;-><init>(Ljava/lang/String;La/A;)V

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1
.end method

.method public final d(Ljava/lang/String;)La/h0;
    .locals 1

    const-string v0, "vpn"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, La/g1;->a:Landroid/net/Network;

    goto :goto_0

    :cond_0
    iget-object p1, p0, La/g1;->c:La/i1;

    iget-object p1, p1, La/i1;->a:Landroid/net/Network;

    :goto_0
    new-instance v0, La/h0;

    invoke-direct {v0, p1}, La/h0;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method
