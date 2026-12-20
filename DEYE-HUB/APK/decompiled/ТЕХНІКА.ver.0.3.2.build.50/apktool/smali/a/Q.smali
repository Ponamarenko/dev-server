.class public abstract La/Q;
.super Landroid/appwidget/AppWidgetProvider;
.source "SourceFile"


# static fields
.field public static final a:[Ljava/lang/Class;

.field public static final b:Ljava/util/concurrent/ExecutorService;

.field public static final c:Landroid/os/Handler;

.field public static final d:[I

.field public static final e:[I

.field public static volatile f:I

.field public static g:Landroid/content/Context;

.field public static final h:La/N;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const-class v0, Lua/tehnika/monitor/GlassWidget$Square;

    const-class v1, Lua/tehnika/monitor/GlassWidget$Wide;

    const-class v2, Lua/tehnika/monitor/GlassWidget$Strip;

    filled-new-array {v1, v2, v0}, [Ljava/lang/Class;

    move-result-object v0

    sput-object v0, La/Q;->a:[Ljava/lang/Class;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, La/Q;->b:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, La/Q;->c:Landroid/os/Handler;

    const/16 v0, 0x140

    const/16 v1, 0x94

    filled-new-array {v0, v0, v1}, [I

    move-result-object v0

    sput-object v0, La/Q;->d:[I

    const/16 v0, 0x98

    const/16 v1, 0x40

    filled-new-array {v0, v1, v0}, [I

    move-result-object v0

    sput-object v0, La/Q;->e:[I

    new-instance v0, La/N;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, La/Q;->h:La/N;

    return-void
.end method

.method public static a(Landroid/content/Context;)V
    .locals 3

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const/4 v0, 0x0

    sput v0, La/Q;->f:I

    invoke-static {p0}, La/Q;->f(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "latest"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    const-string v1, "glass-display"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    sput-object p0, La/Q;->g:Landroid/content/Context;

    sget-object p0, La/Q;->c:Landroid/os/Handler;

    sget-object v0, La/Q;->h:La/N;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static b(Landroid/content/Context;La/Q1;La/y;La/y;Lorg/json/JSONObject;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p2, :cond_6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, La/Q1;->a(J)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_3

    :cond_0
    const/4 v1, 0x1

    if-nez p3, :cond_1

    move v2, v1

    goto :goto_0

    :cond_1
    move v2, v0

    :goto_0
    iget-object v3, p1, La/Q1;->c:Ljava/lang/String;

    const-string v4, "single"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-ne v2, v3, :cond_6

    if-eqz p3, :cond_2

    invoke-virtual {p2}, La/y;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3}, La/y;->b()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto/16 :goto_3

    :cond_2
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "a"

    invoke-static {p2}, La/Q;->c(La/y;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, v3, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz p3, :cond_3

    const-string p2, "b"

    invoke-static {p3}, La/Q;->c(La/y;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v2, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_3
    const-string p2, "at"

    iget-wide v3, p1, La/Q1;->d:J

    invoke-virtual {v2, p2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p2, "uk"

    iget-boolean p3, p1, La/Q1;->a:Z

    invoke-virtual {v2, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string p2, "group"

    iget-object p3, p1, La/Q1;->c:Ljava/lang/String;

    invoke-virtual {v2, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "watts"

    iget-object p3, p1, La/Q1;->e:Ljava/lang/Double;

    invoke-virtual {v2, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "pv"

    iget-object p3, p1, La/Q1;->f:Ljava/lang/Double;

    invoke-virtual {v2, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "grid"

    iget-object p3, p1, La/Q1;->g:Ljava/lang/Double;

    invoke-virtual {v2, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "battery"

    iget-object p3, p1, La/Q1;->h:Ljava/lang/Double;

    invoke-virtual {v2, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "load"

    iget-object p3, p1, La/Q1;->i:Ljava/lang/Double;

    invoke-virtual {v2, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "level"

    iget-object p3, p1, La/Q1;->j:Ljava/lang/Double;

    invoke-virtual {v2, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "voltage"

    iget-boolean p3, p1, La/Q1;->b:Z

    invoke-virtual {v2, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string p2, "connected"

    iget-object p3, p1, La/Q1;->k:Ljava/lang/Double;

    invoke-virtual {v2, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object p2, p1, La/Q1;->c:Ljava/lang/String;

    const-string p3, "choice"

    const-string v3, ""

    invoke-virtual {p4, p3, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-boolean v4, p1, La/Q1;->b:Z

    invoke-static {p2, v3, v4}, La/T1;->a(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p3, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "sum"

    iget-object p1, p1, La/Q1;->c:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    const-string p1, "gridSource"

    const-string p2, "loadSource"

    filled-new-array {p1, p2}, [Ljava/lang/String;

    move-result-object p1

    move p2, v0

    :goto_1
    const/4 p3, 0x2

    if-lt p2, p3, :cond_4

    goto :goto_2

    :cond_4
    aget-object p3, p1, p2

    invoke-virtual {p4, p3}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, La/T1;->b(Ljava/lang/Object;)I

    move-result v3

    invoke-virtual {v2, p3, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    :cond_5
    :goto_2
    sput v0, La/Q;->f:I

    invoke-static {p0}, La/Q;->f(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "latest"

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return v1

    :cond_6
    :goto_3
    return v0
.end method

.method public static c(La/y;)Ljava/lang/String;
    .locals 2

    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {p0}, La/y;->a()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    const/4 v0, 0x2

    invoke-static {p0, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/security/GeneralSecurityException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static d(Landroid/content/Context;)Z
    .locals 5

    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v1

    move v2, v0

    :goto_0
    const/4 v3, 0x3

    if-lt v2, v3, :cond_0

    goto :goto_1

    :cond_0
    new-instance v3, Landroid/content/ComponentName;

    sget-object v4, La/Q;->a:[Ljava/lang/Class;

    aget-object v4, v4, v2

    invoke-direct {v3, p0, v4}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v3}, Landroid/appwidget/AppWidgetManager;->getAppWidgetIds(Landroid/content/ComponentName;)[I

    move-result-object v3

    array-length v3, v3
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-lez v3, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catch_0
    :goto_1
    return v0
.end method

.method public static e(Landroid/content/Context;Ljava/lang/String;)La/Q1;
    .locals 17

    move-object/from16 v0, p1

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    if-eqz v0, :cond_0

    :try_start_0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x300

    if-gt v2, v3, :cond_0

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v2

    :catch_0
    :cond_0
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v3, "uk"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    new-instance v4, La/Q1;

    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5

    const-string v0, "at"

    const-wide/16 v6, 0x0

    invoke-virtual {v1, v0, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6

    const-string v0, "group"

    const-string v3, "single"

    invoke-virtual {v1, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v0, "watts"

    invoke-static {v1, v0}, La/Q;->i(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v9

    const-string v0, "pv"

    invoke-static {v1, v0}, La/Q;->i(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v10

    const-string v0, "grid"

    invoke-static {v1, v0}, La/Q;->i(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v11

    const-string v0, "battery"

    invoke-static {v1, v0}, La/Q;->i(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v12

    const-string v0, "load"

    invoke-static {v1, v0}, La/Q;->i(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v13

    const-string v0, "level"

    invoke-static {v1, v0}, La/Q;->i(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v14

    const-string v0, "voltage"

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v15

    const-string v0, "connected"

    invoke-static {v1, v0}, La/Q;->i(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v16

    invoke-direct/range {v4 .. v16}, La/Q1;-><init>(ZJLjava/lang/String;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;ZLjava/lang/Double;)V

    return-object v4
.end method

.method public static f(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    const-string v0, "glass-display"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static declared-synchronized g(Landroid/content/Context;)V
    .locals 34

    move-object/from16 v1, p0

    const-class v2, La/Q;

    monitor-enter v2

    :try_start_0
    invoke-static {v1}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v3

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v4, "tehnika_glass_widget"

    const-string v5, "layout"

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v4, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v4, :cond_0

    monitor-exit v2

    return-void

    :cond_0
    :try_start_1
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v5

    iget v0, v5, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v7, 0x20

    const/4 v8, 0x0

    if-ne v0, v7, :cond_1

    const/4 v12, 0x1

    goto :goto_0

    :cond_1
    move v12, v8

    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    const-string v0, "glass-display"

    invoke-virtual {v1, v0, v8}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v7

    const-string v0, "latest"

    const-string v11, ""

    invoke-interface {v7, v0, v11}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    move-object v13, v11

    invoke-static {v1, v13}, La/Q;->e(Landroid/content/Context;Ljava/lang/String;)La/Q1;

    move-result-object v11

    new-instance v0, Landroid/content/Intent;

    const-class v14, Lua/tehnika/monitor/MainActivity;

    invoke-direct {v0, v1, v14}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v14, "android.intent.action.MAIN"

    invoke-virtual {v0, v14}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v14, "android.intent.category.LAUNCHER"

    invoke-virtual {v0, v14}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v14, 0x34000000

    invoke-virtual {v0, v14}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    const/16 v14, 0xd2

    const/high16 v15, 0xc000000

    invoke-static {v1, v14, v0, v15}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v14

    new-instance v0, Landroid/content/Intent;

    const-class v8, Lua/tehnika/monitor/WidgetRefresh;

    invoke-direct {v0, v1, v8}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v8, "ua.tehnika.monitor.REFRESH_WIDGET"

    invoke-virtual {v0, v8}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/16 v8, 0xd3

    invoke-static {v1, v8, v0, v15}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v8

    sget v15, La/Q;->f:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v6, 0x0

    :goto_1
    const/4 v0, 0x3

    if-lt v6, v0, :cond_2

    monitor-exit v2

    return-void

    :cond_2
    :try_start_2
    new-instance v0, Landroid/content/ComponentName;

    sget-object v16, La/Q;->a:[Ljava/lang/Class;

    move-wide/from16 v18, v9

    aget-object v9, v16, v6

    invoke-direct {v0, v1, v9}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v3, v0}, Landroid/appwidget/AppWidgetManager;->getAppWidgetIds(Landroid/content/ComponentName;)[I

    move-result-object v9

    array-length v10, v9

    move-object/from16 v20, v7

    const/4 v7, 0x0

    :goto_2
    if-lt v7, v10, :cond_3

    add-int/lit8 v6, v6, 0x1

    move-wide/from16 v9, v18

    move-object/from16 v7, v20

    goto :goto_1

    :cond_3
    move/from16 v21, v7

    aget v7, v9, v21
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-virtual {v3, v7}, Landroid/appwidget/AppWidgetManager;->getAppWidgetOptions(I)Landroid/os/Bundle;

    move-result-object v0
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_b
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-object/from16 v16, v9

    :try_start_4
    iget v9, v5, Landroid/content/res/Configuration;->orientation:I
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_a
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move-object/from16 v22, v5

    const/4 v5, 0x2

    if-ne v9, v5, :cond_4

    const/4 v9, 0x1

    goto :goto_3

    :cond_4
    const/4 v9, 0x0

    :goto_3
    if-eqz v9, :cond_5

    :try_start_5
    const-string v17, "appWidgetMaxWidth"

    :goto_4
    move-object/from16 v5, v17

    goto :goto_8

    :catchall_0
    move-exception v0

    move-object/from16 v33, v2

    goto/16 :goto_15

    :catch_0
    move-object/from16 v33, v2

    :goto_5
    move/from16 v25, v10

    move v7, v15

    move-object/from16 v23, v16

    :goto_6
    move-object/from16 v10, v20

    move-object v15, v13

    :goto_7
    move-wide/from16 v19, v18

    move-object v13, v3

    move-object v3, v14

    goto/16 :goto_14

    :cond_5
    const-string v17, "appWidgetMinWidth"

    goto :goto_4

    :goto_8
    invoke-virtual {v0, v5}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v5

    if-eqz v9, :cond_6

    const-string v9, "appWidgetMinHeight"

    goto :goto_9

    :cond_6
    const-string v9, "appWidgetMaxHeight"

    :goto_9
    invoke-virtual {v0, v9}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    if-gtz v5, :cond_7

    sget-object v5, La/Q;->d:[I

    aget v5, v5, v6

    :cond_7
    if-gtz v0, :cond_8

    sget-object v0, La/Q;->e:[I

    aget v0, v0, v6
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :cond_8
    const/4 v9, 0x2

    if-ne v6, v9, :cond_9

    const/16 v9, 0x6c

    :goto_a
    move/from16 v17, v10

    goto :goto_b

    :cond_9
    const/16 v9, 0xcc

    goto :goto_a

    :goto_b
    const/16 v10, 0x3c0

    :try_start_6
    invoke-static {v10, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v9, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    const/4 v9, 0x1

    if-ne v6, v9, :cond_a

    const/16 v9, 0x2a

    goto :goto_c

    :cond_a
    const/16 v9, 0x5c

    :goto_c
    const/16 v10, 0x172

    invoke-static {v10, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v9, v0}, Ljava/lang/Math;->max(II)I

    move-result v9

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v10, v0, Landroid/util/DisplayMetrics;->density:F
    :try_end_6
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_9
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    move/from16 v23, v17

    :try_start_7
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v17
    :try_end_7
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_8
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    const v0, 0x57e40

    move-object/from16 v24, v3

    :goto_d
    move v3, v0

    const/high16 v0, 0x3f800000    # 1.0f

    :try_start_8
    invoke-static {v0, v10}, Ljava/lang/Math;->max(FF)F

    move-result v0
    :try_end_8
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_8} :catch_7
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    move/from16 v26, v10

    move-object/from16 v25, v11

    float-to-double v10, v0

    move/from16 v27, v12

    move-object/from16 v28, v13

    int-to-double v12, v3

    mul-int v0, v5, v9

    move-wide/from16 v29, v12

    int-to-double v12, v0

    div-double v12, v29, v12

    :try_start_9
    invoke-static {v12, v13}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v12

    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->min(DD)D

    move-result-wide v10
    :try_end_9
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_9} :catch_6
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    move-object v12, v14

    int-to-double v13, v5

    move-wide/from16 v29, v10

    mul-double v10, v13, v29

    double-to-int v0, v10

    int-to-double v10, v9

    move-wide/from16 v31, v10

    mul-double v10, v31, v29

    double-to-int v10, v10

    :try_start_a
    sget-object v11, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v10, v11}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v10

    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, v10}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    int-to-float v11, v11

    move-object/from16 v29, v10

    int-to-float v10, v5

    div-float/2addr v11, v10

    invoke-virtual/range {v29 .. v29}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    int-to-float v10, v10

    move/from16 v30, v5

    int-to-float v5, v9

    div-float/2addr v10, v5

    invoke-virtual {v0, v11, v10}, Landroid/graphics/Canvas;->scale(FF)V

    move v5, v9

    new-instance v9, La/R1;

    new-instance v10, La/P;

    invoke-direct {v10, v1, v0}, La/P;-><init>(Landroid/content/Context;Landroid/graphics/Canvas;)V
    :try_end_a
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_a} :catch_5
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    move-object/from16 v33, v2

    move-wide/from16 v1, v18

    move-object/from16 v11, v25

    move/from16 v18, v3

    move/from16 v19, v7

    move-object v3, v12

    move v7, v15

    move/from16 v25, v23

    move/from16 v12, v27

    move-object/from16 v23, v16

    move/from16 v27, v26

    move-wide/from16 v15, v31

    move/from16 v26, v5

    move-object/from16 v5, v29

    :try_start_b
    invoke-direct/range {v9 .. v17}, La/R1;-><init>(La/P;La/Q1;ZDDLjava/util/TimeZone;)V

    move-object v0, v9

    move-object/from16 v9, v17

    invoke-virtual {v0, v6, v1, v2, v7}, La/R1;->b(IJI)V

    new-instance v0, Landroid/widget/RemoteViews;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v0, v10, v4}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    const v10, 0x1020006

    invoke-virtual {v0, v10, v5}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    invoke-virtual {v11, v1, v2, v9}, La/Q1;->d(JLjava/util/TimeZone;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v0, v10, v13}, Landroid/widget/RemoteViews;->setContentDescription(ILjava/lang/CharSequence;)V

    invoke-virtual {v0, v10, v3}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    invoke-virtual {v11}, La/Q1;->h()Z

    move-result v10

    if-eqz v10, :cond_b

    const/4 v10, 0x0

    goto :goto_e

    :cond_b
    const/16 v10, 0x8

    :goto_e
    const v13, 0x1020019

    invoke-virtual {v0, v13, v10}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    invoke-virtual {v0, v13, v8}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    const/4 v10, 0x2

    if-ne v7, v10, :cond_d

    iget-boolean v14, v11, La/Q1;->a:Z

    if-eqz v14, :cond_c

    const-string v14, "\u041f\u043e\u043c\u0438\u043b\u043a\u0430 \u043e\u043d\u043e\u0432\u043b\u0435\u043d\u043d\u044f. \u041f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u0438"

    :goto_f
    move-object v15, v14

    const/4 v14, 0x1

    goto :goto_10

    :catchall_1
    move-exception v0

    goto/16 :goto_15

    :catch_1
    move-object/from16 v10, v20

    move-object/from16 v13, v24

    move-object/from16 v15, v28

    goto :goto_12

    :cond_c
    const-string v14, "Update failed. Retry"

    goto :goto_f

    :cond_d
    const/4 v14, 0x1

    if-ne v7, v14, :cond_f

    iget-boolean v15, v11, La/Q1;->a:Z

    if-eqz v15, :cond_e

    const-string v15, "\u041e\u043d\u043e\u0432\u043b\u0435\u043d\u043d\u044f"

    goto :goto_10

    :cond_e
    const-string v15, "Refreshing"

    goto :goto_10

    :cond_f
    iget-boolean v15, v11, La/Q1;->a:Z

    if-eqz v15, :cond_10

    const-string v15, "\u041e\u043d\u043e\u0432\u0438\u0442\u0438 \u043f\u043e\u043a\u0430\u0437\u043d\u0438\u043a\u0438"

    goto :goto_10

    :cond_10
    const-string v15, "Refresh readings"

    :goto_10
    invoke-virtual {v0, v13, v15}, Landroid/widget/RemoteViews;->setContentDescription(ILjava/lang/CharSequence;)V

    const-string v13, "latest"

    const-string v15, ""
    :try_end_b
    .catch Ljava/lang/RuntimeException; {:try_start_b .. :try_end_b} :catch_1
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    move-object/from16 v10, v20

    :try_start_c
    invoke-interface {v10, v13, v15}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13
    :try_end_c
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_c} :catch_4
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    move-object/from16 v15, v28

    :try_start_d
    invoke-virtual {v15, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13
    :try_end_d
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_d} :catch_2
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    if-nez v13, :cond_11

    :catch_2
    move-wide/from16 v19, v1

    :goto_11
    move-object/from16 v13, v24

    goto/16 :goto_14

    :cond_11
    move/from16 v14, v19

    move-object/from16 v13, v24

    :try_start_e
    invoke-virtual {v13, v14, v0}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V
    :try_end_e
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_e} :catch_3
    .catchall {:try_start_e .. :try_end_e} :catchall_1

    :goto_12
    move-wide/from16 v19, v1

    goto/16 :goto_14

    :catch_3
    move-exception v0

    move-object/from16 v16, v0

    const v0, 0x23280

    move-wide/from16 v19, v1

    move/from16 v1, v18

    if-eq v1, v0, :cond_12

    :try_start_f
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    mul-int/2addr v1, v2

    if-le v1, v0, :cond_12

    move-object/from16 v1, p0

    move-object/from16 v17, v9

    move-object/from16 v24, v13

    move-object v13, v15

    move-wide/from16 v18, v19

    move-object/from16 v16, v23

    move/from16 v23, v25

    move/from16 v9, v26

    move/from16 v5, v30

    move-object/from16 v2, v33

    move v15, v7

    move-object/from16 v20, v10

    move v7, v14

    move/from16 v10, v27

    move-object v14, v3

    goto/16 :goto_d

    :cond_12
    throw v16
    :try_end_f
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_f} :catch_c
    .catchall {:try_start_f .. :try_end_f} :catchall_1

    :catch_4
    move-wide/from16 v19, v1

    move-object/from16 v13, v24

    move-object/from16 v15, v28

    goto/16 :goto_14

    :catch_5
    move-object/from16 v33, v2

    move-object v3, v12

    :goto_13
    move v7, v15

    move-object/from16 v10, v20

    move-object/from16 v13, v24

    move-object/from16 v11, v25

    move/from16 v12, v27

    move-object/from16 v15, v28

    move-wide/from16 v19, v18

    move/from16 v25, v23

    move-object/from16 v23, v16

    goto :goto_14

    :catch_6
    move-object/from16 v33, v2

    move-object v3, v14

    goto :goto_13

    :catch_7
    move-object/from16 v33, v2

    move-object v3, v14

    move v7, v15

    move-object/from16 v10, v20

    move/from16 v25, v23

    move-object v15, v13

    move-object/from16 v23, v16

    move-wide/from16 v19, v18

    goto :goto_11

    :catch_8
    move-object/from16 v33, v2

    move v7, v15

    move-object/from16 v10, v20

    move/from16 v25, v23

    move-object v15, v13

    move-object/from16 v23, v16

    goto/16 :goto_7

    :catch_9
    move-object/from16 v33, v2

    move v7, v15

    move-object/from16 v23, v16

    move/from16 v25, v17

    goto/16 :goto_6

    :catch_a
    move-object/from16 v33, v2

    move-object/from16 v22, v5

    goto/16 :goto_5

    :catch_b
    move-object/from16 v33, v2

    move-object/from16 v22, v5

    move-object/from16 v23, v9

    move/from16 v25, v10

    move v7, v15

    goto/16 :goto_6

    :catch_c
    :goto_14
    add-int/lit8 v0, v21, 0x1

    move-object/from16 v1, p0

    move-object v14, v3

    move-object v3, v13

    move-object v13, v15

    move-wide/from16 v18, v19

    move-object/from16 v5, v22

    move-object/from16 v9, v23

    move-object/from16 v2, v33

    move v15, v7

    move-object/from16 v20, v10

    move/from16 v10, v25

    move v7, v0

    goto/16 :goto_2

    :goto_15
    :try_start_10
    monitor-exit v33
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_1

    throw v0
.end method

.method public static h(Landroid/content/Context;Ljava/lang/String;La/y;La/y;Z)V
    .locals 3

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x300

    if-le v0, v1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, La/Q;->a(Landroid/content/Context;)V

    return-void

    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    :try_start_0
    invoke-static {p0, p1}, La/Q;->e(Landroid/content/Context;Ljava/lang/String;)La/Q1;

    move-result-object v0

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    if-nez p3, :cond_2

    const-string p1, "single"

    goto :goto_0

    :cond_2
    if-eqz p4, :cond_3

    const-string p1, "sum"

    goto :goto_0

    :cond_3
    const-string p1, "first"

    :goto_0
    const-string p4, "group"

    const-string v2, ""

    invoke-virtual {v1, p4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_1

    :cond_4
    invoke-static {p0, v0, p2, p3, v1}, La/Q;->b(Landroid/content/Context;La/Q1;La/y;La/y;Lorg/json/JSONObject;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez p1, :cond_5

    goto :goto_1

    :cond_5
    sput-object p0, La/Q;->g:Landroid/content/Context;

    sget-object p0, La/Q;->c:Landroid/os/Handler;

    sget-object p1, La/Q;->h:La/N;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 p2, 0xf0

    invoke-virtual {p0, p1, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :catch_0
    :cond_6
    :goto_1
    return-void
.end method

.method public static i(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Double;
    .locals 0

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Ljava/lang/Number;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    if-nez p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    :goto_0
    const-string v0, "android.appwidget.action.APPWIDGET_UPDATE"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "android.appwidget.action.APPWIDGET_UPDATE_OPTIONS"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "android.appwidget.action.APPWIDGET_RESTORED"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "android.appwidget.action.APPWIDGET_DISABLED"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "android.appwidget.action.APPWIDGET_DELETED"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "android.appwidget.action.APPWIDGET_ENABLED"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p0}, Landroid/content/BroadcastReceiver;->goAsync()Landroid/content/BroadcastReceiver$PendingResult;

    move-result-object v0

    new-instance v1, La/s;

    const/4 v2, 0x2

    invoke-direct {v1, v0, p1, p2, v2}, La/s;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    sget-object p1, La/Q;->b:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p1, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
