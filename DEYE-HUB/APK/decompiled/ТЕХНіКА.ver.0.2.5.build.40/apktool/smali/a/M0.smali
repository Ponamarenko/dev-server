.class public final La/M0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:Z

.field public final d:Ljava/util/LinkedHashMap;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, La/M0;->d:Ljava/util/LinkedHashMap;

    iput-object p1, p0, La/M0;->a:Ljava/lang/String;

    iput-object p2, p0, La/M0;->b:Ljava/lang/String;

    iput-boolean p3, p0, La/M0;->c:Z

    return-void
.end method

.method public static b(Ljava/util/TreeSet;I)Ljava/util/ArrayList;
    .locals 6

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, -0x1

    move v2, v1

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    if-ltz v1, :cond_0

    new-instance p0, La/O0;

    sub-int/2addr v2, v1

    add-int/lit8 v2, v2, 0x1

    invoke-direct {p0, v1, v2}, La/O0;-><init>(II)V

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    return-object v0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-gez v1, :cond_2

    goto :goto_1

    :cond_2
    sub-int v4, v3, v2

    if-gt v4, p1, :cond_3

    sub-int v4, v3, v1

    const/16 v5, 0x7d

    if-lt v4, v5, :cond_4

    :cond_3
    new-instance v4, La/O0;

    sub-int/2addr v2, v1

    add-int/lit8 v2, v2, 0x1

    invoke-direct {v4, v1, v2}, La/O0;-><init>(II)V

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1
    move v1, v3

    :cond_4
    move v2, v3

    goto :goto_0
.end method


# virtual methods
.method public final a(Ljava/util/HashMap;II)Ljava/util/LinkedHashMap;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    iget-object v5, v0, La/M0;->d:Ljava/util/LinkedHashMap;

    invoke-virtual {v5}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_0
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const-string v8, "pv"

    if-nez v7, :cond_9

    invoke-virtual {v5, v8}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, La/J0;

    const/4 v6, 0x1

    if-lt v3, v6, :cond_8

    iget-object v6, v5, La/J0;->m:[La/J0;

    array-length v6, v6

    if-le v3, v6, :cond_1

    goto :goto_3

    :cond_1
    const-wide/16 v9, 0x0

    const/4 v7, 0x0

    :goto_1
    if-lt v7, v3, :cond_4

    iget-object v1, v5, La/J0;->i:Ljava/lang/Double;

    iget-object v2, v5, La/J0;->j:Ljava/lang/Double;

    invoke-static {v9, v10, v1, v2}, La/o;->a(DLjava/lang/Double;Ljava/lang/Double;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-boolean v1, v0, La/M0;->c:Z

    if-nez v1, :cond_8

    iget-boolean v1, v5, La/J0;->l:Z

    if-nez v1, :cond_2

    goto :goto_3

    :cond_2
    new-instance v1, La/L0;

    const-string v2, "SolarMan validation: PV"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3
    invoke-static {v9, v10}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    invoke-interface {v4, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v4

    :cond_4
    iget-object v11, v5, La/J0;->m:[La/J0;

    aget-object v11, v11, v7

    iget-object v12, v11, La/J0;->a:[I

    array-length v13, v12

    const/4 v14, 0x0

    :goto_2
    if-lt v14, v13, :cond_6

    invoke-virtual {v11, v1, v2, v3}, La/J0;->b(Ljava/util/HashMap;II)Ljava/lang/Double;

    move-result-object v11

    if-nez v11, :cond_5

    goto :goto_3

    :cond_5
    invoke-virtual {v11}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v11

    add-double/2addr v9, v11

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_6
    aget v15, v12, v14

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v1, v15}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Integer;

    if-eqz v15, :cond_8

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    const v6, 0xffff

    if-ne v15, v6, :cond_7

    goto :goto_3

    :cond_7
    add-int/lit8 v14, v14, 0x1

    goto :goto_2

    :cond_8
    :goto_3
    return-object v4

    :cond_9
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    const-string v10, "ratedPower"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_0

    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v10, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_a

    const/4 v7, 0x0

    goto :goto_4

    :cond_a
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, La/J0;

    invoke-virtual {v7, v1, v2, v3}, La/J0;->b(Ljava/util/HashMap;II)Ljava/lang/Double;

    move-result-object v7

    :goto_4
    invoke-interface {v4, v9, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0
.end method

.method public final c(II)Ljava/util/ArrayList;
    .locals 5

    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    iget-object v1, p0, La/M0;->d:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_2

    if-nez p2, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/16 p1, 0x9

    :goto_1
    invoke-static {v0, p1}, La/M0;->b(Ljava/util/TreeSet;I)Ljava/util/ArrayList;

    move-result-object p1

    return-object p1

    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "ratedPower"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    if-nez p2, :cond_3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "pv"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    :cond_3
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La/J0;

    invoke-virtual {v2, v0, p1, p2}, La/J0;->a(Ljava/util/TreeSet;II)V

    goto :goto_0
.end method
