.class public final Lua/tehnika/monitor/MainActivity;
.super Landroid/app/Activity;
.source "SourceFile"


# static fields
.field public static final synthetic e0:I


# instance fields
.field public volatile A:La/W1;

.field public volatile B:La/V1;

.field public final C:Ljava/util/concurrent/ExecutorService;

.field public D:La/U1;

.field public E:La/K0;

.field public F:La/L0;

.field public final G:Ljava/util/concurrent/CopyOnWriteArraySet;

.field public final H:La/n1;

.field public final I:La/u0;

.field public volatile J:J

.field public K:I

.field public L:Z

.field public M:La/w;

.field public N:Z

.field public final O:La/k0;

.field public P:Landroid/app/AlertDialog;

.field public Q:Landroid/view/View;

.field public R:Z

.field public S:J

.field public final T:La/u0;

.field public final U:Ljava/util/HashSet;

.field public V:La/C1;

.field public final W:La/u0;

.field public volatile X:La/y;

.field public volatile Y:La/y;

.field public Z:La/y;

.field public final a:Landroid/os/Handler;

.field public a0:La/B;

.field public b:Landroid/webkit/WebView;

.field public b0:Z

.field public c:Lorg/json/JSONObject;

.field public c0:Z

.field public d:Landroid/content/SharedPreferences;

.field public d0:Z

.field public e:La/m1;

.field public f:La/d1;

.field public g:La/x;

.field public h:Z

.field public i:Z

.field public j:Z

.field public k:Z

.field public l:Z

.field public m:Ljava/lang/String;

.field public n:La/l;

.field public o:Ljava/lang/String;

.field public p:J

.field public final q:La/z;

.field public final r:La/G1;

.field public final s:La/z1;

.field public final t:Ljava/util/concurrent/ExecutorService;

.field public u:La/A1;

.field public v:J

.field public w:La/y1;

.field public x:La/V1;

.field public final y:Ljava/util/concurrent/ExecutorService;

.field public volatile z:La/e0;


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

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->o:Ljava/lang/String;

    new-instance v1, La/z;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v0, v1, La/z;->a:Ljava/lang/String;

    iput-object v1, p0, Lua/tehnika/monitor/MainActivity;->q:La/z;

    new-instance v1, La/G1;

    invoke-direct {v1}, La/G1;-><init>()V

    iput-object v1, p0, Lua/tehnika/monitor/MainActivity;->r:La/G1;

    new-instance v1, La/z1;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v0, v1, La/z1;->a:Ljava/lang/String;

    iput-object v1, p0, Lua/tehnika/monitor/MainActivity;->s:La/z1;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->t:Ljava/util/concurrent/ExecutorService;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->y:Ljava/util/concurrent/ExecutorService;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->C:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->G:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v0, La/n1;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x1

    iput-boolean v1, v0, La/n1;->a:Z

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->H:La/n1;

    new-instance v0, La/u0;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, La/u0;-><init>(Lua/tehnika/monitor/MainActivity;I)V

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->I:La/u0;

    const/16 v0, 0x22c3

    iput v0, p0, Lua/tehnika/monitor/MainActivity;->K:I

    new-instance v0, La/k0;

    invoke-direct {v0}, La/k0;-><init>()V

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lua/tehnika/monitor/MainActivity;->S:J

    new-instance v0, La/u0;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, La/u0;-><init>(Lua/tehnika/monitor/MainActivity;I)V

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->T:La/u0;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->U:Ljava/util/HashSet;

    new-instance v0, La/u0;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, La/u0;-><init>(Lua/tehnika/monitor/MainActivity;I)V

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->W:La/u0;

    return-void
.end method

.method public static B(La/y;La/y;)Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, La/y;->b()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, La/y;->b()Ljava/lang/String;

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

.method public static C(La/y;)Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "indicator."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, La/y;->b()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static D(Ljava/util/Map;)Lorg/json/JSONObject;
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

    check-cast v2, La/K;

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    iget-boolean v4, v2, La/K;->d:Z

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

    invoke-static {v3, v5, v4}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_2
    iget-object v4, v2, La/K;->a:Ljava/lang/Object;

    instance-of v5, v4, Ljava/util/List;

    if-eqz v5, :cond_3

    new-instance v5, Lorg/json/JSONArray;

    check-cast v4, Ljava/util/List;

    invoke-direct {v5, v4}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    move-object v4, v5

    :cond_3
    const-string v5, "value"

    invoke-static {v3, v5, v4}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-wide v4, v2, La/K;->b:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const-string v5, "at"

    invoke-static {v3, v5, v4}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v2, v2, La/K;->c:Ljava/lang/Integer;

    if-eqz v2, :cond_4

    const-string v4, "settingWord"

    invoke-static {v3, v4, v2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_4
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v0, v1, v3}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    goto/16 :goto_0
.end method

.method public static J(Ljava/lang/String;)La/y;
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

    new-instance v4, La/y;

    const/4 v6, 0x0

    const/4 v10, 0x1

    invoke-direct/range {v4 .. v10}, La/y;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Z)V

    return-object v4

    :cond_0
    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    new-instance v4, La/y;

    const-string p0, "serial"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v10, 0x0

    invoke-direct/range {v4 .. v10}, La/y;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Z)V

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

.method public static K(Lorg/json/JSONObject;)La/y;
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

    invoke-static {p0}, Lua/tehnika/monitor/MainActivity;->J(Ljava/lang/String;)La/y;

    move-result-object p0

    return-object p0
.end method

.method public static N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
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

.method public static S(Landroid/content/SharedPreferences;)La/w;
    .locals 5

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    const-string v2, "connection"

    const-string v3, ""

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lua/tehnika/monitor/MainActivity;->K(Lorg/json/JSONObject;)La/y;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v1, 0x0

    :goto_0
    :try_start_1
    new-instance v2, Lorg/json/JSONArray;

    const-string v3, "connections"

    const-string v4, "[]"

    invoke-interface {p0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 p0, 0x0

    :goto_1
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lt p0, v3, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {v2, p0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    if-eqz v3, :cond_1

    :try_start_2
    invoke-static {v3}, Lua/tehnika/monitor/MainActivity;->K(Lorg/json/JSONObject;)La/y;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    :cond_1
    add-int/lit8 p0, p0, 0x1

    goto :goto_1

    :catch_2
    :goto_2
    new-instance p0, La/w;

    invoke-direct {p0, v1, v0}, La/w;-><init>(La/y;Ljava/util/ArrayList;)V

    return-object p0
.end method

.method public static U(La/w;)Lorg/json/JSONArray;
    .locals 4

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {p0}, La/w;->h()Ljava/util/ArrayList;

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

    check-cast v3, La/y;

    invoke-static {v3}, Lua/tehnika/monitor/MainActivity;->s(La/y;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0
.end method

.method public static b(Lua/tehnika/monitor/MainActivity;La/y;La/y;La/V1;La/h0;)Ljava/net/Socket;
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    const/16 v5, 0x20

    const/4 v6, 0x1

    if-eqz v1, :cond_18

    const-string v7, "connectivity"

    invoke-virtual {v0, v7}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/net/ConnectivityManager;

    iget-object v8, v1, La/y;->a:Ljava/lang/String;

    invoke-static {v8}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v9

    const/4 v10, 0x4

    if-eqz v3, :cond_1

    const-string v1, "vpn"

    iget-object v2, v3, La/V1;->c:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v10, 0x5

    :cond_0
    iput v10, v4, La/h0;->a:I

    invoke-virtual {v3, v0, v8}, La/V1;->b(Landroid/content/Context;Ljava/lang/String;)Ljava/net/Socket;

    move-result-object v0

    return-object v0

    :cond_1
    invoke-static {v7}, Lua/tehnika/monitor/MainActivity;->l(Landroid/net/ConnectivityManager;)Z

    move-result v3

    const/4 v11, 0x0

    if-eqz v3, :cond_2

    if-ne v1, v2, :cond_2

    move v3, v6

    goto :goto_0

    :cond_2
    move v3, v11

    :goto_0
    const/4 v12, 0x6

    if-eqz v3, :cond_3

    iput v12, v4, La/h0;->a:I

    new-instance v0, Ljava/net/Socket;

    invoke-direct {v0}, Ljava/net/Socket;-><init>()V

    return-object v0

    :cond_3
    invoke-static {v7}, Lua/tehnika/monitor/MainActivity;->f0(Landroid/net/ConnectivityManager;)Landroid/net/Network;

    move-result-object v3

    iget-object v13, v0, Lua/tehnika/monitor/MainActivity;->q:La/z;

    if-eqz v3, :cond_6

    invoke-virtual {v13, v1, v11}, La/z;->e(La/y;Z)Z

    move-result v1

    if-eqz v1, :cond_4

    iput v12, v4, La/h0;->a:I

    new-instance v0, Ljava/net/Socket;

    invoke-direct {v0}, Ljava/net/Socket;-><init>()V

    return-object v0

    :cond_4
    invoke-static {v0}, La/W1;->d(Landroid/content/Context;)La/W1;

    move-result-object v0

    iget-object v1, v0, La/W1;->c:La/f0;

    invoke-virtual {v1, v8}, La/f0;->a(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    const/16 v1, 0x9

    iput v1, v4, La/h0;->a:I

    invoke-virtual {v0, v8}, La/W1;->f(Ljava/lang/String;)Ljava/net/Socket;

    move-result-object v0

    return-object v0

    :cond_5
    new-instance v0, Ljava/io/IOException;

    const-string v1, "IP \u043f\u043e\u0437\u0430 \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u044e \u043f\u0456\u0434\u043c\u0435\u0440\u0435\u0436\u0435\u044e Wi-Fi"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6
    invoke-virtual {v7}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object v3

    array-length v12, v3

    const/4 v14, 0x0

    const/4 v15, -0x1

    :goto_1
    if-lt v11, v12, :cond_12

    if-eqz v14, :cond_11

    sget-object v3, La/k0;->c:Ljava/util/regex/Pattern;

    const/4 v3, 0x2

    const/4 v9, 0x3

    if-gez v15, :cond_7

    move v11, v6

    goto :goto_2

    :cond_7
    if-nez v15, :cond_8

    move v11, v9

    goto :goto_2

    :cond_8
    move v11, v3

    :goto_2
    iput v11, v4, La/h0;->a:I

    if-ne v1, v2, :cond_10

    iget-boolean v2, v1, La/y;->c:Z

    if-nez v2, :cond_10

    invoke-virtual {v13, v1}, La/z;->a(La/y;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_10

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->a0()Z

    move-result v0

    if-nez v0, :cond_10

    iput v9, v4, La/h0;->b:I

    invoke-virtual {v7, v14}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v0

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Landroid/net/LinkProperties;->getLinkAddresses()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_a

    goto :goto_5

    :cond_a
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/LinkAddress;

    invoke-virtual {v1}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v2

    invoke-virtual {v2}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Landroid/net/LinkAddress;->getPrefixLength()I

    move-result v1

    invoke-static {v2}, La/y;->c(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_e

    if-lt v1, v6, :cond_e

    if-le v1, v5, :cond_b

    goto :goto_3

    :cond_b
    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c

    move v1, v10

    goto :goto_4

    :cond_c
    invoke-static {v8}, La/f0;->g(Ljava/lang/String;)J

    move-result-wide v11

    invoke-static {v2}, La/f0;->g(Ljava/lang/String;)J

    move-result-wide v15

    xor-long/2addr v11, v15

    rsub-int/lit8 v1, v1, 0x20

    ushr-long v1, v11, v1

    const-wide/16 v11, 0x0

    cmp-long v1, v1, v11

    if-nez v1, :cond_d

    move v1, v6

    goto :goto_4

    :cond_d
    move v1, v3

    goto :goto_4

    :cond_e
    :goto_3
    move v1, v9

    :goto_4
    if-eq v1, v9, :cond_f

    iput v1, v4, La/h0;->b:I

    :cond_f
    if-eq v1, v6, :cond_10

    if-ne v1, v10, :cond_9

    :cond_10
    :goto_5
    invoke-virtual {v14}, Landroid/net/Network;->getSocketFactory()Ljavax/net/SocketFactory;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/net/SocketFactory;->createSocket()Ljava/net/Socket;

    move-result-object v0

    return-object v0

    :cond_11
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Wi-Fi \u043d\u0435 \u043f\u0456\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u043e. \u041f\u0456\u0434\u043a\u043b\u044e\u0447\u0438 \u0442\u0435\u043b\u0435\u0444\u043e\u043d \u0434\u043e \u043c\u0435\u0440\u0435\u0436\u0456 \u043b\u043e\u0433\u0435\u0440\u0430"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_12
    aget-object v5, v3, v11

    invoke-virtual {v7, v5}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v10

    if-eqz v10, :cond_17

    invoke-virtual {v10, v6}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v18

    if-eqz v18, :cond_17

    move/from16 v18, v6

    const/4 v6, 0x4

    invoke-virtual {v10, v6}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v10

    if-eqz v10, :cond_13

    goto :goto_8

    :cond_13
    invoke-virtual {v7, v5}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v10

    if-nez v10, :cond_14

    goto :goto_8

    :cond_14
    invoke-virtual {v10}, Landroid/net/LinkProperties;->getRoutes()Ljava/util/List;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_6
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-nez v17, :cond_15

    goto :goto_8

    :cond_15
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v6, v17

    check-cast v6, Landroid/net/RouteInfo;

    invoke-virtual {v6, v9}, Landroid/net/RouteInfo;->matches(Ljava/net/InetAddress;)Z

    move-result v17

    if-eqz v17, :cond_16

    invoke-virtual {v6}, Landroid/net/RouteInfo;->getDestination()Landroid/net/IpPrefix;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Landroid/net/IpPrefix;->getPrefixLength()I

    move-result v0

    if-le v0, v15, :cond_16

    invoke-virtual {v6}, Landroid/net/RouteInfo;->getDestination()Landroid/net/IpPrefix;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/IpPrefix;->getPrefixLength()I

    move-result v15

    move-object/from16 v0, p0

    move-object v14, v5

    :goto_7
    const/4 v6, 0x4

    goto :goto_6

    :cond_16
    move-object/from16 v0, p0

    goto :goto_7

    :cond_17
    move/from16 v18, v6

    :goto_8
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v0, p0

    move/from16 v6, v18

    const/16 v5, 0x20

    const/4 v10, 0x4

    goto/16 :goto_1

    :cond_18
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Cancelled"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static b0([Ljava/lang/String;)Lorg/json/JSONArray;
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

.method public static c(Lua/tehnika/monitor/MainActivity;La/y;Ljava/lang/String;I)Z
    .locals 4

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->i:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->R:Z

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v0, :cond_5

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-nez v0, :cond_5

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->j:Z

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    iget-object v0, v0, La/V1;->c:Ljava/lang/String;

    const-string v2, "vpn"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->g0()I

    move-result v0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_2

    const/4 p1, 0x3

    if-ne v0, p1, :cond_5

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->r()V

    return v1

    :cond_2
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-static {p1}, Lua/tehnika/monitor/MainActivity;->s(La/y;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v3, "connection"

    invoke-static {v0, v3, v1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    if-nez p2, :cond_3

    iget-object p2, p0, Lua/tehnika/monitor/MainActivity;->q:La/z;

    invoke-virtual {p2, p1}, La/z;->a(La/y;)Ljava/lang/String;

    move-result-object p2

    const-string p3, "attempt"

    invoke-static {v0, p3, p2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Lua/tehnika/monitor/MainActivity;->G(La/y;)Z

    move-result p1

    if-eqz p1, :cond_4

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string p2, "manualVpn"

    invoke-static {v0, p2, p1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    :cond_3
    const-string p1, "groupId"

    invoke-static {v0, p1, p2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "member"

    invoke-static {v0, p2, p1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_4
    :goto_0
    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    const/16 p2, 0x11

    invoke-virtual {p1, p2}, La/k0;->c(I)V

    iput-boolean v2, p0, Lua/tehnika/monitor/MainActivity;->c0:Z

    const/4 p1, 0x0

    const-string p2, "onWifiDisabled"

    invoke-virtual {p0, p2, v0, p1}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;Ljava/lang/Object;La/t0;)V

    return v2

    :cond_5
    :goto_1
    return v1
.end method

.method public static d(La/y;La/s1;La/q1;Ljava/util/LinkedHashMap;J)Lorg/json/JSONObject;
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    invoke-static {p0}, Lua/tehnika/monitor/MainActivity;->s(La/y;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v2, "connection"

    invoke-static {v0, v2, p0}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object p0, p1, La/s1;->b:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    const-string v2, "profile"

    invoke-static {v0, v2, p0}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "profileLabel"

    iget-object p1, p1, La/s1;->c:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p0, p1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object p0, p2, La/q1;->d:Ljava/lang/String;

    const-string p1, "inverterSerial"

    invoke-static {v0, p1, p0}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "nominal"

    iget-object p1, p2, La/q1;->e:Ljava/lang/Double;

    invoke-static {v0, p0, p1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget p0, p2, La/q1;->b:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "mppts"

    invoke-static {v0, p1, p0}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    const-string p1, "at"

    invoke-static {v0, p1, p0}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {p3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_0

    const-string p0, "values"

    invoke-static {v0, p0, v1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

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

    invoke-static {v1, p2, p1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public static e(Lua/tehnika/monitor/MainActivity;La/y;Z)Ljava/net/Socket;
    .locals 18

    move-object/from16 v0, p0

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager;

    move-object/from16 v2, p1

    iget-object v2, v2, La/y;->a:Ljava/lang/String;

    invoke-static {v2}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v2

    new-instance v3, Ljava/util/LinkedHashSet;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->G:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v3, v0}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    if-eqz p2, :cond_0

    const/4 v5, -0x1

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    :goto_0
    invoke-virtual {v3}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v6, 0x0

    move-object v7, v6

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-nez v8, :cond_2

    if-nez v7, :cond_1

    return-object v6

    :cond_1
    invoke-virtual {v7}, Landroid/net/Network;->getSocketFactory()Ljavax/net/SocketFactory;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/net/SocketFactory;->createSocket()Ljava/net/Socket;

    move-result-object v0

    return-object v0

    :cond_2
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/net/Network;

    invoke-virtual {v1, v8}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v9

    const/4 v10, 0x4

    if-nez v9, :cond_3

    invoke-virtual {v0, v8}, Ljava/util/concurrent/CopyOnWriteArraySet;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_4

    goto/16 :goto_8

    :cond_3
    invoke-virtual {v9, v10}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v11

    if-nez v11, :cond_e

    const/4 v11, 0x1

    invoke-virtual {v9, v11}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v9

    if-nez v9, :cond_4

    goto/16 :goto_8

    :cond_4
    invoke-virtual {v1, v8}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v9

    if-eqz v9, :cond_d

    invoke-virtual {v9}, Landroid/net/LinkProperties;->getLinkAddresses()Ljava/util/List;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    const/4 v12, 0x0

    :goto_2
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-nez v13, :cond_7

    invoke-virtual {v9}, Landroid/net/LinkProperties;->getRoutes()Ljava/util/List;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :cond_5
    :goto_3
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_6

    goto/16 :goto_7

    :cond_6
    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/net/RouteInfo;

    invoke-virtual {v9, v2}, Landroid/net/RouteInfo;->matches(Ljava/net/InetAddress;)Z

    move-result v10

    if-eqz v10, :cond_5

    invoke-virtual {v9}, Landroid/net/RouteInfo;->getDestination()Landroid/net/IpPrefix;

    move-result-object v9

    invoke-virtual {v9}, Landroid/net/IpPrefix;->getPrefixLength()I

    move-result v9

    invoke-static {v12, v9}, Ljava/lang/Math;->max(II)I

    move-result v12

    goto :goto_3

    :cond_7
    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/net/LinkAddress;

    invoke-virtual {v13}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v14

    invoke-virtual {v13}, Landroid/net/LinkAddress;->getPrefixLength()I

    move-result v15

    instance-of v4, v2, Ljava/net/Inet4Address;

    if-eqz v4, :cond_c

    instance-of v4, v14, Ljava/net/Inet4Address;

    if-eqz v4, :cond_c

    if-lez v15, :cond_c

    const/16 v4, 0x20

    if-le v15, v4, :cond_8

    goto :goto_6

    :cond_8
    invoke-virtual {v2}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v4

    invoke-virtual {v14}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v14

    const/4 v6, 0x0

    :goto_4
    if-ge v6, v10, :cond_b

    if-gtz v15, :cond_9

    goto :goto_5

    :cond_9
    const/16 v10, 0x8

    invoke-static {v10, v15}, Ljava/lang/Math;->min(II)I

    move-result v16

    rsub-int/lit8 v10, v16, 0x8

    const/16 v16, 0xff

    shl-int v10, v16, v10

    aget-byte v16, v4, v6

    aget-byte v17, v14, v6

    xor-int v16, v16, v17

    and-int v10, v16, v10

    if-eqz v10, :cond_a

    goto :goto_6

    :cond_a
    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v15, v15, -0x8

    const/4 v10, 0x4

    goto :goto_4

    :cond_b
    :goto_5
    invoke-virtual {v13}, Landroid/net/LinkAddress;->getPrefixLength()I

    move-result v4

    invoke-static {v12, v4}, Ljava/lang/Math;->max(II)I

    move-result v12

    :cond_c
    :goto_6
    const/4 v6, 0x0

    const/4 v10, 0x4

    goto/16 :goto_2

    :cond_d
    const/4 v12, 0x0

    :goto_7
    if-le v12, v5, :cond_e

    move-object v7, v8

    move v5, v12

    :cond_e
    :goto_8
    const/4 v6, 0x0

    goto/16 :goto_1
.end method

.method public static f(Lua/tehnika/monitor/MainActivity;)V
    .locals 4

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->R:Z

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    const-string v0, "android.settings.WIFI_SETTINGS"

    const-string v1, "android.settings.WIRELESS_SETTINGS"

    const-string v2, "android.settings.SETTINGS"

    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x3

    if-lt v1, v2, :cond_1

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v1, 0x0

    const-string v2, "onWifiSettingsUnavailable"

    invoke-virtual {p0, v2, v0, v1}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;Ljava/lang/Object;La/t0;)V

    goto :goto_1

    :cond_1
    aget-object v2, v0, v1

    :try_start_0
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method public static f0(Landroid/net/ConnectivityManager;)Landroid/net/Network;
    .locals 3

    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move-object p0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v0}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_1

    const/4 v2, 0x4

    invoke-virtual {p0, v2}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result p0

    if-eqz p0, :cond_1

    return-object v0

    :cond_1
    return-object v1
.end method

.method public static g(Lua/tehnika/monitor/MainActivity;)V
    .locals 5

    const/4 v0, 0x0

    iput-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->j:Z

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, La/d1;->b()V

    :goto_0
    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    goto :goto_1

    :cond_0
    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    iget-object v2, v1, La/d1;->c:[La/m1;

    aget-object v2, v2, v0

    iget-wide v2, v2, La/m1;->E:J

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v1, v4, v0, v2, v3}, La/d1;->c(Lorg/json/JSONObject;IJ)V

    const-string v2, "kind"

    const-string v3, "permission-denied"

    invoke-static {v4, v2, v3}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "message"

    const-string v3, "Android \u043d\u0435 \u043d\u0430\u0434\u0430\u0432 \u0434\u043e\u0441\u0442\u0443\u043f \u0434\u043e \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u0457 \u043c\u0435\u0440\u0435\u0436\u0456"

    invoke-static {v4, v2, v3}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v1, v1, La/d1;->f:Lua/tehnika/monitor/MainActivity;

    const-string v2, "onGroupStatus"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v4, v3}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;Ljava/lang/Object;La/t0;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method public static h(Lua/tehnika/monitor/MainActivity;)V
    .locals 3

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->i:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    iget-object p0, p0, Lua/tehnika/monitor/MainActivity;->T:La/u0;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v1, 0x15e

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public static i(Lua/tehnika/monitor/MainActivity;Landroid/net/Network;)V
    .locals 2

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->n:La/l;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, La/l;->m()V

    :cond_0
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->D:La/U1;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p0}, La/U1;->a(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->F()V

    return-void

    :cond_1
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->A:La/W1;

    iget-boolean v1, p0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-eqz v1, :cond_3

    if-eqz v0, :cond_3

    iget-object v1, v0, La/W1;->a:Landroid/net/Network;

    invoke-virtual {p1, v1}, Landroid/net/Network;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v0, v0, La/W1;->b:Landroid/net/Network;

    invoke-virtual {p1, v0}, Landroid/net/Network;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    :cond_2
    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->V()Z

    move-result p1

    if-nez p1, :cond_3

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->F()V

    :cond_3
    return-void
.end method

.method public static j(Lua/tehnika/monitor/MainActivity;)V
    .locals 3

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    iget-object p0, p0, Lua/tehnika/monitor/MainActivity;->I:La/u0;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static l(Landroid/net/ConnectivityManager;)Z
    .locals 0

    invoke-static {p0}, Lua/tehnika/monitor/MainActivity;->f0(Landroid/net/ConnectivityManager;)Landroid/net/Network;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static s(La/y;)Lorg/json/JSONObject;
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iget-object v1, p0, La/y;->a:Ljava/lang/String;

    const-string v2, "host"

    invoke-static {v0, v2, v1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "serial"

    invoke-virtual {p0}, La/y;->d()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-boolean v1, p0, La/y;->c:Z

    if-eqz v1, :cond_0

    const-string v1, "modbus-tcp"

    goto :goto_0

    :cond_0
    const-string v1, "v5"

    :goto_0
    const-string v2, "transport"

    invoke-static {v0, v2, v1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget v1, p0, La/y;->e:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "port"

    invoke-static {v0, v2, v1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget v1, p0, La/y;->f:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "unit"

    invoke-static {v0, v2, v1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "profile"

    iget-object p0, p0, La/y;->b:Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method public final A()Z
    .locals 5

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    invoke-static {v0, v1}, La/x;->g(II)[Ljava/lang/String;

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

.method public final E(La/y;)[Ljava/lang/String;
    .locals 6

    const-string v0, ""

    const/16 v1, 0x9

    if-eqz p1, :cond_3

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-static {p1}, Lua/tehnika/monitor/MainActivity;->C(La/y;)Ljava/lang/String;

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

    invoke-static {p1}, Lua/tehnika/monitor/MainActivity;->C(La/y;)Ljava/lang/String;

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

    invoke-static {v4}, La/L;->k(Ljava/lang/String;)Z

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

.method public final F()V
    .locals 3

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/16 v0, 0x16

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    invoke-virtual {v1, v0}, La/k0;->c(I)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lua/tehnika/monitor/MainActivity;->p(Z)V

    const-string v0, "error"

    const/4 v1, 0x0

    const-string v2, "\u041c\u0435\u0440\u0435\u0436\u0430 \u0437\u043c\u0456\u043d\u0438\u043b\u0430\u0441\u044f. \u041f\u043e\u0432\u0442\u043e\u0440\u0438 \u043f\u043e\u0448\u0443\u043a"

    invoke-virtual {p0, v0, v2, v1, v1}, Lua/tehnika/monitor/MainActivity;->z(Ljava/lang/String;Ljava/lang/String;La/e0;La/f0;)V

    return-void
.end method

.method public final G(La/y;)Z
    .locals 4

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->q:La/z;

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    invoke-virtual {v0, p1, v1}, La/z;->e(La/y;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "connectivity"

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    invoke-static {p1}, Lua/tehnika/monitor/MainActivity;->l(Landroid/net/ConnectivityManager;)Z

    move-result p1

    if-eqz p1, :cond_1

    return v3

    :cond_1
    return v2
.end method

.method public final H()Z
    .locals 3

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->H:La/n1;

    iget-boolean v1, p0, Lua/tehnika/monitor/MainActivity;->h:Z

    iget-boolean v2, p0, Lua/tehnika/monitor/MainActivity;->R:Z

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v1, :cond_0

    if-eqz v2, :cond_0

    iget-boolean v0, v0, La/n1;->a:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->j:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->X:La/y;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->g:La/x;

    iget-boolean v0, v0, La/x;->a:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->A()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final I()V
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

    invoke-static {v0, v3, v1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-boolean v1, p0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->q:La/z;

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->X:La/y;

    invoke-virtual {v1, v2}, La/z;->a(La/y;)Ljava/lang/String;

    move-result-object v2

    :goto_1
    const-string v1, "attempt"

    invoke-static {v0, v1, v2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const/4 v1, 0x0

    const-string v2, "onPermissionNeeded"

    invoke-virtual {p0, v2, v0, v1}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;Ljava/lang/Object;La/t0;)V

    return-void
.end method

.method public final L()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->k:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->M:La/w;

    iget-object v0, v0, La/w;->a:Ljava/lang/Object;

    check-cast v0, La/y;

    :goto_0
    if-nez v0, :cond_1

    const-string v0, "default"

    return-object v0

    :cond_1
    invoke-virtual {v0}, La/y;->b()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_2
    const/4 v1, 0x0

    iget-object v0, v0, La/d1;->b:[La/y;

    aget-object v1, v0, v1

    const/4 v2, 0x1

    aget-object v0, v0, v2

    invoke-static {v1, v0}, Lua/tehnika/monitor/MainActivity;->B(La/y;La/y;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final M(Ljava/lang/String;)I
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

.method public final O(JLa/y;)Z
    .locals 8

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->i:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->j:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->a0()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->X:La/y;

    if-ne v0, p3, :cond_2

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->H:La/n1;

    iget-boolean v2, p0, Lua/tehnika/monitor/MainActivity;->h:Z

    iget-boolean v3, p0, Lua/tehnika/monitor/MainActivity;->R:Z

    iget-object v4, p0, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    const/4 v5, 0x1

    if-eqz v4, :cond_0

    move v4, v5

    goto :goto_0

    :cond_0
    move v4, v1

    :goto_0
    iget-object v6, p0, Lua/tehnika/monitor/MainActivity;->M:La/w;

    iget-object v6, v6, La/w;->a:Ljava/lang/Object;

    check-cast v6, La/y;

    iget-object v7, p0, Lua/tehnika/monitor/MainActivity;->q:La/z;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v2, :cond_2

    if-eqz v3, :cond_2

    iget-boolean v0, v0, La/n1;->a:Z

    if-nez v0, :cond_2

    if-nez v4, :cond_2

    if-eqz p3, :cond_2

    iget-boolean v0, p3, La/y;->c:Z

    if-nez v0, :cond_2

    if-ne p3, v6, :cond_2

    invoke-virtual {v7, p3}, La/z;->a(La/y;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    invoke-virtual {v0, p1, p2, p3}, La/m1;->b(JLa/y;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->A()Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    const-string p1, "connectivity"

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    invoke-static {p1}, Lua/tehnika/monitor/MainActivity;->l(Landroid/net/ConnectivityManager;)Z

    move-result p1

    xor-int/2addr p1, v5

    return p1

    :cond_2
    :goto_1
    return v1
.end method

.method public final P()V
    .locals 12

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->W:La/u0;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->V:La/C1;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iget-boolean v5, p0, Lua/tehnika/monitor/MainActivity;->R:Z

    iget v6, v2, La/C1;->a:I

    const/4 v7, 0x0

    if-lez v6, :cond_1

    if-eqz v5, :cond_0

    iget-wide v8, v2, La/C1;->b:J

    cmp-long v6, v3, v8

    if-ltz v6, :cond_1

    :cond_0
    invoke-virtual {v2, v7, v3, v4}, La/C1;->a(IJ)Z

    :cond_1
    iget v6, v2, La/C1;->a:I

    const-wide/16 v8, 0x0

    if-lez v6, :cond_2

    iget-wide v10, v2, La/C1;->b:J

    sub-long/2addr v10, v3

    goto :goto_0

    :cond_2
    move-wide v10, v8

    :goto_0
    new-instance v2, La/B1;

    invoke-direct {v2, v6, v5, v10, v11}, La/B1;-><init>(IZJ)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v4

    iget v4, v4, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/16 v5, 0x80

    and-int/2addr v4, v5

    if-eqz v4, :cond_3

    const/4 v7, 0x1

    :cond_3
    iget-boolean v4, v2, La/B1;->b:Z

    if-eq v4, v7, :cond_5

    if-eqz v4, :cond_4

    invoke-virtual {v3, v5}, Landroid/view/Window;->addFlags(I)V

    goto :goto_1

    :cond_4
    invoke-virtual {v3, v5}, Landroid/view/Window;->clearFlags(I)V

    :cond_5
    :goto_1
    iget-boolean v3, p0, Lua/tehnika/monitor/MainActivity;->R:Z

    if-eqz v3, :cond_7

    iget-boolean v3, p0, Lua/tehnika/monitor/MainActivity;->i:Z

    if-nez v3, :cond_6

    goto :goto_2

    :cond_6
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "minutes"

    invoke-static {v3, v5, v4}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget v4, v2, La/B1;->a:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "remainingSeconds"

    invoke-static {v3, v5, v4}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const/4 v4, 0x0

    const-string v5, "onScreenState"

    invoke-virtual {p0, v5, v3, v4}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;Ljava/lang/Object;La/t0;)V

    iget-wide v2, v2, La/B1;->c:J

    cmp-long v4, v2, v8

    if-lez v4, :cond_7

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_7
    :goto_2
    return-void
.end method

.method public final Q(La/y;)V
    .locals 3

    invoke-virtual {p0, p1}, Lua/tehnika/monitor/MainActivity;->E(La/y;)[Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1}, Lua/tehnika/monitor/MainActivity;->e0(La/y;)I

    move-result v1

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    if-nez v1, :cond_0

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    goto :goto_0

    :cond_0
    iget-object v1, v1, La/d1;->c:[La/m1;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    :goto_0
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, La/w;

    invoke-direct {v2, p1, v0}, La/w;-><init>(La/y;[Ljava/lang/String;)V

    iput-object v2, v1, La/m1;->v:La/w;

    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    if-eqz p1, :cond_1

    iget-boolean v1, p1, La/d1;->e:Z

    if-eqz v1, :cond_1

    iget-object v1, p1, La/d1;->c:[La/m1;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    iget-object p1, p1, La/d1;->b:[La/y;

    aget-object p1, p1, v2

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, La/w;

    invoke-direct {v2, p1, v0}, La/w;-><init>(La/y;[Ljava/lang/String;)V

    iput-object v2, v1, La/m1;->v:La/w;

    :cond_1
    return-void
.end method

.method public final R(La/y;)V
    .locals 3

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->q:La/z;

    invoke-virtual {v0, p1}, La/z;->a(La/y;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    iget-boolean v1, v1, La/V1;->e:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    const/16 v2, 0x2f

    invoke-virtual {v1, v2}, La/k0;->c(I)V

    :cond_0
    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lua/tehnika/monitor/MainActivity;->k(Ljava/lang/String;La/y;Z)V

    :cond_1
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    const/16 v1, 0x16

    invoke-virtual {v0, v1}, La/k0;->c(I)V

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->q:La/z;

    invoke-virtual {v0, p1}, La/z;->a(La/y;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "error"

    const-string v2, "\u041c\u0435\u0440\u0435\u0436\u0430 \u0437\u043c\u0456\u043d\u0438\u043b\u0430\u0441\u044f. \u041f\u043e\u0432\u0442\u043e\u0440\u0438 \u043f\u043e\u0448\u0443\u043a"

    invoke-virtual {p0, v1, v2, p1, v0}, Lua/tehnika/monitor/MainActivity;->Z(Ljava/lang/String;Ljava/lang/String;La/y;Ljava/lang/String;)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lua/tehnika/monitor/MainActivity;->p(Z)V

    return-void
.end method

.method public final T(La/w;)Landroid/content/SharedPreferences$Editor;
    .locals 3

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {p1}, Lua/tehnika/monitor/MainActivity;->U(La/w;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "connections"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object p1, p1, La/w;->a:Ljava/lang/Object;

    check-cast p1, La/y;

    const-string v1, "connection"

    if-nez p1, :cond_0

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    return-object p1

    :cond_0
    invoke-static {p1}, Lua/tehnika/monitor/MainActivity;->s(La/y;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    return-object p1
.end method

.method public final V()Z
    .locals 5

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->D:La/U1;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, La/U1;->a(Landroid/content/Context;)Z

    move-result v0

    return v0

    :cond_0
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->A:La/W1;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    return v1

    :cond_1
    :try_start_0
    invoke-static {p0}, La/W1;->d(Landroid/content/Context;)La/W1;

    move-result-object v2

    invoke-virtual {v0, v2}, La/W1;->e(La/W1;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->r:La/G1;

    iget-object v3, v0, La/W1;->e:Ljava/lang/String;

    iget-object v0, v0, La/W1;->c:La/f0;

    iget-object v4, v0, La/f0;->a:Ljava/lang/String;

    iget v0, v0, La/f0;->e:I

    invoke-virtual {v2, v3, v4, v0}, La/G1;->e(Ljava/lang/String;Ljava/lang/String;I)Z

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

.method public final W(La/y;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V
    .locals 2

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-static {p1}, Lua/tehnika/monitor/MainActivity;->s(La/y;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v1, "connection"

    invoke-static {v0, v1, p1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "profile"

    invoke-static {v0, p1, p2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "id"

    invoke-static {v0, p1, p3}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p4}, Lua/tehnika/monitor/MainActivity;->D(Ljava/util/Map;)Lorg/json/JSONObject;

    move-result-object p1

    const-string p2, "values"

    invoke-static {v0, p2, p1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string p2, "done"

    invoke-static {v0, p2, p1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p1, 0x0

    const-string p2, "onIndicatorPreview"

    invoke-virtual {p0, p2, v0, p1}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;Ljava/lang/Object;La/t0;)V

    return-void
.end method

.method public final X(La/y;La/B;Ljava/util/LinkedHashMap;Ljava/lang/String;J)V
    .locals 5

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    if-eqz p4, :cond_0

    const-string v1, "groupId"

    invoke-static {v0, v1, p4}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p5, p6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    const-string p5, "cycle"

    invoke-static {v0, p5, p4}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    iget-object p4, p0, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    if-eqz p4, :cond_1

    iget-object p4, p0, Lua/tehnika/monitor/MainActivity;->q:La/z;

    invoke-virtual {p4, p1}, La/z;->a(La/y;)Ljava/lang/String;

    move-result-object p4

    const-string p5, "pinAttempt"

    invoke-static {v0, p5, p4}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_1
    :goto_0
    invoke-static {p1}, Lua/tehnika/monitor/MainActivity;->s(La/y;)Lorg/json/JSONObject;

    move-result-object p4

    const-string p5, "connection"

    invoke-static {v0, p5, p4}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object p4, p2, La/B;->a:Ljava/lang/String;

    const-string p5, "profile"

    invoke-static {v0, p5, p4}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Lua/tehnika/monitor/MainActivity;->E(La/y;)[Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Lua/tehnika/monitor/MainActivity;->b0([Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p4

    const-string p5, "slots"

    invoke-static {v0, p5, p4}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-boolean p4, p0, Lua/tehnika/monitor/MainActivity;->b0:Z

    if-nez p4, :cond_2

    iget-object p4, p0, Lua/tehnika/monitor/MainActivity;->Z:La/y;

    if-ne p4, p1, :cond_2

    iget-object p4, p0, Lua/tehnika/monitor/MainActivity;->a0:La/B;

    if-eqz p4, :cond_2

    invoke-virtual {p4}, La/B;->a()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2}, La/B;->a()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p4, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_3

    :cond_2
    new-instance p4, Lorg/json/JSONArray;

    invoke-direct {p4}, Lorg/json/JSONArray;-><init>()V

    iget-object p5, p2, La/B;->d:Ljava/util/Map;

    invoke-interface {p5}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p5

    invoke-interface {p5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p5

    :goto_1
    invoke-interface {p5}, Ljava/util/Iterator;->hasNext()Z

    move-result p6

    if-nez p6, :cond_4

    const-string p5, "catalog"

    invoke-static {v0, p5, p4}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_3
    const/4 p4, 0x0

    iput-boolean p4, p0, Lua/tehnika/monitor/MainActivity;->b0:Z

    iput-object p1, p0, Lua/tehnika/monitor/MainActivity;->Z:La/y;

    iput-object p2, p0, Lua/tehnika/monitor/MainActivity;->a0:La/B;

    invoke-static {p3}, Lua/tehnika/monitor/MainActivity;->D(Ljava/util/Map;)Lorg/json/JSONObject;

    move-result-object p1

    const-string p2, "values"

    invoke-static {v0, p2, p1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p1, 0x0

    const-string p2, "onIndicators"

    invoke-virtual {p0, p2, v0, p1}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;Ljava/lang/Object;La/t0;)V

    return-void

    :cond_4
    invoke-interface {p5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p6

    check-cast p6, La/D;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    iget-object v2, p6, La/D;->b:Ljava/lang/String;

    const-string v3, "id"

    invoke-static {v1, v3, v2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "name"

    iget-object v3, p6, La/D;->c:Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "group"

    iget-object v3, p6, La/D;->d:Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "unit"

    iget-object v3, p6, La/D;->e:Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-boolean v2, p6, La/D;->i:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "selectable"

    invoke-static {v1, v3, v2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-wide v2, p6, La/D;->h:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-string v3, "period"

    invoke-static {v1, v3, v2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v2, p6, La/D;->a:Ljava/util/Map;

    const-string v3, "range"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    instance-of v4, v2, Ljava/util/Map;

    if-eqz v4, :cond_5

    new-instance v4, Lorg/json/JSONObject;

    check-cast v2, Ljava/util/Map;

    invoke-direct {v4, v2}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-static {v1, v3, v4}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_5
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    iget-object p6, p6, La/D;->f:Ljava/util/Set;

    invoke-interface {p6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p6

    :goto_2
    invoke-interface {p6}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_6

    const-string p6, "registers"

    invoke-static {v1, p6, v2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p4, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto/16 :goto_1

    :cond_6
    invoke-interface {p6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    goto :goto_2
.end method

.method public final Y(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->X:La/y;

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->q:La/z;

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->X:La/y;

    invoke-virtual {v1, v2}, La/z;->a(La/y;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, p1, p2, v0, v1}, Lua/tehnika/monitor/MainActivity;->Z(Ljava/lang/String;Ljava/lang/String;La/y;Ljava/lang/String;)V

    return-void
.end method

.method public final Z(Ljava/lang/String;Ljava/lang/String;La/y;Ljava/lang/String;)V
    .locals 3

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->k:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "retrying-transport"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    if-eqz p2, :cond_3

    const-string v1, "\u0417\u0432\u2019\u044f\u0437\u043e\u043a \u043f\u0435\u0440\u0435\u0440\u0432\u0430\u043d\u043e"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "\u041d\u0435 \u0432\u0434\u0430\u043b\u043e\u0441\u044f \u043f\u0456\u0434\u043a\u043b\u044e\u0447\u0438\u0442\u0438\u0441\u044f"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_1
    invoke-virtual {p0, p3}, Lua/tehnika/monitor/MainActivity;->G(La/y;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    iget-object v1, v1, La/V1;->c:Ljava/lang/String;

    const-string v2, "vpn"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_2
    const-string p2, "\u041b\u043e\u0433\u0435\u0440 \u043d\u0435 \u0432\u0456\u0434\u043f\u043e\u0432\u0456\u0432. \u041f\u0435\u0440\u0435\u0432\u0456\u0440 IP, \u043f\u043e\u0440\u0442 \u0456 \u0434\u043e\u0441\u0442\u0443\u043f VPN \u0434\u043e \u043c\u0435\u0440\u0435\u0436\u0456 \u043b\u043e\u0433\u0435\u0440\u0430."

    :cond_3
    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    invoke-virtual {v1, p1}, La/k0;->g(Ljava/lang/String;)V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    if-eqz p3, :cond_4

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->M:La/w;

    iget-object v2, v2, La/w;->a:Ljava/lang/Object;

    check-cast v2, La/y;

    if-ne p3, v2, :cond_4

    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    iget-boolean v2, p3, La/y;->c:Z

    if-nez v2, :cond_4

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    if-nez v2, :cond_4

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->a0()Z

    move-result v2

    if-nez v2, :cond_4

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "\u041d\u0435\u043c\u0430\u0454 \u043c\u0430\u0440\u0448\u0440\u0443\u0442\u0443 \u0434\u043e \u043b\u043e\u0433\u0435\u0440\u0430. \u041f\u0435\u0440\u0435\u0432\u0456\u0440 Wi-Fi \u0430\u0431\u043e VPN"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p2, "\u041b\u043e\u0433\u0435\u0440 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u0438\u0439 \u0437\u0430 \u0437\u0431\u0435\u0440\u0435\u0436\u0435\u043d\u043e\u044e \u0430\u0434\u0440\u0435\u0441\u043e\u044e. \u041f\u0435\u0440\u0435\u0432\u0456\u0440 Wi-Fi \u0430\u0431\u043e VPN."

    :cond_4
    const-string v0, "kind"

    invoke-static {v1, v0, p1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "message"

    invoke-static {v1, p1, p2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "attempt"

    invoke-static {v1, p1, p4}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p1, 0x0

    if-nez p3, :cond_5

    move-object p2, p1

    goto :goto_0

    :cond_5
    invoke-static {p3}, Lua/tehnika/monitor/MainActivity;->s(La/y;)Lorg/json/JSONObject;

    move-result-object p2

    :goto_0
    const-string p3, "connection"

    invoke-static {v1, p3, p2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p2, "onConnectionStatus"

    invoke-virtual {p0, p2, v1, p1}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;Ljava/lang/Object;La/t0;)V

    return-void
.end method

.method public final a(Ljava/lang/String;La/y;)La/V1;
    .locals 7

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->w:La/y1;

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->x:La/V1;

    if-eqz v0, :cond_1

    if-eqz v1, :cond_1

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->M:La/w;

    iget-object v2, v2, La/w;->a:Ljava/lang/Object;

    check-cast v2, La/y;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iget-object v5, v0, La/y1;->b:Ljava/lang/String;

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, v0, La/y1;->c:La/y;

    if-ne v2, p1, :cond_1

    iget-wide v5, v0, La/y1;->e:J

    cmp-long v2, v3, v5

    if-gez v2, :cond_1

    iget-boolean v2, p1, La/y;->c:Z

    if-nez v2, :cond_1

    iget-object v2, p1, La/y;->a:Ljava/lang/String;

    iget-object v3, p2, La/y;->a:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, v0, La/y1;->d:La/y;

    invoke-virtual {v2}, La/y;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, La/y;->a()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    iget-wide v2, v0, La/y1;->a:J

    invoke-virtual {p0, v2, v3, p1}, Lua/tehnika/monitor/MainActivity;->O(JLa/y;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-virtual {v1, p0}, La/V1;->a(Landroid/content/Context;)Z

    move-result p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_1

    return-object v1

    :catch_0
    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public final a0()Z
    .locals 3

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    const-string v1, "simpleMode"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public final c0(JLjava/lang/String;)V
    .locals 12

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->r:La/G1;

    invoke-virtual {v0, p1, p2, p3}, La/G1;->d(JLjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->z:La/e0;

    if-nez v0, :cond_9

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->D:La/U1;

    if-eqz v0, :cond_0

    goto/16 :goto_7

    :cond_0
    const/4 v7, 0x0

    :try_start_0
    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v2

    if-nez v2, :cond_1

    move-object v0, v7

    goto :goto_0

    :cond_1
    invoke-virtual {v0, v2}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v0

    :goto_0
    iget-boolean v3, p0, Lua/tehnika/monitor/MainActivity;->L:Z

    if-nez v3, :cond_3

    if-eqz v0, :cond_3

    const/4 v3, 0x4

    invoke-virtual {v0, v3}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, La/U1;

    iget-object v3, p0, Lua/tehnika/monitor/MainActivity;->M:La/w;

    invoke-virtual {v3}, La/w;->h()Ljava/util/ArrayList;

    move-result-object v3

    iget-object v4, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    const-string v5, "vpnLan"

    const-string v6, ""

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget v5, p0, Lua/tehnika/monitor/MainActivity;->K:I

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, La/U1;-><init>(Landroid/content/Context;Landroid/net/Network;Ljava/util/ArrayList;Ljava/lang/String;I)V

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->D:La/U1;

    iget-object v2, v0, La/U1;->c:La/W1;

    iput-object v2, p0, Lua/tehnika/monitor/MainActivity;->A:La/W1;

    invoke-virtual {p0, v0}, Lua/tehnika/monitor/MainActivity;->y(La/U1;)V

    iget-object v2, v0, La/U1;->e:La/e0;

    if-eqz v2, :cond_2

    iget-object v3, p0, Lua/tehnika/monitor/MainActivity;->y:Ljava/util/concurrent/ExecutorService;

    new-instance v4, La/s;

    const/4 v5, 0x4

    invoke-direct {v4, p0, v2, v0, v5}, La/s;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-interface {v3, v4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_1

    :catch_0
    move-exception v0

    goto/16 :goto_5

    :cond_2
    :goto_1
    iget-object v2, v0, La/U1;->f:La/e0;

    if-eqz v2, :cond_9

    iget-object v3, p0, Lua/tehnika/monitor/MainActivity;->C:Ljava/util/concurrent/ExecutorService;

    new-instance v4, La/s;

    const/4 v5, 0x4

    invoke-direct {v4, p0, v2, v0, v5}, La/s;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-interface {v3, v4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    :cond_3
    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->g0()I

    move-result v0

    const/4 v8, 0x1

    if-ne v0, v8, :cond_4

    const-string v0, "error"

    const-string v2, "Wi-Fi \u0432\u0438\u043c\u043a\u043d\u0435\u043d\u043e"

    invoke-virtual {p0, v0, v2, v7, v7}, Lua/tehnika/monitor/MainActivity;->z(Ljava/lang/String;Ljava/lang/String;La/e0;La/f0;)V

    return-void

    :cond_4
    invoke-static {p0}, La/W1;->d(Landroid/content/Context;)La/W1;

    move-result-object v0

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->A:La/W1;

    iget-object v9, v0, La/W1;->c:La/f0;

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->r:La/G1;

    iget-object v3, v0, La/W1;->e:Ljava/lang/String;

    iget v10, p0, Lua/tehnika/monitor/MainActivity;->K:I

    monitor-enter v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {v2, p1, p2, p3}, La/G1;->d(JLjava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_7

    if-eqz v9, :cond_7

    if-eqz v3, :cond_7

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_7

    if-lt v10, v8, :cond_7

    const v11, 0xffff

    if-le v10, v11, :cond_5

    goto :goto_3

    :cond_5
    invoke-virtual {v2}, La/G1;->c()V

    iput-object v3, v2, La/G1;->c:Ljava/lang/String;

    iput-object v9, v2, La/G1;->f:La/f0;

    iput v10, v2, La/G1;->g:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    monitor-exit v2

    iget-object v10, v0, La/W1;->d:Ljava/util/ArrayList;

    move-object v5, v0

    new-instance v0, La/E;

    move-object v1, p0

    move-wide v2, p1

    move-object v4, p3

    invoke-direct/range {v0 .. v5}, La/E;-><init>(Lua/tehnika/monitor/MainActivity;JLjava/lang/String;La/W1;)V

    iget-boolean v2, p0, Lua/tehnika/monitor/MainActivity;->L:Z

    if-eqz v2, :cond_6

    new-instance v2, La/e0;

    sget-object v3, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    const/16 v4, 0x22c3

    invoke-direct {v2, v9, v4, v3, v0}, La/e0;-><init>(La/f0;ILjava/util/List;La/d0;)V

    iput-boolean v8, v2, La/e0;->G:Z

    goto :goto_2

    :cond_6
    new-instance v2, La/e0;

    iget v3, p0, Lua/tehnika/monitor/MainActivity;->K:I

    invoke-direct {v2, v9, v3, v10, v0}, La/e0;-><init>(La/f0;ILjava/util/List;La/d0;)V

    :goto_2
    iput-object v2, p0, Lua/tehnika/monitor/MainActivity;->z:La/e0;

    const-string v0, "scanning"

    const-string v3, "\u041f\u0435\u0440\u0435\u0432\u0456\u0440\u044f\u044e IP-\u0430\u0434\u0440\u0435\u0441\u0438\u2026"

    invoke-virtual {p0, v0, v3, v2, v9}, Lua/tehnika/monitor/MainActivity;->z(Ljava/lang/String;Ljava/lang/String;La/e0;La/f0;)V

    iget-object v8, p0, Lua/tehnika/monitor/MainActivity;->y:Ljava/util/concurrent/ExecutorService;

    new-instance v0, La/x0;

    move-object v1, p0

    move-wide v3, p1

    move-object v5, p3

    move-object v6, v9

    invoke-direct/range {v0 .. v6}, La/x0;-><init>(Lua/tehnika/monitor/MainActivity;La/e0;JLjava/lang/String;La/f0;)V

    invoke-interface {v8, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    :catchall_0
    move-exception v0

    goto :goto_4

    :cond_7
    :goto_3
    monitor-exit v2
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    :goto_4
    :try_start_3
    monitor-exit v2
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
    invoke-virtual {p0, v2, v0, v7, v7}, Lua/tehnika/monitor/MainActivity;->z(Ljava/lang/String;Ljava/lang/String;La/e0;La/f0;)V

    :cond_9
    :goto_7
    return-void
.end method

.method public final d0()V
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

    invoke-static {v0, v2, v1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    const-string v2, "fontPercent"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "custom"

    invoke-static {v0, v2, v1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "onAppFontSize"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;Ljava/lang/Object;La/t0;)V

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

    invoke-virtual {p0, v0, v1, v2}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;Ljava/lang/Object;La/t0;)V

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

    invoke-virtual {p0, v1, v0, v2}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;Ljava/lang/Object;La/t0;)V

    return-void
.end method

.method public final e0(La/y;)I
    .locals 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "tiles."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez p1, :cond_0

    const-string v1, "default"

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, La/y;->b()Ljava/lang/String;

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
    iget-boolean v1, p0, Lua/tehnika/monitor/MainActivity;->N:Z

    invoke-virtual {p0, p1}, Lua/tehnika/monitor/MainActivity;->E(La/y;)[Ljava/lang/String;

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

.method public final g0()I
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

.method public final k(Ljava/lang/String;La/y;Z)V
    .locals 2

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "attempt"

    invoke-static {v0, v1, p1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p2}, Lua/tehnika/monitor/MainActivity;->s(La/y;)Lorg/json/JSONObject;

    move-result-object p1

    const-string p2, "connection"

    invoke-static {v0, p2, p1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string p2, "ok"

    invoke-static {v0, p2, p1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p1, 0x0

    const-string p2, "onConnectionConfirmed"

    invoke-virtual {p0, p2, v0, p1}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;Ljava/lang/Object;La/t0;)V

    return-void
.end method

.method public final m()V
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

.method public final n()V
    .locals 23

    move-object/from16 v1, p0

    iget-boolean v0, v1, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v0, :cond_10

    iget-boolean v0, v1, Lua/tehnika/monitor/MainActivity;->l:Z

    if-nez v0, :cond_10

    iget-object v0, v1, Lua/tehnika/monitor/MainActivity;->H:La/n1;

    iget-boolean v2, v1, Lua/tehnika/monitor/MainActivity;->h:Z

    iget-boolean v3, v1, Lua/tehnika/monitor/MainActivity;->R:Z

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v2, :cond_10

    if-eqz v3, :cond_10

    iget-boolean v0, v0, La/n1;->a:Z

    if-nez v0, :cond_10

    iget-boolean v0, v1, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v0, :cond_10

    iget-boolean v0, v1, Lua/tehnika/monitor/MainActivity;->j:Z

    if-eqz v0, :cond_10

    iget-object v0, v1, Lua/tehnika/monitor/MainActivity;->X:La/y;

    if-eqz v0, :cond_10

    iget-object v0, v1, Lua/tehnika/monitor/MainActivity;->g:La/x;

    iget-boolean v0, v0, La/x;->a:Z

    if-eqz v0, :cond_0

    goto/16 :goto_a

    :cond_0
    invoke-virtual {v1}, Lua/tehnika/monitor/MainActivity;->A()Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v5, v1, Lua/tehnika/monitor/MainActivity;->X:La/y;

    iget-object v0, v1, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    const/16 v4, 0x3c

    const/4 v6, 0x5

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-eqz v0, :cond_9

    iget-object v5, v0, La/d1;->f:Lua/tehnika/monitor/MainActivity;

    iget-object v9, v0, La/d1;->b:[La/y;

    aget-object v10, v9, v7

    aget-object v9, v9, v8

    invoke-static {v10, v9}, Lua/tehnika/monitor/MainActivity;->B(La/y;La/y;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Lua/tehnika/monitor/MainActivity;->M(Ljava/lang/String;)I

    move-result v5

    iget-object v9, v0, La/d1;->d:La/i1;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v10

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-lt v5, v6, :cond_8

    if-gt v5, v4, :cond_8

    sget-object v12, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    int-to-long v13, v5

    move/from16 v16, v5

    invoke-virtual {v12, v13, v14}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v4

    iget-wide v6, v9, La/i1;->d:J

    cmp-long v18, v4, v6

    if-eqz v18, :cond_2

    iget-boolean v12, v9, La/i1;->c:Z

    if-eqz v12, :cond_1

    iget-wide v2, v9, La/i1;->b:J

    sub-long v2, v10, v2

    move-object v12, v9

    const-wide/16 v8, 0x0

    invoke-static {v8, v9, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    div-long/2addr v2, v6

    const-wide/16 v6, 0x1

    add-long/2addr v2, v6

    iput-wide v2, v12, La/i1;->a:J

    const/4 v2, 0x0

    iput-boolean v2, v12, La/i1;->c:Z

    goto :goto_0

    :cond_1
    move-object v12, v9

    :goto_0
    iput-wide v4, v12, La/i1;->d:J

    goto :goto_1

    :cond_2
    move-object v12, v9

    :goto_1
    iget-boolean v2, v12, La/i1;->c:Z

    if-nez v2, :cond_3

    iget-wide v2, v12, La/i1;->a:J

    iget-wide v4, v12, La/i1;->d:J

    mul-long/2addr v2, v4

    sub-long/2addr v10, v2

    iput-wide v10, v12, La/i1;->b:J

    const/4 v2, 0x1

    iput-boolean v2, v12, La/i1;->c:Z

    :cond_3
    iget-wide v2, v12, La/i1;->b:J

    iget-object v4, v0, La/d1;->f:Lua/tehnika/monitor/MainActivity;

    iget-object v5, v0, La/d1;->b:[La/y;

    const/16 v17, 0x0

    aget-object v5, v5, v17

    invoke-virtual {v4, v5}, Lua/tehnika/monitor/MainActivity;->Q(La/y;)V

    const/4 v4, 0x0

    :goto_2
    const/4 v5, 0x2

    if-lt v4, v5, :cond_4

    goto/16 :goto_a

    :cond_4
    iget-object v5, v0, La/d1;->c:[La/m1;

    aget-object v6, v5, v4

    iget-object v5, v0, La/d1;->b:[La/y;

    aget-object v9, v5, v4

    monitor-enter v6

    move/from16 v5, v16

    const/4 v12, 0x5

    if-lt v5, v12, :cond_5

    const/16 v15, 0x3c

    if-gt v5, v15, :cond_5

    const/4 v7, 0x1

    goto :goto_3

    :cond_5
    const/4 v7, 0x0

    :goto_3
    if-eqz v7, :cond_7

    :try_start_0
    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v7, v13, v14}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v7

    iget-boolean v10, v6, La/m1;->q:Z

    if-eqz v10, :cond_6

    iget-object v10, v6, La/m1;->s:La/y;

    if-ne v10, v9, :cond_6

    iget-boolean v10, v6, La/m1;->C:Z

    if-eqz v10, :cond_6

    iget-wide v10, v6, La/m1;->D:J

    cmp-long v10, v10, v2

    if-nez v10, :cond_6

    iget-wide v10, v6, La/m1;->a:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long v10, v10, v7

    if-nez v10, :cond_6

    monitor-exit v6

    move-wide/from16 v21, v13

    goto :goto_4

    :catchall_0
    move-exception v0

    goto :goto_5

    :cond_6
    :try_start_1
    invoke-virtual {v6}, La/m1;->n()V

    iput-wide v7, v6, La/m1;->a:J

    const/4 v7, 0x1

    iput-boolean v7, v6, La/m1;->C:Z

    iput-wide v2, v6, La/m1;->D:J

    iput-boolean v7, v6, La/m1;->q:Z

    iput-boolean v7, v6, La/m1;->r:Z

    iput-object v9, v6, La/m1;->s:La/y;

    iget-wide v7, v6, La/m1;->p:J

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v10

    sub-long v10, v2, v10

    move-wide/from16 v21, v13

    const-wide/16 v12, 0x0

    invoke-static {v12, v13, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v10

    invoke-virtual/range {v6 .. v11}, La/m1;->k(JLa/y;J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v6

    :goto_4
    add-int/lit8 v4, v4, 0x1

    move/from16 v16, v5

    move-wide/from16 v13, v21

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
    iget-object v0, v1, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    invoke-virtual {v1, v5}, Lua/tehnika/monitor/MainActivity;->E(La/y;)[Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v5}, Lua/tehnika/monitor/MainActivity;->e0(La/y;)I

    move-result v3

    invoke-static {v2, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, La/w;

    invoke-direct {v3, v5, v2}, La/w;-><init>(La/y;[Ljava/lang/String;)V

    iput-object v3, v0, La/m1;->v:La/w;

    iget-object v2, v1, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    if-nez v5, :cond_a

    const-string v0, "default"

    goto :goto_6

    :cond_a
    invoke-virtual {v5}, La/y;->b()Ljava/lang/String;

    move-result-object v0

    :goto_6
    invoke-virtual {v1, v0}, Lua/tehnika/monitor/MainActivity;->M(Ljava/lang/String;)I

    move-result v0

    monitor-enter v2

    const/4 v12, 0x5

    if-lt v0, v12, :cond_b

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

    iget-boolean v0, v2, La/m1;->q:Z

    if-eqz v0, :cond_d

    iget-boolean v0, v2, La/m1;->r:Z

    if-eqz v0, :cond_d

    iget-boolean v0, v2, La/m1;->C:Z

    if-nez v0, :cond_d

    iget-object v0, v2, La/m1;->s:La/y;

    if-ne v0, v5, :cond_d

    iget-wide v6, v2, La/m1;->a:J

    cmp-long v0, v3, v6

    if-eqz v0, :cond_c

    iput-wide v3, v2, La/m1;->a:J

    iget-wide v6, v2, La/m1;->b:J

    const-wide/16 v19, 0x0

    cmp-long v0, v6, v19

    if-eqz v0, :cond_c

    iget-object v0, v2, La/m1;->A:Ljava/util/concurrent/ScheduledFuture;

    if-eqz v0, :cond_c

    const/4 v6, 0x0

    invoke-interface {v0, v6}, Ljava/util/concurrent/Future;->cancel(Z)Z

    move-wide v6, v3

    iget-wide v3, v2, La/m1;->p:J

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v8

    iget-wide v10, v2, La/m1;->b:J

    sub-long/2addr v8, v10

    sub-long/2addr v6, v8

    const-wide/16 v8, 0x0

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    invoke-virtual/range {v2 .. v7}, La/m1;->k(JLa/y;J)V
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
    invoke-virtual {v2}, La/m1;->n()V

    iput-wide v6, v2, La/m1;->a:J

    const-wide/16 v8, 0x0

    iput-wide v8, v2, La/m1;->b:J

    const/4 v7, 0x1

    iput-boolean v7, v2, La/m1;->q:Z

    iput-boolean v7, v2, La/m1;->r:Z

    iput-object v5, v2, La/m1;->s:La/y;

    iget-wide v3, v2, La/m1;->p:J

    const-wide/16 v6, 0x0

    invoke-virtual/range {v2 .. v7}, La/m1;->k(JLa/y;J)V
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

    :cond_f
    const-string v0, "permission"

    const-string v2, "\u041f\u043e\u0442\u0440\u0456\u0431\u0435\u043d \u0434\u043e\u0441\u0442\u0443\u043f \u0434\u043e \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u0457 \u043c\u0435\u0440\u0435\u0436\u0456"

    invoke-virtual {v1, v0, v2}, Lua/tehnika/monitor/MainActivity;->Y(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Lua/tehnika/monitor/MainActivity;->I()V

    :cond_10
    :goto_a
    return-void
.end method

.method public final o()V
    .locals 5

    const/4 v0, 0x0

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->w:La/y1;

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->x:La/V1;

    iget-wide v1, p0, Lua/tehnika/monitor/MainActivity;->v:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, p0, Lua/tehnika/monitor/MainActivity;->v:J

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->u:La/A1;

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->u:La/A1;

    if-eqz v1, :cond_0

    const/16 v0, 0x27

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    invoke-virtual {v2, v0}, La/k0;->c(I)V

    invoke-virtual {v1}, La/A1;->close()V

    :cond_0
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->s:La/z1;

    const/4 v1, 0x0

    iput-boolean v1, v0, La/z1;->d:Z

    iput v1, v0, La/z1;->b:I

    return-void
.end method

.method public onBackPressed()V
    .locals 3

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    :cond_0
    new-instance v1, La/t0;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, La/t0;-><init>(Ljava/lang/Object;I)V

    const-string v2, "window.handleBack ? window.handleBack() : false"

    invoke-virtual {v0, v2, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->m()V

    :cond_0
    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->d0()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 11

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const-string p1, "monitor"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt p1, v1, :cond_0

    invoke-static {p0}, La/o0;->d(Lua/tehnika/monitor/MainActivity;)V

    :cond_0
    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, La/k0;->c(I)V

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    const-string v4, "dashboard020.newInstall"

    if-eqz v2, :cond_1

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_1
    new-instance v2, La/C1;

    iget-object v5, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    const-string v6, "screen.always"

    invoke-interface {v5, v6, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    const/4 v6, -0x1

    if-eqz v5, :cond_2

    move v5, v6

    goto :goto_0

    :cond_2
    move v5, v0

    :goto_0
    iput v5, v2, La/C1;->a:I

    iput-object v2, p0, Lua/tehnika/monitor/MainActivity;->V:La/C1;

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    goto :goto_1

    :cond_3
    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    :goto_1
    iput-boolean v2, p0, Lua/tehnika/monitor/MainActivity;->N:Z

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {v2, v4}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    iget-boolean v5, p0, Lua/tehnika/monitor/MainActivity;->N:Z

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_4
    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-static {v2}, Lua/tehnika/monitor/MainActivity;->S(Landroid/content/SharedPreferences;)La/w;

    move-result-object v2

    iput-object v2, p0, Lua/tehnika/monitor/MainActivity;->M:La/w;

    invoke-virtual {v2}, La/w;->h()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->a0()Z

    move-result v2

    if-eqz v2, :cond_5

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v4, "simpleScope"

    invoke-interface {v2, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v4, "simpleMode"

    invoke-interface {v2, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_5
    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->M:La/w;

    iget-object v2, v2, La/w;->a:Ljava/lang/Object;

    check-cast v2, La/y;

    iput-object v2, p0, Lua/tehnika/monitor/MainActivity;->X:La/y;

    iput-object v2, p0, Lua/tehnika/monitor/MainActivity;->Y:La/y;

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->X:La/y;

    if-eqz v2, :cond_6

    move v2, v3

    goto :goto_2

    :cond_6
    move v2, v0

    :goto_2
    iput-boolean v2, p0, Lua/tehnika/monitor/MainActivity;->j:Z

    const/16 v4, 0x8

    if-eqz v2, :cond_7

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    invoke-virtual {v2, v4}, La/k0;->c(I)V

    :cond_7
    new-instance v2, La/m1;

    new-instance v5, La/F0;

    invoke-direct {v5, p0}, La/F0;-><init>(Ljava/lang/Object;)V

    new-instance v7, La/F0;

    invoke-direct {v7, p0}, La/F0;-><init>(Ljava/lang/Object;)V

    invoke-direct {v2, v5, v7}, La/m1;-><init>(La/j1;La/h1;)V

    iput-object v2, p0, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    new-instance v2, La/x;

    new-instance v5, La/F0;

    invoke-direct {v5, p0}, La/F0;-><init>(Ljava/lang/Object;)V

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    const/4 v7, 0x0

    new-array v8, v7, [Ljava/lang/String;

    iput-object v8, v2, La/x;->d:Ljava/lang/Object;

    new-array v7, v7, [Ljava/lang/String;

    iput-object v7, v2, La/x;->e:Ljava/lang/Object;

    iput-object v5, v2, La/x;->b:Ljava/lang/Object;

    iput-object v2, p0, Lua/tehnika/monitor/MainActivity;->g:La/x;

    const-string v2, "connectivity"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/ConnectivityManager;

    new-instance v5, La/K0;

    invoke-direct {v5, p0}, La/K0;-><init>(Lua/tehnika/monitor/MainActivity;)V

    iput-object v5, p0, Lua/tehnika/monitor/MainActivity;->E:La/K0;

    new-instance v5, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v5}, Landroid/net/NetworkRequest$Builder;-><init>()V

    const/16 v7, 0xe

    invoke-virtual {v5, v7}, Landroid/net/NetworkRequest$Builder;->removeCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v5

    const/16 v7, 0xf

    invoke-virtual {v5, v7}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v5

    invoke-virtual {v5}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v5

    iget-object v7, p0, Lua/tehnika/monitor/MainActivity;->E:La/K0;

    iget-object v8, p0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    invoke-virtual {v2, v5, v7, v8}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V

    new-instance v5, La/L0;

    invoke-direct {v5, p0}, La/L0;-><init>(Lua/tehnika/monitor/MainActivity;)V

    iput-object v5, p0, Lua/tehnika/monitor/MainActivity;->F:La/L0;

    invoke-static {v2}, Lua/tehnika/monitor/MainActivity;->f0(Landroid/net/ConnectivityManager;)Landroid/net/Network;

    move-result-object v5

    iget-object v7, p0, Lua/tehnika/monitor/MainActivity;->H:La/n1;

    iget-object v8, v7, La/n1;->b:Landroid/net/Network;

    invoke-static {v8, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_8

    goto :goto_3

    :cond_8
    iput-object v5, v7, La/n1;->b:Landroid/net/Network;

    :goto_3
    iget-object v7, p0, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    if-eqz v5, :cond_9

    move v5, v3

    goto :goto_4

    :cond_9
    move v5, v0

    :goto_4
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v5, :cond_a

    const/16 v5, 0x12

    goto :goto_5

    :cond_a
    const/16 v5, 0x13

    :goto_5
    invoke-virtual {v7, v5}, La/k0;->c(I)V

    iget-object v5, p0, Lua/tehnika/monitor/MainActivity;->F:La/L0;

    iget-object v7, p0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    invoke-virtual {v2, v5, v7}, Landroid/net/ConnectivityManager;->registerDefaultNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V

    new-instance v2, Landroid/webkit/WebView;

    invoke-direct {v2, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    invoke-virtual {v2, v0}, Landroid/view/View;->setDefaultFocusHighlightEnabled(Z)V

    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iget-object v5, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v5, -0x1000000

    invoke-virtual {v2, v5}, Landroid/view/View;->setBackgroundColor(I)V

    if-ge p1, v1, :cond_b

    new-instance v7, Landroid/view/View;

    invoke-direct {v7, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v7, p0, Lua/tehnika/monitor/MainActivity;->Q:Landroid/view/View;

    const/16 v8, 0x1f

    const/16 v9, 0x1a

    const/16 v10, 0x22

    invoke-static {v9, v10, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v7, p0, Lua/tehnika/monitor/MainActivity;->Q:Landroid/view/View;

    invoke-virtual {v7, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object v4, p0, Lua/tehnika/monitor/MainActivity;->Q:Landroid/view/View;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_b
    invoke-virtual {p0, v2}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    iget-object v4, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    invoke-virtual {v4}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    invoke-virtual {v4, v3}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    invoke-virtual {v4, v0}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    invoke-virtual {v4, v0}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    invoke-virtual {v4, v0}, Landroid/webkit/WebSettings;->setSupportMultipleWindows(Z)V

    invoke-virtual {v4, v3}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    invoke-virtual {v4, v3}, Landroid/webkit/WebSettings;->setMixedContentMode(I)V

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->m()V

    iget-object v3, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    invoke-virtual {v3, v5}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    iget-object v3, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    new-instance v4, La/X0;

    invoke-direct {v4, p0}, La/X0;-><init>(Lua/tehnika/monitor/MainActivity;)V

    const-string v5, "Native"

    invoke-virtual {v3, v4, v5}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    new-instance v4, La/M0;

    invoke-direct {v4, p0}, La/M0;-><init>(Lua/tehnika/monitor/MainActivity;)V

    invoke-virtual {v3, v4}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v3

    const/16 v4, 0x1e

    if-lt p1, v4, :cond_c

    invoke-static {v3}, La/p0;->e(Landroid/view/Window;)V

    goto :goto_6

    :cond_c
    invoke-virtual {v3}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v4

    const/16 v5, 0x700

    invoke-virtual {v4, v5}, Landroid/view/View;->setSystemUiVisibility(I)V

    :goto_6
    invoke-virtual {v3, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    invoke-virtual {v3, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    const/16 v0, 0x1c

    if-lt p1, v0, :cond_d

    invoke-static {v3}, La/r0;->b(Landroid/view/Window;)V

    :cond_d
    const/16 v0, 0x1d

    if-lt p1, v0, :cond_e

    invoke-static {v3}, La/q0;->b(Landroid/view/Window;)V

    invoke-static {v3}, La/q0;->d(Landroid/view/Window;)V

    :cond_e
    new-instance v0, La/v0;

    invoke-direct {v0, p0}, La/v0;-><init>(Lua/tehnika/monitor/MainActivity;)V

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    invoke-virtual {v2}, Landroid/view/View;->requestApplyInsets()V

    if-lt p1, v1, :cond_f

    invoke-static {p0}, La/o0;->b(Lua/tehnika/monitor/MainActivity;)Landroid/window/OnBackInvokedDispatcher;

    move-result-object p1

    new-instance v0, La/s0;

    invoke-direct {v0, p0}, La/s0;-><init>(Lua/tehnika/monitor/MainActivity;)V

    invoke-static {p1, v0}, La/o0;->c(Landroid/window/OnBackInvokedDispatcher;La/s0;)V

    :cond_f
    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    const-string v0, "https://appassets.androidplatform.net/assets/index.html"

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method public onDestroy()V
    .locals 6

    const/4 v0, 0x0

    iput-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->i:Z

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->q()V

    invoke-virtual {p0, v0}, Lua/tehnika/monitor/MainActivity;->p(Z)V

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->y:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->t:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->C:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    const-string v1, "connectivity"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager;

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->E:La/K0;

    iget-object v3, p0, Lua/tehnika/monitor/MainActivity;->F:La/L0;

    const/4 v4, 0x2

    new-array v5, v4, [Landroid/net/ConnectivityManager$NetworkCallback;

    aput-object v2, v5, v0

    const/4 v2, 0x1

    aput-object v3, v5, v2

    :goto_0
    if-lt v0, v4, :cond_2

    const/4 v0, 0x0

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->F:La/L0;

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->E:La/K0;

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, La/m1;->close()V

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
    .locals 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->R:Z

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, p0, Lua/tehnika/monitor/MainActivity;->S:J

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->o()V

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    iget-boolean v1, v1, La/V1;->e:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->X:La/y;

    invoke-virtual {p0, v1}, Lua/tehnika/monitor/MainActivity;->R(La/y;)V

    :cond_0
    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->P()V

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->Q:Landroid/view/View;

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->Q:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->P:Landroid/app/AlertDialog;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_2
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 10

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const-string p2, "permission"

    const/4 v0, 0x2

    const/16 v1, 0x29

    const/4 v2, 0x0

    if-ne p1, v1, :cond_7

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->g:La/x;

    iput-boolean v2, v1, La/x;->a:Z

    iget-object v3, v1, La/x;->c:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Runnable;

    const/4 v4, 0x0

    iput-object v4, v1, La/x;->c:Ljava/lang/Object;

    if-nez v3, :cond_0

    goto/16 :goto_2

    :cond_0
    iget-object v5, v1, La/x;->d:Ljava/lang/Object;

    check-cast v5, [Ljava/lang/String;

    array-length v6, v5

    move v7, v2

    :goto_0
    if-lt v7, v6, :cond_1

    iget-object v4, v1, La/x;->d:Ljava/lang/Object;

    check-cast v4, [Ljava/lang/String;

    invoke-virtual {v1, v4, v3}, La/x;->i([Ljava/lang/String;Ljava/lang/Runnable;)V

    goto :goto_2

    :cond_1
    aget-object v8, v5, v7

    iget-object v9, v1, La/x;->e:Ljava/lang/Object;

    check-cast v9, [Ljava/lang/String;

    invoke-static {v9}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    invoke-interface {v9, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_6

    iget-object v9, v1, La/x;->b:Ljava/lang/Object;

    check-cast v9, La/F0;

    iget-object v9, v9, La/F0;->a:Ljava/lang/Object;

    check-cast v9, Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v9, v8}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v8

    if-nez v8, :cond_2

    goto :goto_1

    :cond_2
    iget-object v1, v9, Lua/tehnika/monitor/MainActivity;->n:La/l;

    if-eqz v1, :cond_3

    iget-object v3, v1, La/l;->d:La/I1;

    invoke-virtual {v3}, La/I1;->d()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-virtual {v3}, La/I1;->b()I

    move-result v3

    if-eq v3, v0, :cond_7

    const/4 v3, 0x1

    iput-boolean v3, v1, La/l;->w:Z

    const-string v3, "skip"

    invoke-virtual {v1, v3, p2}, La/l;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_3
    iget-object v1, v9, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    if-eqz v1, :cond_4

    invoke-static {v9}, Lua/tehnika/monitor/MainActivity;->g(Lua/tehnika/monitor/MainActivity;)V

    goto :goto_2

    :cond_4
    iget-boolean v1, v9, Lua/tehnika/monitor/MainActivity;->l:Z

    const-string v3, "permission-denied"

    if-eqz v1, :cond_5

    invoke-virtual {v9, v2}, Lua/tehnika/monitor/MainActivity;->p(Z)V

    const-string v1, "Android \u043d\u0435 \u043d\u0430\u0434\u0430\u0432 \u0434\u043e\u0441\u0442\u0443\u043f \u0434\u043e \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u0457 \u043c\u0435\u0440\u0435\u0436\u0456"

    invoke-virtual {v9, v3, v1, v4, v4}, Lua/tehnika/monitor/MainActivity;->z(Ljava/lang/String;Ljava/lang/String;La/e0;La/f0;)V

    goto :goto_2

    :cond_5
    iput-boolean v2, v9, Lua/tehnika/monitor/MainActivity;->j:Z

    const-string v1, "Android \u043d\u0435 \u043d\u0430\u0434\u0430\u0432 \u0434\u043e\u0441\u0442\u0443\u043f \u0434\u043e \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u0457 \u043c\u0435\u0440\u0435\u0436\u0456. \u041f\u043e\u0432\u0442\u043e\u0440\u0438 \u043f\u0456\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u043d\u044f"

    invoke-virtual {v9, v3, v1}, Lua/tehnika/monitor/MainActivity;->Y(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_6
    :goto_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_7
    :goto_2
    const/16 v1, 0x69

    if-ne p1, v1, :cond_c

    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->n:La/l;

    if-eqz p1, :cond_c

    iget-object v1, p1, La/l;->d:La/I1;

    invoke-virtual {v1}, La/I1;->d()Z

    move-result v3

    if-eqz v3, :cond_c

    invoke-virtual {v1}, La/I1;->b()I

    move-result v1

    if-ne v1, v0, :cond_c

    const-string v0, "blePermission"

    iget-object v1, p1, La/l;->q:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    goto :goto_4

    :cond_8
    array-length v0, p3

    if-nez v0, :cond_9

    invoke-virtual {p1, p2}, La/l;->h(Ljava/lang/String;)V

    return-void

    :cond_9
    array-length v0, p3

    :goto_3
    if-lt v2, v0, :cond_a

    iget-object p1, p1, La/l;->k:La/v;

    iget-object p2, p1, La/v;->e:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->clear()V

    iget-object p2, p1, La/v;->c:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->clear()V

    new-instance p2, La/n;

    const/4 p3, 0x0

    invoke-direct {p2, p1, p3}, La/n;-><init>(La/v;I)V

    invoke-virtual {p1, p2}, La/v;->e(Ljava/lang/Runnable;)V

    return-void

    :cond_a
    aget v1, p3, v2

    if-eqz v1, :cond_b

    invoke-virtual {p1, p2}, La/l;->h(Ljava/lang/String;)V

    return-void

    :cond_b
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_c
    :goto_4
    return-void
.end method

.method public onResume()V
    .locals 9

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->i:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-static {p0}, La/Q;->d(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->d0:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v2, "onWidgetEnabled"

    invoke-virtual {p0, v2, v0, v1}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;Ljava/lang/Object;La/t0;)V

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->h:Z

    iput-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->R:Z

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, La/k0;->c(I)V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, p0, Lua/tehnika/monitor/MainActivity;->S:J

    const-wide/16 v6, 0x0

    cmp-long v8, v4, v6

    if-gez v8, :cond_1

    goto :goto_0

    :cond_1
    sub-long v4, v2, v4

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    :goto_0
    const-wide/16 v4, -0x1

    iput-wide v4, p0, Lua/tehnika/monitor/MainActivity;->S:J

    iget-object v4, p0, Lua/tehnika/monitor/MainActivity;->Q:Landroid/view/View;

    if-eqz v4, :cond_2

    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    iget-object v4, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    if-eqz v4, :cond_3

    invoke-virtual {v4}, Landroid/webkit/WebView;->onResume()V

    iget-object v4, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    invoke-virtual {v4}, Landroid/webkit/WebView;->resumeTimers()V

    :cond_3
    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->P()V

    iget-boolean v4, p0, Lua/tehnika/monitor/MainActivity;->i:Z

    if-nez v4, :cond_4

    goto :goto_3

    :cond_4
    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->H()Z

    move-result v4

    if-eqz v4, :cond_8

    iget-object v4, p0, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    if-nez v4, :cond_8

    iget-object v4, p0, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    if-nez v4, :cond_5

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    invoke-virtual {v0, v6, v7}, La/m1;->l(J)Z

    move-result v0

    if-eqz v0, :cond_8

    goto :goto_1

    :cond_5
    iget-object v4, v4, La/d1;->c:[La/m1;

    const/4 v5, 0x0

    aget-object v4, v4, v5

    invoke-virtual {v4, v6, v7}, La/m1;->l(J)Z

    move-result v4

    if-nez v4, :cond_6

    iget-object v4, p0, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    iget-object v4, v4, La/d1;->c:[La/m1;

    aget-object v0, v4, v0

    invoke-virtual {v0, v6, v7}, La/m1;->l(J)Z

    move-result v0

    if-eqz v0, :cond_8

    :cond_6
    :goto_1
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    const/4 v4, 0x3

    invoke-virtual {v0, v4}, La/k0;->c(I)V

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->o()V

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    if-nez v0, :cond_7

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    invoke-virtual {v0}, La/m1;->n()V

    goto :goto_2

    :cond_7
    invoke-virtual {v0}, La/d1;->b()V

    :cond_8
    :goto_2
    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->d0()V

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v2, "onAppResumed"

    invoke-virtual {p0, v2, v0, v1}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;Ljava/lang/Object;La/t0;)V

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->n:La/l;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, La/l;->w()V

    :cond_9
    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->r()V

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->g:La/x;

    iget-boolean v0, v0, La/x;->a:Z

    if-nez v0, :cond_a

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->n()V

    :cond_a
    :goto_3
    return-void
.end method

.method public onStart()V
    .locals 3

    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    sget-object v0, Lua/tehnika/monitor/WidgetRefresh;->a:Ljava/util/concurrent/ScheduledExecutorService;

    const-class v0, Lua/tehnika/monitor/WidgetRefresh;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lua/tehnika/monitor/WidgetRefresh;->d:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    sget-object v1, Lua/tehnika/monitor/WidgetRefresh;->c:La/S1;

    if-eqz v1, :cond_0

    sget-object v1, Lua/tehnika/monitor/WidgetRefresh;->c:La/S1;

    const/4 v2, 0x1

    iput-boolean v2, v1, La/S1;->c:Z

    sget-object v1, Lua/tehnika/monitor/WidgetRefresh;->c:La/S1;

    invoke-virtual {v1}, La/S1;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :cond_0
    :goto_0
    monitor-exit v0

    return-void

    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public onStop()V
    .locals 6

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->T:La/u0;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lua/tehnika/monitor/MainActivity;->S:J

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, La/k0;->c(I)V

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, La/d1;->b()V

    :cond_0
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->n:La/l;

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    iget-object v3, v0, La/l;->d:La/I1;

    invoke-virtual {v3}, La/I1;->d()Z

    move-result v4

    const-string v5, "paused"

    if-eqz v4, :cond_1

    iget-boolean v4, v0, La/l;->x:Z

    if-nez v4, :cond_1

    const-string v4, "stop"

    invoke-virtual {v0, v4, v5}, La/l;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    iget-boolean v4, v0, La/l;->y:Z

    if-eqz v4, :cond_3

    iget-object v4, v0, La/l;->k:La/v;

    invoke-virtual {v4}, La/v;->j()V

    invoke-virtual {v3}, La/I1;->c()I

    iput-boolean v1, v0, La/l;->z:Z

    const/4 v3, 0x1

    iput-boolean v3, v0, La/l;->A:Z

    invoke-virtual {v0, v5, v1, v1}, La/l;->A(Ljava/lang/String;II)V

    goto :goto_0

    :cond_2
    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-eqz v0, :cond_3

    invoke-virtual {p0, v1}, Lua/tehnika/monitor/MainActivity;->p(Z)V

    const-string v0, "paused"

    const-string v3, "\u041f\u043e\u0448\u0443\u043a \u043f\u0440\u0438\u0437\u0443\u043f\u0438\u043d\u0435\u043d\u043e. \u041d\u0430\u0442\u0438\u0441\u043d\u0438 \u00ab\u041f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u0438 \u043f\u043e\u0448\u0443\u043a\u00bb"

    invoke-virtual {p0, v0, v3, v2, v2}, Lua/tehnika/monitor/MainActivity;->z(Ljava/lang/String;Ljava/lang/String;La/e0;La/f0;)V

    :cond_3
    :goto_0
    iput-boolean v1, p0, Lua/tehnika/monitor/MainActivity;->h:Z

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->o()V

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, La/m1;->n()V

    :cond_4
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->g:La/x;

    if-eqz v0, :cond_5

    iput-object v2, v0, La/x;->c:Ljava/lang/Object;

    new-array v1, v1, [Ljava/lang/String;

    iput-object v1, v0, La/x;->d:Ljava/lang/Object;

    :cond_5
    const-string v0, "onAppPaused"

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0, v1, v2}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;Ljava/lang/Object;La/t0;)V

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/webkit/WebView;->onPause()V

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->pauseTimers()V

    :cond_6
    sget-object v0, Lua/tehnika/monitor/WidgetRefresh;->a:Ljava/util/concurrent/ScheduledExecutorService;

    const-class v0, Lua/tehnika/monitor/WidgetRefresh;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lua/tehnika/monitor/WidgetRefresh;->d:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    return-void

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public final p(Z)V
    .locals 7

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->n:La/l;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, La/l;->v()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->o:Ljava/lang/String;

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->n:La/l;

    iput-boolean v2, v0, La/l;->v:Z

    iget-object v3, v0, La/l;->d:La/I1;

    invoke-virtual {v3}, La/I1;->c()I

    invoke-virtual {v0}, La/l;->u()V

    iget-object v3, v0, La/l;->i:Landroid/os/Handler;

    invoke-virtual {v3, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, v0, La/l;->h:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    iput-object v1, p0, Lua/tehnika/monitor/MainActivity;->n:La/l;

    :cond_0
    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->o()V

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->q()V

    :cond_1
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->r:La/G1;

    monitor-enter v0

    :try_start_0
    iget-wide v3, v0, La/G1;->a:J

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    iput-wide v3, v0, La/G1;->a:J

    const/4 v3, 0x0

    iput-boolean v3, v0, La/G1;->d:Z

    const-string v4, ""

    iput-object v4, v0, La/G1;->b:Ljava/lang/String;

    invoke-virtual {v0}, La/G1;->c()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    iput-boolean v3, p0, Lua/tehnika/monitor/MainActivity;->l:Z

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->z:La/e0;

    iput-object v1, p0, Lua/tehnika/monitor/MainActivity;->z:La/e0;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, La/e0;->b()V

    :cond_2
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->D:La/U1;

    if-eqz v0, :cond_5

    iget-object v4, v0, La/U1;->e:La/e0;

    if-eqz v4, :cond_3

    invoke-virtual {v4}, La/e0;->b()V

    :cond_3
    iget-object v0, v0, La/U1;->f:La/e0;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, La/e0;->b()V

    :cond_4
    iput-object v1, p0, Lua/tehnika/monitor/MainActivity;->D:La/U1;

    :cond_5
    iput-object v1, p0, Lua/tehnika/monitor/MainActivity;->A:La/W1;

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->g:La/x;

    iput-object v1, v0, La/x;->c:Ljava/lang/Object;

    new-array v4, v3, [Ljava/lang/String;

    iput-object v4, v0, La/x;->d:Ljava/lang/Object;

    if-eqz p1, :cond_9

    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->M:La/w;

    iget-object p1, p1, La/w;->a:Ljava/lang/Object;

    check-cast p1, La/y;

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->q:La/z;

    invoke-virtual {v0}, La/z;->c()V

    iput-object v1, p0, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->X:La/y;

    if-ne v0, p1, :cond_6

    if-nez p1, :cond_7

    :cond_6
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    invoke-virtual {v0}, La/m1;->n()V

    :cond_7
    iput-object p1, p0, Lua/tehnika/monitor/MainActivity;->X:La/y;

    iput-object p1, p0, Lua/tehnika/monitor/MainActivity;->Y:La/y;

    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->X:La/y;

    if-eqz p1, :cond_8

    goto :goto_0

    :cond_8
    move v2, v3

    :goto_0
    iput-boolean v2, p0, Lua/tehnika/monitor/MainActivity;->j:Z

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->n()V

    :cond_9
    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final q()V
    .locals 5

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    iput-object v1, p0, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    iget-object v0, v0, La/d1;->c:[La/m1;

    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-lt v3, v2, :cond_1

    iput-object v1, p0, Lua/tehnika/monitor/MainActivity;->Z:La/y;

    iput-object v1, p0, Lua/tehnika/monitor/MainActivity;->a0:La/B;

    return-void

    :cond_1
    aget-object v4, v0, v3

    invoke-virtual {v4}, La/m1;->close()V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method public final r()V
    .locals 3

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->c0:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->R:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->g0()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->c0:Z

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v1, 0x0

    const-string v2, "onWifiEnabled"

    invoke-virtual {p0, v2, v0, v1}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;Ljava/lang/Object;La/t0;)V

    :cond_0
    return-void
.end method

.method public final t()Z
    .locals 4

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->A()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v0, p0}, La/V1;->a(Landroid/content/Context;)Z

    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_1

    return v1

    :catch_0
    :cond_1
    return v2
.end method

.method public final u(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 7

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v0, :cond_6

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v0, :cond_6

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->a0()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    :cond_0
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    if-eqz p3, :cond_1

    const/16 v1, 0x1c

    goto :goto_0

    :cond_1
    const/16 v1, 0x1b

    :goto_0
    invoke-virtual {v0, v1}, La/k0;->c(I)V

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

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->q()V

    invoke-virtual {p0, v0}, Lua/tehnika/monitor/MainActivity;->p(Z)V

    iget-object v3, p0, Lua/tehnika/monitor/MainActivity;->q:La/z;

    invoke-virtual {v3}, La/z;->c()V

    iput-object v1, p0, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    iget-object v3, p0, Lua/tehnika/monitor/MainActivity;->M:La/w;

    iget-object v3, v3, La/w;->a:Ljava/lang/Object;

    check-cast v3, La/y;

    iput-object v3, p0, Lua/tehnika/monitor/MainActivity;->X:La/y;

    iput-object v3, p0, Lua/tehnika/monitor/MainActivity;->Y:La/y;

    iget-object v3, p0, Lua/tehnika/monitor/MainActivity;->X:La/y;

    if-eqz v3, :cond_3

    move v0, v2

    :cond_3
    iput-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->j:Z

    iput-boolean v2, p0, Lua/tehnika/monitor/MainActivity;->l:Z

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    invoke-virtual {v0}, La/m1;->n()V

    iput-object p2, p0, Lua/tehnika/monitor/MainActivity;->m:Ljava/lang/String;

    iput p1, p0, Lua/tehnika/monitor/MainActivity;->K:I

    iput-boolean p3, p0, Lua/tehnika/monitor/MainActivity;->L:Z

    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->r:La/G1;

    monitor-enter p1

    :try_start_1
    iget-wide v3, p1, La/G1;->a:J

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    iput-wide v3, p1, La/G1;->a:J

    iput-object p2, p1, La/G1;->b:Ljava/lang/String;

    iput-boolean v2, p1, La/G1;->d:Z

    invoke-virtual {p1}, La/G1;->c()V

    iget-wide v2, p1, La/G1;->a:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p1

    iput-wide v2, p0, Lua/tehnika/monitor/MainActivity;->J:J

    const-string p1, "scanning"

    const-string p3, "\u0412\u0438\u0437\u043d\u0430\u0447\u0430\u044e \u043f\u0456\u0434\u043c\u0435\u0440\u0435\u0436\u0443\u2026"

    invoke-virtual {p0, p1, p3, v1, v1}, Lua/tehnika/monitor/MainActivity;->z(Ljava/lang/String;Ljava/lang/String;La/e0;La/f0;)V

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->A()Z

    move-result p1

    if-eqz p1, :cond_4

    iget-wide v0, p0, Lua/tehnika/monitor/MainActivity;->J:J

    invoke-virtual {p0, v0, v1, p2}, Lua/tehnika/monitor/MainActivity;->c0(JLjava/lang/String;)V

    return-void

    :cond_4
    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->I()V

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
    invoke-virtual {p0, v0}, Lua/tehnika/monitor/MainActivity;->p(Z)V

    iput-object p2, p0, Lua/tehnika/monitor/MainActivity;->m:Ljava/lang/String;

    iput-boolean p3, p0, Lua/tehnika/monitor/MainActivity;->L:Z

    const-string p1, "error"

    const-string p2, "\u041f\u043e\u0440\u0442 \u043c\u0430\u0454 \u0431\u0443\u0442\u0438 \u0432\u0456\u0434 1 \u0434\u043e 65535"

    invoke-virtual {p0, p1, p2, v1, v1}, Lua/tehnika/monitor/MainActivity;->z(Ljava/lang/String;Ljava/lang/String;La/e0;La/f0;)V

    :cond_6
    :goto_1
    return-void
.end method

.method public final v(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->w()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "action"

    invoke-static {v0, v1, p1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "error"

    invoke-static {v0, p1, p2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p1, 0x0

    const-string p2, "onDisplayPreferences"

    invoke-virtual {p0, p2, v0, p1}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;Ljava/lang/Object;La/t0;)V

    return-void
.end method

.method public final w()Lorg/json/JSONObject;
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

    iget-object v3, p0, Lua/tehnika/monitor/MainActivity;->M:La/w;

    invoke-virtual {v3}, La/w;->h()Ljava/util/ArrayList;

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

    iget-boolean v3, p0, Lua/tehnika/monitor/MainActivity;->N:Z

    if-eqz v3, :cond_1

    goto :goto_2

    :cond_1
    const/4 v5, 0x3

    :goto_2
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v7, v3}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_2
    const-string v3, "poll"

    invoke-static {v0, v3, v1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "counts"

    invoke-static {v0, v1, v2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->a0()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "simple"

    invoke-static {v0, v2, v1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0

    :cond_3
    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v3, v3, 0x1

    check-cast v8, La/y;

    if-nez v8, :cond_4

    goto :goto_3

    :cond_4
    invoke-virtual {v8}, La/y;->b()Ljava/lang/String;

    move-result-object v7

    :goto_3
    invoke-virtual {p0, v8}, Lua/tehnika/monitor/MainActivity;->e0(La/y;)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v2, v7, v8}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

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

    invoke-static {v1, v7, v8}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_6
    const-string v7, "tiles."

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-virtual {v6, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v2, v5, v4}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    goto/16 :goto_0
.end method

.method public final x(Ljava/lang/String;Ljava/lang/Object;La/t0;)V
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

    invoke-virtual {v0, p1, p3}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_6
    :goto_3
    return-void
.end method

.method public final y(La/U1;)V
    .locals 11

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "requestId"

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->m:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "transport"

    const-string v2, "v5"

    invoke-static {v0, v1, v2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-boolean v1, p1, La/U1;->h:Z

    if-eqz v1, :cond_0

    const-string v1, "done"

    goto :goto_0

    :cond_0
    const-string v1, "scanning"

    :goto_0
    const-string v2, "phase"

    invoke-static {v0, v2, v1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v1, p1, La/U1;->c:La/W1;

    iget-object v2, p1, La/U1;->f:La/e0;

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

    invoke-static {v0, v3, v1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const/4 v1, 0x0

    iget-object v3, p1, La/U1;->e:La/e0;

    if-nez v3, :cond_3

    move v4, v1

    goto :goto_2

    :cond_3
    iget-object v4, v3, La/e0;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v4

    :goto_2
    if-nez v2, :cond_4

    move v5, v1

    goto :goto_3

    :cond_4
    iget-object v5, v2, La/e0;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v5

    :goto_3
    add-int/2addr v4, v5

    if-nez v3, :cond_5

    move v5, v1

    goto :goto_4

    :cond_5
    iget-object v5, v3, La/e0;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v5

    invoke-virtual {v3}, La/e0;->h()I

    move-result v6

    sub-int/2addr v5, v6

    :goto_4
    sub-int/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "checked"

    invoke-static {v0, v5, v4}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    if-nez v3, :cond_6

    move v4, v1

    goto :goto_5

    :cond_6
    iget-object v4, v3, La/e0;->b:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    :goto_5
    if-nez v2, :cond_7

    move v5, v1

    goto :goto_6

    :cond_7
    iget-object v5, v2, La/e0;->b:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    :goto_6
    add-int/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "total"

    invoke-static {v0, v5, v4}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v5, "vpn"

    invoke-static {v0, v5, v4}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v4, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    const-string v5, "vpnLan"

    const-string v6, ""

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "subnet"

    invoke-static {v0, v5, v4}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-boolean v4, p1, La/U1;->h:Z

    iget-object v5, p1, La/U1;->d:La/x;

    if-nez v4, :cond_8

    const-string v4, "\u0428\u0443\u043a\u0430\u044e \u043b\u043e\u0433\u0435\u0440\u0438\u2026"

    goto :goto_8

    :cond_8
    if-eqz v3, :cond_9

    invoke-virtual {v3}, La/e0;->p()Z

    move-result v4

    if-eqz v4, :cond_9

    const-string v4, "\u041d\u0435 \u0432\u0434\u0430\u043b\u043e\u0441\u044f \u043f\u0435\u0440\u0435\u0432\u0456\u0440\u0438\u0442\u0438 \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u0443 \u043c\u0435\u0440\u0435\u0436\u0443"

    goto :goto_8

    :cond_9
    if-nez v2, :cond_a

    const-string v4, "VPN \u043d\u0435 \u043d\u0430\u0434\u0430\u0432 \u043e\u043a\u0440\u0435\u043c\u043e\u0457 \u043f\u0456\u0434\u043c\u0435\u0440\u0435\u0436\u0456."

    goto :goto_8

    :cond_a
    iget-boolean v4, p1, La/U1;->i:Z

    if-nez v4, :cond_c

    iget-boolean v4, v5, La/x;->a:Z

    if-eqz v4, :cond_b

    goto :goto_7

    :cond_b
    const-string v4, "\u041f\u043e\u0448\u0443\u043a \u0437\u0430\u0432\u0435\u0440\u0448\u0435\u043d\u043e"

    goto :goto_8

    :cond_c
    :goto_7
    const-string v4, "\u041f\u0435\u0440\u0435\u0432\u0456\u0440\u0435\u043d\u043e \u0447\u0430\u0441\u0442\u0438\u043d\u0443 \u0430\u0434\u0440\u0435\u0441."

    :goto_8
    const-string v6, "text"

    invoke-static {v0, v6, v4}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {p1}, La/U1;->b()Ljava/util/ArrayList;

    move-result-object v6

    iget-boolean v7, p1, La/U1;->h:Z

    if-eqz v7, :cond_14

    iget-boolean v7, p1, La/U1;->i:Z

    const/4 v8, 0x1

    if-nez v7, :cond_d

    iget-boolean v7, v5, La/x;->a:Z

    if-nez v7, :cond_d

    move v7, v1

    goto :goto_9

    :cond_d
    move v7, v8

    :goto_9
    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v9

    iget-object v10, p0, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v7, :cond_f

    if-nez v9, :cond_e

    const/16 v7, 0x22

    goto :goto_a

    :cond_e
    const/16 v7, 0x21

    goto :goto_a

    :cond_f
    if-nez v9, :cond_10

    const/16 v7, 0x20

    goto :goto_a

    :cond_10
    const/16 v7, 0x1f

    :goto_a
    invoke-virtual {v10, v7}, La/k0;->c(I)V

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    if-eqz v3, :cond_11

    invoke-virtual {v3}, La/e0;->o()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_11
    if-eqz v2, :cond_12

    invoke-virtual {v2}, La/e0;->o()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_12
    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->M:La/w;

    iget-object v2, v2, La/w;->a:Ljava/lang/Object;

    check-cast v2, La/y;

    invoke-virtual {v10, v2, v7}, La/k0;->f(La/y;Ljava/util/ArrayList;)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "savedAmbiguous"

    invoke-static {v0, v3, v2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-boolean p1, p1, La/U1;->i:Z

    if-nez p1, :cond_13

    iget-boolean p1, v5, La/x;->a:Z

    if-nez p1, :cond_13

    move v8, v1

    :cond_13
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v2, "timeLimited"

    invoke-static {v0, v2, p1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_14
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result p1

    :goto_b
    if-lt v1, p1, :cond_15

    const-string p1, "items"

    invoke-static {v0, p1, v4}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p1, 0x0

    const-string v1, "onLanScan"

    invoke-virtual {p0, v1, v0, p1}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;Ljava/lang/Object;La/t0;)V

    return-void

    :cond_15
    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    check-cast v2, La/P1;

    iget-object v3, v2, La/P1;->b:La/b0;

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    const-string v7, "route"

    iget-object v2, v2, La/P1;->a:Ljava/lang/String;

    invoke-static {v5, v7, v2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v2, v3, La/b0;->a:Ljava/lang/String;

    const-string v7, "host"

    invoke-static {v5, v7, v2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "source"

    iget-object v7, v3, La/b0;->e:Ljava/lang/String;

    invoke-static {v5, v2, v7}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "serial"

    iget-object v7, v3, La/b0;->b:Ljava/lang/String;

    invoke-static {v5, v2, v7}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "kind"

    iget-object v7, v3, La/b0;->c:Ljava/lang/String;

    invoke-static {v5, v2, v7}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "name"

    iget-object v7, v3, La/b0;->d:Ljava/lang/String;

    invoke-static {v5, v2, v7}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v3}, La/b0;->a()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "early"

    invoke-static {v5, v3, v2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_b
.end method

.method public final z(Ljava/lang/String;Ljava/lang/String;La/e0;La/f0;)V
    .locals 6

    const-string v0, "error"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->g0()I

    move-result v1

    if-ne v1, v3, :cond_1

    iget-boolean v1, p0, Lua/tehnika/monitor/MainActivity;->L:Z

    if-nez v1, :cond_0

    const-string v1, "connectivity"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager;

    invoke-static {v1}, Lua/tehnika/monitor/MainActivity;->l(Landroid/net/ConnectivityManager;)Z

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    move v1, v3

    goto :goto_0

    :cond_1
    move v1, v2

    :goto_0
    if-eqz v1, :cond_2

    iget-object p2, p0, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    const/16 v4, 0x11

    invoke-virtual {p2, v4}, La/k0;->c(I)V

    iput-boolean v3, p0, Lua/tehnika/monitor/MainActivity;->c0:Z

    const-string p2, "Wi-Fi \u0432\u0438\u043c\u043a\u043d\u0435\u043d\u043e"

    :cond_2
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    const/16 v4, 0x1d

    invoke-virtual {v0, v4}, La/k0;->c(I)V

    goto :goto_2

    :cond_3
    const-string v0, "done"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    if-eqz p3, :cond_7

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    iget-boolean v4, p3, La/e0;->r:Z

    invoke-virtual {p3}, La/e0;->o()Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v4, :cond_5

    if-nez v5, :cond_4

    const/16 v4, 0x22

    goto :goto_1

    :cond_4
    const/16 v4, 0x21

    goto :goto_1

    :cond_5
    if-nez v5, :cond_6

    const/16 v4, 0x20

    goto :goto_1

    :cond_6
    const/16 v4, 0x1f

    :goto_1
    invoke-virtual {v0, v4}, La/k0;->c(I)V

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->L:Z

    if-nez v0, :cond_9

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    iget-object v4, p0, Lua/tehnika/monitor/MainActivity;->M:La/w;

    iget-object v4, v4, La/w;->a:Ljava/lang/Object;

    check-cast v4, La/y;

    invoke-virtual {p3}, La/e0;->o()Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, La/k0;->f(La/y;Ljava/util/ArrayList;)Z

    goto :goto_2

    :cond_7
    const-string v0, "cancelled"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    const/16 v4, 0x1e

    invoke-virtual {v0, v4}, La/k0;->c(I)V

    goto :goto_2

    :cond_8
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    invoke-virtual {v0, p1}, La/k0;->g(Ljava/lang/String;)V

    :cond_9
    :goto_2
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "requestId"

    iget-object v5, p0, Lua/tehnika/monitor/MainActivity;->m:Ljava/lang/String;

    invoke-static {v0, v4, v5}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-boolean v4, p0, Lua/tehnika/monitor/MainActivity;->L:Z

    if-eqz v4, :cond_a

    const-string v4, "modbus-tcp"

    goto :goto_3

    :cond_a
    const-string v4, "v5"

    :goto_3
    const-string v5, "transport"

    invoke-static {v0, v5, v4}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget v4, p0, Lua/tehnika/monitor/MainActivity;->K:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "port"

    invoke-static {v0, v5, v4}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v4, "phase"

    invoke-static {v0, v4, p1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    if-eqz v1, :cond_b

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v1, "wifiDisabled"

    invoke-static {v0, v1, p1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_b
    const-string p1, "text"

    invoke-static {v0, p1, p2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    if-nez p4, :cond_c

    const-string p1, ""

    goto :goto_4

    :cond_c
    iget-object p1, p4, La/f0;->b:Ljava/lang/String;

    :goto_4
    const-string p2, "network"

    invoke-static {v0, p2, p1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    if-nez p3, :cond_d

    move p1, v2

    goto :goto_5

    :cond_d
    invoke-virtual {p3}, La/e0;->h()I

    move-result p1

    :goto_5
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "checked"

    invoke-static {v0, p2, p1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    if-nez p3, :cond_e

    move p1, v2

    goto :goto_6

    :cond_e
    iget-object p1, p3, La/e0;->b:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    :goto_6
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "total"

    invoke-static {v0, p2, p1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    if-eqz p4, :cond_f

    iget-boolean p1, p4, La/f0;->f:Z

    if-eqz p1, :cond_f

    move p1, v3

    goto :goto_7

    :cond_f
    move p1, v2

    :goto_7
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string p2, "limited"

    invoke-static {v0, p2, p1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    if-eqz p3, :cond_10

    iget-boolean p1, p3, La/e0;->r:Z

    if-eqz p1, :cond_10

    goto :goto_8

    :cond_10
    move v3, v2

    :goto_8
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string p2, "timeLimited"

    invoke-static {v0, p2, p1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    if-eqz p3, :cond_14

    invoke-virtual {p3}, La/e0;->o()Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p3

    :goto_9
    if-lt v2, p3, :cond_11

    goto :goto_a

    :cond_11
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p4

    add-int/lit8 v2, v2, 0x1

    check-cast p4, La/b0;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    iget-object v3, p4, La/b0;->a:Ljava/lang/String;

    const-string v4, "host"

    invoke-static {v1, v4, v3}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v3, "serial"

    iget-object v4, p4, La/b0;->b:Ljava/lang/String;

    invoke-static {v1, v3, v4}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v3, "kind"

    iget-object v4, p4, La/b0;->c:Ljava/lang/String;

    invoke-static {v1, v3, v4}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v3, "name"

    iget-object v4, p4, La/b0;->d:Ljava/lang/String;

    invoke-static {v1, v3, v4}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v3, "source"

    iget-object v4, p4, La/b0;->e:Ljava/lang/String;

    invoke-static {v1, v3, v4}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-boolean v3, p0, Lua/tehnika/monitor/MainActivity;->L:Z

    if-nez v3, :cond_12

    invoke-virtual {p4}, La/b0;->a()Z

    move-result v3

    if-eqz v3, :cond_12

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v4, "early"

    invoke-static {v1, v4, v3}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_12
    iget-boolean v3, p0, Lua/tehnika/monitor/MainActivity;->L:Z

    if-eqz v3, :cond_13

    iget p4, p4, La/b0;->f:I

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-static {v1, v5, p4}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_13
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_9

    :cond_14
    :goto_a
    const-string p2, "items"

    invoke-static {v0, p2, p1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p1, 0x0

    const-string p2, "onLanScan"

    invoke-virtual {p0, p2, v0, p1}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;Ljava/lang/Object;La/t0;)V

    return-void
.end method
