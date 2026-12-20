.class public final La/F1;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/util/ArrayList;

.field public final b:Ljava/util/ArrayDeque;

.field public final c:Ljava/util/HashMap;

.field public d:I

.field public e:I

.field public f:La/E1;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, La/F1;->a:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, La/F1;->b:Ljava/util/ArrayDeque;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, La/F1;->c:Ljava/util/HashMap;

    return-void
.end method

.method public static b(Ljava/util/LinkedHashMap;)Z
    .locals 3

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    const-string v2, "stateCode"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "gridConnected"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "ratedPower"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public final a(Ljava/lang/String;Ljava/lang/String;J)V
    .locals 7

    iget-object v0, p0, La/F1;->f:La/E1;

    if-nez v0, :cond_0

    goto/16 :goto_1

    :cond_0
    iput-object p1, v0, La/E1;->t:Ljava/lang/String;

    iput-object p2, v0, La/E1;->u:Ljava/lang/String;

    iget-wide p1, v0, La/E1;->j:J

    sub-long/2addr p3, p1

    const-wide/16 p1, 0x0

    invoke-static {p1, p2, p3, p4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iput-wide p1, v0, La/E1;->k:J

    const/4 p1, 0x0

    iput-object p1, p0, La/F1;->f:La/E1;

    invoke-virtual {v0}, La/E1;->c()Z

    move-result p1

    if-nez p1, :cond_1

    goto/16 :goto_1

    :cond_1
    iget p1, p0, La/F1;->d:I

    const/4 p2, 0x1

    add-int/2addr p1, p2

    iput p1, p0, La/F1;->d:I

    iget-object p1, v0, La/E1;->r:Ljava/lang/String;

    if-eqz p1, :cond_9

    const-string p3, "[A-Za-z0-9]{10}"

    invoke-virtual {p1, p3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_9

    const-string p3, "(?i)(.)\\1{9}|1234567890|0123456789|9876543210|0987654321|ABCDEFGHIJ|(.{2})\\2{4}|(.{5})\\3|000000000."

    invoke-virtual {p1, p3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_9

    iget-object p1, p0, La/F1;->c:Ljava/util/HashMap;

    iget-object p3, v0, La/E1;->r:Ljava/lang/String;

    new-instance p4, La/D1;

    invoke-direct {p4}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1, p3, p4}, Ljava/util/HashMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    const/4 p4, 0x0

    move v1, p4

    :cond_2
    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_4

    if-nez p4, :cond_3

    if-eqz v1, :cond_3

    iput v1, v0, La/E1;->e:I

    :cond_3
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    :cond_4
    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La/E1;

    iget v3, v2, La/E1;->g:I

    iget v4, v0, La/E1;->g:I

    if-ne v3, v4, :cond_2

    iget-boolean v3, v2, La/E1;->w:Z

    iget-boolean v4, v0, La/E1;->w:Z

    if-ne v3, v4, :cond_2

    iget-object v3, v2, La/E1;->v:Ljava/lang/Double;

    iget-object v4, v0, La/E1;->v:Ljava/lang/Double;

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget v3, v2, La/E1;->f:I

    iget v4, v0, La/E1;->f:I

    if-ne v3, v4, :cond_2

    iget-object v3, v2, La/E1;->s:Ljava/lang/String;

    iget-object v4, v0, La/E1;->s:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    goto :goto_0

    :cond_5
    iget v3, v2, La/E1;->b:I

    iget v4, v0, La/E1;->b:I

    if-ne v3, v4, :cond_7

    iget-object v3, v2, La/E1;->c:La/y;

    if-eqz v3, :cond_6

    iget-object v4, v0, La/E1;->c:La/y;

    if-eqz v4, :cond_6

    iget-object v5, v3, La/y;->a:Ljava/lang/String;

    iget-object v6, v4, La/y;->a:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    iget-object v5, v0, La/E1;->l:Ljava/lang/String;

    iget-object v6, v2, La/E1;->l:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    iget v4, v4, La/y;->f:I

    iget v3, v3, La/y;->f:I

    if-eq v4, v3, :cond_7

    :cond_6
    move p4, p2

    :cond_7
    if-eqz v1, :cond_8

    iget v3, v2, La/E1;->e:I

    if-eq v1, v3, :cond_8

    move p4, p2

    :cond_8
    iget v1, v2, La/E1;->e:I

    goto :goto_0

    :cond_9
    :goto_1
    return-void
.end method

.method public final c(J)La/E1;
    .locals 2

    iget-object v0, p0, La/F1;->f:La/E1;

    if-nez v0, :cond_0

    iget-object v0, p0, La/F1;->b:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/E1;

    iput-object v0, p0, La/F1;->f:La/E1;

    iget v1, p0, La/F1;->e:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, La/F1;->e:I

    iput-wide p1, v0, La/E1;->j:J

    const-string p1, "run"

    iput-object p1, v0, La/E1;->t:Ljava/lang/String;

    return-object v0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "busy"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
