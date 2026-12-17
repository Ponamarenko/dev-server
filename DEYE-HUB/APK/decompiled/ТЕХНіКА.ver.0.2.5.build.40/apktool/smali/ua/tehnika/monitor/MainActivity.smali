.class public final Lua/tehnika/monitor/MainActivity;
.super Landroid/app/Activity;
.source "SourceFile"


# static fields
.field public static final synthetic Q:I


# instance fields
.field public final A:Ljava/util/concurrent/CopyOnWriteArraySet;

.field public B:Z

.field public final C:La/i0;

.field public volatile D:J

.field public E:I

.field public F:Z

.field public G:La/D0;

.field public H:Z

.field public final I:La/c0;

.field public J:Landroid/app/AlertDialog;

.field public K:Landroid/view/View;

.field public L:Z

.field public volatile M:La/a;

.field public volatile N:La/a;

.field public O:La/a;

.field public P:La/e;

.field public final a:Landroid/os/Handler;

.field public b:Landroid/webkit/WebView;

.field public c:Lorg/json/JSONObject;

.field public d:Landroid/content/SharedPreferences;

.field public e:La/H0;

.field public f:La/x0;

.field public g:La/I0;

.field public h:Z

.field public i:Z

.field public j:Z

.field public k:Z

.field public l:Z

.field public m:Ljava/lang/String;

.field public n:J

.field public final o:La/b;

.field public final p:La/T0;

.field public final q:La/R0;

.field public final r:Ljava/util/concurrent/ExecutorService;

.field public s:La/S0;

.field public t:J

.field public final u:Ljava/util/concurrent/ExecutorService;

.field public volatile v:La/B;

.field public volatile w:La/W0;

.field public volatile x:La/W0;

.field public y:La/d0;

.field public z:La/d0;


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

    new-instance v1, La/T0;

    invoke-direct {v1}, La/T0;-><init>()V

    iput-object v1, p0, Lua/tehnika/monitor/MainActivity;->p:La/T0;

    new-instance v1, La/R0;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v0, v1, La/R0;->a:Ljava/lang/String;

    iput-object v1, p0, Lua/tehnika/monitor/MainActivity;->q:La/R0;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->r:Ljava/util/concurrent/ExecutorService;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->u:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->A:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v0, La/i0;

    const/4 v1, 0x7

    invoke-direct {v0, p0, v1}, La/i0;-><init>(Ljava/lang/Object;I)V

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->C:La/i0;

    const/16 v0, 0x22c3

    iput v0, p0, Lua/tehnika/monitor/MainActivity;->E:I

    new-instance v0, La/c0;

    invoke-direct {v0}, La/c0;-><init>()V

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->I:La/c0;

    return-void
.end method

.method public static B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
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

.method public static F(La/D0;)Lorg/json/JSONArray;
    .locals 4

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {p0}, La/D0;->b()Ljava/util/ArrayList;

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

    invoke-static {v3}, Lua/tehnika/monitor/MainActivity;->j(La/a;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0
.end method

.method public static M([Ljava/lang/String;)Lorg/json/JSONArray;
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

.method public static a(La/a;La/M0;La/K0;Ljava/util/LinkedHashMap;J)Lorg/json/JSONObject;
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    invoke-static {p0}, Lua/tehnika/monitor/MainActivity;->j(La/a;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v2, "connection"

    invoke-static {v0, v2, p0}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object p0, p1, La/M0;->a:Ljava/lang/String;

    const-string v2, "profile"

    invoke-static {v0, v2, p0}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "profileLabel"

    iget-object p1, p1, La/M0;->b:Ljava/lang/String;

    invoke-static {v0, p0, p1}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object p0, p2, La/K0;->d:Ljava/lang/String;

    const-string p1, "inverterSerial"

    invoke-static {v0, p1, p0}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "nominal"

    iget-object p1, p2, La/K0;->e:Ljava/lang/Double;

    invoke-static {v0, p0, p1}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget p0, p2, La/K0;->b:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "mppts"

    invoke-static {v0, p1, p0}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    const-string p1, "at"

    invoke-static {v0, p1, p0}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {p3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_0

    const-string p0, "values"

    invoke-static {v0, p0, v1}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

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

    invoke-static {v1, p2, p1}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public static b(Lua/tehnika/monitor/MainActivity;)V
    .locals 5

    const/4 v0, 0x0

    iput-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->j:Z

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->f:La/x0;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, La/x0;->b()V

    :goto_0
    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    goto :goto_1

    :cond_0
    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->f:La/x0;

    iget-object v2, v1, La/x0;->c:[La/H0;

    aget-object v2, v2, v0

    iget-wide v2, v2, La/H0;->u:J

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v1, v4, v0, v2, v3}, La/x0;->c(Lorg/json/JSONObject;IJ)V

    const-string v2, "kind"

    const-string v3, "permission-denied"

    invoke-static {v4, v2, v3}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "message"

    const-string v3, "Android \u043d\u0435 \u043d\u0430\u0434\u0430\u0432 \u0434\u043e\u0441\u0442\u0443\u043f \u0434\u043e \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u0457 \u043c\u0435\u0440\u0435\u0436\u0456"

    invoke-static {v4, v2, v3}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v1, v1, La/x0;->f:Lua/tehnika/monitor/MainActivity;

    const-string v2, "onGroupStatus"

    invoke-virtual {v1, v2, v4}, Lua/tehnika/monitor/MainActivity;->o(Ljava/lang/String;Ljava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method public static c(Lua/tehnika/monitor/MainActivity;Landroid/net/Network;)V
    .locals 2

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->w:La/W0;

    iget-boolean v1, p0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    iget-object v1, v0, La/W0;->a:Landroid/net/Network;

    invoke-virtual {p1, v1}, Landroid/net/Network;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v0, v0, La/W0;->b:Landroid/net/Network;

    invoke-virtual {p1, v0}, Landroid/net/Network;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->G()Z

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->v()V

    :cond_1
    return-void
.end method

.method public static d(Landroid/net/ConnectivityManager;)Z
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

.method public static j(La/a;)Lorg/json/JSONObject;
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iget-object v1, p0, La/a;->a:Ljava/lang/String;

    const-string v2, "host"

    invoke-static {v0, v2, v1}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "serial"

    invoke-virtual {p0}, La/a;->d()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-boolean v1, p0, La/a;->c:Z

    if-eqz v1, :cond_0

    const-string v1, "modbus-tcp"

    goto :goto_0

    :cond_0
    const-string v1, "v5"

    :goto_0
    const-string v2, "transport"

    invoke-static {v0, v2, v1}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget v1, p0, La/a;->e:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "port"

    invoke-static {v0, v2, v1}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget v1, p0, La/a;->f:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "unit"

    invoke-static {v0, v2, v1}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "profile"

    iget-object p0, p0, La/a;->b:Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method

.method public static r(La/a;La/a;)Ljava/lang/String;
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

.method public static s(La/a;)Ljava/lang/String;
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

.method public static t(Ljava/util/Map;)Lorg/json/JSONObject;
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

    iget-object v4, v2, La/n;->a:Ljava/lang/Object;

    instance-of v5, v4, Ljava/util/List;

    if-eqz v5, :cond_1

    new-instance v4, Lorg/json/JSONArray;

    iget-object v5, v2, La/n;->a:Ljava/lang/Object;

    check-cast v5, Ljava/util/List;

    invoke-direct {v4, v5}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    :cond_1
    const-string v5, "value"

    invoke-static {v3, v5, v4}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-wide v4, v2, La/n;->b:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const-string v5, "at"

    invoke-static {v3, v5, v4}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v2, v2, La/n;->c:Ljava/lang/Integer;

    if-eqz v2, :cond_2

    const-string v4, "settingWord"

    invoke-static {v3, v4, v2}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_2
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v0, v1, v3}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public static x(Ljava/lang/String;)La/a;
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

.method public static y(Lorg/json/JSONObject;)La/a;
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

    invoke-static {p0}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;)La/a;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final A(Ljava/lang/String;)I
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

.method public final C(JLa/a;)Z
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

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->f:La/x0;

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->L()Z

    move-result v0

    if-nez v0, :cond_2

    if-eqz p3, :cond_2

    iget-boolean v0, p3, La/a;->c:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->M:La/a;

    if-ne v0, p3, :cond_2

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->e:La/H0;

    invoke-virtual {v0, p1, p2, p3}, La/H0;->b(JLa/a;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->q()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "connectivity"

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    invoke-static {p1}, Lua/tehnika/monitor/MainActivity;->d(Landroid/net/ConnectivityManager;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->G:La/D0;

    invoke-virtual {p3}, La/a;->d()Ljava/lang/String;

    move-result-object p2

    iget v0, p3, La/a;->f:I

    invoke-virtual {p1, p2, v0}, La/D0;->a(Ljava/lang/String;I)La/a;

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

.method public final D(La/a;)V
    .locals 3

    invoke-virtual {p0, p1}, Lua/tehnika/monitor/MainActivity;->u(La/a;)[Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1}, Lua/tehnika/monitor/MainActivity;->Q(La/a;)I

    move-result v1

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->f:La/x0;

    if-nez v1, :cond_0

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->e:La/H0;

    goto :goto_0

    :cond_0
    iget-object v1, v1, La/x0;->c:[La/H0;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    :goto_0
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, La/D0;

    invoke-direct {v2, p1, v0}, La/D0;-><init>(La/a;[Ljava/lang/String;)V

    iput-object v2, v1, La/H0;->m:La/D0;

    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->f:La/x0;

    if-eqz p1, :cond_1

    iget-boolean v1, p1, La/x0;->e:Z

    if-eqz v1, :cond_1

    iget-object v1, p1, La/x0;->c:[La/H0;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    iget-object p1, p1, La/x0;->b:[La/a;

    aget-object p1, p1, v2

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, La/D0;

    invoke-direct {v2, p1, v0}, La/D0;-><init>(La/a;[Ljava/lang/String;)V

    iput-object v2, v1, La/H0;->m:La/D0;

    :cond_1
    return-void
.end method

.method public final E(La/D0;)Landroid/content/SharedPreferences$Editor;
    .locals 3

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {p1}, Lua/tehnika/monitor/MainActivity;->F(La/D0;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "connections"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object p1, p1, La/D0;->a:La/a;

    const-string v1, "connection"

    if-nez p1, :cond_0

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    return-object p1

    :cond_0
    invoke-static {p1}, Lua/tehnika/monitor/MainActivity;->j(La/a;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    return-object p1
.end method

.method public final G()Z
    .locals 5

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->w:La/W0;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    invoke-static {p0}, La/W0;->c(Landroid/content/Context;)La/W0;

    move-result-object v2

    invoke-virtual {v0, v2}, La/W0;->d(La/W0;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->p:La/T0;

    iget-object v3, v0, La/W0;->e:Ljava/lang/String;

    iget-object v0, v0, La/W0;->c:La/C;

    iget-object v4, v0, La/C;->a:Ljava/lang/String;

    iget v0, v0, La/C;->d:I

    invoke-virtual {v2, v3, v4, v0}, La/T0;->e(Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    return v0

    :catch_0
    :cond_1
    return v1
.end method

.method public final H(La/a;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V
    .locals 2

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-static {p1}, Lua/tehnika/monitor/MainActivity;->j(La/a;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v1, "connection"

    invoke-static {v0, v1, p1}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "profile"

    invoke-static {v0, p1, p2}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "id"

    invoke-static {v0, p1, p3}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p4}, Lua/tehnika/monitor/MainActivity;->t(Ljava/util/Map;)Lorg/json/JSONObject;

    move-result-object p1

    const-string p2, "values"

    invoke-static {v0, p2, p1}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string p2, "done"

    invoke-static {v0, p2, p1}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "onIndicatorPreview"

    invoke-virtual {p0, p1, v0}, Lua/tehnika/monitor/MainActivity;->o(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public final I(La/a;La/e;Ljava/util/LinkedHashMap;Ljava/lang/String;J)V
    .locals 5

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    if-eqz p4, :cond_0

    const-string v1, "groupId"

    invoke-static {v0, v1, p4}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p5, p6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    const-string p5, "cycle"

    invoke-static {v0, p5, p4}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_0
    invoke-static {p1}, Lua/tehnika/monitor/MainActivity;->j(La/a;)Lorg/json/JSONObject;

    move-result-object p4

    const-string p5, "connection"

    invoke-static {v0, p5, p4}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object p4, p2, La/e;->a:Ljava/lang/String;

    const-string p5, "profile"

    invoke-static {v0, p5, p4}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Lua/tehnika/monitor/MainActivity;->u(La/a;)[Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Lua/tehnika/monitor/MainActivity;->M([Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p4

    const-string p5, "slots"

    invoke-static {v0, p5, p4}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object p4, p0, Lua/tehnika/monitor/MainActivity;->O:La/a;

    if-ne p4, p1, :cond_1

    iget-object p4, p0, Lua/tehnika/monitor/MainActivity;->P:La/e;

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

    invoke-static {v0, p5, p4}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_2
    iput-object p1, p0, Lua/tehnika/monitor/MainActivity;->O:La/a;

    iput-object p2, p0, Lua/tehnika/monitor/MainActivity;->P:La/e;

    invoke-static {p3}, Lua/tehnika/monitor/MainActivity;->t(Ljava/util/Map;)Lorg/json/JSONObject;

    move-result-object p1

    const-string p2, "values"

    invoke-static {v0, p2, p1}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "onIndicators"

    invoke-virtual {p0, p1, v0}, Lua/tehnika/monitor/MainActivity;->o(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_3
    invoke-interface {p5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p6

    check-cast p6, La/g;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    iget-object v2, p6, La/g;->b:Ljava/lang/String;

    const-string v3, "id"

    invoke-static {v1, v3, v2}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "name"

    iget-object v3, p6, La/g;->c:Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "group"

    iget-object v3, p6, La/g;->d:Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "unit"

    iget-object v3, p6, La/g;->e:Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-boolean v2, p6, La/g;->i:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "selectable"

    invoke-static {v1, v3, v2}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-wide v2, p6, La/g;->h:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-string v3, "period"

    invoke-static {v1, v3, v2}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v2, p6, La/g;->a:Ljava/util/Map;

    const-string v3, "range"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    instance-of v4, v2, Ljava/util/Map;

    if-eqz v4, :cond_4

    new-instance v4, Lorg/json/JSONObject;

    check-cast v2, Ljava/util/Map;

    invoke-direct {v4, v2}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-static {v1, v3, v4}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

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

    invoke-static {v1, p6, v2}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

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

.method public final J(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->M:La/a;

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->o:La/b;

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->M:La/a;

    invoke-virtual {v1, v2}, La/b;->a(La/a;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, p1, p2, v0, v1}, Lua/tehnika/monitor/MainActivity;->K(Ljava/lang/String;Ljava/lang/String;La/a;Ljava/lang/String;)V

    return-void
.end method

.method public final K(Ljava/lang/String;Ljava/lang/String;La/a;Ljava/lang/String;)V
    .locals 2

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->k:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->I:La/c0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v1, "permission-settings"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    goto/16 :goto_0

    :sswitch_1
    const-string v1, "error"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_0

    :cond_1
    sget-object v1, La/D;->k:La/D;

    invoke-virtual {v0, v1}, La/c0;->i(La/D;)V

    goto/16 :goto_0

    :sswitch_2
    const-string v1, "retrying-stale"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    goto :goto_0

    :sswitch_3
    const-string v1, "profile-required"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    sget-object v1, La/D;->m:La/D;

    invoke-virtual {v0, v1}, La/c0;->i(La/D;)V

    goto :goto_0

    :sswitch_4
    const-string v1, "retrying"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    goto :goto_0

    :sswitch_5
    const-string v1, "permission"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    goto :goto_0

    :sswitch_6
    const-string v1, "connected"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_0

    :cond_3
    sget-object v1, La/D;->i:La/D;

    invoke-virtual {v0, v1}, La/c0;->i(La/D;)V

    goto :goto_0

    :sswitch_7
    const-string v1, "connecting"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    goto :goto_0

    :cond_4
    sget-object v1, La/D;->h:La/D;

    invoke-virtual {v0, v1}, La/c0;->i(La/D;)V

    goto :goto_0

    :sswitch_8
    const-string v1, "permission-denied"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    goto :goto_0

    :cond_5
    sget-object v1, La/D;->l:La/D;

    invoke-virtual {v0, v1}, La/c0;->i(La/D;)V

    goto :goto_0

    :sswitch_9
    const-string v1, "retrying-transport"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    goto :goto_0

    :cond_6
    sget-object v1, La/D;->j:La/D;

    invoke-virtual {v0, v1}, La/c0;->i(La/D;)V

    :goto_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "kind"

    invoke-static {v0, v1, p1}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "message"

    invoke-static {v0, p1, p2}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "attempt"

    invoke-static {v0, p1, p4}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    if-nez p3, :cond_7

    const/4 p1, 0x0

    goto :goto_1

    :cond_7
    invoke-static {p3}, Lua/tehnika/monitor/MainActivity;->j(La/a;)Lorg/json/JSONObject;

    move-result-object p1

    :goto_1
    const-string p2, "connection"

    invoke-static {v0, p2, p1}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "onConnectionStatus"

    invoke-virtual {p0, p1, v0}, Lua/tehnika/monitor/MainActivity;->o(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :sswitch_data_0
    .sparse-switch
        -0x6ea012aa -> :sswitch_9
        -0x414a36a7 -> :sswitch_8
        -0x2e3b8148 -> :sswitch_7
        -0x22860cf7 -> :sswitch_6
        -0x1eda3a31 -> :sswitch_5
        -0x12736bc6 -> :sswitch_4
        -0x3300cbd -> :sswitch_3
        -0x1b427ba -> :sswitch_2
        0x5c4d208 -> :sswitch_1
        0x9749261 -> :sswitch_0
    .end sparse-switch
.end method

.method public final L()Z
    .locals 3

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    const-string v1, "simpleMode"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public final N(La/a;)V
    .locals 22

    move-object/from16 v1, p0

    move-object/from16 v5, p1

    iget-object v0, v1, Lua/tehnika/monitor/MainActivity;->f:La/x0;

    const/16 v2, 0x3c

    const/4 v3, 0x5

    const/4 v4, 0x0

    const/4 v8, 0x1

    if-eqz v0, :cond_9

    iget-object v5, v0, La/x0;->f:Lua/tehnika/monitor/MainActivity;

    iget-object v9, v0, La/x0;->b:[La/a;

    aget-object v10, v9, v4

    aget-object v9, v9, v8

    invoke-static {v10, v9}, Lua/tehnika/monitor/MainActivity;->r(La/a;La/a;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Lua/tehnika/monitor/MainActivity;->A(Ljava/lang/String;)I

    move-result v5

    iget-object v9, v0, La/x0;->d:La/C0;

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

    iget-wide v4, v9, La/C0;->d:J

    cmp-long v16, v2, v4

    if-eqz v16, :cond_1

    iget-boolean v12, v9, La/C0;->c:Z

    if-eqz v12, :cond_0

    iget-wide v6, v9, La/C0;->b:J

    sub-long v6, v10, v6

    move-object/from16 v19, v9

    const-wide/16 v8, 0x0

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    div-long/2addr v6, v4

    const-wide/16 v4, 0x1

    add-long/2addr v6, v4

    move-object/from16 v4, v19

    iput-wide v6, v4, La/C0;->a:J

    const/4 v12, 0x0

    iput-boolean v12, v4, La/C0;->c:Z

    goto :goto_0

    :cond_0
    move-object v4, v9

    :goto_0
    iput-wide v2, v4, La/C0;->d:J

    goto :goto_1

    :cond_1
    move-object v4, v9

    :goto_1
    iget-boolean v2, v4, La/C0;->c:Z

    if-nez v2, :cond_2

    iget-wide v2, v4, La/C0;->a:J

    iget-wide v5, v4, La/C0;->d:J

    mul-long/2addr v2, v5

    sub-long/2addr v10, v2

    iput-wide v10, v4, La/C0;->b:J

    const/4 v2, 0x1

    iput-boolean v2, v4, La/C0;->c:Z

    :cond_2
    iget-wide v2, v4, La/C0;->b:J

    iget-object v4, v0, La/x0;->f:Lua/tehnika/monitor/MainActivity;

    iget-object v5, v0, La/x0;->b:[La/a;

    const/4 v12, 0x0

    aget-object v5, v5, v12

    invoke-virtual {v4, v5}, Lua/tehnika/monitor/MainActivity;->D(La/a;)V

    const/4 v4, 0x0

    :goto_2
    const/4 v5, 0x2

    if-lt v4, v5, :cond_3

    return-void

    :cond_3
    iget-object v5, v0, La/x0;->c:[La/H0;

    aget-object v6, v5, v4

    iget-object v5, v0, La/x0;->b:[La/a;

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

    iget-boolean v5, v6, La/H0;->h:Z

    if-eqz v5, :cond_5

    iget-object v5, v6, La/H0;->j:La/a;

    if-ne v5, v9, :cond_5

    iget-boolean v5, v6, La/H0;->s:Z

    if-eqz v5, :cond_5

    move-wide/from16 v20, v13

    iget-wide v12, v6, La/H0;->t:J

    cmp-long v5, v12, v2

    if-nez v5, :cond_6

    iget-wide v12, v6, La/H0;->a:J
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
    invoke-virtual {v6}, La/H0;->j()V

    iput-wide v10, v6, La/H0;->a:J

    const/4 v5, 0x1

    iput-boolean v5, v6, La/H0;->s:Z

    iput-wide v2, v6, La/H0;->t:J

    iput-boolean v5, v6, La/H0;->h:Z

    iput-boolean v5, v6, La/H0;->i:Z

    iput-object v9, v6, La/H0;->j:La/a;

    move v5, v7

    iget-wide v7, v6, La/H0;->g:J

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v10

    sub-long v10, v2, v10

    const-wide/16 v12, 0x0

    invoke-static {v12, v13, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v10

    invoke-virtual/range {v6 .. v11}, La/H0;->h(JLa/a;J)V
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
    iget-object v0, v1, Lua/tehnika/monitor/MainActivity;->e:La/H0;

    invoke-virtual/range {p0 .. p1}, Lua/tehnika/monitor/MainActivity;->u(La/a;)[Ljava/lang/String;

    move-result-object v2

    invoke-virtual/range {p0 .. p1}, Lua/tehnika/monitor/MainActivity;->Q(La/a;)I

    move-result v3

    invoke-static {v2, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, La/D0;

    invoke-direct {v3, v5, v2}, La/D0;-><init>(La/a;[Ljava/lang/String;)V

    iput-object v3, v0, La/H0;->m:La/D0;

    iget-object v2, v1, Lua/tehnika/monitor/MainActivity;->e:La/H0;

    if-nez v5, :cond_a

    const-string v0, "default"

    goto :goto_6

    :cond_a
    invoke-virtual {v5}, La/a;->b()Ljava/lang/String;

    move-result-object v0

    :goto_6
    invoke-virtual {v1, v0}, Lua/tehnika/monitor/MainActivity;->A(Ljava/lang/String;)I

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

    iget-boolean v0, v2, La/H0;->h:Z

    if-eqz v0, :cond_d

    iget-boolean v0, v2, La/H0;->i:Z

    if-eqz v0, :cond_d

    iget-boolean v0, v2, La/H0;->s:Z

    if-nez v0, :cond_d

    iget-object v0, v2, La/H0;->j:La/a;

    if-ne v0, v5, :cond_d

    iget-wide v6, v2, La/H0;->a:J

    cmp-long v0, v3, v6

    if-eqz v0, :cond_c

    iput-wide v3, v2, La/H0;->a:J

    iget-wide v6, v2, La/H0;->b:J

    const-wide/16 v17, 0x0

    cmp-long v0, v6, v17

    if-eqz v0, :cond_c

    iget-object v0, v2, La/H0;->q:Ljava/util/concurrent/ScheduledFuture;

    if-eqz v0, :cond_c

    const/4 v12, 0x0

    invoke-interface {v0, v12}, Ljava/util/concurrent/Future;->cancel(Z)Z

    move-wide v6, v3

    iget-wide v3, v2, La/H0;->g:J

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v8

    iget-wide v10, v2, La/H0;->b:J

    sub-long/2addr v8, v10

    sub-long/2addr v6, v8

    const-wide/16 v8, 0x0

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    invoke-virtual/range {v2 .. v7}, La/H0;->h(JLa/a;J)V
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
    invoke-virtual {v2}, La/H0;->j()V

    iput-wide v6, v2, La/H0;->a:J

    const-wide/16 v8, 0x0

    iput-wide v8, v2, La/H0;->b:J

    const/4 v0, 0x1

    iput-boolean v0, v2, La/H0;->h:Z

    iput-boolean v0, v2, La/H0;->i:Z

    iput-object v5, v2, La/H0;->j:La/a;

    iget-wide v3, v2, La/H0;->g:J

    const-wide/16 v6, 0x0

    invoke-virtual/range {v2 .. v7}, La/H0;->h(JLa/a;J)V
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

.method public final O(JLjava/lang/String;)V
    .locals 11

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->p:La/T0;

    invoke-virtual {v0, p1, p2, p3}, La/T0;->d(JLjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->v:La/B;

    if-eqz v0, :cond_1

    :cond_0
    move-object v2, p0

    goto/16 :goto_7

    :cond_1
    :try_start_0
    invoke-static {p0}, La/W0;->c(Landroid/content/Context;)La/W0;

    move-result-object v3

    iput-object v3, p0, Lua/tehnika/monitor/MainActivity;->w:La/W0;

    iget-object v8, v3, La/W0;->c:La/C;

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->p:La/T0;

    iget-object v0, v3, La/W0;->e:Ljava/lang/String;

    iget v2, p0, Lua/tehnika/monitor/MainActivity;->E:I

    monitor-enter v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-virtual {v1, p1, p2, p3}, La/T0;->d(JLjava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    const/4 v7, 0x1

    if-lt v2, v7, :cond_2

    const v4, 0xffff

    if-le v2, v4, :cond_3

    :cond_2
    move-object v2, p0

    goto :goto_3

    :cond_3
    invoke-virtual {v1}, La/T0;->c()V

    iput-object v0, v1, La/T0;->c:Ljava/lang/String;

    iput-object v8, v1, La/T0;->f:La/C;

    iput v2, v1, La/T0;->g:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    monitor-exit v1

    iget-object v0, v3, La/W0;->d:Ljava/util/ArrayList;

    new-instance v1, La/h;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    move-object v2, p0

    move-object v5, p3

    move-object v6, v3

    move-wide v3, p1

    :try_start_3
    invoke-direct/range {v1 .. v6}, La/h;-><init>(Lua/tehnika/monitor/MainActivity;JLjava/lang/String;La/W0;)V

    iget-boolean p1, v2, Lua/tehnika/monitor/MainActivity;->F:Z

    if-eqz p1, :cond_4

    new-instance p1, La/B;

    sget-object p2, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    const/16 p3, 0x22c3

    invoke-direct {p1, v8, p3, p2, v1}, La/B;-><init>(La/C;ILjava/util/List;La/h;)V

    iput-boolean v7, p1, La/B;->v:Z

    goto :goto_0

    :cond_4
    new-instance p1, La/B;

    iget p2, v2, Lua/tehnika/monitor/MainActivity;->E:I

    invoke-direct {p1, v8, p2, v0, v1}, La/B;-><init>(La/C;ILjava/util/List;La/h;)V

    :goto_0
    iput-object p1, v2, Lua/tehnika/monitor/MainActivity;->v:La/B;

    const-string p2, "scanning"

    const-string p3, "\u041f\u0435\u0440\u0435\u0432\u0456\u0440\u044f\u044e IP-\u0430\u0434\u0440\u0435\u0441\u0438\u2026"

    invoke-virtual {p0, p2, p3, p1, v8}, Lua/tehnika/monitor/MainActivity;->p(Ljava/lang/String;Ljava/lang/String;La/B;La/C;)V

    iget-object p2, v2, Lua/tehnika/monitor/MainActivity;->u:Ljava/util/concurrent/ExecutorService;

    new-instance v1, La/S;

    move-object v7, v5

    move-wide v9, v3

    move-object v4, p1

    move-object v3, v6

    move-wide v5, v9

    invoke-direct/range {v1 .. v8}, La/S;-><init>(Lua/tehnika/monitor/MainActivity;La/W0;La/B;JLjava/lang/String;La/C;)V

    invoke-interface {p2, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    :catch_0
    move-exception v0

    :goto_1
    move-object p1, v0

    goto :goto_5

    :catch_1
    move-exception v0

    move-object v2, p0

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object v2, p0

    :goto_2
    move-object p1, v0

    goto :goto_4

    :goto_3
    monitor-exit v1
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    return-void

    :goto_4
    :try_start_4
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :try_start_5
    throw p1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    :catchall_1
    move-exception v0

    goto :goto_2

    :goto_5
    const-string p2, "error"

    instance-of p3, p1, Ljava/io/IOException;

    if-eqz p3, :cond_5

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    goto :goto_6

    :cond_5
    const-string p1, "\u041d\u0435 \u0432\u0434\u0430\u043b\u043e\u0441\u044f \u043f\u043e\u0447\u0430\u0442\u0438 \u043f\u043e\u0448\u0443\u043a. \u041f\u0435\u0440\u0435\u0432\u0456\u0440 \u0434\u043e\u0437\u0432\u0456\u043b \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u0457 \u043c\u0435\u0440\u0435\u0436\u0456"

    :goto_6
    const/4 p3, 0x0

    invoke-virtual {p0, p2, p1, p3, p3}, Lua/tehnika/monitor/MainActivity;->p(Ljava/lang/String;Ljava/lang/String;La/B;La/C;)V

    :goto_7
    return-void
.end method

.method public final P()V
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

    invoke-static {v0, v2, v1}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    const-string v2, "fontPercent"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "custom"

    invoke-static {v0, v2, v1}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "onAppFontSize"

    invoke-virtual {p0, v1, v0}, Lua/tehnika/monitor/MainActivity;->o(Ljava/lang/String;Ljava/lang/Object;)V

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

    invoke-virtual {p0, v0, v1}, Lua/tehnika/monitor/MainActivity;->o(Ljava/lang/String;Ljava/lang/Object;)V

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

    invoke-virtual {p0, v1, v0}, Lua/tehnika/monitor/MainActivity;->o(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public final Q(La/a;)I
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
    iget-boolean v1, p0, Lua/tehnika/monitor/MainActivity;->H:Z

    invoke-virtual {p0, p1}, Lua/tehnika/monitor/MainActivity;->u(La/a;)[Ljava/lang/String;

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

.method public final R(La/a;La/a;La/W0;)Ljava/net/Socket;
    .locals 8

    if-eqz p1, :cond_c

    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iget-object v1, p1, La/a;->a:Ljava/lang/String;

    invoke-static {v1}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v2

    if-eqz p3, :cond_1

    invoke-static {p0}, La/W0;->c(Landroid/content/Context;)La/W0;

    move-result-object p1

    invoke-virtual {p3, p1}, La/W0;->d(La/W0;)Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object p2, p1, La/W0;->c:La/C;

    invoke-virtual {p2, v1}, La/C;->a(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-virtual {p1}, La/W0;->e()Ljava/net/Socket;

    move-result-object p1

    return-object p1

    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u041c\u0435\u0440\u0435\u0436\u0430 \u0437\u043c\u0456\u043d\u0438\u043b\u0430\u0441\u044f. \u041f\u043e\u0432\u0442\u043e\u0440\u0438 \u043f\u043e\u0448\u0443\u043a"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {v0}, Lua/tehnika/monitor/MainActivity;->d(Landroid/net/ConnectivityManager;)Z

    move-result p3

    if-eqz p3, :cond_2

    if-ne p1, p2, :cond_2

    new-instance p1, Ljava/net/Socket;

    invoke-direct {p1}, Ljava/net/Socket;-><init>()V

    return-object p1

    :cond_2
    invoke-static {v0}, Lua/tehnika/monitor/MainActivity;->d(Landroid/net/ConnectivityManager;)Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-static {p0}, La/W0;->c(Landroid/content/Context;)La/W0;

    move-result-object p1

    iget-object p2, p1, La/W0;->c:La/C;

    invoke-virtual {p2, v1}, La/C;->a(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-virtual {p1}, La/W0;->e()Ljava/net/Socket;

    move-result-object p1

    return-object p1

    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string p2, "IP \u043f\u043e\u0437\u0430 \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u044e \u043f\u0456\u0434\u043c\u0435\u0440\u0435\u0436\u0435\u044e Wi-Fi"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object p1

    array-length p2, p1

    const/4 p3, 0x0

    const/4 v1, 0x0

    const/4 v3, -0x1

    :goto_0
    if-lt p3, p2, :cond_6

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Landroid/net/Network;->getSocketFactory()Ljavax/net/SocketFactory;

    move-result-object p1

    invoke-virtual {p1}, Ljavax/net/SocketFactory;->createSocket()Ljava/net/Socket;

    move-result-object p1

    return-object p1

    :cond_5
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Wi-Fi \u043d\u0435 \u043f\u0456\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u043e. \u041f\u0456\u0434\u043a\u043b\u044e\u0447\u0438 \u0442\u0435\u043b\u0435\u0444\u043e\u043d \u0434\u043e \u043c\u0435\u0440\u0435\u0436\u0456 \u043b\u043e\u0433\u0435\u0440\u0430"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6
    aget-object v4, p1, p3

    invoke-virtual {v0, v4}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v5

    if-eqz v5, :cond_b

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v6

    if-eqz v6, :cond_b

    const/4 v6, 0x4

    invoke-virtual {v5, v6}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v5

    if-eqz v5, :cond_7

    goto :goto_2

    :cond_7
    invoke-virtual {v0, v4}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v5

    if-nez v5, :cond_8

    goto :goto_2

    :cond_8
    invoke-virtual {v5}, Landroid/net/LinkProperties;->getRoutes()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_9
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_a

    goto :goto_2

    :cond_a
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/net/RouteInfo;

    invoke-virtual {v6, v2}, Landroid/net/RouteInfo;->matches(Ljava/net/InetAddress;)Z

    move-result v7

    if-eqz v7, :cond_9

    invoke-virtual {v6}, Landroid/net/RouteInfo;->getDestination()Landroid/net/IpPrefix;

    move-result-object v7

    invoke-virtual {v7}, Landroid/net/IpPrefix;->getPrefixLength()I

    move-result v7

    if-le v7, v3, :cond_9

    invoke-virtual {v6}, Landroid/net/RouteInfo;->getDestination()Landroid/net/IpPrefix;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/IpPrefix;->getPrefixLength()I

    move-result v3

    move-object v1, v4

    goto :goto_1

    :cond_b
    :goto_2
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_c
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Cancelled"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final e()V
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

.method public final f()V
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

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->M:La/a;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->q()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->M:La/a;

    invoke-virtual {p0, v0}, Lua/tehnika/monitor/MainActivity;->N(La/a;)V

    return-void

    :cond_1
    const-string v0, "permission"

    const-string v1, "\u041f\u043e\u0442\u0440\u0456\u0431\u0435\u043d \u0434\u043e\u0441\u0442\u0443\u043f \u0434\u043e \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u0457 \u043c\u0435\u0440\u0435\u0436\u0456"

    invoke-virtual {p0, v0, v1}, Lua/tehnika/monitor/MainActivity;->J(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->w()V

    :cond_2
    :goto_0
    return-void
.end method

.method public final g()V
    .locals 4

    iget-wide v0, p0, Lua/tehnika/monitor/MainActivity;->t:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lua/tehnika/monitor/MainActivity;->t:J

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->s:La/S0;

    const/4 v1, 0x0

    iput-object v1, p0, Lua/tehnika/monitor/MainActivity;->s:La/S0;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, La/S0;->close()V

    :cond_0
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->q:La/R0;

    const/4 v1, 0x0

    iput-boolean v1, v0, La/R0;->d:Z

    iput v1, v0, La/R0;->b:I

    return-void
.end method

.method public final h(Z)V
    .locals 5

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->g()V

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->i()V

    :cond_0
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->p:La/T0;

    monitor-enter v0

    :try_start_0
    iget-wide v1, v0, La/T0;->a:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, v0, La/T0;->a:J

    const/4 v1, 0x0

    iput-boolean v1, v0, La/T0;->d:Z

    const-string v2, ""

    iput-object v2, v0, La/T0;->b:Ljava/lang/String;

    invoke-virtual {v0}, La/T0;->c()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    iput-boolean v1, p0, Lua/tehnika/monitor/MainActivity;->l:Z

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->v:La/B;

    const/4 v2, 0x0

    iput-object v2, p0, Lua/tehnika/monitor/MainActivity;->v:La/B;

    const/4 v3, 0x1

    if-eqz v0, :cond_1

    iget-object v4, v0, La/B;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v4, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v4, v0, La/B;->u:La/G;

    invoke-virtual {v4}, La/G;->b()V

    invoke-virtual {v0}, La/B;->b()V

    iget-object v0, v0, La/B;->p:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    :cond_1
    iput-object v2, p0, Lua/tehnika/monitor/MainActivity;->w:La/W0;

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->g:La/I0;

    iput-object v2, v0, La/I0;->b:Ljava/lang/Runnable;

    new-array v4, v1, [Ljava/lang/String;

    iput-object v4, v0, La/I0;->c:[Ljava/lang/String;

    if-eqz p1, :cond_5

    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->G:La/D0;

    iget-object p1, p1, La/D0;->a:La/a;

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->o:La/b;

    invoke-virtual {v0}, La/b;->c()V

    iput-object v2, p0, Lua/tehnika/monitor/MainActivity;->x:La/W0;

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->M:La/a;

    if-ne v0, p1, :cond_2

    if-nez p1, :cond_3

    :cond_2
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->e:La/H0;

    invoke-virtual {v0}, La/H0;->j()V

    :cond_3
    iput-object p1, p0, Lua/tehnika/monitor/MainActivity;->M:La/a;

    iput-object p1, p0, Lua/tehnika/monitor/MainActivity;->N:La/a;

    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->M:La/a;

    if-eqz p1, :cond_4

    move v1, v3

    :cond_4
    iput-boolean v1, p0, Lua/tehnika/monitor/MainActivity;->j:Z

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->f()V

    :cond_5
    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final i()V
    .locals 5

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->f:La/x0;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    iput-object v1, p0, Lua/tehnika/monitor/MainActivity;->f:La/x0;

    iget-object v0, v0, La/x0;->c:[La/H0;

    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-lt v3, v2, :cond_1

    iput-object v1, p0, Lua/tehnika/monitor/MainActivity;->O:La/a;

    iput-object v1, p0, Lua/tehnika/monitor/MainActivity;->P:La/e;

    return-void

    :cond_1
    aget-object v4, v0, v3

    invoke-virtual {v4}, La/H0;->close()V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method public final k()Z
    .locals 4

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->x:La/W0;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->q()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static {p0}, La/W0;->c(Landroid/content/Context;)La/W0;

    move-result-object v3

    invoke-virtual {v0, v3}, La/W0;->d(La/W0;)Z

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

.method public final l(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 7

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v0, :cond_5

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->L()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    :cond_0
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->I:La/c0;

    sget-object v1, La/D;->f:La/D;

    invoke-virtual {v0, v1}, La/c0;->i(La/D;)V

    if-eqz p2, :cond_5

    const-string v0, "[0-9]{1,15}"

    invoke-virtual {p2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_0

    :cond_1
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, 0x1

    if-lt p1, v2, :cond_4

    const v3, 0xffff

    if-gt p1, v3, :cond_4

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->i()V

    invoke-virtual {p0, v0}, Lua/tehnika/monitor/MainActivity;->h(Z)V

    iget-object v3, p0, Lua/tehnika/monitor/MainActivity;->o:La/b;

    invoke-virtual {v3}, La/b;->c()V

    iput-object v1, p0, Lua/tehnika/monitor/MainActivity;->x:La/W0;

    iget-object v3, p0, Lua/tehnika/monitor/MainActivity;->G:La/D0;

    iget-object v3, v3, La/D0;->a:La/a;

    iput-object v3, p0, Lua/tehnika/monitor/MainActivity;->M:La/a;

    iput-object v3, p0, Lua/tehnika/monitor/MainActivity;->N:La/a;

    iget-object v3, p0, Lua/tehnika/monitor/MainActivity;->M:La/a;

    if-eqz v3, :cond_2

    move v0, v2

    :cond_2
    iput-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->j:Z

    iput-boolean v2, p0, Lua/tehnika/monitor/MainActivity;->l:Z

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->e:La/H0;

    invoke-virtual {v0}, La/H0;->j()V

    iput-object p2, p0, Lua/tehnika/monitor/MainActivity;->m:Ljava/lang/String;

    iput p1, p0, Lua/tehnika/monitor/MainActivity;->E:I

    iput-boolean p3, p0, Lua/tehnika/monitor/MainActivity;->F:Z

    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->p:La/T0;

    monitor-enter p1

    :try_start_1
    iget-wide v3, p1, La/T0;->a:J

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    iput-wide v3, p1, La/T0;->a:J

    iput-object p2, p1, La/T0;->b:Ljava/lang/String;

    iput-boolean v2, p1, La/T0;->d:Z

    invoke-virtual {p1}, La/T0;->c()V

    iget-wide v2, p1, La/T0;->a:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p1

    iput-wide v2, p0, Lua/tehnika/monitor/MainActivity;->D:J

    const-string p1, "scanning"

    const-string p3, "\u0412\u0438\u0437\u043d\u0430\u0447\u0430\u044e \u043f\u0456\u0434\u043c\u0435\u0440\u0435\u0436\u0443\u2026"

    invoke-virtual {p0, p1, p3, v1, v1}, Lua/tehnika/monitor/MainActivity;->p(Ljava/lang/String;Ljava/lang/String;La/B;La/C;)V

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->q()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-wide v0, p0, Lua/tehnika/monitor/MainActivity;->D:J

    invoke-virtual {p0, v0, v1, p2}, Lua/tehnika/monitor/MainActivity;->O(JLjava/lang/String;)V

    return-void

    :cond_3
    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->w()V

    return-void

    :catchall_0
    move-exception p2

    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p2

    :cond_4
    :try_start_3
    new-instance p1, Ljava/lang/NumberFormatException;

    invoke-direct {p1}, Ljava/lang/NumberFormatException;-><init>()V

    throw p1
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    :catch_0
    invoke-virtual {p0, v0}, Lua/tehnika/monitor/MainActivity;->h(Z)V

    iput-object p2, p0, Lua/tehnika/monitor/MainActivity;->m:Ljava/lang/String;

    iput-boolean p3, p0, Lua/tehnika/monitor/MainActivity;->F:Z

    const-string p1, "error"

    const-string p2, "\u041f\u043e\u0440\u0442 \u043c\u0430\u0454 \u0431\u0443\u0442\u0438 \u0432\u0456\u0434 1 \u0434\u043e 65535"

    invoke-virtual {p0, p1, p2, v1, v1}, Lua/tehnika/monitor/MainActivity;->p(Ljava/lang/String;Ljava/lang/String;La/B;La/C;)V

    :cond_5
    :goto_0
    return-void
.end method

.method public final m(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->n()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "action"

    invoke-static {v0, v1, p1}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "error"

    invoke-static {v0, p1, p2}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "onDisplayPreferences"

    invoke-virtual {p0, p1, v0}, Lua/tehnika/monitor/MainActivity;->o(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public final n()Lorg/json/JSONObject;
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

    iget-object v3, p0, Lua/tehnika/monitor/MainActivity;->G:La/D0;

    invoke-virtual {v3}, La/D0;->b()Ljava/util/ArrayList;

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

    iget-boolean v3, p0, Lua/tehnika/monitor/MainActivity;->H:Z

    if-eqz v3, :cond_1

    goto :goto_2

    :cond_1
    const/4 v5, 0x3

    :goto_2
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v7, v3}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_2
    const-string v3, "poll"

    invoke-static {v0, v3, v1}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "counts"

    invoke-static {v0, v1, v2}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->L()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "simple"

    invoke-static {v0, v2, v1}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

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
    invoke-virtual {p0, v8}, Lua/tehnika/monitor/MainActivity;->Q(La/a;)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v2, v7, v8}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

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

    invoke-static {v1, v7, v8}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_6
    const-string v7, "tiles."

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-virtual {v6, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v2, v5, v4}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    goto/16 :goto_0
.end method

.method public final o(Ljava/lang/String;Ljava/lang/Object;)V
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

.method public onBackPressed()V
    .locals 3

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    :cond_0
    new-instance v1, La/N;

    invoke-direct {v1, p0}, La/N;-><init>(Lua/tehnika/monitor/MainActivity;)V

    const-string v2, "window.handleBack ? window.handleBack() : false"

    invoke-virtual {v0, v2, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->e()V

    :cond_0
    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->P()V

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

    invoke-static {p0}, La/I;->c(Lua/tehnika/monitor/MainActivity;)V

    :cond_0
    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->I:La/c0;

    sget-object v2, La/D;->a:La/D;

    invoke-virtual {p1, v2}, La/c0;->i(La/D;)V

    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    const/4 v2, 0x1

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
    iput-boolean p1, p0, Lua/tehnika/monitor/MainActivity;->H:Z

    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {p1, v3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_3

    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-boolean v4, p0, Lua/tehnika/monitor/MainActivity;->H:Z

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

    invoke-static {v3}, Lua/tehnika/monitor/MainActivity;->y(Lorg/json/JSONObject;)La/a;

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
    invoke-static {v6}, Lua/tehnika/monitor/MainActivity;->y(Lorg/json/JSONObject;)La/a;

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
    new-instance v4, La/D0;

    invoke-direct {v4, p1, v3}, La/D0;-><init>(Ljava/util/ArrayList;La/a;)V

    iput-object v4, p0, Lua/tehnika/monitor/MainActivity;->G:La/D0;

    invoke-virtual {v4}, La/D0;->b()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->L()Z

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
    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->G:La/D0;

    iget-object p1, p1, La/D0;->a:La/a;

    iput-object p1, p0, Lua/tehnika/monitor/MainActivity;->M:La/a;

    iput-object p1, p0, Lua/tehnika/monitor/MainActivity;->N:La/a;

    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->M:La/a;

    if-eqz p1, :cond_7

    move p1, v2

    goto :goto_4

    :cond_7
    move p1, v0

    :goto_4
    iput-boolean p1, p0, Lua/tehnika/monitor/MainActivity;->j:Z

    new-instance p1, La/H0;

    new-instance v3, La/c0;

    invoke-direct {v3, p0}, La/c0;-><init>(Lua/tehnika/monitor/MainActivity;)V

    new-instance v4, La/c0;

    invoke-direct {v4, p0}, La/c0;-><init>(Lua/tehnika/monitor/MainActivity;)V

    invoke-direct {p1, v3, v4}, La/H0;-><init>(La/E0;La/B0;)V

    iput-object p1, p0, Lua/tehnika/monitor/MainActivity;->e:La/H0;

    new-instance p1, La/I0;

    new-instance v3, La/c0;

    invoke-direct {v3, p0}, La/c0;-><init>(Lua/tehnika/monitor/MainActivity;)V

    invoke-direct {p1, v3}, La/I0;-><init>(La/c0;)V

    iput-object p1, p0, Lua/tehnika/monitor/MainActivity;->g:La/I0;

    const-string p1, "connectivity"

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    new-instance v3, La/d0;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, La/d0;-><init>(Lua/tehnika/monitor/MainActivity;I)V

    iput-object v3, p0, Lua/tehnika/monitor/MainActivity;->y:La/d0;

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

    iget-object v4, p0, Lua/tehnika/monitor/MainActivity;->y:La/d0;

    iget-object v5, p0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    invoke-virtual {p1, v3, v4, v5}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V

    new-instance v3, La/d0;

    const/4 v4, 0x1

    invoke-direct {v3, p0, v4}, La/d0;-><init>(Lua/tehnika/monitor/MainActivity;I)V

    iput-object v3, p0, Lua/tehnika/monitor/MainActivity;->z:La/d0;

    invoke-static {p1}, Lua/tehnika/monitor/MainActivity;->d(Landroid/net/ConnectivityManager;)Z

    move-result v3

    iput-boolean v3, p0, Lua/tehnika/monitor/MainActivity;->B:Z

    iget-object v3, p0, Lua/tehnika/monitor/MainActivity;->z:La/d0;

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

    if-ge v4, v1, :cond_8

    new-instance v6, Landroid/view/View;

    invoke-direct {v6, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v6, p0, Lua/tehnika/monitor/MainActivity;->K:Landroid/view/View;

    const/16 v7, 0x1f

    const/16 v8, 0x1a

    const/16 v9, 0x22

    invoke-static {v8, v9, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v6, p0, Lua/tehnika/monitor/MainActivity;->K:Landroid/view/View;

    const/16 v7, 0x8

    invoke-virtual {v6, v7}, Landroid/view/View;->setVisibility(I)V

    iget-object v6, p0, Lua/tehnika/monitor/MainActivity;->K:Landroid/view/View;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v6, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_8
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

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->e()V

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    invoke-virtual {v2, v3}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    new-instance v3, La/r0;

    invoke-direct {v3, p0}, La/r0;-><init>(Lua/tehnika/monitor/MainActivity;)V

    const-string v5, "Native"

    invoke-virtual {v2, v3, v5}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    new-instance v3, La/e0;

    invoke-direct {v3, p0}, La/e0;-><init>(Lua/tehnika/monitor/MainActivity;)V

    invoke-virtual {v2, v3}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    const/16 v3, 0x1e

    if-lt v4, v3, :cond_9

    invoke-static {v2}, La/J;->e(Landroid/view/Window;)V

    goto :goto_5

    :cond_9
    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v3

    const/16 v5, 0x700

    invoke-virtual {v3, v5}, Landroid/view/View;->setSystemUiVisibility(I)V

    :goto_5
    invoke-virtual {v2, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    invoke-virtual {v2, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    const/16 v0, 0x1c

    if-lt v4, v0, :cond_a

    invoke-static {v2}, La/L;->b(Landroid/view/Window;)V

    :cond_a
    const/16 v0, 0x1d

    if-lt v4, v0, :cond_b

    invoke-static {v2}, La/K;->b(Landroid/view/Window;)V

    invoke-static {v2}, La/K;->d(Landroid/view/Window;)V

    :cond_b
    new-instance v0, La/O;

    invoke-direct {v0, p0}, La/O;-><init>(Lua/tehnika/monitor/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    invoke-virtual {p1}, Landroid/view/View;->requestApplyInsets()V

    if-lt v4, v1, :cond_c

    invoke-static {p0}, La/I;->a(Lua/tehnika/monitor/MainActivity;)Landroid/window/OnBackInvokedDispatcher;

    move-result-object p1

    new-instance v0, La/M;

    invoke-direct {v0, p0}, La/M;-><init>(Lua/tehnika/monitor/MainActivity;)V

    invoke-static {p1, v0}, La/I;->b(Landroid/window/OnBackInvokedDispatcher;La/M;)V

    :cond_c
    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    const-string v0, "https://appassets.androidplatform.net/assets/index.html"

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method public onDestroy()V
    .locals 6

    const/4 v0, 0x0

    iput-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->i:Z

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->i()V

    invoke-virtual {p0, v0}, Lua/tehnika/monitor/MainActivity;->h(Z)V

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->u:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->r:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    const-string v1, "connectivity"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager;

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->y:La/d0;

    iget-object v3, p0, Lua/tehnika/monitor/MainActivity;->z:La/d0;

    const/4 v4, 0x2

    new-array v5, v4, [Landroid/net/ConnectivityManager$NetworkCallback;

    aput-object v2, v5, v0

    const/4 v2, 0x1

    aput-object v3, v5, v2

    :goto_0
    if-lt v0, v4, :cond_2

    const/4 v0, 0x0

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->z:La/d0;

    iput-object v0, p0, Lua/tehnika/monitor/MainActivity;->y:La/d0;

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->e:La/H0;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, La/H0;->close()V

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

    iput-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->L:Z

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->K:Landroid/view/View;

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->K:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->J:Landroid/app/AlertDialog;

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

    iget-object p1, p0, Lua/tehnika/monitor/MainActivity;->g:La/I0;

    const/4 p2, 0x0

    iput-boolean p2, p1, La/I0;->e:Z

    iget-object p3, p1, La/I0;->b:Ljava/lang/Runnable;

    const/4 v0, 0x0

    iput-object v0, p1, La/I0;->b:Ljava/lang/Runnable;

    if-nez p3, :cond_0

    goto :goto_2

    :cond_0
    iget-object v1, p1, La/I0;->c:[Ljava/lang/String;

    array-length v2, v1

    move v3, p2

    :goto_0
    if-lt v3, v2, :cond_1

    iget-object p2, p1, La/I0;->c:[Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, La/I0;->b([Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    :cond_1
    aget-object v4, v1, v3

    iget-object v5, p1, La/I0;->d:[Ljava/lang/String;

    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    iget-object v5, p1, La/I0;->a:La/c0;

    iget-object v5, v5, La/c0;->a:Ljava/lang/Object;

    check-cast v5, Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v5, v4}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v4

    if-nez v4, :cond_2

    goto :goto_1

    :cond_2
    iget-object p1, v5, Lua/tehnika/monitor/MainActivity;->f:La/x0;

    if-eqz p1, :cond_3

    invoke-static {v5}, Lua/tehnika/monitor/MainActivity;->b(Lua/tehnika/monitor/MainActivity;)V

    return-void

    :cond_3
    iget-boolean p1, v5, Lua/tehnika/monitor/MainActivity;->l:Z

    const-string p3, "permission-denied"

    if-eqz p1, :cond_4

    invoke-virtual {v5, p2}, Lua/tehnika/monitor/MainActivity;->h(Z)V

    const-string p1, "Android \u043d\u0435 \u043d\u0430\u0434\u0430\u0432 \u0434\u043e\u0441\u0442\u0443\u043f \u0434\u043e \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u0457 \u043c\u0435\u0440\u0435\u0436\u0456"

    invoke-virtual {v5, p3, p1, v0, v0}, Lua/tehnika/monitor/MainActivity;->p(Ljava/lang/String;Ljava/lang/String;La/B;La/C;)V

    return-void

    :cond_4
    iput-boolean p2, v5, Lua/tehnika/monitor/MainActivity;->j:Z

    const-string p1, "Android \u043d\u0435 \u043d\u0430\u0434\u0430\u0432 \u0434\u043e\u0441\u0442\u0443\u043f \u0434\u043e \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u0457 \u043c\u0435\u0440\u0435\u0436\u0456. \u041f\u043e\u0432\u0442\u043e\u0440\u0438 \u043f\u0456\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u043d\u044f"

    invoke-virtual {v5, p3, p1}, Lua/tehnika/monitor/MainActivity;->J(Ljava/lang/String;Ljava/lang/String;)V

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

    iput-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->L:Z

    sget-object v0, La/D;->b:La/D;

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->I:La/c0;

    invoke-virtual {v1, v0}, La/c0;->i(La/D;)V

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->K:Landroid/view/View;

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

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->P()V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "onAppResumed"

    invoke-virtual {p0, v1, v0}, Lua/tehnika/monitor/MainActivity;->o(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->g:La/I0;

    iget-boolean v0, v0, La/I0;->e:Z

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->f()V

    :cond_2
    return-void
.end method

.method public onStop()V
    .locals 4

    sget-object v0, La/D;->c:La/D;

    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->I:La/c0;

    invoke-virtual {v1, v0}, La/c0;->i(La/D;)V

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->f:La/x0;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, La/x0;->b()V

    :cond_0
    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->l:Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {p0, v2}, Lua/tehnika/monitor/MainActivity;->h(Z)V

    const-string v0, "paused"

    const-string v3, "\u041f\u043e\u0448\u0443\u043a \u043f\u0440\u0438\u0437\u0443\u043f\u0438\u043d\u0435\u043d\u043e. \u041d\u0430\u0442\u0438\u0441\u043d\u0438 \u00ab\u041f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u0438 \u043f\u043e\u0448\u0443\u043a\u00bb"

    invoke-virtual {p0, v0, v3, v1, v1}, Lua/tehnika/monitor/MainActivity;->p(Ljava/lang/String;Ljava/lang/String;La/B;La/C;)V

    :cond_1
    iput-boolean v2, p0, Lua/tehnika/monitor/MainActivity;->h:Z

    invoke-virtual {p0}, Lua/tehnika/monitor/MainActivity;->g()V

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->e:La/H0;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, La/H0;->j()V

    :cond_2
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->g:La/I0;

    if-eqz v0, :cond_3

    iput-object v1, v0, La/I0;->b:Ljava/lang/Runnable;

    new-array v1, v2, [Ljava/lang/String;

    iput-object v1, v0, La/I0;->c:[Ljava/lang/String;

    :cond_3
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v1, "onAppPaused"

    invoke-virtual {p0, v1, v0}, Lua/tehnika/monitor/MainActivity;->o(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/webkit/WebView;->onPause()V

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->pauseTimers()V

    :cond_4
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    return-void
.end method

.method public final p(Ljava/lang/String;Ljava/lang/String;La/B;La/C;)V
    .locals 6

    const-string v0, "error"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->I:La/c0;

    sget-object v1, La/D;->g:La/D;

    invoke-virtual {v0, v1}, La/c0;->i(La/D;)V

    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "requestId"

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->m:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-boolean v1, p0, Lua/tehnika/monitor/MainActivity;->F:Z

    if-eqz v1, :cond_1

    const-string v1, "modbus-tcp"

    goto :goto_0

    :cond_1
    const-string v1, "v5"

    :goto_0
    const-string v2, "transport"

    invoke-static {v0, v2, v1}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget v1, p0, Lua/tehnika/monitor/MainActivity;->E:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "port"

    invoke-static {v0, v2, v1}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "phase"

    invoke-static {v0, v1, p1}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "text"

    invoke-static {v0, p1, p2}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    if-nez p4, :cond_2

    const-string p1, ""

    goto :goto_1

    :cond_2
    iget-object p1, p4, La/C;->b:Ljava/lang/String;

    :goto_1
    const-string p2, "network"

    invoke-static {v0, p2, p1}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p1, 0x0

    if-nez p3, :cond_3

    move p2, p1

    goto :goto_2

    :cond_3
    iget-object p2, p3, La/B;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p2

    :goto_2
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v1, "checked"

    invoke-static {v0, v1, p2}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    if-nez p3, :cond_4

    move p2, p1

    goto :goto_3

    :cond_4
    iget-object p2, p3, La/B;->b:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    :goto_3
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v1, "total"

    invoke-static {v0, v1, p2}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p2, 0x1

    if-eqz p4, :cond_5

    iget-boolean p4, p4, La/C;->e:Z

    if-eqz p4, :cond_5

    move p4, p2

    goto :goto_4

    :cond_5
    move p4, p1

    :goto_4
    invoke-static {p4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p4

    const-string v1, "limited"

    invoke-static {v0, v1, p4}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    if-eqz p3, :cond_6

    iget-boolean p4, p3, La/B;->r:Z

    if-eqz p4, :cond_6

    goto :goto_5

    :cond_6
    move p2, p1

    :goto_5
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    const-string p4, "timeLimited"

    invoke-static {v0, p4, p2}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    new-instance p2, Lorg/json/JSONArray;

    invoke-direct {p2}, Lorg/json/JSONArray;-><init>()V

    if-eqz p3, :cond_a

    invoke-virtual {p3}, La/B;->h()Ljava/util/ArrayList;

    move-result-object p3

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p4

    :goto_6
    if-lt p1, p4, :cond_7

    goto :goto_7

    :cond_7
    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 p1, p1, 0x1

    check-cast v1, La/A;

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    iget-object v4, v1, La/A;->a:Ljava/lang/String;

    const-string v5, "host"

    invoke-static {v3, v5, v4}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v4, "serial"

    iget-object v5, v1, La/A;->b:Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v4, "kind"

    iget-object v5, v1, La/A;->c:Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v4, "name"

    iget-object v5, v1, La/A;->d:Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v4, "source"

    iget-object v5, v1, La/A;->e:Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-boolean v4, p0, Lua/tehnika/monitor/MainActivity;->F:Z

    if-nez v4, :cond_8

    invoke-virtual {v1}, La/A;->a()Z

    move-result v4

    if-eqz v4, :cond_8

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v5, "early"

    invoke-static {v3, v5, v4}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_8
    iget-boolean v4, p0, Lua/tehnika/monitor/MainActivity;->F:Z

    if-eqz v4, :cond_9

    iget v1, v1, La/A;->f:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v3, v2, v1}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_9
    invoke-virtual {p2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_6

    :cond_a
    :goto_7
    const-string p1, "items"

    invoke-static {v0, p1, p2}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "onLanScan"

    invoke-virtual {p0, p1, v0}, Lua/tehnika/monitor/MainActivity;->o(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public final q()Z
    .locals 5

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    invoke-static {v0, v1}, La/I0;->a(II)[Ljava/lang/String;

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

.method public final u(La/a;)[Ljava/lang/String;
    .locals 6

    const-string v0, ""

    const/16 v1, 0x9

    if-eqz p1, :cond_3

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-static {p1}, Lua/tehnika/monitor/MainActivity;->s(La/a;)Ljava/lang/String;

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

    invoke-static {p1}, Lua/tehnika/monitor/MainActivity;->s(La/a;)Ljava/lang/String;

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

.method public final v()V
    .locals 3

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lua/tehnika/monitor/MainActivity;->h(Z)V

    const-string v0, "error"

    const/4 v1, 0x0

    const-string v2, "\u041c\u0435\u0440\u0435\u0436\u0430 \u0437\u043c\u0456\u043d\u0438\u043b\u0430\u0441\u044f. \u041f\u043e\u0432\u0442\u043e\u0440\u0438 \u043f\u043e\u0448\u0443\u043a"

    invoke-virtual {p0, v0, v2, v1, v1}, Lua/tehnika/monitor/MainActivity;->p(Ljava/lang/String;Ljava/lang/String;La/B;La/C;)V

    return-void
.end method

.method public final w()V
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

    invoke-static {v0, v3, v1}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-boolean v1, p0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lua/tehnika/monitor/MainActivity;->o:La/b;

    iget-object v2, p0, Lua/tehnika/monitor/MainActivity;->M:La/a;

    invoke-virtual {v1, v2}, La/b;->a(La/a;)Ljava/lang/String;

    move-result-object v2

    :goto_1
    const-string v1, "attempt"

    invoke-static {v0, v1, v2}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "onPermissionNeeded"

    invoke-virtual {p0, v1, v0}, Lua/tehnika/monitor/MainActivity;->o(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public final z()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->f:La/x0;

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lua/tehnika/monitor/MainActivity;->k:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lua/tehnika/monitor/MainActivity;->G:La/D0;

    iget-object v0, v0, La/D0;->a:La/a;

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

    iget-object v0, v0, La/x0;->b:[La/a;

    aget-object v1, v0, v1

    const/4 v2, 0x1

    aget-object v0, v0, v2

    invoke-static {v1, v0}, Lua/tehnika/monitor/MainActivity;->r(La/a;La/a;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
