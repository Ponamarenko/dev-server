.class public final La/l;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public A:Z

.field public B:La/W1;

.field public C:La/U1;

.field public D:La/e0;

.field public final E:Ljava/util/ArrayList;

.field public F:Z

.field public final a:La/F0;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/util/ArrayList;

.field public final d:La/I1;

.field public final e:La/F1;

.field public final f:Ljava/util/HashMap;

.field public final g:Ljava/util/HashMap;

.field public final h:Ljava/util/concurrent/ExecutorService;

.field public final i:Landroid/os/Handler;

.field public final j:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

.field public final k:La/v;

.field public final l:Ljava/lang/StringBuilder;

.field public m:Ljava/util/List;

.field public n:Ljava/util/LinkedHashMap;

.field public o:J

.field public p:La/E1;

.field public q:Ljava/lang/String;

.field public r:Ljava/lang/String;

.field public s:Ljava/lang/String;

.field public t:I

.field public u:I

.field public volatile v:Z

.field public w:Z

.field public x:Z

.field public y:Z

.field public z:Z


# direct methods
.method public constructor <init>(La/F0;Ljava/lang/String;Ljava/util/ArrayList;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, La/I1;

    invoke-direct {v0}, La/I1;-><init>()V

    iput-object v0, p0, La/l;->d:La/I1;

    new-instance v0, La/F1;

    invoke-direct {v0}, La/F1;-><init>()V

    iput-object v0, p0, La/l;->e:La/F1;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, La/l;->f:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, La/l;->g:Ljava/util/HashMap;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, La/l;->h:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, La/l;->i:Landroid/os/Handler;

    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v0

    iput-object v0, p0, La/l;->j:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, La/l;->l:Ljava/lang/StringBuilder;

    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iput-object v0, p0, La/l;->m:Ljava/util/List;

    const-string v0, ""

    iput-object v0, p0, La/l;->q:Ljava/lang/String;

    iput-object v0, p0, La/l;->r:Ljava/lang/String;

    iput-object v0, p0, La/l;->s:Ljava/lang/String;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, La/l;->E:Ljava/util/ArrayList;

    iput-object p1, p0, La/l;->a:La/F0;

    iput-object p3, p0, La/l;->c:Ljava/util/ArrayList;

    iput-object p2, p0, La/l;->b:Ljava/lang/String;

    new-instance p2, La/v;

    iget-object p1, p1, La/F0;->a:Ljava/lang/Object;

    check-cast p1, Lua/tehnika/monitor/MainActivity;

    invoke-direct {p2, p1, p0}, La/v;-><init>(Landroid/app/Activity;La/l;)V

    iput-object p2, p0, La/l;->k:La/v;

    return-void
.end method

.method public static varargs o([Ljava/lang/Object;)Lorg/json/JSONObject;
    .locals 4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const/4 v1, 0x0

    :goto_0
    array-length v2, p0

    if-lt v1, v2, :cond_0

    return-object v0

    :cond_0
    :try_start_0
    aget-object v2, p0, v1

    check-cast v2, Ljava/lang/String;

    add-int/lit8 v3, v1, 0x1

    aget-object v3, p0, v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    add-int/lit8 v1, v1, 0x2

    goto :goto_0
.end method


# virtual methods
.method public final A(Ljava/lang/String;II)V
    .locals 0

    iput-object p1, p0, La/l;->q:Ljava/lang/String;

    iput p2, p0, La/l;->t:I

    iput p3, p0, La/l;->u:I

    invoke-virtual {p0}, La/l;->r()V

    return-void
.end method

.method public final B()V
    .locals 9

    const/4 v0, 0x0

    iput-boolean v0, p0, La/l;->F:Z

    iget-object v1, p0, La/l;->e:La/F1;

    const/4 v2, 0x0

    iput-object v2, v1, La/F1;->f:La/E1;

    iget-object v3, v1, La/F1;->b:Ljava/util/ArrayDeque;

    invoke-virtual {v3}, Ljava/util/ArrayDeque;->clear()V

    iput v0, v1, La/F1;->e:I

    iput v0, v1, La/F1;->d:I

    const-string v1, ""

    iput-object v1, p0, La/l;->s:Ljava/lang/String;

    iput-object v1, p0, La/l;->r:Ljava/lang/String;

    iput-boolean v0, p0, La/l;->x:Z

    iput-object v2, p0, La/l;->B:La/W1;

    iput-object v2, p0, La/l;->C:La/U1;

    iget-object v1, p0, La/l;->E:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    const-string v1, "prepare"

    invoke-virtual {p0, v1, v0, v0}, La/l;->A(Ljava/lang/String;II)V

    iget-object v1, p0, La/l;->d:La/I1;

    invoke-virtual {v1}, La/I1;->b()I

    move-result v1

    const/4 v2, 0x2

    const-string v3, "skip"

    const-string v4, "permission"

    const/4 v5, 0x1

    if-ne v1, v2, :cond_4

    iget-object v1, p0, La/l;->a:La/F0;

    iget-object v6, p0, La/l;->k:La/v;

    iget-object v7, v6, La/v;->a:Landroid/app/Activity;

    invoke-virtual {v7}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v7

    const-string v8, "android.hardware.bluetooth_le"

    invoke-virtual {v7, v8}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_0

    const-string v0, "noBle"

    invoke-virtual {p0, v3, v0}, La/l;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v3, "blePermission"

    invoke-virtual {p0, v3, v0, v0}, La/l;->A(Ljava/lang/String;II)V

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1f

    if-lt v3, v7, :cond_1

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "android.permission.BLUETOOTH_SCAN"

    aput-object v3, v2, v0

    const-string v3, "android.permission.BLUETOOTH_CONNECT"

    aput-object v3, v2, v5

    goto :goto_0

    :cond_1
    new-array v2, v5, [Ljava/lang/String;

    const-string v3, "android.permission.ACCESS_FINE_LOCATION"

    aput-object v3, v2, v0

    :goto_0
    :try_start_0
    array-length v3, v2

    :goto_1
    if-lt v0, v3, :cond_2

    iget-object v0, v6, La/v;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, v6, La/v;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    new-instance v0, La/n;

    const/4 v1, 0x0

    invoke-direct {v0, v6, v1}, La/n;-><init>(La/v;I)V

    invoke-virtual {v6, v0}, La/v;->e(Ljava/lang/Runnable;)V

    return-void

    :cond_2
    aget-object v5, v2, v0

    iget-object v7, v1, La/F0;->a:Ljava/lang/Object;

    check-cast v7, Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v7, v5}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v5

    if-eqz v5, :cond_3

    iget-object v0, v1, La/F0;->a:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    const/16 v1, 0x69

    invoke-virtual {v0, v2, v1}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :catch_0
    invoke-virtual {p0, v4}, La/l;->h(Ljava/lang/String;)V

    goto :goto_2

    :cond_4
    iget-boolean v0, p0, La/l;->w:Z

    if-eqz v0, :cond_5

    invoke-virtual {p0, v3, v4}, La/l;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_5
    iget-object v0, p0, La/l;->d:La/I1;

    iget v0, v0, La/I1;->d:I

    iget-object v1, p0, La/l;->a:La/F0;

    new-instance v6, La/a;

    const/4 v7, 0x0

    invoke-direct {v6, p0, v0, v7}, La/a;-><init>(La/l;II)V

    iget-object v0, v1, La/F0;->a:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    :try_start_1
    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->g:La/x;

    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v8

    iget v8, v8, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    invoke-static {v7, v8}, La/x;->g(II)[Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7, v6}, La/x;->i([Ljava/lang/String;Ljava/lang/Runnable;)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    return-void

    :catch_1
    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->n:La/l;

    if-eqz v0, :cond_6

    iget-object v1, v0, La/l;->d:La/I1;

    invoke-virtual {v1}, La/I1;->d()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-virtual {v1}, La/I1;->b()I

    move-result v1

    if-eq v1, v2, :cond_6

    iput-boolean v5, v0, La/l;->w:Z

    invoke-virtual {v0, v3, v4}, La/l;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    :goto_2
    return-void
.end method

.method public final C(La/V1;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    :try_start_0
    iget-object v1, p0, La/l;->a:La/F0;

    iget-object v1, v1, La/F0;->a:Ljava/lang/Object;

    check-cast v1, Lua/tehnika/monitor/MainActivity;

    invoke-virtual {p1, v1}, La/V1;->a(Landroid/content/Context;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :catch_0
    :cond_0
    return v0
.end method

.method public final a(La/y;)Z
    .locals 7

    iget-object v0, p0, La/l;->e:La/F1;

    iget-object v0, v0, La/F1;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :cond_0
    if-lt v3, v1, :cond_1

    return v2

    :cond_1
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, La/E1;

    iget v5, v4, La/E1;->b:I

    if-nez v5, :cond_0

    iget-object v5, v4, La/E1;->c:La/y;

    if-eqz v5, :cond_0

    invoke-virtual {v5}, La/y;->a()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, La/y;->a()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v4}, La/E1;->c()Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 p1, 0x1

    return p1
.end method

.method public final b(Ljava/lang/String;I)V
    .locals 3

    iget-object v0, p0, La/l;->d:La/I1;

    invoke-virtual {v0}, La/I1;->c()I

    move-result v1

    iput-object p1, p0, La/l;->r:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v2, v2}, La/l;->A(Ljava/lang/String;II)V

    iget p1, v0, La/I1;->b:I

    if-gez p1, :cond_0

    if-lez p2, :cond_0

    iget-object p1, p0, La/l;->i:Landroid/os/Handler;

    new-instance v0, La/a;

    const/4 v2, 0x3

    invoke-direct {v0, p0, v1, v2}, La/a;-><init>(La/l;II)V

    int-to-long v1, p2

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method public final c()V
    .locals 2

    iget-object v0, p0, La/l;->d:La/I1;

    invoke-virtual {v0}, La/I1;->d()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, La/I1;->b()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    iget-boolean v0, p0, La/l;->x:Z

    if-nez v0, :cond_0

    const-string v0, "wifi"

    iget-object v1, p0, La/l;->r:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "stop"

    const-string v1, "changed"

    invoke-virtual {p0, v0, v1}, La/l;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final d(I)V
    .locals 7

    if-ltz p1, :cond_3

    iget-object v0, p0, La/l;->m:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, ""

    iput-object v0, p0, La/l;->r:Ljava/lang/String;

    iget-object v0, p0, La/l;->d:La/I1;

    invoke-virtual {v0}, La/I1;->c()I

    iget-object v0, p0, La/l;->m:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-instance v1, La/E1;

    iget-object v2, p0, La/l;->e:La/F1;

    iget-object v3, v2, La/F1;->a:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-direct {v1, v4, v5, v6, v0}, La/E1;-><init>(IILa/y;Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v2, La/F1;->b:Ljava/util/ArrayDeque;

    invoke-virtual {v0, v1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    iput-object v1, p0, La/l;->p:La/E1;

    const-string v0, "ble"

    iput-object v0, v1, La/E1;->l:Ljava/lang/String;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {v2, v0, v1}, La/F1;->c(J)La/E1;

    iget-object v0, p0, La/l;->k:La/v;

    if-ltz p1, :cond_2

    iget-object v1, v0, La/v;->e:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt p1, v2, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/bluetooth/BluetoothDevice;

    iput-object p1, v0, La/v;->h:Landroid/bluetooth/BluetoothDevice;

    new-instance p1, La/n;

    const/4 v1, 0x1

    invoke-direct {p1, v0, v1}, La/n;-><init>(La/v;I)V

    invoke-virtual {v0, p1}, La/v;->e(Ljava/lang/Runnable;)V

    return-void

    :cond_2
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_3
    :goto_0
    return-void
.end method

.method public final e(La/q1;Ljava/util/LinkedHashMap;I)V
    .locals 2

    iget-object v0, p0, La/l;->p:La/E1;

    if-eqz v0, :cond_2

    invoke-virtual {v0, p1}, La/E1;->d(La/q1;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    iput-object p2, p0, La/l;->n:Ljava/util/LinkedHashMap;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, La/l;->o:J

    const/4 p1, 0x0

    iput-boolean p1, p0, La/l;->A:Z

    iput-boolean p1, p0, La/l;->z:Z

    iget-object v0, p0, La/l;->p:La/E1;

    iput p3, v0, La/E1;->i:I

    invoke-interface {p2}, Ljava/util/Map;->size()I

    move-result p2

    iput p2, v0, La/E1;->h:I

    iget-boolean p2, p0, La/l;->y:Z

    if-eqz p2, :cond_1

    const-string p2, "fresh"

    invoke-virtual {p0, p2, p1, p1}, La/l;->A(Ljava/lang/String;II)V

    iget-object p1, p0, La/l;->d:La/I1;

    iget p1, p1, La/I1;->d:I

    iget-object p2, p0, La/l;->i:Landroid/os/Handler;

    new-instance p3, La/a;

    const/4 v0, 0x1

    invoke-direct {p3, p0, p1, v0}, La/a;-><init>(La/l;II)V

    const-wide/16 v0, 0x7530

    invoke-virtual {p2, p3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_1
    iget-object p1, p0, La/l;->e:La/F1;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p2

    const-string v0, "OK"

    const-string v1, "ok"

    invoke-virtual {p1, v1, v0, p2, p3}, La/F1;->a(Ljava/lang/String;Ljava/lang/String;J)V

    const-string p1, "found"

    invoke-virtual {p0, v1, p1}, La/l;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2
    :goto_0
    const-string p1, "changed"

    invoke-virtual {p0, p1}, La/l;->h(Ljava/lang/String;)V

    return-void
.end method

.method public final f(Ljava/lang/String;Ljava/lang/String;)V
    .locals 12

    const-string v0, ""

    iput-object v0, p0, La/l;->r:Ljava/lang/String;

    iget-object v0, p0, La/l;->d:La/I1;

    invoke-virtual {v0}, La/I1;->c()I

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v1, "ap"

    const/4 v2, 0x0

    const-string v4, "10.10.100.254"

    if-nez v0, :cond_0

    :try_start_0
    new-instance v5, La/y;

    const-string v6, "10.10.100.254"

    const-string v10, "auto"

    const/16 v8, 0x22c3

    const/4 v9, 0x1

    const/4 v11, 0x0

    move-object v7, p1

    invoke-direct/range {v5 .. v11}, La/y;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Z)V

    new-instance p1, La/V1;

    iget-object v0, p0, La/l;->B:La/W1;

    invoke-direct {p1, v0, v4, v2}, La/V1;-><init>(La/W1;Ljava/lang/String;Z)V

    invoke-virtual {p0, v5, p1, v1}, La/l;->g(La/y;La/V1;Ljava/lang/String;)La/E1;

    move-result-object p1

    iput-object p2, p1, La/E1;->m:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p1, "serial"

    const/16 p2, 0x4e20

    invoke-virtual {p0, p1, p2}, La/l;->b(Ljava/lang/String;I)V

    return-void

    :cond_0
    :goto_0
    const/16 p1, 0x22c3

    const/16 p2, 0x1f6

    filled-new-array {p1, p2}, [I

    move-result-object p1

    move p2, v2

    :goto_1
    const/4 v0, 0x2

    if-lt p2, v0, :cond_1

    invoke-virtual {p0}, La/l;->n()V

    return-void

    :cond_1
    aget v6, p1, p2

    new-instance v3, La/y;

    const/4 v5, 0x0

    const/4 v9, 0x1

    const/4 v7, 0x1

    const-string v8, "auto"

    invoke-direct/range {v3 .. v9}, La/y;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Z)V

    new-instance v0, La/V1;

    iget-object v5, p0, La/l;->B:La/W1;

    invoke-direct {v0, v5, v4, v2}, La/V1;-><init>(La/W1;Ljava/lang/String;Z)V

    invoke-virtual {p0, v3, v0, v1}, La/l;->g(La/y;La/V1;Ljava/lang/String;)La/E1;

    add-int/lit8 p2, p2, 0x1

    goto :goto_1
.end method

.method public final g(La/y;La/V1;Ljava/lang/String;)La/E1;
    .locals 6

    iget-object v0, p0, La/l;->d:La/I1;

    invoke-virtual {v0}, La/I1;->b()I

    move-result v0

    new-instance v1, La/E1;

    iget-object v2, p0, La/l;->e:La/F1;

    iget-object v3, v2, La/F1;->a:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    const-string v5, ""

    invoke-direct {v1, v4, v0, p1, v5}, La/E1;-><init>(IILa/y;Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v2, La/F1;->b:Ljava/util/ArrayDeque;

    invoke-virtual {v0, v1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    iput-object p3, v1, La/E1;->l:Ljava/lang/String;

    iget-object p3, p0, La/l;->f:Ljava/util/HashMap;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p3, v0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p2, p0, La/l;->g:Ljava/util/HashMap;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    iget-object p1, p1, La/y;->a:Ljava/lang/String;

    invoke-virtual {p2, p3, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1
.end method

.method public final h(Ljava/lang/String;)V
    .locals 10

    const-string v0, "bleFailed"

    if-nez p1, :cond_0

    move-object p1, v0

    :cond_0
    const-string v6, "unknown_GATT"

    const-string v7, "micro_variant"

    const-string v1, "off"

    const-string v2, "location"

    const-string v3, "permission"

    const-string v4, "profile"

    const-string v5, "unknown_profile"

    const-string v8, "changed"

    const-string v9, "empty"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move-object v0, p1

    goto :goto_0

    :cond_1
    const-string v1, "timeout"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-string v0, "TIMEOUT"

    :cond_2
    :goto_0
    iget-boolean p1, p0, La/l;->y:Z

    if-eqz p1, :cond_3

    const/4 p1, 0x1

    iput-boolean p1, p0, La/l;->A:Z

    const/4 p1, 0x0

    iput-boolean p1, p0, La/l;->z:Z

    invoke-virtual {p0, v0, p1, p1}, La/l;->A(Ljava/lang/String;II)V

    return-void

    :cond_3
    iget-object p1, p0, La/l;->d:La/I1;

    invoke-virtual {p1}, La/I1;->d()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {p1}, La/I1;->b()I

    move-result p1

    const/4 v1, 0x2

    if-eq p1, v1, :cond_4

    goto :goto_1

    :cond_4
    iget-object p1, p0, La/l;->e:La/F1;

    iget-object v1, p1, La/F1;->f:La/E1;

    const-string v2, "fail"

    if-eqz v1, :cond_5

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    invoke-virtual {p1, v2, v0, v3, v4}, La/F1;->a(Ljava/lang/String;Ljava/lang/String;J)V

    :cond_5
    invoke-virtual {p0, v2, v0}, La/l;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    :goto_1
    return-void
.end method

.method public final i(Ljava/lang/String;Ljava/lang/String;)V
    .locals 13

    iget-object v0, p0, La/l;->d:La/I1;

    invoke-virtual {v0}, La/I1;->d()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    const-string v1, ""

    iput-object v1, p0, La/l;->r:Ljava/lang/String;

    const/4 v1, 0x0

    iput-boolean v1, p0, La/l;->x:Z

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    const-string v4, "CANCELLED"

    iget-object v5, p0, La/l;->e:La/F1;

    const-string v6, "stop"

    invoke-virtual {v5, v6, v4, v2, v3}, La/F1;->a(Ljava/lang/String;Ljava/lang/String;J)V

    :goto_0
    iget-object v4, v5, La/F1;->b:Ljava/util/ArrayDeque;

    invoke-virtual {v4}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_d

    invoke-virtual {v0}, La/I1;->d()Z

    move-result v4

    const/4 v7, 0x1

    iget-object v8, v0, La/I1;->a:Ljava/util/ArrayList;

    if-nez v4, :cond_1

    move v3, v1

    goto :goto_4

    :cond_1
    invoke-virtual {v0}, La/I1;->c()I

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v4

    sub-int/2addr v4, v7

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La/H1;

    iget-wide v9, v4, La/H1;->b:J

    sub-long v9, v2, v9

    const-wide/16 v11, 0x0

    invoke-static {v11, v12, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    iput-wide v9, v4, La/H1;->e:J

    iput-object p2, v4, La/H1;->d:Ljava/lang/String;

    iput-object p1, v4, La/H1;->c:Ljava/lang/String;

    const-string v9, "ok"

    invoke-virtual {v9, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    const-string v11, "success"

    if-eqz v10, :cond_2

    iput-object v11, v0, La/I1;->c:Ljava/lang/String;

    goto :goto_3

    :cond_2
    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    const-string v2, "stopped"

    iput-object v2, v0, La/I1;->c:Ljava/lang/String;

    goto :goto_3

    :cond_3
    iget v6, v0, La/I1;->b:I

    if-gez v6, :cond_5

    const/4 v6, 0x3

    iget v4, v4, La/H1;->a:I

    if-ne v4, v6, :cond_4

    goto :goto_1

    :cond_4
    new-instance v6, La/H1;

    add-int/2addr v4, v7

    invoke-direct {v6, v4, v2, v3}, La/H1;-><init>(IJ)V

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_5
    :goto_1
    const-string v2, "failure"

    iput-object v2, v0, La/I1;->c:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v4

    move v2, v1

    :cond_6
    :goto_2
    if-lt v2, v4, :cond_c

    :goto_3
    invoke-virtual {v0}, La/I1;->d()Z

    move-result v0

    move v3, v0

    :goto_4
    invoke-virtual {p0}, La/l;->u()V

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-eqz v3, :cond_7

    const/4 v7, 0x2

    :cond_7
    sub-int/2addr v0, v7

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, La/H1;

    iget-object v10, v5, La/F1;->a:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v12

    move v0, v1

    move v2, v0

    :cond_8
    :goto_5
    if-lt v2, v12, :cond_b

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "stage="

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, v6, La/H1;->a:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " result="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " reason="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " passports="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " confirmed="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, v5, La/F1;->d:I

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " duration_ms="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, v6, La/H1;->e:J

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, La/l;->l:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    const/16 v4, 0x2000

    if-ge v2, v4, :cond_9

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0xa

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_9
    iput-object p2, p0, La/l;->q:Ljava/lang/String;

    iput v1, p0, La/l;->u:I

    iput v1, p0, La/l;->t:I

    if-eqz v3, :cond_a

    invoke-virtual {p0}, La/l;->B()V

    return-void

    :cond_a
    invoke-virtual {p0}, La/l;->r()V

    return-void

    :cond_b
    invoke-virtual {v10, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v2, v2, 0x1

    check-cast v4, La/E1;

    iget v7, v4, La/E1;->b:I

    iget v8, v6, La/H1;->a:I

    if-ne v7, v8, :cond_8

    invoke-virtual {v4}, La/E1;->a()Z

    move-result v4

    if-eqz v4, :cond_8

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_c
    invoke-virtual {v8, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, La/H1;

    iget-object v3, v3, La/H1;->c:Ljava/lang/String;

    invoke-virtual {v9, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    iput-object v11, v0, La/I1;->c:Ljava/lang/String;

    goto/16 :goto_2

    :cond_d
    invoke-virtual {v5, v2, v3}, La/F1;->c(J)La/E1;

    const-string v4, "NOT_RUN"

    const-string v7, "skip"

    invoke-virtual {v5, v7, v4, v2, v3}, La/F1;->a(Ljava/lang/String;Ljava/lang/String;J)V

    goto/16 :goto_0
.end method

.method public final j(La/q1;)V
    .locals 2

    iget-object v0, p0, La/l;->p:La/E1;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-boolean v1, p0, La/l;->y:Z

    if-eqz v1, :cond_2

    invoke-virtual {v0, p1}, La/E1;->d(La/q1;)Z

    move-result p1

    if-nez p1, :cond_1

    const/4 p1, 0x0

    iput-object p1, p0, La/l;->n:Ljava/util/LinkedHashMap;

    iget-object p1, p0, La/l;->k:La/v;

    invoke-virtual {p1}, La/v;->j()V

    const-string p1, "changed"

    invoke-virtual {p0, p1}, La/l;->h(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void

    :cond_2
    invoke-virtual {v0, p1}, La/E1;->b(La/q1;)V

    return-void
.end method

.method public final k(I)Z
    .locals 1

    iget-boolean v0, p0, La/l;->v:Z

    if-nez v0, :cond_0

    iget-object v0, p0, La/l;->d:La/I1;

    iget v0, v0, La/I1;->d:I

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final l()V
    .locals 17

    move-object/from16 v0, p0

    const-string v1, "noRoute"

    const-string v2, "fail"

    const-string v3, "wifi"

    iget-object v4, v0, La/l;->a:La/F0;

    iget-object v5, v0, La/l;->d:La/I1;

    invoke-virtual {v5}, La/I1;->b()I

    move-result v6

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-ne v6, v7, :cond_0

    move v6, v9

    goto :goto_0

    :cond_0
    move v6, v8

    :goto_0
    const/16 v7, 0x2710

    :try_start_0
    iget-object v10, v4, La/F0;->a:Ljava/lang/Object;

    check-cast v10, Lua/tehnika/monitor/MainActivity;

    const-string v11, "connectivity"

    invoke-virtual {v10, v11}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/net/ConnectivityManager;

    invoke-static {v10}, Lua/tehnika/monitor/MainActivity;->f0(Landroid/net/ConnectivityManager;)Landroid/net/Network;

    move-result-object v13

    invoke-virtual {v5}, La/I1;->b()I

    move-result v10
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v4, v4, La/F0;->a:Ljava/lang/Object;

    move-object v12, v4

    check-cast v12, Lua/tehnika/monitor/MainActivity;

    if-nez v10, :cond_1

    if-eqz v13, :cond_1

    :try_start_1
    new-instance v11, La/U1;

    iget-object v14, v0, La/l;->c:Ljava/util/ArrayList;

    iget-object v4, v12, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    const-string v10, "vpnLan"

    const-string v15, ""

    invoke-interface {v4, v10, v15}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const/16 v16, 0x22c3

    invoke-direct/range {v11 .. v16}, La/U1;-><init>(Landroid/content/Context;Landroid/net/Network;Ljava/util/ArrayList;Ljava/lang/String;I)V

    iput-object v11, v0, La/l;->C:La/U1;

    iget-object v4, v11, La/U1;->c:La/W1;

    iput-object v4, v0, La/l;->B:La/W1;

    goto :goto_1

    :cond_1
    invoke-static {v12}, La/W1;->d(Landroid/content/Context;)La/W1;

    move-result-object v4

    iput-object v4, v0, La/l;->B:La/W1;

    :goto_1
    iget-object v4, v0, La/l;->B:La/W1;

    if-eqz v4, :cond_2

    iget-object v4, v4, La/W1;->c:La/f0;

    iget-object v4, v4, La/f0;->a:Ljava/lang/String;

    const-string v10, "10.10.100."

    invoke-virtual {v4, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    iget-object v4, v0, La/l;->B:La/W1;

    iget-object v4, v4, La/W1;->c:La/f0;

    const-string v10, "10.10.100.254"

    invoke-virtual {v4, v10}, La/f0;->a(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    move v4, v9

    goto :goto_2

    :cond_2
    move v4, v8

    :goto_2
    if-eqz v6, :cond_4

    if-nez v4, :cond_3

    invoke-virtual {v0, v3, v7}, La/l;->b(Ljava/lang/String;I)V

    return-void

    :cond_3
    invoke-virtual {v5}, La/I1;->c()I

    move-result v4

    iget-object v5, v0, La/l;->B:La/W1;

    const-string v9, "ap"

    invoke-virtual {v0, v9, v8, v8}, La/l;->A(Ljava/lang/String;II)V

    new-instance v8, La/b;

    const/4 v9, 0x1

    invoke-direct {v8, v0, v5, v4, v9}, La/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    iget-object v4, v0, La/l;->h:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v4, v8}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    :cond_4
    if-eqz v4, :cond_5

    iget v4, v5, La/I1;->b:I

    if-gez v4, :cond_5

    const-string v4, "skip"

    const-string v5, "direct"

    invoke-virtual {v0, v4, v5}, La/l;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_5
    iget-object v4, v0, La/l;->C:La/U1;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    iget-object v8, v0, La/l;->E:Ljava/util/ArrayList;

    if-eqz v4, :cond_7

    :try_start_2
    iget-object v4, v4, La/U1;->e:La/e0;

    if-eqz v4, :cond_6

    iput-boolean v9, v4, La/e0;->H:Z

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_6
    iget-object v4, v0, La/l;->C:La/U1;

    iget-object v4, v4, La/U1;->f:La/e0;

    if-eqz v4, :cond_9

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_7
    invoke-virtual {v5}, La/I1;->b()I

    move-result v4

    const/16 v5, 0x22c3

    if-nez v4, :cond_8

    new-instance v4, La/e0;

    iget-object v10, v0, La/l;->B:La/W1;

    iget-object v11, v10, La/W1;->c:La/f0;

    iget-object v12, v10, La/W1;->d:Ljava/util/ArrayList;

    new-instance v13, La/F0;

    invoke-direct {v13, v10}, La/F0;-><init>(Ljava/lang/Object;)V

    invoke-direct {v4, v11, v5, v12, v13}, La/e0;-><init>(La/f0;ILjava/util/List;La/d0;)V

    iput-boolean v9, v4, La/e0;->H:Z

    goto :goto_3

    :cond_8
    iget-object v4, v0, La/l;->B:La/W1;

    iget-object v10, v4, La/W1;->c:La/f0;

    new-instance v11, La/F0;

    invoke-direct {v11, v4}, La/F0;-><init>(Ljava/lang/Object;)V

    new-instance v4, La/e0;

    sget-object v12, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-direct {v4, v10, v5, v12, v11}, La/e0;-><init>(La/f0;ILjava/util/List;La/d0;)V

    iput-boolean v9, v4, La/e0;->G:Z

    :goto_3
    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_9
    :goto_4
    invoke-virtual {v8}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-virtual {v0, v2, v1}, La/l;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    invoke-virtual {v0}, La/l;->x()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    :catch_0
    if-eqz v6, :cond_b

    invoke-virtual {v0, v3, v7}, La/l;->b(Ljava/lang/String;I)V

    goto :goto_5

    :cond_b
    invoke-virtual {v0, v2, v1}, La/l;->i(Ljava/lang/String;Ljava/lang/String;)V

    :goto_5
    return-void
.end method

.method public final m()V
    .locals 3

    iget-object v0, p0, La/l;->d:La/I1;

    invoke-virtual {v0}, La/I1;->d()Z

    move-result v1

    if-eqz v1, :cond_3

    iget-boolean v1, p0, La/l;->x:Z

    if-nez v1, :cond_3

    invoke-virtual {v0}, La/I1;->b()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, La/l;->C:La/U1;

    iget-object v1, p0, La/l;->a:La/F0;

    if-eqz v0, :cond_1

    iget-object v2, v1, La/F0;->a:Ljava/lang/Object;

    check-cast v2, Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v0, v2}, La/U1;->a(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, La/l;->c()V

    return-void

    :cond_1
    iget-object v0, p0, La/l;->B:La/W1;

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    :try_start_0
    iget-object v1, v1, La/F0;->a:Ljava/lang/Object;

    check-cast v1, Lua/tehnika/monitor/MainActivity;

    invoke-static {v1}, La/W1;->d(Landroid/content/Context;)La/W1;

    move-result-object v1

    invoke-virtual {v0, v1}, La/W1;->e(La/W1;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, La/l;->c()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    invoke-virtual {p0}, La/l;->c()V

    :cond_3
    :goto_0
    return-void
.end method

.method public final n()V
    .locals 4

    iget-object v0, p0, La/l;->d:La/I1;

    invoke-virtual {v0}, La/I1;->d()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, La/l;->e:La/F1;

    iget-object v1, v0, La/F1;->b:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_7

    iget-object v1, p0, La/l;->E:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, La/l;->x()V

    return-void

    :cond_1
    iget v1, v0, La/F1;->d:I

    if-lez v1, :cond_2

    const-string v2, "ok"

    goto :goto_0

    :cond_2
    const-string v2, "fail"

    :goto_0
    if-lez v1, :cond_3

    const-string v0, "found"

    goto :goto_1

    :cond_3
    iget-object v1, p0, La/l;->s:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v0, p0, La/l;->s:Ljava/lang/String;

    goto :goto_1

    :cond_4
    iget-boolean v1, p0, La/l;->F:Z

    if-eqz v1, :cond_5

    const-string v0, "missingSn"

    goto :goto_1

    :cond_5
    iget v0, v0, La/F1;->e:I

    if-lez v0, :cond_6

    const-string v0, "noData"

    goto :goto_1

    :cond_6
    const-string v0, "none"

    :goto_1
    invoke-virtual {p0, v2, v0}, La/l;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, La/F1;->c(J)La/E1;

    move-result-object v0

    iget-object v1, p0, La/l;->f:Ljava/util/HashMap;

    iget v2, v0, La/E1;->a:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/V1;

    invoke-virtual {p0, v1}, La/l;->C(La/V1;)Z

    move-result v2

    if-nez v2, :cond_8

    invoke-virtual {p0}, La/l;->c()V

    return-void

    :cond_8
    iget-object v2, v0, La/E1;->l:Ljava/lang/String;

    const-string v3, "vpn"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    iget-object v2, v0, La/E1;->c:La/y;

    invoke-virtual {p0, v2}, La/l;->a(La/y;)Z

    move-result v2

    if-eqz v2, :cond_9

    const-string v0, "unused"

    const-string v1, "duplicate"

    invoke-virtual {p0, v0, v1}, La/l;->s(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_9
    invoke-virtual {p0, v0, v1}, La/l;->p(La/E1;La/V1;)V

    return-void
.end method

.method public final p(La/E1;La/V1;)V
    .locals 7

    invoke-virtual {p0, p2}, La/l;->C(La/V1;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, La/l;->c()V

    return-void

    :cond_0
    iget-object v0, p0, La/l;->d:La/I1;

    invoke-virtual {v0}, La/I1;->c()I

    move-result v3

    iget v0, p1, La/E1;->p:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p1, La/E1;->p:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_1

    :goto_0
    move v6, v1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    goto :goto_0

    :goto_1
    if-eqz v6, :cond_2

    const-string v0, "retryRead"

    goto :goto_2

    :cond_2
    const-string v0, "probe"

    :goto_2
    iget-object v1, p0, La/l;->e:La/F1;

    iget v2, v1, La/F1;->e:I

    iget-object v1, v1, La/F1;->b:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->size()I

    move-result v1

    add-int/2addr v1, v2

    invoke-virtual {p0, v0, v2, v1}, La/l;->A(Ljava/lang/String;II)V

    new-instance v1, La/i;

    move-object v2, p0

    move-object v5, p1

    move-object v4, p2

    invoke-direct/range {v1 .. v6}, La/i;-><init>(La/l;ILa/V1;La/E1;Z)V

    move-object v5, v4

    move-object v4, p1

    move p1, v6

    iget-object p2, v2, La/l;->h:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p2, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    iget-object p2, v2, La/l;->i:Landroid/os/Handler;

    new-instance v1, La/f;

    const/4 v6, 0x1

    invoke-direct/range {v1 .. v6}, La/f;-><init>(La/l;ILa/E1;La/V1;I)V

    if-eqz p1, :cond_3

    const/16 p1, 0x36b0

    goto :goto_3

    :cond_3
    const/16 p1, 0x5dc0

    :goto_3
    int-to-long v2, p1

    invoke-virtual {p2, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final q(La/E1;La/V1;Ljava/lang/String;)V
    .locals 6

    invoke-virtual {p0, p2}, La/l;->C(La/V1;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, La/l;->c()V

    return-void

    :cond_0
    iget-object v0, p1, La/E1;->c:La/y;

    if-eqz v0, :cond_2

    iget-boolean v0, v0, La/y;->c:Z

    if-nez v0, :cond_2

    iget v0, p1, La/E1;->p:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    invoke-virtual {p1}, La/E1;->a()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p3}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "MODBUS_BUSY"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :sswitch_1
    const-string v0, "TRUNCATED"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :sswitch_2
    const-string v0, "TIMEOUT"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :sswitch_3
    const-string v0, "CONNECTION_ABORTED"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :sswitch_4
    const-string v0, "PEER_CLOSED"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :sswitch_5
    const-string v0, "CONNECTION_RESET"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    :cond_2
    :goto_0
    move-object v1, p0

    goto :goto_1

    :cond_3
    iput-object p3, p1, La/E1;->o:Ljava/lang/String;

    iget-object p3, p0, La/l;->d:La/I1;

    invoke-virtual {p3}, La/I1;->c()I

    move-result v2

    iget-object p3, p0, La/l;->e:La/F1;

    iget v0, p3, La/F1;->e:I

    iget-object p3, p3, La/F1;->b:Ljava/util/ArrayDeque;

    invoke-virtual {p3}, Ljava/util/ArrayDeque;->size()I

    move-result p3

    add-int/2addr p3, v0

    const-string v1, "retryRead"

    invoke-virtual {p0, v1, v0, p3}, La/l;->A(Ljava/lang/String;II)V

    iget-object p3, p0, La/l;->i:Landroid/os/Handler;

    new-instance v0, La/f;

    const/4 v5, 0x2

    move-object v1, p0

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v0 .. v5}, La/f;-><init>(La/l;ILa/E1;La/V1;I)V

    const-wide/16 p1, 0x15e

    invoke-virtual {p3, v0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :goto_1
    const-string p1, "fail"

    invoke-virtual {p0, p1, p3}, La/l;->s(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :sswitch_data_0
    .sparse-switch
        -0x70e12b72 -> :sswitch_5
        -0x4c118917 -> :sswitch_4
        -0x45defcb2 -> :sswitch_3
        -0x238526bf -> :sswitch_2
        0x5ef6f9e -> :sswitch_1
        0x791ca55a -> :sswitch_0
    .end sparse-switch
.end method

.method public final r()V
    .locals 45

    move-object/from16 v0, p0

    iget-boolean v1, v0, La/l;->v:Z

    if-eqz v1, :cond_0

    goto/16 :goto_6

    :cond_0
    new-instance v17, Lorg/json/JSONArray;

    invoke-direct/range {v17 .. v17}, Lorg/json/JSONArray;-><init>()V

    new-instance v19, Lorg/json/JSONArray;

    invoke-direct/range {v19 .. v19}, Lorg/json/JSONArray;-><init>()V

    iget-object v1, v0, La/l;->e:La/F1;

    iget-object v1, v1, La/F1;->a:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const-string v5, ""

    if-lt v4, v2, :cond_6

    iget-object v1, v0, La/l;->d:La/I1;

    iget-object v6, v1, La/I1;->a:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v7

    move v1, v3

    :goto_1
    if-lt v1, v7, :cond_5

    iget-object v1, v0, La/l;->a:La/F0;

    move v8, v3

    iget-object v3, v0, La/l;->b:Ljava/lang/String;

    iget-object v2, v0, La/l;->d:La/I1;

    invoke-virtual {v2}, La/I1;->b()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v4, v0, La/l;->d:La/I1;

    iget v4, v4, La/I1;->b:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget-object v4, v0, La/l;->d:La/I1;

    iget-object v9, v4, La/I1;->c:Ljava/lang/String;

    iget-object v11, v0, La/l;->q:Ljava/lang/String;

    iget v4, v0, La/l;->t:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    iget v4, v0, La/l;->u:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    iget-object v4, v0, La/l;->s:Ljava/lang/String;

    iget-object v6, v0, La/l;->r:Ljava/lang/String;

    iget-object v10, v0, La/l;->a:La/F0;

    iget-object v10, v10, La/F0;->a:Ljava/lang/Object;

    check-cast v10, Lua/tehnika/monitor/MainActivity;

    const-string v12, "connectivity"

    invoke-virtual {v10, v12}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/net/ConnectivityManager;

    invoke-static {v10}, Lua/tehnika/monitor/MainActivity;->f0(Landroid/net/ConnectivityManager;)Landroid/net/Network;

    move-result-object v10

    if-eqz v10, :cond_1

    const/4 v10, 0x1

    goto :goto_2

    :cond_1
    move v10, v8

    :goto_2
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v25

    iget-object v10, v0, La/l;->a:La/F0;

    iget-object v10, v10, La/F0;->a:Ljava/lang/Object;

    check-cast v10, Lua/tehnika/monitor/MainActivity;

    iget-object v10, v10, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    const-string v12, "vpnLan"

    invoke-interface {v10, v12, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v27

    new-instance v5, Lorg/json/JSONArray;

    iget-object v10, v0, La/l;->m:Ljava/util/List;

    invoke-direct {v5, v10}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    iget-object v10, v0, La/l;->d:La/I1;

    invoke-virtual {v10}, La/I1;->a()Z

    move-result v10

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v31

    iget-boolean v10, v0, La/l;->y:Z

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v33

    iget-boolean v10, v0, La/l;->z:Z

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v35

    iget-object v10, v0, La/l;->p:La/E1;

    if-nez v10, :cond_2

    goto :goto_3

    :cond_2
    iget v8, v10, La/E1;->a:I

    :goto_3
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v37

    iget-boolean v8, v0, La/l;->y:Z

    if-eqz v8, :cond_3

    iget-object v8, v0, La/l;->n:Ljava/util/LinkedHashMap;

    if-eqz v8, :cond_3

    new-instance v8, Lorg/json/JSONObject;

    iget-object v12, v0, La/l;->n:Ljava/util/LinkedHashMap;

    invoke-direct {v8, v12}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    move-object/from16 v39, v8

    goto :goto_4

    :cond_3
    const/16 v39, 0x0

    :goto_4
    iget-boolean v8, v0, La/l;->A:Z

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v41

    move-object v12, v11

    iget-wide v10, v0, La/l;->o:J

    const-wide/16 v20, 0x0

    cmp-long v10, v10, v20

    if-nez v10, :cond_4

    move-object v14, v9

    goto :goto_5

    :cond_4
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    move-object v14, v9

    iget-wide v8, v0, La/l;->o:J

    sub-long v20, v10, v8

    :goto_5
    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v43

    const-string v40, "stale"

    const-string v42, "age"

    move-object/from16 v29, v5

    move-object v5, v2

    const-string v2, "id"

    move-object/from16 v21, v4

    const-string v4, "method"

    move-object/from16 v23, v6

    const-string v6, "single"

    const-string v8, "state"

    const-string v10, "status"

    move-object v11, v12

    const-string v12, "count"

    move-object v9, v14

    const-string v14, "total"

    const/16 v18, 0x0

    const-string v16, "rows"

    move-object/from16 v20, v18

    const-string v18, "steps"

    move-object/from16 v22, v20

    const-string v20, "issue"

    move-object/from16 v24, v22

    const-string v22, "prompt"

    move-object/from16 v26, v24

    const-string v24, "vpn"

    move-object/from16 v28, v26

    const-string v26, "subnet"

    move-object/from16 v30, v28

    const-string v28, "options"

    move-object/from16 v32, v30

    const-string v30, "canContinue"

    move-object/from16 v34, v32

    const-string v32, "view"

    move-object/from16 v36, v34

    const-string v34, "refresh"

    move-object/from16 v38, v36

    const-string v36, "bleId"

    move-object/from16 v44, v38

    const-string v38, "sample"

    move-object/from16 v0, v44

    filled-new-array/range {v2 .. v43}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, La/l;->o([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v1, La/F0;->a:Ljava/lang/Object;

    check-cast v1, Lua/tehnika/monitor/MainActivity;

    const-string v3, "onQuickSearch"

    invoke-virtual {v1, v3, v2, v0}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;Ljava/lang/Object;La/t0;)V

    :goto_6
    return-void

    :cond_5
    move v8, v3

    move-object/from16 v0, v17

    move-object/from16 v3, v19

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    check-cast v2, La/H1;

    iget v4, v2, La/H1;->a:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    iget-object v12, v2, La/H1;->c:Ljava/lang/String;

    iget-object v14, v2, La/H1;->d:Ljava/lang/String;

    const-string v9, "method"

    const-string v11, "result"

    const-string v13, "reason"

    filled-new-array/range {v9 .. v14}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, La/l;->o([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v3, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move v3, v8

    move-object/from16 v0, p0

    goto/16 :goto_1

    :cond_6
    move v8, v3

    move-object/from16 v0, v17

    move-object/from16 v3, v19

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v4, v4, 0x1

    check-cast v6, La/E1;

    iget-object v7, v6, La/E1;->t:Ljava/lang/String;

    const-string v9, "unused"

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_7

    iget-object v7, v6, La/E1;->t:Ljava/lang/String;

    const-string v9, "pending"

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_7

    iget-object v7, v6, La/E1;->t:Ljava/lang/String;

    const-string v9, "run"

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_8

    :cond_7
    move-object/from16 v17, v0

    move-object/from16 v19, v3

    move v3, v8

    move-object/from16 v0, p0

    goto/16 :goto_0

    :cond_8
    iget v7, v6, La/E1;->a:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    iget v7, v6, La/E1;->e:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    iget-object v14, v6, La/E1;->l:Ljava/lang/String;

    iget v7, v6, La/E1;->b:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    iget-object v7, v6, La/E1;->v:Ljava/lang/Double;

    iget-object v9, v6, La/E1;->c:La/y;

    if-nez v9, :cond_9

    iget v9, v6, La/E1;->q:I

    goto :goto_7

    :cond_9
    iget v9, v9, La/y;->e:I

    :goto_7
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    iget v9, v6, La/E1;->g:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    iget v9, v6, La/E1;->f:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    iget-object v9, v6, La/E1;->c:La/y;

    if-nez v9, :cond_a

    iget-object v5, v6, La/E1;->d:Ljava/lang/String;

    move-object/from16 v39, v1

    move/from16 v40, v2

    :goto_8
    move-object/from16 v26, v5

    goto :goto_a

    :cond_a
    move-object/from16 v39, v1

    move/from16 v40, v2

    iget-wide v1, v9, La/y;->d:J

    invoke-static {v1, v2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    iget-object v11, v9, La/y;->a:Ljava/lang/String;

    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v2, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v11, " \u00b7 "

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v11, v9, La/y;->e:I

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-boolean v9, v9, La/y;->c:Z

    if-nez v9, :cond_c

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v9

    const/4 v11, 0x4

    if-gt v9, v11, :cond_b

    goto :goto_9

    :cond_b
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v9, " \u00b7 \u2026"

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v9

    sub-int/2addr v9, v11

    invoke-virtual {v1, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_c
    :goto_9
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_8

    :goto_a
    iget-boolean v1, v6, La/E1;->w:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v28

    iget-object v1, v6, La/E1;->u:Ljava/lang/String;

    invoke-virtual {v6}, La/E1;->c()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v32

    invoke-virtual {v6}, La/E1;->a()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v34

    iget v2, v6, La/E1;->h:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v36

    iget v2, v6, La/E1;->i:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v38

    const-string v35, "fields"

    const-string v37, "expected"

    const-string v9, "id"

    const-string v11, "group"

    const-string v13, "side"

    const-string v15, "method"

    const-string v17, "watts"

    const-string v19, "port"

    const-string v21, "phases"

    const-string v23, "mppts"

    const-string v25, "hint"

    const-string v27, "micro"

    const-string v29, "code"

    const-string v31, "ok"

    const-string v33, "identified"

    move-object/from16 v30, v1

    move-object/from16 v18, v7

    filled-new-array/range {v9 .. v38}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/l;->o([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v6}, La/E1;->c()Z

    move-result v2

    if-eqz v2, :cond_e

    iget-object v2, v6, La/E1;->c:La/y;

    if-eqz v2, :cond_e

    :try_start_0
    const-string v5, "target"

    const-string v9, "host"

    iget-object v10, v2, La/y;->a:Ljava/lang/String;

    const-string v11, "serial"

    invoke-virtual {v2}, La/y;->d()Ljava/lang/String;

    move-result-object v12

    const-string v13, "unit"

    iget v6, v2, La/y;->f:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const-string v15, "port"

    iget v6, v2, La/y;->e:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    const-string v17, "profile"

    iget-object v6, v2, La/y;->b:Ljava/lang/String;

    const-string v19, "transport"

    iget-boolean v2, v2, La/y;->c:Z

    if-eqz v2, :cond_d

    const-string v2, "modbus-tcp"

    :goto_b
    move-object/from16 v20, v2

    move-object/from16 v18, v6

    goto :goto_c

    :cond_d
    const-string v2, "v5"

    goto :goto_b

    :goto_c
    filled-new-array/range {v9 .. v20}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, La/l;->o([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v1, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-object/from16 v2, p0

    goto :goto_d

    :cond_e
    move-object/from16 v2, p0

    iget-object v5, v2, La/l;->g:Ljava/util/HashMap;

    iget v7, v6, La/E1;->a:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_f

    :try_start_1
    const-string v5, "manualHost"

    iget-object v7, v2, La/l;->g:Ljava/util/HashMap;

    iget v6, v6, La/E1;->a:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_f
    :goto_d
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-object/from16 v17, v0

    move-object v0, v2

    move-object/from16 v19, v3

    move v3, v8

    move-object/from16 v1, v39

    move/from16 v2, v40

    goto/16 :goto_0
.end method

.method public final s(Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-object v2, p0, La/l;->e:La/F1;

    invoke-virtual {v2, p1, p2, v0, v1}, La/F1;->a(Ljava/lang/String;Ljava/lang/String;J)V

    iget-object p2, p0, La/l;->d:La/I1;

    invoke-virtual {p2}, La/I1;->b()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    const-string v0, "ok"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    :goto_0
    iget-object p1, v2, La/F1;->b:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "found"

    invoke-virtual {p0, v0, p1}, La/l;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object p1, v2, La/F1;->b:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, La/E1;

    iput-wide v3, p1, La/E1;->j:J

    const-string p2, "unused"

    iput-object p2, p1, La/E1;->t:Ljava/lang/String;

    const-string p2, "NOT_NEEDED"

    iput-object p2, p1, La/E1;->u:Ljava/lang/String;

    const-wide/16 v5, 0x0

    invoke-static {v5, v6, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    iput-wide v5, p1, La/E1;->k:J

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, La/I1;->c()I

    move-result p1

    invoke-virtual {p0}, La/l;->r()V

    iget-object p2, p0, La/l;->i:Landroid/os/Handler;

    new-instance v0, La/a;

    const/4 v1, 0x2

    invoke-direct {v0, p0, p1, v1}, La/a;-><init>(La/l;II)V

    const-wide/16 v1, 0x64

    invoke-virtual {p2, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final t()V
    .locals 3

    const/4 v0, 0x1

    iput-boolean v0, p0, La/l;->z:Z

    iget-object v0, p0, La/l;->d:La/I1;

    invoke-virtual {v0}, La/I1;->c()I

    iget-object v0, p0, La/l;->k:La/v;

    iget-object v1, v0, La/v;->h:Landroid/bluetooth/BluetoothDevice;

    if-eqz v1, :cond_0

    new-instance v1, La/n;

    const/4 v2, 0x1

    invoke-direct {v1, v0, v2}, La/n;-><init>(La/v;I)V

    invoke-virtual {v0, v1}, La/v;->e(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public final u()V
    .locals 2

    iget-object v0, p0, La/l;->D:La/e0;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, La/e0;->b()V

    const/4 v0, 0x0

    iput-object v0, p0, La/l;->D:La/e0;

    :cond_0
    iget-object v0, p0, La/l;->C:La/U1;

    if-eqz v0, :cond_2

    iget-object v1, v0, La/U1;->e:La/e0;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, La/e0;->b()V

    :cond_1
    iget-object v0, v0, La/U1;->f:La/e0;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, La/e0;->b()V

    :cond_2
    iget-object v0, p0, La/l;->E:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, La/l;->j:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catch_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v0, p0, La/l;->k:La/v;

    invoke-virtual {v0}, La/v;->j()V

    return-void

    :cond_3
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/net/Socket;

    :try_start_0
    invoke-virtual {v1}, Ljava/net/Socket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0
.end method

.method public final v()Ljava/lang/String;
    .locals 9

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\nSearch \u00b7 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, La/l;->d:La/I1;

    iget v1, v1, La/I1;->b:I

    if-gez v1, :cond_0

    const-string v1, "AUTO"

    goto :goto_0

    :cond_0
    const-string v1, "manual"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v2, p0, La/l;->l:Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    iget-object v2, p0, La/l;->e:La/F1;

    iget-object v2, v2, La/F1;->a:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :cond_1
    :goto_1
    if-lt v4, v3, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, La/E1;

    iget-object v6, v5, La/E1;->t:Ljava/lang/String;

    const-string v7, "unused"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    const/16 v7, 0x5dc0

    if-le v6, v7, :cond_3

    const-string v1, "truncated\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_3
    const/16 v6, 0x23

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v6, v5, La/E1;->a:I

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v6, 0x20

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "method="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v7, v5, La/E1;->b:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " path="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v5, La/E1;->l:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " port="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v5, La/E1;->c:La/y;

    if-nez v7, :cond_4

    iget v7, v5, La/E1;->q:I

    goto :goto_3

    :cond_4
    iget v7, v7, La/y;->e:I

    :goto_3
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " passport="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, La/E1;->a()Z

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v7, " measured="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, La/E1;->c()Z

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v7, " code="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v5, La/E1;->u:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " ms="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v7, v5, La/E1;->k:J

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, " sn_source="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v5, La/E1;->m:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v5, La/E1;->n:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " attempts="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v5, La/E1;->p:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object v7, v5, La/E1;->o:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_5

    const-string v5, ""

    goto :goto_4

    :cond_5
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, " attempt1="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v8, v5, La/E1;->o:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " attempt2="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v5, La/E1;->u:Ljava/lang/String;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_4
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_1
.end method

.method public final w()V
    .locals 2

    iget-boolean v0, p0, La/l;->x:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, La/l;->d:La/I1;

    invoke-virtual {v0}, La/I1;->d()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, La/I1;->b()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, La/l;->x:Z

    const-string v0, ""

    iput-object v0, p0, La/l;->r:Ljava/lang/String;

    invoke-virtual {p0}, La/l;->l()V

    :cond_0
    return-void
.end method

.method public final x()V
    .locals 10

    iget-object v0, p0, La/l;->E:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, La/l;->n()V

    return-void

    :cond_0
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, La/e0;

    iput-object v5, p0, La/l;->D:La/e0;

    iget-object v0, p0, La/l;->C:La/U1;

    if-eqz v0, :cond_1

    iget-object v0, v0, La/U1;->f:La/e0;

    if-ne v5, v0, :cond_1

    const-string v0, "vpn"

    :goto_0
    move-object v6, v0

    goto :goto_1

    :cond_1
    const-string v0, "wifi"

    goto :goto_0

    :goto_1
    iget-object v0, p0, La/l;->d:La/I1;

    invoke-virtual {v0}, La/I1;->c()I

    move-result v4

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    iget-object v0, v5, La/e0;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {p0, v6, v1, v0}, La/l;->A(Ljava/lang/String;II)V

    new-instance v2, La/c;

    const/4 v9, 0x2

    move-object v3, p0

    invoke-direct/range {v2 .. v9}, La/c;-><init>(La/l;ILa/e0;Ljava/lang/String;JI)V

    iget-object v0, v3, La/l;->h:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    iget-object v0, v3, La/l;->i:Landroid/os/Handler;

    new-instance v2, La/c;

    const/4 v9, 0x3

    invoke-direct/range {v2 .. v9}, La/c;-><init>(La/l;ILa/e0;Ljava/lang/String;JI)V

    const-wide/32 v3, 0x80e8

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final y(ILa/e0;Ljava/lang/String;JLjava/lang/String;)V
    .locals 27

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    invoke-virtual/range {p0 .. p1}, La/l;->k(I)Z

    move-result v3

    if-eqz v3, :cond_34

    iget-object v3, v0, La/l;->D:La/e0;

    if-eq v3, v1, :cond_0

    goto/16 :goto_18

    :cond_0
    const/4 v3, 0x0

    iput-object v3, v0, La/l;->D:La/e0;

    iget-object v4, v0, La/l;->d:La/I1;

    invoke-virtual {v4}, La/I1;->c()I

    const-string v4, "vpn"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    const-string v5, "route"

    move-object/from16 v6, p6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    iget-object v5, v0, La/l;->a:La/F0;

    iget-object v5, v5, La/F0;->a:Ljava/lang/Object;

    check-cast v5, Lua/tehnika/monitor/MainActivity;

    const-string v7, "connectivity"

    invoke-virtual {v5, v7}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/ConnectivityManager;

    invoke-static {v5}, Lua/tehnika/monitor/MainActivity;->f0(Landroid/net/ConnectivityManager;)Landroid/net/Network;

    move-result-object v5

    if-eqz v5, :cond_3

    iget-object v5, v1, La/e0;->A:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v5

    if-lez v5, :cond_1

    const-string v5, "lanDenied"

    goto :goto_0

    :cond_1
    const-string v5, "vpnLocal"

    goto :goto_0

    :cond_2
    move-object/from16 v6, p6

    :cond_3
    move-object v5, v6

    :goto_0
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "stage="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v0, La/l;->d:La/I1;

    invoke-virtual {v7}, La/I1;->b()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " path="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " socket="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v4, :cond_4

    const-string v7, "VPN_PER_ADDRESS"

    goto :goto_2

    :cond_4
    iget-object v7, v0, La/l;->B:La/W1;

    new-instance v8, Ljava/lang/StringBuilder;

    iget-object v9, v7, La/W1;->b:Landroid/net/Network;

    if-nez v9, :cond_5

    const-string v9, "WIFI_NETWORK"

    goto :goto_1

    :cond_5
    const-string v9, "PER_ADDRESS"

    :goto_1
    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v9, " system_tcp="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v7, La/W1;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, " wifi_tcp="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v7, La/W1;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, " bind_errors="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v7, La/W1;->j:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :goto_2
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " ms="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    sub-long v7, v7, p4

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, La/e0;->o()Ljava/util/ArrayList;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_3
    if-lt v11, v8, :cond_32

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "attempted="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v8, v1, La/e0;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v8}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v1, La/e0;->b:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " network="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, La/e0;->h()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " tcp="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v1, La/e0;->u:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, " open="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v1, La/e0;->v:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, " route_errors="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v1, La/e0;->x:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, " timeouts="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v1, La/e0;->w:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, " socket_errors="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v1, La/e0;->z:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, " denied="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v1, La/e0;->A:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, " no_route="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v1, La/e0;->B:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, " system_v5="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v1, La/e0;->C:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, " silent_v5="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v1, La/e0;->D:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, " udp="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v1, La/e0;->t:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v8}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " udp_errors="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v1, La/e0;->y:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, " verified="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-boolean v8, v1, La/e0;->H:Z

    if-eqz v8, :cond_6

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v10, " refused="

    invoke-direct {v8, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v10, v1, La/e0;->L:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, " first_listen_ms="

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v1, La/e0;->K:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v10}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v10

    invoke-virtual {v8, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_4

    :cond_6
    const-string v8, ""

    :goto_4
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " partial="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v8, v1, La/e0;->r:Z

    const/4 v14, 0x1

    if-nez v8, :cond_7

    iget-object v8, v1, La/e0;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v8}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v8

    iget-object v10, v1, La/e0;->b:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v10

    if-lt v8, v10, :cond_7

    const/4 v8, 0x0

    goto :goto_5

    :cond_7
    move v8, v14

    :goto_5
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " result="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iget-object v7, v0, La/l;->l:Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->length()I

    move-result v8

    const/16 v10, 0x2000

    if-ge v8, v10, :cond_8

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v6, 0xa

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_8
    const-string v6, "ok"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const-string v7, "vpnPartial"

    if-nez v6, :cond_a

    iget-object v6, v0, La/l;->s:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_a

    if-eqz v4, :cond_9

    move-object v5, v7

    :cond_9
    iput-object v5, v0, La/l;->s:Ljava/lang/String;

    :cond_a
    iget-object v5, v0, La/l;->s:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_d

    if-eqz v4, :cond_b

    iget-object v5, v0, La/l;->C:La/U1;

    iget-object v5, v5, La/U1;->d:La/x;

    iget-boolean v5, v5, La/x;->a:Z

    if-eqz v5, :cond_d

    goto :goto_6

    :cond_b
    iget-object v5, v0, La/l;->B:La/W1;

    iget-object v5, v5, La/W1;->c:La/f0;

    iget-boolean v5, v5, La/f0;->f:Z

    if-eqz v5, :cond_d

    :goto_6
    if-eqz v4, :cond_c

    goto :goto_7

    :cond_c
    const-string v7, "partial"

    :goto_7
    iput-object v7, v0, La/l;->s:Ljava/lang/String;

    :cond_d
    :try_start_0
    iget-object v5, v0, La/l;->C:La/U1;

    if-eqz v5, :cond_e

    iget-object v6, v0, La/l;->a:La/F0;

    iget-object v6, v6, La/F0;->a:Ljava/lang/Object;

    check-cast v6, Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v5, v6}, La/U1;->a(Landroid/content/Context;)Z

    move-result v5

    if-nez v5, :cond_f

    goto :goto_8

    :cond_e
    iget-object v5, v0, La/l;->B:La/W1;

    iget-object v6, v0, La/l;->a:La/F0;

    iget-object v6, v6, La/F0;->a:Ljava/lang/Object;

    check-cast v6, Lua/tehnika/monitor/MainActivity;

    invoke-static {v6}, La/W1;->d(Landroid/content/Context;)La/W1;

    move-result-object v6

    invoke-virtual {v5, v6}, La/W1;->e(La/W1;)Z

    move-result v5

    if-nez v5, :cond_f

    :goto_8
    invoke-virtual {v0}, La/l;->c()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :cond_f
    iget-object v5, v0, La/l;->d:La/I1;

    invoke-virtual {v5}, La/I1;->b()I

    move-result v5

    if-ne v5, v14, :cond_10

    move v5, v14

    goto :goto_9

    :cond_10
    const/4 v5, 0x0

    :goto_9
    invoke-virtual {v1}, La/e0;->o()Ljava/util/ArrayList;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v8, 0x0

    :cond_11
    :goto_a
    if-lt v8, v7, :cond_12

    invoke-virtual {v0}, La/l;->n()V

    return-void

    :cond_12
    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v8, v8, 0x1

    check-cast v10, La/b0;

    if-nez v4, :cond_13

    iget-object v11, v0, La/l;->B:La/W1;

    iget-object v11, v11, La/W1;->c:La/f0;

    iget-object v12, v10, La/b0;->a:Ljava/lang/String;

    invoke-virtual {v11, v12}, La/f0;->a(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_11

    :cond_13
    if-eqz v4, :cond_14

    invoke-virtual {v10}, La/b0;->a()Z

    move-result v11

    if-nez v11, :cond_14

    goto :goto_a

    :cond_14
    iget-object v11, v0, La/l;->c:Ljava/util/ArrayList;

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    const-string v13, "possible"

    const/16 v15, 0x22c3

    const-string v3, "dns"

    if-eqz v5, :cond_1b

    iget-object v14, v10, La/b0;->e:Ljava/lang/String;

    const-string v9, "port"

    invoke-virtual {v9, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1a

    move-object v9, v13

    iget v13, v10, La/b0;->f:I

    if-eq v13, v15, :cond_15

    const/16 v14, 0x1f6

    if-eq v13, v14, :cond_15

    move/from16 v17, v4

    move/from16 p6, v5

    move-object/from16 v16, v6

    move/from16 v19, v7

    move v6, v8

    move-object v5, v9

    move-object v9, v12

    move-object v12, v10

    goto/16 :goto_11

    :cond_15
    invoke-virtual {v11}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_b
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    move-object/from16 v16, v11

    iget-object v11, v10, La/b0;->a:Ljava/lang/String;

    if-nez v14, :cond_18

    invoke-virtual {v12}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_17

    move-object v14, v10

    new-instance v10, La/y;

    move-object/from16 v16, v12

    const/4 v12, 0x0

    move-object/from16 v17, v16

    const/16 v16, 0x1

    move/from16 v18, v15

    const-string v15, "auto"

    move-object/from16 v19, v9

    move-object/from16 p4, v14

    move-object/from16 v9, v17

    const/4 v14, 0x1

    move/from16 v17, v4

    move/from16 v4, v18

    invoke-direct/range {v10 .. v16}, La/y;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Z)V

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v12, p4

    :cond_16
    :goto_c
    move/from16 p6, v5

    move-object/from16 v16, v6

    move v6, v8

    :goto_d
    move-object/from16 v5, v19

    move/from16 v19, v7

    goto/16 :goto_11

    :cond_17
    move/from16 v17, v4

    move-object/from16 v19, v9

    move-object v9, v12

    move/from16 p6, v5

    move-object/from16 v16, v6

    move v6, v8

    move-object v12, v10

    goto :goto_d

    :cond_18
    move/from16 v17, v4

    move-object/from16 v19, v9

    move-object/from16 p4, v10

    move-object v9, v12

    move v4, v15

    const/4 v14, 0x1

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, La/y;

    iget-boolean v12, v10, La/y;->c:Z

    if-eqz v12, :cond_19

    iget-object v12, v10, La/y;->a:Ljava/lang/String;

    invoke-virtual {v12, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_19

    iget v11, v10, La/y;->e:I

    if-ne v11, v13, :cond_19

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_19
    move-object/from16 v10, p4

    move v15, v4

    move-object v12, v9

    move-object/from16 v11, v16

    move/from16 v4, v17

    move-object/from16 v9, v19

    goto :goto_b

    :cond_1a
    move/from16 v17, v4

    move-object v9, v12

    move/from16 p6, v5

    move-object/from16 v16, v6

    move/from16 v19, v7

    move v6, v8

    move-object v12, v10

    move-object v5, v13

    goto/16 :goto_11

    :cond_1b
    move/from16 v17, v4

    move-object/from16 p4, v10

    move-object v9, v12

    move-object/from16 v19, v13

    move v4, v15

    invoke-virtual/range {p4 .. p4}, La/b0;->a()Z

    move-result v10

    move-object/from16 v12, p4

    iget-object v13, v12, La/b0;->b:Ljava/lang/String;

    if-eqz v10, :cond_1f

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v10

    const/4 v15, 0x0

    :goto_e
    if-lt v15, v10, :cond_1c

    invoke-virtual {v9}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_16

    new-instance v20, La/y;

    iget-object v10, v12, La/b0;->a:Ljava/lang/String;

    iget-object v11, v12, La/b0;->b:Ljava/lang/String;

    const/16 v23, 0x22c3

    const/16 v26, 0x0

    const/16 v24, 0x1

    const-string v25, "auto"

    move-object/from16 v21, v10

    move-object/from16 v22, v11

    invoke-direct/range {v20 .. v26}, La/y;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Z)V

    move-object/from16 v10, v20

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_c

    :cond_1c
    invoke-virtual {v11, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v16

    add-int/lit8 v15, v15, 0x1

    move-object/from16 v14, v16

    check-cast v14, La/y;

    iget-boolean v4, v14, La/y;->c:Z

    if-nez v4, :cond_1d

    invoke-virtual {v14}, La/y;->d()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1d

    iget v4, v14, La/y;->e:I

    move/from16 p6, v5

    const/16 v5, 0x22c3

    if-ne v4, v5, :cond_1e

    new-instance v20, La/y;

    iget-object v4, v12, La/b0;->a:Ljava/lang/String;

    iget-object v5, v12, La/b0;->b:Ljava/lang/String;

    move-object/from16 v21, v4

    iget v4, v14, La/y;->f:I

    iget-object v14, v14, La/y;->b:Ljava/lang/String;

    const/16 v23, 0x22c3

    const/16 v26, 0x0

    move/from16 v24, v4

    move-object/from16 v22, v5

    move-object/from16 v25, v14

    invoke-direct/range {v20 .. v26}, La/y;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Z)V

    move-object/from16 v4, v20

    invoke-virtual {v9, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move/from16 v5, p6

    :cond_1d
    const/16 v4, 0x22c3

    const/4 v14, 0x1

    goto :goto_e

    :cond_1e
    move v4, v5

    const/4 v14, 0x1

    move/from16 v5, p6

    goto :goto_e

    :cond_1f
    move/from16 p6, v5

    iget-object v4, v12, La/b0;->c:Ljava/lang/String;

    move-object/from16 v5, v19

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_20

    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v10

    const/4 v14, 0x0

    :goto_f
    if-lt v14, v10, :cond_23

    invoke-virtual {v4}, Ljava/util/HashSet;->size()I

    move-result v10

    const/4 v14, 0x1

    if-le v10, v14, :cond_21

    sget-object v4, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    move-object v9, v4

    :cond_20
    :goto_10
    move-object/from16 v16, v6

    move/from16 v19, v7

    move v6, v8

    goto/16 :goto_11

    :cond_21
    invoke-virtual {v4}, Ljava/util/HashSet;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_22

    iget v4, v12, La/b0;->f:I

    const/16 v10, 0x22c3

    if-ne v4, v10, :cond_22

    iget-object v4, v12, La/b0;->e:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_22

    const-string v4, "[1-9][0-9]{7,9}"

    invoke-virtual {v13, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_22

    invoke-static {v13}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v10

    const-wide v14, 0xffffffffL

    cmp-long v4, v10, v14

    if-gtz v4, :cond_22

    iget-object v4, v12, La/b0;->d:Ljava/lang/String;

    invoke-static {v4}, La/m0;->f(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v13, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_22

    new-instance v19, La/y;

    iget-object v4, v12, La/b0;->a:Ljava/lang/String;

    iget-object v10, v12, La/b0;->b:Ljava/lang/String;

    const/16 v22, 0x22c3

    const/16 v25, 0x0

    const/16 v23, 0x1

    const-string v24, "auto"

    move-object/from16 v20, v4

    move-object/from16 v21, v10

    invoke-direct/range {v19 .. v25}, La/y;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Z)V

    move-object/from16 v4, v19

    invoke-virtual {v9, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_22
    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_20

    invoke-virtual {v9}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_20

    const/4 v4, 0x0

    invoke-virtual {v9, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, La/y;

    invoke-virtual {v10}, La/y;->d()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_20

    invoke-virtual {v9}, Ljava/util/ArrayList;->clear()V

    goto :goto_10

    :cond_23
    invoke-virtual {v11, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    add-int/lit8 v14, v14, 0x1

    check-cast v15, La/y;

    move-object/from16 v16, v6

    iget-boolean v6, v15, La/y;->c:Z

    if-nez v6, :cond_25

    iget-object v6, v15, La/y;->a:Ljava/lang/String;

    move/from16 v19, v7

    iget-object v7, v12, La/b0;->a:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_24

    iget v6, v15, La/y;->e:I

    const/16 v7, 0x22c3

    if-ne v6, v7, :cond_24

    move v6, v8

    iget-wide v7, v15, La/y;->d:J

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v9, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v8, v6

    :cond_24
    move-object/from16 v6, v16

    move/from16 v7, v19

    goto/16 :goto_f

    :cond_25
    move-object/from16 v6, v16

    goto/16 :goto_f

    :goto_11
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_28

    iget-object v4, v12, La/b0;->c:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_28

    iget-object v4, v0, La/l;->e:La/F1;

    iget-object v5, v0, La/l;->d:La/I1;

    invoke-virtual {v5}, La/I1;->b()I

    move-result v5

    iget-object v7, v12, La/b0;->a:Ljava/lang/String;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    new-instance v8, La/E1;

    iget-object v4, v4, La/F1;->a:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v13

    const/4 v14, 0x1

    add-int/2addr v13, v14

    const/4 v14, 0x0

    invoke-direct {v8, v13, v5, v14, v7}, La/E1;-><init>(IILa/y;Ljava/lang/String;)V

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput-wide v10, v8, La/E1;->j:J

    const-string v4, "run"

    iput-object v4, v8, La/E1;->t:Ljava/lang/String;

    if-nez v5, :cond_26

    const/16 v15, 0x22c3

    goto :goto_12

    :cond_26
    const/4 v15, 0x0

    :goto_12
    iput v15, v8, La/E1;->q:I

    if-nez v5, :cond_27

    const-string v4, "SN_MISSING"

    goto :goto_13

    :cond_27
    const-string v4, "NO_ID_OR_PORT"

    :goto_13
    const-string v5, "skip"

    iput-object v5, v8, La/E1;->t:Ljava/lang/String;

    iput-object v4, v8, La/E1;->u:Ljava/lang/String;

    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    iput-wide v4, v8, La/E1;->k:J

    iput-object v2, v8, La/E1;->l:Ljava/lang/String;

    iget-object v4, v0, La/l;->g:Ljava/util/HashMap;

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v7, v12, La/b0;->a:Ljava/lang/String;

    invoke-virtual {v4, v5, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v4, 0x1

    if-nez p6, :cond_29

    iput-boolean v4, v0, La/l;->F:Z

    iget-object v5, v12, La/b0;->a:Ljava/lang/String;

    invoke-virtual {v1, v5}, La/e0;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v8, La/E1;->n:Ljava/lang/String;

    iget-object v5, v12, La/b0;->e:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_29

    iget-object v5, v12, La/b0;->b:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_29

    const-string v5, "SN_CONFLICT"

    iput-object v5, v8, La/E1;->u:Ljava/lang/String;

    goto :goto_14

    :cond_28
    const/4 v4, 0x1

    const/4 v14, 0x0

    :cond_29
    :goto_14
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_2a
    :goto_15
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_2b

    move/from16 v5, p6

    move v8, v6

    move-object v3, v14

    move-object/from16 v6, v16

    move/from16 v7, v19

    move v14, v4

    move/from16 v4, v17

    goto/16 :goto_a

    :cond_2b
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, La/y;

    if-eqz v17, :cond_2c

    invoke-virtual {v0, v7}, La/l;->a(La/y;)Z

    move-result v8

    if-eqz v8, :cond_2c

    goto :goto_15

    :cond_2c
    new-instance v8, La/V1;

    if-eqz v17, :cond_2d

    iget-object v9, v0, La/l;->C:La/U1;

    iget-object v10, v7, La/y;->a:Ljava/lang/String;

    invoke-direct {v8, v9, v2, v10}, La/V1;-><init>(La/U1;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v13, 0x0

    goto :goto_16

    :cond_2d
    iget-object v9, v0, La/l;->B:La/W1;

    iget-object v10, v7, La/y;->a:Ljava/lang/String;

    const/4 v13, 0x0

    invoke-direct {v8, v9, v10, v13}, La/V1;-><init>(La/W1;Ljava/lang/String;Z)V

    :goto_16
    invoke-virtual {v0, v7, v8, v2}, La/l;->g(La/y;La/V1;Ljava/lang/String;)La/E1;

    move-result-object v7

    if-nez p6, :cond_2a

    invoke-virtual {v12}, La/b0;->a()Z

    move-result v8

    if-eqz v8, :cond_30

    iget-object v8, v12, La/b0;->e:Ljava/lang/String;

    const-string v9, "tcp"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_2e

    iget-object v8, v12, La/b0;->e:Ljava/lang/String;

    goto :goto_17

    :cond_2e
    iget-object v8, v1, La/e0;->J:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v9, v12, La/b0;->a:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    const-string v9, "OK"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2f

    const-string v8, "tcp_retry"

    goto :goto_17

    :cond_2f
    const-string v8, "tcp_first"

    goto :goto_17

    :cond_30
    iget-object v8, v12, La/b0;->e:Ljava/lang/String;

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_31

    move-object v8, v3

    goto :goto_17

    :cond_31
    const-string v8, "saved"

    :goto_17
    iput-object v8, v7, La/E1;->m:Ljava/lang/String;

    iget-object v8, v12, La/b0;->a:Ljava/lang/String;

    invoke-virtual {v1, v8}, La/e0;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v7, La/E1;->n:Ljava/lang/String;

    goto :goto_15

    :catch_0
    invoke-virtual {v0}, La/l;->c()V

    return-void

    :cond_32
    move-object v14, v3

    move/from16 v17, v4

    const/4 v13, 0x0

    invoke-virtual {v7, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v11, v11, 0x1

    check-cast v3, La/b0;

    invoke-virtual {v3}, La/b0;->a()Z

    move-result v3

    if-eqz v3, :cond_33

    add-int/lit8 v10, v10, 0x1

    :cond_33
    move-object v3, v14

    move/from16 v4, v17

    goto/16 :goto_3

    :cond_34
    :goto_18
    return-void
.end method

.method public final z(ILa/y;)La/V1;
    .locals 3

    iget-object v0, p0, La/l;->e:La/F1;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-lt p1, v1, :cond_1

    iget-object v0, v0, La/F1;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-le p1, v1, :cond_0

    goto :goto_0

    :cond_0
    add-int/lit8 v1, p1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/E1;

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :goto_0
    move-object v0, v2

    :goto_1
    iget-boolean v1, p0, La/l;->v:Z

    if-nez v1, :cond_4

    iget-object v1, p0, La/l;->d:La/I1;

    invoke-virtual {v1}, La/I1;->d()Z

    move-result v1

    if-nez v1, :cond_4

    if-eqz v0, :cond_4

    invoke-virtual {v0}, La/E1;->c()Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, v0, La/E1;->c:La/y;

    if-eqz v1, :cond_4

    invoke-virtual {v1}, La/y;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, La/y;->a()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2

    goto :goto_2

    :cond_2
    iget-object p2, p0, La/l;->f:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, La/V1;

    invoke-virtual {p0, p1}, La/l;->C(La/V1;)Z

    move-result p2

    if-nez p2, :cond_3

    goto :goto_2

    :cond_3
    iput-object v0, p1, La/V1;->f:La/E1;

    return-object p1

    :cond_4
    :goto_2
    return-object v2
.end method
