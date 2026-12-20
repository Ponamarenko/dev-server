.class public final La/J;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:La/B;

.field public final b:Ljava/util/HashMap;

.field public final c:Ljava/util/HashMap;

.field public final d:Ljava/util/HashMap;

.field public final e:Ljava/util/HashMap;

.field public final f:Ljava/util/HashSet;

.field public g:Ljava/lang/Boolean;

.field public h:J

.field public i:Z

.field public final j:Ljava/util/HashSet;

.field public final k:Ljava/util/TreeSet;


# direct methods
.method public constructor <init>(La/B;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, La/J;->b:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, La/J;->c:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, La/J;->d:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, La/J;->e:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, La/J;->f:Ljava/util/HashSet;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, La/J;->j:Ljava/util/HashSet;

    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    iput-object v0, p0, La/J;->k:Ljava/util/TreeSet;

    iput-object p1, p0, La/J;->a:La/B;

    sget-object v0, La/L;->a:[Ljava/lang/String;

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x20

    if-lt v1, v2, :cond_0

    return-void

    :cond_0
    aget-object v2, v0, v1

    const-string v3, "program_"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "time_of_use_select"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    :cond_1
    iget-object v3, p1, La/B;->d:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La/D;

    if-eqz v2, :cond_2

    iget-boolean v3, v2, La/D;->i:Z

    if-eqz v3, :cond_2

    iget-object v3, p0, La/J;->k:Ljava/util/TreeSet;

    iget-object v2, v2, La/D;->f:Ljava/util/Set;

    invoke-virtual {v3, v2}, Ljava/util/TreeSet;->addAll(Ljava/util/Collection;)Z

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public static c(Ljava/util/HashMap;La/v1;J)V
    .locals 9

    instance-of v0, p0, La/F;

    const-wide/32 v1, 0xea60

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    move-object v0, p0

    check-cast v0, La/F;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move p0, v3

    :goto_0
    iget v4, p1, La/v1;->b:I

    if-lt p0, v4, :cond_0

    goto :goto_2

    :cond_0
    iget v4, p1, La/v1;->a:I

    add-int/2addr v4, p0

    iget-object v5, v0, La/F;->a:Ljava/util/HashMap;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    add-int/lit8 v6, v6, 0x1

    const/4 v7, 0x4

    invoke-static {v7, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v5, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-wide/16 v7, 0x1f40

    add-int/lit8 v6, v6, -0x1

    shl-long v5, v7, v6

    invoke-static {v1, v2, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    add-long/2addr v5, p2

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    iget v0, p1, La/v1;->b:I

    if-lt v3, v0, :cond_2

    :goto_2
    return-void

    :cond_2
    iget v0, p1, La/v1;->a:I

    add-int/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    add-long v4, p2, v1

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {p0, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1
.end method

.method public static d(Ljava/util/TreeMap;)Ljava/util/ArrayList;
    .locals 7

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Ljava/util/TreeMap;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, -0x1

    move v2, v1

    move v3, v2

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_1

    if-ltz v2, :cond_0

    new-instance p0, La/v1;

    sub-int/2addr v3, v2

    add-int/lit8 v3, v3, 0x1

    invoke-direct {p0, v2, v3}, La/v1;-><init>(II)V

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    return-object v0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ltz v2, :cond_3

    add-int/lit8 v5, v3, 0x1

    if-ne v4, v5, :cond_2

    sub-int v5, v4, v2

    const/16 v6, 0x20

    if-lt v5, v6, :cond_3

    :cond_2
    new-instance v5, La/v1;

    sub-int/2addr v3, v2

    add-int/lit8 v3, v3, 0x1

    invoke-direct {v5, v2, v3}, La/v1;-><init>(II)V

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v2, v1

    :cond_3
    if-gez v2, :cond_4

    move v2, v4

    :cond_4
    move v3, v4

    goto :goto_0
.end method

.method public static e(Ljava/util/Map;Ljava/util/LinkedHashSet;)V
    .locals 2

    const-string v0, "enabled_lookup"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, La/L;->s(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    const-string v0, "validation"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, La/L;->s(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    const-string v1, "lookup"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_1
    const-string v0, "sensors"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, La/L;->c(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, La/L;->s(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    invoke-static {v0, p1}, La/J;->e(Ljava/util/Map;Ljava/util/LinkedHashSet;)V

    goto :goto_1
.end method

.method public static o(JJ)Z
    .locals 5

    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ljava/util/TimeZone;->getOffset(J)I

    move-result v1

    int-to-long v1, v1

    add-long/2addr p0, v1

    const-wide/32 v1, 0x5265c00

    invoke-static {p0, p1, v1, v2}, Ljava/lang/Math;->floorDiv(JJ)J

    move-result-wide p0

    invoke-virtual {v0, p2, p3}, Ljava/util/TimeZone;->getOffset(J)I

    move-result v0

    int-to-long v3, v0

    add-long/2addr p2, v3

    invoke-static {p2, p3, v1, v2}, Ljava/lang/Math;->floorDiv(JJ)J

    move-result-wide p2

    cmp-long p0, p0, p2

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public final a(I[IJ)V
    .locals 5

    const/4 v0, 0x0

    :goto_0
    array-length v1, p2

    if-lt v0, v1, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, La/J;->b:Ljava/util/HashMap;

    add-int v2, p1, v0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aget v4, p2, v0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, La/J;->c:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, La/J;->f:Ljava/util/HashSet;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public final b(Ljava/util/HashMap;J)V
    .locals 3

    iget-object v0, p0, La/J;->b:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    iget-object v0, p0, La/J;->f:Ljava/util/HashSet;

    invoke-virtual {p1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {p1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, p0, La/J;->c:Ljava/util/HashMap;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method

.method public final f()V
    .locals 4

    iget-object v0, p0, La/J;->f:Ljava/util/HashSet;

    iget-object v1, p0, La/J;->k:Ljava/util/TreeSet;

    invoke-interface {v0, v1}, Ljava/util/Set;->containsAll(Ljava/util/Collection;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, La/J;->i:Z

    return-void

    :cond_0
    invoke-virtual {v1}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    const/4 v0, 0x1

    iput-boolean v0, p0, La/J;->i:Z

    return-void

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, p0, La/J;->c:Ljava/util/HashMap;

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v3, p0, La/J;->b:Ljava/util/HashMap;

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0, v2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public final g(IJJ)Z
    .locals 2

    iget-object v0, p0, La/J;->c:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v0, p2, v0

    if-ltz v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    sub-long/2addr p2, v0

    cmp-long p1, p2, p4

    if-gez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final h()Z
    .locals 4

    iget-object v0, p0, La/J;->a:La/B;

    iget-boolean v0, v0, La/B;->e:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, La/J;->f:Ljava/util/HashSet;

    const/16 v2, 0xc2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v3, p0, La/J;->b:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    return v1
.end method

.method public final i(Ljava/util/LinkedHashMap;J)V
    .locals 6

    const-string v0, "gridConnected"

    invoke-virtual {p1, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    const-string v1, "battery"

    invoke-virtual {p1, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Double;

    if-eqz v0, :cond_3

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    cmpl-double v0, v0, v2

    const/4 v1, 0x1

    if-nez v0, :cond_1

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    const-wide/high16 v4, -0x3fc2000000000000L    # -30.0

    cmpg-double p1, v2, v4

    if-gez p1, :cond_1

    move p1, v1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object v2, p0, La/J;->g:Ljava/lang/Boolean;

    invoke-virtual {v0, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    if-eqz p1, :cond_2

    iget-wide v2, p0, La/J;->h:J

    sub-long v2, p2, v2

    const-wide/32 v4, 0xea60

    cmp-long v0, v2, v4

    if-ltz v0, :cond_2

    iput-boolean v1, p0, La/J;->i:Z

    iput-wide p2, p0, La/J;->h:J

    :cond_2
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, La/J;->g:Ljava/lang/Boolean;

    :cond_3
    :goto_1
    return-void
.end method

.method public final j()I
    .locals 4

    iget-object v0, p0, La/J;->b:Ljava/util/HashMap;

    const/16 v1, 0x2712

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ltz v0, :cond_0

    const/16 v1, 0x14

    if-gt v0, v1, :cond_0

    return v0

    :cond_0
    return v2
.end method

.method public final k(La/F;J)Ljava/util/ArrayList;
    .locals 7

    new-instance v5, Ljava/util/TreeMap;

    invoke-direct {v5}, Ljava/util/TreeMap;-><init>()V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sget-object v1, La/L;->b:[Ljava/lang/String;

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x8

    if-lt v2, v3, :cond_0

    invoke-virtual {v5}, Ljava/util/TreeMap;->keySet()Ljava/util/Set;

    move-result-object v6

    new-instance v0, La/G;

    move-object v1, p0

    move-object v2, p1

    move-wide v3, p2

    invoke-direct/range {v0 .. v5}, La/G;-><init>(La/J;La/F;JLjava/util/TreeMap;)V

    move-object p1, v1

    invoke-interface {v6, v0}, Ljava/util/Collection;->removeIf(Ljava/util/function/Predicate;)Z

    invoke-static {v5}, La/J;->d(Ljava/util/TreeMap;)Ljava/util/ArrayList;

    move-result-object p2

    return-object p2

    :cond_0
    move-wide v3, p2

    move-object p2, p1

    move-object p1, p0

    aget-object p3, v1, v2

    iget-object v6, p1, La/J;->a:La/B;

    iget-object v6, v6, La/B;->d:Ljava/util/Map;

    invoke-interface {v6, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, La/D;

    invoke-virtual {p0, p3, v5, v0}, La/J;->q(La/D;Ljava/util/TreeMap;Ljava/util/HashSet;)V

    add-int/lit8 v2, v2, 0x1

    move-object p1, p2

    move-wide p2, v3

    goto :goto_0
.end method

.method public final l([Ljava/lang/String;La/F;J)Ljava/util/ArrayList;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-wide/from16 v3, p3

    new-instance v5, Ljava/util/TreeMap;

    invoke-direct {v5}, Ljava/util/TreeMap;-><init>()V

    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    sget-object v7, La/L;->a:[Ljava/lang/String;

    const/4 v8, 0x0

    move v9, v8

    :goto_0
    const/16 v10, 0x20

    if-lt v9, v10, :cond_15

    sget v10, La/L;->d:I

    move v7, v8

    :goto_1
    const/4 v9, 0x4

    const/4 v11, 0x1

    if-lt v7, v9, :cond_7

    sget-boolean v7, La/L;->e:Z

    if-eqz v7, :cond_1

    move v7, v8

    :goto_2
    array-length v9, v1

    const/16 v10, 0x9

    invoke-static {v10, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    if-lt v7, v9, :cond_0

    goto :goto_3

    :cond_0
    iget-object v9, v0, La/J;->a:La/B;

    iget-object v9, v9, La/B;->d:Ljava/util/Map;

    aget-object v10, v1, v7

    invoke-interface {v9, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, La/D;

    invoke-virtual {v0, v9, v5, v6}, La/J;->q(La/D;Ljava/util/TreeMap;Ljava/util/HashSet;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_1
    :goto_3
    invoke-virtual {v5}, Ljava/util/TreeMap;->keySet()Ljava/util/Set;

    move-result-object v1

    new-instance v6, La/H;

    invoke-direct {v6, v0, v3, v4, v5}, La/H;-><init>(La/J;JLjava/util/TreeMap;)V

    invoke-interface {v1, v6}, Ljava/util/Collection;->removeIf(Ljava/util/function/Predicate;)Z

    iget-boolean v1, v0, La/J;->i:Z

    if-nez v1, :cond_2

    iget-object v1, v0, La/J;->k:Ljava/util/TreeSet;

    invoke-virtual {v5}, Ljava/util/TreeMap;->keySet()Ljava/util/Set;

    move-result-object v6

    invoke-static {v1, v6}, Ljava/util/Collections;->disjoint(Ljava/util/Collection;Ljava/util/Collection;)Z

    move-result v1

    if-nez v1, :cond_6

    :cond_2
    iget-object v1, v0, La/J;->k:Ljava/util/TreeSet;

    invoke-virtual {v1}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_3
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-wide/16 v6, 0x0

    if-nez v1, :cond_5

    iget-object v1, v0, La/J;->k:Ljava/util/TreeSet;

    invoke-virtual {v1}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_4

    iput-boolean v8, v0, La/J;->i:Z

    goto :goto_5

    :cond_4
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-virtual {v5, v9, v10}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    :cond_5
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v2, v1, v6}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    cmp-long v1, v6, v3

    if-lez v1, :cond_3

    invoke-virtual {v5}, Ljava/util/TreeMap;->keySet()Ljava/util/Set;

    move-result-object v1

    iget-object v6, v0, La/J;->k:Ljava/util/TreeSet;

    invoke-interface {v1, v6}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    iput-boolean v11, v0, La/J;->i:Z

    :cond_6
    :goto_5
    invoke-virtual {v5}, Ljava/util/TreeMap;->keySet()Ljava/util/Set;

    move-result-object v1

    new-instance v6, La/H;

    invoke-direct {v6, v0, v2, v3, v4}, La/H;-><init>(La/J;La/F;J)V

    invoke-interface {v1, v6}, Ljava/util/Collection;->removeIf(Ljava/util/function/Predicate;)Z

    invoke-static {v5}, La/J;->d(Ljava/util/TreeMap;)Ljava/util/ArrayList;

    move-result-object v1

    return-object v1

    :cond_7
    shl-int v9, v11, v7

    and-int/2addr v9, v10

    if-eqz v9, :cond_14

    if-nez v7, :cond_8

    and-int/lit16 v9, v10, 0x200

    if-eqz v9, :cond_8

    iget-object v9, v0, La/J;->a:La/B;

    iget-object v9, v9, La/B;->d:Ljava/util/Map;

    const-string v11, "today_production_sensor"

    invoke-interface {v9, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, La/D;

    invoke-virtual {v0, v9, v5, v6}, La/J;->q(La/D;Ljava/util/TreeMap;Ljava/util/HashSet;)V

    goto/16 :goto_f

    :cond_8
    iget-object v9, v0, La/J;->a:La/B;

    iget v12, v9, La/B;->b:I

    const/4 v13, 0x3

    if-ne v12, v13, :cond_12

    if-eq v7, v11, :cond_9

    if-ne v7, v13, :cond_12

    :cond_9
    if-ne v7, v11, :cond_a

    move v12, v11

    goto :goto_6

    :cond_a
    move v12, v8

    :goto_6
    if-eqz v12, :cond_b

    const/4 v14, 0x5

    goto :goto_7

    :cond_b
    const/4 v14, 0x7

    :goto_7
    shr-int v14, v10, v14

    and-int/2addr v14, v13

    const/4 v15, 0x2

    if-eq v14, v11, :cond_c

    if-ne v14, v15, :cond_12

    :cond_c
    iget-object v9, v9, La/B;->d:Ljava/util/Map;

    if-eqz v12, :cond_d

    const-string v16, "grid_frequency_sensor"

    :goto_8
    move-object/from16 v8, v16

    goto :goto_9

    :cond_d
    const-string v16, "today_load_consumption_sensor"

    goto :goto_8

    :goto_9
    invoke-interface {v9, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, La/D;

    invoke-virtual {v0, v8, v5, v6}, La/J;->q(La/D;Ljava/util/TreeMap;Ljava/util/HashSet;)V

    :goto_a
    if-le v11, v13, :cond_e

    goto :goto_f

    :cond_e
    if-ne v14, v15, :cond_10

    new-instance v8, Ljava/lang/StringBuilder;

    if-eqz v12, :cond_f

    const-string v9, "grid_l"

    goto :goto_b

    :cond_f
    const-string v9, "load_ups_l"

    :goto_b
    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, "_power_sensor"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_d

    :cond_10
    new-instance v8, Ljava/lang/StringBuilder;

    if-eqz v12, :cond_11

    const-string v9, "internal_ct"

    goto :goto_c

    :cond_11
    const-string v9, "output_l"

    :goto_c
    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, "_current_sensor"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_d
    iget-object v9, v0, La/J;->a:La/B;

    iget-object v9, v9, La/B;->d:Ljava/util/Map;

    invoke-interface {v9, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, La/D;

    invoke-virtual {v0, v8, v5, v6}, La/J;->q(La/D;Ljava/util/TreeMap;Ljava/util/HashSet;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_a

    :cond_12
    sget-object v8, La/L;->f:[[Ljava/lang/String;

    aget-object v8, v8, v7

    array-length v9, v8

    const/4 v11, 0x0

    :goto_e
    if-lt v11, v9, :cond_13

    goto :goto_f

    :cond_13
    aget-object v12, v8, v11

    iget-object v13, v0, La/J;->a:La/B;

    iget-object v13, v13, La/B;->d:Ljava/util/Map;

    invoke-interface {v13, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, La/D;

    invoke-virtual {v0, v12, v5, v6}, La/J;->q(La/D;Ljava/util/TreeMap;Ljava/util/HashSet;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_e

    :cond_14
    :goto_f
    add-int/lit8 v7, v7, 0x1

    const/4 v8, 0x0

    goto/16 :goto_1

    :cond_15
    aget-object v8, v7, v9

    iget-object v10, v0, La/J;->a:La/B;

    iget-object v10, v10, La/B;->d:Ljava/util/Map;

    invoke-interface {v10, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, La/D;

    invoke-virtual {v0, v8, v5, v6}, La/J;->q(La/D;Ljava/util/TreeMap;Ljava/util/HashSet;)V

    add-int/lit8 v9, v9, 0x1

    const/4 v8, 0x0

    goto/16 :goto_0
.end method

.method public final m(La/E;Ljava/util/HashMap;J)La/v1;
    .locals 8

    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iget-object v2, p1, La/E;->b:Ljava/lang/Object;

    check-cast v2, Ljava/util/LinkedHashSet;

    iget-object v3, p0, La/J;->a:La/B;

    if-nez v2, :cond_1

    iget-object v2, v3, La/B;->d:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_2

    :cond_0
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La/D;

    invoke-virtual {p0, v2, v0, v1}, La/J;->q(La/D;Ljava/util/TreeMap;Ljava/util/HashSet;)V

    goto :goto_0

    :cond_1
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_5

    :goto_2
    invoke-virtual {v0}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    new-instance v2, La/G;

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-wide v6, p3

    invoke-direct/range {v2 .. v7}, La/G;-><init>(La/J;La/E;Ljava/util/HashMap;J)V

    move-object p1, v3

    invoke-interface {v1, v2}, Ljava/util/Collection;->removeIf(Ljava/util/function/Predicate;)Z

    invoke-virtual {v0}, Ljava/util/AbstractMap;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_2

    const/4 p2, 0x0

    return-object p2

    :cond_2
    invoke-virtual {v0}, Ljava/util/TreeMap;->firstKey()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p3

    iget-object p4, v4, La/E;->d:Ljava/lang/Object;

    check-cast p4, Ljava/util/HashMap;

    const/16 v1, 0x20

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p4, p2, v1}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    const/4 v1, 0x1

    :goto_3
    if-ge v1, p2, :cond_4

    add-int v2, p3, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p4, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_4

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_4
    :goto_4
    new-instance p2, La/v1;

    invoke-direct {p2, p3, v1}, La/v1;-><init>(II)V

    return-object p2

    :cond_5
    move-object v4, p1

    move-object v5, p2

    move-wide v6, p3

    move-object p1, p0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iget-object p3, v3, La/B;->d:Ljava/util/Map;

    invoke-interface {p3, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, La/D;

    invoke-virtual {p0, p2, v0, v1}, La/J;->q(La/D;Ljava/util/TreeMap;Ljava/util/HashSet;)V

    move-object p1, v4

    move-object p2, v5

    move-wide p3, v6

    goto :goto_1
.end method

.method public final n(La/D;Ljava/util/HashMap;J)La/K;
    .locals 33

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, p3

    iget-boolean v4, v1, La/D;->i:Z

    const/4 v5, 0x0

    if-eqz v4, :cond_3

    iget v4, v1, La/D;->g:I

    if-eqz v4, :cond_0

    invoke-virtual {v0}, La/J;->j()I

    move-result v6

    if-le v4, v6, :cond_0

    return-object v5

    :cond_0
    iget-object v4, v1, La/D;->b:Ljava/lang/String;

    const-string v6, "_power_sensor"

    invoke-virtual {v4, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    const/4 v8, 0x1

    iget-object v10, v1, La/D;->f:Ljava/util/Set;

    if-eqz v7, :cond_1

    invoke-interface {v10}, Ljava/util/Set;->size()I

    move-result v7

    if-le v7, v8, :cond_1

    move v7, v8

    goto :goto_0

    :cond_1
    const/4 v7, 0x0

    :goto_0
    iget-object v11, v0, La/J;->e:Ljava/util/HashMap;

    iget-object v12, v0, La/J;->f:Ljava/util/HashSet;

    const-wide/16 v13, 0x7530

    const-string v15, "pv"

    if-eqz v7, :cond_5

    invoke-interface {v12, v10}, Ljava/util/Set;->containsAll(Ljava/util/Collection;)Z

    move-result v16

    if-nez v16, :cond_5

    invoke-virtual {v4, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    invoke-interface {v10}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v12, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v1, v0, La/J;->j:Ljava/util/HashSet;

    invoke-static {v10, v1}, Ljava/util/Collections;->disjoint(Ljava/util/Collection;Ljava/util/Collection;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v11, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/K;

    if-eqz v1, :cond_3

    iget-wide v8, v1, La/K;->b:J

    cmp-long v4, v2, v8

    if-ltz v4, :cond_3

    sub-long/2addr v2, v8

    cmp-long v2, v2, v13

    if-gtz v2, :cond_3

    new-instance v6, La/K;

    iget-object v7, v1, La/K;->a:Ljava/lang/Object;

    iget-object v10, v1, La/K;->c:Ljava/lang/Integer;

    const/4 v11, 0x1

    invoke-direct/range {v6 .. v11}, La/K;-><init>(Ljava/lang/Object;JLjava/lang/Integer;Z)V

    return-object v6

    :cond_3
    move-object/from16 v22, v5

    goto/16 :goto_d

    :cond_4
    :goto_1
    invoke-virtual {v11, v4}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v5

    :cond_5
    if-eqz v7, :cond_6

    invoke-virtual {v11, v4}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    invoke-virtual {v4, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v15

    move-object/from16 v22, v5

    iget-object v5, v0, La/J;->b:Ljava/util/HashMap;

    if-eqz v15, :cond_a

    invoke-virtual {v4, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_a

    invoke-interface {v12, v10}, Ljava/util/Set;->containsAll(Ljava/util/Collection;)Z

    move-result v6

    if-nez v6, :cond_7

    goto/16 :goto_d

    :cond_7
    invoke-interface {v10}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_8
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-nez v15, :cond_9

    goto :goto_2

    :cond_9
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Integer;

    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v16, 0xffff

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v5, v15}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    invoke-virtual {v9, v15}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_8

    goto/16 :goto_d

    :cond_a
    :goto_2
    iget-object v6, v0, La/J;->a:La/B;

    iget v9, v6, La/B;->b:I

    if-ne v9, v8, :cond_b

    const-string v9, "load_l1_current_sensor"

    invoke-virtual {v9, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_b

    invoke-virtual {v0}, La/J;->h()Z

    move-result v9

    if-eqz v9, :cond_20

    const/16 v9, 0xa4

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v12, v9}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_b

    goto/16 :goto_d

    :cond_b
    invoke-interface {v10}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v9

    const-wide v15, 0x7fffffffffffffffL

    move-object/from16 v17, v9

    move-wide v8, v15

    :goto_3
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-nez v18, :cond_1e

    cmp-long v15, v8, v15

    if-eqz v15, :cond_20

    cmp-long v15, v8, v2

    if-gtz v15, :cond_20

    sub-long v15, v2, v8

    const-string v13, "temperature"

    invoke-virtual {v4, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13

    move/from16 v17, v13

    iget-wide v13, v1, La/D;->h:J

    if-eqz v17, :cond_c

    :goto_4
    move-object/from16 v25, v10

    move-object/from16 v30, v11

    const-wide/16 v10, 0x7530

    goto :goto_5

    :cond_c
    const-wide/16 v20, 0x2

    mul-long v13, v13, v20

    goto :goto_4

    :goto_5
    invoke-static {v10, v11, v13, v14}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v10

    cmp-long v10, v15, v10

    if-lez v10, :cond_d

    goto/16 :goto_d

    :cond_d
    const-string v10, "today_"

    invoke-virtual {v4, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_e

    const-string v10, "generator_energy_today"

    invoke-virtual {v4, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_f

    :cond_e
    invoke-static {v8, v9, v2, v3}, La/J;->o(JJ)Z

    move-result v2

    if-nez v2, :cond_f

    goto/16 :goto_d

    :cond_f
    iget-object v2, v1, La/D;->a:Ljava/util/Map;

    const-string v3, "enabled_lookup"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, La/L;->s(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-nez v10, :cond_1c

    :try_start_0
    iget-object v3, v1, La/D;->a:Ljava/util/Map;

    iget v10, v6, La/B;->b:I

    iget v11, v6, La/B;->c:I

    iget-object v13, v0, La/J;->d:Ljava/util/HashMap;

    move-object/from16 v20, p2

    move-object/from16 v16, v3

    move-object/from16 v17, v5

    move/from16 v18, v10

    move/from16 v19, v11

    move-object/from16 v21, v13

    invoke-static/range {v16 .. v21}, La/L;->i(Ljava/util/Map;Ljava/util/HashMap;IILjava/util/HashMap;Ljava/util/HashMap;)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v5, v17

    const-string v10, "device_phases_sensor"

    invoke-virtual {v10, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_10

    iget v6, v6, La/B;->b:I

    const/4 v10, 0x1

    if-ne v6, v10, :cond_10

    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    :cond_10
    invoke-interface/range {v25 .. v25}, Ljava/util/Set;->size()I

    move-result v6
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/ArithmeticException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v10, "time_of_use_select"

    const/4 v11, 0x1

    if-ne v6, v11, :cond_14

    :try_start_1
    invoke-interface/range {v25 .. v25}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    iget-boolean v1, v1, La/D;->j:Z

    if-eqz v1, :cond_11

    if-ltz v6, :cond_11

    const/16 v1, 0x3f

    if-gt v6, v1, :cond_11

    sget-object v1, La/L;->c:[Ljava/lang/String;

    and-int/lit8 v3, v6, 0x3

    aget-object v3, v1, v3

    :cond_11
    invoke-virtual {v10, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    if-ltz v6, :cond_20

    const/16 v1, 0x1ff

    if-le v6, v1, :cond_12

    goto/16 :goto_d

    :cond_12
    if-nez v3, :cond_14

    const/16 v24, 0x1

    and-int/lit8 v1, v6, 0x1

    if-nez v1, :cond_13

    const-string v1, "Disabled"

    :goto_7
    move-object v3, v1

    goto :goto_8

    :cond_13
    const-string v1, "Enabled"

    goto :goto_7

    :cond_14
    :goto_8
    if-eqz v3, :cond_20

    instance-of v1, v3, Ljava/lang/Number;

    if-eqz v1, :cond_15

    move-object v1, v3

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Double;->isFinite(D)Z

    move-result v1

    if-nez v1, :cond_15

    goto/16 :goto_d

    :cond_15
    instance-of v1, v3, Ljava/lang/Number;

    if-eqz v1, :cond_18

    const-string v1, "binary_sensor"

    const-string v6, "platform"

    const-string v11, ""

    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_16

    goto :goto_9

    :cond_16
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    :goto_9
    invoke-virtual {v1, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    const-wide/16 v13, 0x0

    cmpl-double v1, v1, v13

    if-eqz v1, :cond_17

    const/16 v23, 0x1

    goto :goto_a

    :cond_17
    const/16 v23, 0x0

    :goto_a
    invoke-static/range {v23 .. v23}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    :cond_18
    invoke-interface/range {v25 .. v25}, Ljava/util/Set;->size()I

    move-result v1

    const/4 v11, 0x1

    if-ne v1, v11, :cond_1a

    invoke-virtual {v10, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_19

    const-string v1, "battery_bms_type_select"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1a

    :cond_19
    invoke-interface/range {v25 .. v25}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    move-object/from16 v28, v1

    :goto_b
    const/4 v11, 0x1

    goto :goto_c

    :cond_1a
    move-object/from16 v28, v22

    goto :goto_b

    :goto_c
    new-instance v24, La/K;

    move-object/from16 v13, v25

    invoke-interface {v12, v13}, Ljava/util/Set;->containsAll(Ljava/util/Collection;)Z

    move-result v1

    move v14, v11

    xor-int/lit8 v29, v1, 0x1

    move-object/from16 v25, v3

    move-wide/from16 v26, v8

    invoke-direct/range {v24 .. v29}, La/K;-><init>(Ljava/lang/Object;JLjava/lang/Integer;Z)V

    move-object/from16 v1, v24

    if-eqz v7, :cond_1b

    move-object/from16 v8, v30

    invoke-virtual {v8, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/ArithmeticException; {:try_start_1 .. :try_end_1} :catch_0

    :cond_1b
    return-object v1

    :cond_1c
    move-wide/from16 v26, v8

    move-object/from16 v13, v25

    move-object/from16 v8, v30

    const/4 v14, 0x1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    move-object/from16 v10, p2

    invoke-virtual {v10, v9}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1d

    goto :goto_d

    :cond_1d
    move-object/from16 v30, v8

    move-object/from16 v25, v13

    move-wide/from16 v8, v26

    goto/16 :goto_6

    :cond_1e
    move-object v13, v10

    const/4 v14, 0x1

    move-wide/from16 v31, v8

    move-object v8, v11

    move-wide/from16 v10, v31

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v14, v0, La/J;->c:Ljava/util/HashMap;

    invoke-virtual {v14, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Long;

    if-nez v9, :cond_1f

    goto :goto_d

    :cond_1f
    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-static {v10, v11, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    move-object v11, v8

    move-object v10, v13

    const-wide/16 v13, 0x7530

    move-wide v8, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    goto/16 :goto_3

    :catch_0
    :cond_20
    :goto_d
    return-object v22
.end method

.method public final p(La/v1;)V
    .locals 4

    const/4 v0, 0x0

    :goto_0
    iget v1, p1, La/v1;->b:I

    if-lt v0, v1, :cond_0

    return-void

    :cond_0
    iget v1, p1, La/v1;->a:I

    add-int/2addr v1, v0

    iget-object v2, p0, La/J;->j:Ljava/util/HashSet;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    iget-object v2, p0, La/J;->b:Ljava/util/HashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, p0, La/J;->c:Ljava/util/HashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, p0, La/J;->f:Ljava/util/HashSet;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public final q(La/D;Ljava/util/TreeMap;Ljava/util/HashSet;)V
    .locals 6

    if-eqz p1, :cond_6

    iget-boolean v0, p1, La/D;->i:Z

    if-eqz v0, :cond_6

    iget-object v0, p1, La/D;->b:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_2

    :cond_0
    iget-object v1, p0, La/J;->a:La/B;

    iget v2, v1, La/B;->b:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1

    const-string v2, "load_l1_current_sensor"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0}, La/J;->h()Z

    move-result v2

    if-nez v2, :cond_1

    goto/16 :goto_2

    :cond_1
    iget v2, p1, La/D;->g:I

    if-lez v2, :cond_2

    invoke-virtual {p0}, La/J;->j()I

    move-result v3

    if-gez v3, :cond_2

    const/16 p1, 0x2712

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-wide v0, 0x7fffffffffffffffL

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-virtual {p2, p1, p3}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_2
    if-eqz v2, :cond_3

    invoke-virtual {p0}, La/J;->j()I

    move-result v3

    if-le v2, v3, :cond_3

    return-void

    :cond_3
    iget-object v2, p1, La/D;->f:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_5

    new-instance v2, Ljava/util/LinkedHashSet;

    invoke-direct {v2}, Ljava/util/LinkedHashSet;-><init>()V

    iget-object p1, p1, La/D;->a:Ljava/util/Map;

    invoke-static {p1, v2}, La/J;->e(Ljava/util/Map;Ljava/util/LinkedHashSet;)V

    invoke-interface {v2, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_2

    :cond_4
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iget-object v0, v1, La/B;->d:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, La/D;

    invoke-virtual {p0, p1, p2, p3}, La/J;->q(La/D;Ljava/util/TreeMap;Ljava/util/HashSet;)V

    goto :goto_1

    :cond_5
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-wide v4, p1, La/D;->h:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    new-instance v5, La/I;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p2, v3, v4, v5}, Ljava/util/TreeMap;->merge(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;

    goto :goto_0

    :cond_6
    :goto_2
    return-void
.end method
