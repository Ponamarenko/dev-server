.class public final La/I0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:La/c0;

.field public b:Ljava/lang/Runnable;

.field public c:[Ljava/lang/String;

.field public d:[Ljava/lang/String;

.field public e:Z


# direct methods
.method public constructor <init>(La/c0;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/String;

    iput-object v1, p0, La/I0;->c:[Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, La/I0;->d:[Ljava/lang/String;

    iput-object p1, p0, La/I0;->a:La/c0;

    return-void
.end method

.method public static a(II)[Ljava/lang/String;
    .locals 1

    const/16 v0, 0x25

    if-lt p0, v0, :cond_0

    if-lt p1, v0, :cond_0

    const-string p0, "android.permission.ACCESS_LOCAL_NETWORK"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public final b([Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 6

    invoke-virtual {p1}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    iput-object v0, p0, La/I0;->c:[Ljava/lang/String;

    iput-object p2, p0, La/I0;->b:Ljava/lang/Runnable;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    iget-object v4, p0, La/I0;->a:La/c0;

    iget-object v4, v4, La/c0;->a:Ljava/lang/Object;

    check-cast v4, Lua/tehnika/monitor/MainActivity;

    if-lt v3, v1, :cond_2

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    iput-object v1, p0, La/I0;->b:Ljava/lang/Runnable;

    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    return-void

    :cond_0
    iget-boolean p1, p0, La/I0;->e:Z

    if-eqz p1, :cond_1

    return-void

    :cond_1
    new-array p1, v2, [Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    iput-object p1, p0, La/I0;->d:[Ljava/lang/String;

    const/4 p2, 0x1

    iput-boolean p2, p0, La/I0;->e:Z

    :try_start_0
    iget-object v0, v4, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "lanAsked"

    invoke-interface {v0, v3, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/16 p2, 0x29

    invoke-virtual {v4, p1, p2}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    iput-boolean v2, p0, La/I0;->e:Z

    iput-object v1, p0, La/I0;->b:Ljava/lang/Runnable;

    throw p1

    :cond_2
    aget-object v5, p1, v3

    invoke-virtual {v4, v5}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v4

    if-nez v4, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method
