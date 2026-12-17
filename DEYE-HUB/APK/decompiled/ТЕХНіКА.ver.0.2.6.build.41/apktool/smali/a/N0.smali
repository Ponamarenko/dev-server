.class public final La/N0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:[I

.field public final b:Z

.field public final c:D

.field public final d:I

.field public final e:I

.field public final f:Ljava/lang/Double;

.field public final g:Ljava/lang/Double;

.field public final h:Ljava/lang/Double;

.field public final i:Ljava/lang/Double;

.field public final j:Ljava/lang/Double;

.field public final k:Ljava/lang/Double;

.field public final l:Z

.field public final m:[La/N0;


# direct methods
.method public constructor <init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/N0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/N0;->a:[I

    iput-boolean p2, p0, La/N0;->b:Z

    iput-wide p3, p0, La/N0;->c:D

    iput p5, p0, La/N0;->d:I

    iput p6, p0, La/N0;->e:I

    invoke-static {p7}, La/N0;->c(Ljava/lang/Integer;)Ljava/lang/Double;

    move-result-object p1

    iput-object p1, p0, La/N0;->f:Ljava/lang/Double;

    invoke-static {p8}, La/N0;->c(Ljava/lang/Integer;)Ljava/lang/Double;

    move-result-object p1

    iput-object p1, p0, La/N0;->g:Ljava/lang/Double;

    const/4 p1, 0x0

    iput-object p1, p0, La/N0;->h:Ljava/lang/Double;

    invoke-static {p9}, La/N0;->c(Ljava/lang/Integer;)Ljava/lang/Double;

    move-result-object p2

    iput-object p2, p0, La/N0;->i:Ljava/lang/Double;

    invoke-static {p10}, La/N0;->c(Ljava/lang/Integer;)Ljava/lang/Double;

    move-result-object p2

    iput-object p2, p0, La/N0;->j:Ljava/lang/Double;

    iput-object p1, p0, La/N0;->k:Ljava/lang/Double;

    iput-boolean p11, p0, La/N0;->l:Z

    iput-object p12, p0, La/N0;->m:[La/N0;

    return-void
.end method

.method public static c(Ljava/lang/Integer;)Ljava/lang/Double;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final a(Ljava/util/TreeSet;II)V
    .locals 6

    const/4 v0, 0x1

    if-gt v0, p2, :cond_2

    iget v0, p0, La/N0;->e:I

    if-gt v0, p3, :cond_2

    iget-object v0, p0, La/N0;->a:[I

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-lt v3, v1, :cond_1

    iget-object v4, p0, La/N0;->m:[La/N0;

    array-length v5, v4

    :goto_1
    if-lt v2, v5, :cond_0

    return-void

    :cond_0
    aget-object v0, v4, v2

    invoke-virtual {v0, p1, p2, p3}, La/N0;->a(Ljava/util/TreeSet;II)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    aget v4, v0, v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public final b(Ljava/util/HashMap;II)Ljava/lang/Double;
    .locals 10

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-gt v1, p2, :cond_0

    iget v2, p0, La/N0;->e:I

    if-gt v2, p3, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_0
    if-nez v2, :cond_1

    goto :goto_4

    :cond_1
    iget-object v2, p0, La/N0;->m:[La/N0;

    array-length v3, v2

    if-lez v3, :cond_7

    array-length v3, v2

    const-wide/16 v4, 0x0

    move v6, v0

    :goto_1
    if-lt v6, v3, :cond_2

    goto :goto_6

    :cond_2
    aget-object v7, v2, v6

    if-gt v1, p2, :cond_3

    iget v8, v7, La/N0;->e:I

    if-gt v8, p3, :cond_4

    move v8, v1

    goto :goto_2

    :cond_3
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_4
    move v8, v0

    :goto_2
    if-nez v8, :cond_5

    goto :goto_3

    :cond_5
    invoke-virtual {v7, p1, p2, p3}, La/N0;->b(Ljava/util/HashMap;II)Ljava/lang/Double;

    move-result-object v7

    if-nez v7, :cond_6

    goto :goto_4

    :cond_6
    invoke-virtual {v7}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v7

    add-double/2addr v7, v4

    move-wide v4, v7

    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_7
    iget-object p2, p0, La/N0;->a:[I

    array-length p3, p2

    if-nez p3, :cond_8

    :goto_4
    const/4 p1, 0x0

    return-object p1

    :cond_8
    array-length p3, p2

    const-wide/16 v1, 0x0

    move v3, v0

    move-wide v4, v1

    :goto_5
    if-lt v0, p3, :cond_e

    iget-boolean p1, p0, La/N0;->b:Z

    const-wide/16 p2, 0x1

    if-eqz p1, :cond_9

    add-int/lit8 p1, v3, -0x1

    shl-long v6, p2, p1

    and-long/2addr v6, v4

    cmp-long p1, v6, v1

    if-eqz p1, :cond_9

    shl-long v0, p2, v3

    sub-long/2addr v4, v0

    :cond_9
    long-to-double v0, v4

    iget-object p1, p0, La/N0;->f:Ljava/lang/Double;

    iget-object v2, p0, La/N0;->g:Ljava/lang/Double;

    invoke-static {v0, v1, p1, v2}, La/o;->a(DLjava/lang/Double;Ljava/lang/Double;)Z

    move-result p1

    if-eqz p1, :cond_a

    iget-object p1, p0, La/N0;->h:Ljava/lang/Double;

    return-object p1

    :cond_a
    iget p1, p0, La/N0;->d:I

    if-ltz p1, :cond_b

    shr-long v0, v4, p1

    and-long v4, v0, p2

    :cond_b
    long-to-double p1, v4

    iget-wide v0, p0, La/N0;->c:D

    mul-double v4, p1, v0

    :goto_6
    iget-object p1, p0, La/N0;->i:Ljava/lang/Double;

    iget-object p2, p0, La/N0;->j:Ljava/lang/Double;

    invoke-static {v4, v5, p1, p2}, La/o;->a(DLjava/lang/Double;Ljava/lang/Double;)Z

    move-result p3

    if-eqz p3, :cond_d

    iget-boolean p3, p0, La/N0;->l:Z

    if-nez p3, :cond_c

    iget-object p1, p0, La/N0;->k:Ljava/lang/Double;

    return-object p1

    :cond_c
    new-instance p3, La/P0;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SolarMan validation: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, " \u043f\u043e\u0437\u0430 \u0434\u0456\u0430\u043f\u0430\u0437\u043e\u043d\u043e\u043c "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "\u2026"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p3

    :cond_d
    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    return-object p1

    :cond_e
    aget v6, p2, v0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {p1, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    if-eqz v7, :cond_f

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v6

    int-to-long v6, v6

    const-wide/32 v8, 0xffff

    and-long/2addr v6, v8

    shl-long/2addr v6, v3

    or-long/2addr v4, v6

    add-int/lit8 v3, v3, 0x10

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_5

    :cond_f
    new-instance p1, La/P0;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "\u041d\u0435\u043c\u0430\u0454 \u0440\u0435\u0433\u0456\u0441\u0442\u0440\u0430 "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
