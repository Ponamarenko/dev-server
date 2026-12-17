.class public final La/P0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Z

.field public final b:Ljava/lang/Object;

.field public c:Ljava/lang/Object;

.field public d:Ljava/lang/Object;

.field public e:Ljava/lang/Object;


# direct methods
.method public constructor <init>(La/h0;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2
    new-array v1, v0, [Ljava/lang/String;

    iput-object v1, p0, La/P0;->d:Ljava/lang/Object;

    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, La/P0;->e:Ljava/lang/Object;

    .line 3
    iput-object p1, p0, La/P0;->b:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/util/ArrayList;Ljava/util/HashSet;Ljava/util/ArrayList;Ljava/lang/String;La/E;)V
    .locals 4

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, La/P0;->c:Ljava/lang/Object;

    .line 6
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, La/P0;->e:Ljava/lang/Object;

    .line 7
    iput-object p1, p0, La/P0;->b:Ljava/lang/Object;

    iput-object p2, p0, La/P0;->d:Ljava/lang/Object;

    .line 8
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p2

    const/4 v0, 0x0

    move v1, v0

    :cond_0
    :goto_0
    if-lt v1, p2, :cond_6

    .line 9
    invoke-static {p4}, La/P0;->b(Ljava/lang/String;)La/e1;

    move-result-object p2

    if-eqz p2, :cond_1

    invoke-virtual {p0, p2}, La/P0;->c(La/e1;)V

    .line 10
    :cond_1
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 11
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v3

    move p2, v0

    :cond_2
    :goto_1
    if-lt p2, v3, :cond_5

    .line 12
    new-instance p1, La/d1;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 13
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result p3

    :goto_2
    if-lt v0, p3, :cond_4

    if-eqz p5, :cond_3

    .line 14
    new-instance p1, La/e1;

    iget-object p2, p5, La/E;->a:Ljava/lang/String;

    iget p3, p5, La/E;->d:I

    const/4 p4, 0x1

    invoke-direct {p1, p2, p3, p4}, La/e1;-><init>(Ljava/lang/String;IZ)V

    invoke-virtual {p0, p1}, La/P0;->c(La/e1;)V

    :cond_3
    return-void

    .line 15
    :cond_4
    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    add-int/lit8 v0, v0, 0x1

    check-cast p1, La/e1;

    invoke-virtual {p0, p1}, La/P0;->c(La/e1;)V

    goto :goto_2

    .line 16
    :cond_5
    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    add-int/lit8 p2, p2, 0x1

    check-cast p3, La/e1;

    iget-boolean p4, p3, La/e1;->d:Z

    if-eqz p4, :cond_2

    invoke-virtual {p3}, La/e1;->b()Z

    move-result p4

    if-eqz p4, :cond_2

    invoke-virtual {v2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 17
    :cond_6
    invoke-virtual {p3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    check-cast v2, La/a;

    iget-boolean v3, v2, La/a;->c:Z

    if-nez v3, :cond_0

    iget-object v2, v2, La/a;->a:Ljava/lang/String;

    invoke-virtual {p0, v2}, La/P0;->a(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v3, p0, La/P0;->e:Ljava/lang/Object;

    check-cast v3, Ljava/util/LinkedHashSet;

    invoke-interface {v3, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public static b(Ljava/lang/String;)La/e1;
    .locals 6

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x12

    if-le v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "/"

    const/4 v2, -0x1

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x2

    if-ne v1, v2, :cond_2

    const/4 v1, 0x0

    aget-object v2, p0, v1

    invoke-static {v2}, La/a;->c(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, 0x1

    aget-object v3, p0, v2

    const-string v4, "2[2-9]|3[012]"

    invoke-virtual {v3, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_0

    :cond_1
    new-instance v3, La/e1;

    aget-object v4, p0, v1

    aget-object v5, p0, v2

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-direct {v3, v4, v5, v2}, La/e1;-><init>(Ljava/lang/String;IZ)V

    invoke-virtual {v3}, La/e1;->b()Z

    move-result v2

    if-eqz v2, :cond_2

    iget-wide v4, v3, La/e1;->a:J

    invoke-static {v4, v5}, La/e1;->a(J)Ljava/lang/String;

    move-result-object v2

    aget-object p0, p0, v1

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    return-object v3

    :cond_2
    :goto_0
    return-object v0
.end method

.method public static d(II)[Ljava/lang/String;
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
.method public a(Ljava/lang/String;)Z
    .locals 10

    invoke-static {p1}, La/a;->c(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    iget-object v0, p0, La/P0;->d:Ljava/lang/Object;

    check-cast v0, Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {p1}, La/E;->g(Ljava/lang/String;)J

    move-result-wide v2

    iget-object v0, p0, La/P0;->b:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    move v6, v1

    :cond_1
    :goto_0
    if-lt v6, v4, :cond_4

    if-eqz v5, :cond_6

    iget-boolean v0, v5, La/e1;->d:Z

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    iget-object v0, p0, La/P0;->c:Ljava/lang/Object;

    check-cast v0, Ljava/util/LinkedHashSet;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v2

    const/16 v3, 0x400

    const/4 v4, 0x1

    if-lt v2, v3, :cond_3

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    iput-boolean v4, p0, La/P0;->a:Z

    return v1

    :cond_3
    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return v4

    :cond_4
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, La/e1;

    iget-wide v8, v7, La/e1;->a:J

    cmp-long v8, v8, v2

    if-gtz v8, :cond_1

    iget-wide v8, v7, La/e1;->b:J

    cmp-long v8, v2, v8

    if-gtz v8, :cond_1

    if-eqz v5, :cond_5

    iget v8, v7, La/e1;->c:I

    iget v9, v5, La/e1;->c:I

    if-gt v8, v9, :cond_5

    if-ne v8, v9, :cond_1

    iget-boolean v8, v7, La/e1;->d:Z

    if-nez v8, :cond_1

    :cond_5
    move-object v5, v7

    goto :goto_0

    :cond_6
    :goto_1
    return v1
.end method

.method public c(La/e1;)V
    .locals 6

    invoke-virtual {p1}, La/e1;->b()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    iget v0, p1, La/e1;->c:I

    const/16 v1, 0x1f

    if-ge v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    int-to-long v0, v0

    iget-wide v2, p1, La/e1;->a:J

    add-long/2addr v2, v0

    :goto_1
    iget-wide v4, p1, La/e1;->b:J

    sub-long/2addr v4, v0

    cmp-long v4, v2, v4

    if-lez v4, :cond_2

    :goto_2
    return-void

    :cond_2
    invoke-static {v2, v3}, La/e1;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, La/P0;->a(Ljava/lang/String;)Z

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    goto :goto_1
.end method

.method public e([Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 6

    invoke-virtual {p1}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    iput-object v0, p0, La/P0;->d:Ljava/lang/Object;

    iput-object p2, p0, La/P0;->c:Ljava/lang/Object;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    iget-object v4, p0, La/P0;->b:Ljava/lang/Object;

    check-cast v4, La/h0;

    iget-object v4, v4, La/h0;->a:Ljava/lang/Object;

    check-cast v4, Lua/tehnika/monitor/MainActivity;

    if-lt v3, v1, :cond_2

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    iput-object v1, p0, La/P0;->c:Ljava/lang/Object;

    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    return-void

    :cond_0
    iget-boolean p1, p0, La/P0;->a:Z

    if-eqz p1, :cond_1

    return-void

    :cond_1
    new-array p1, v2, [Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    iput-object p1, p0, La/P0;->e:Ljava/lang/Object;

    const/4 p2, 0x1

    iput-boolean p2, p0, La/P0;->a:Z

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

    iput-boolean v2, p0, La/P0;->a:Z

    iput-object v1, p0, La/P0;->c:Ljava/lang/Object;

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
