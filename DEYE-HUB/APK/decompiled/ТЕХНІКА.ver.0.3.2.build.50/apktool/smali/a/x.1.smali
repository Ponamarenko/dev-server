.class public final La/x;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final f:[[I


# instance fields
.field public a:Z

.field public b:Ljava/lang/Object;

.field public c:Ljava/lang/Object;

.field public d:Ljava/lang/Object;

.field public e:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    const/4 v0, 0x2

    new-array v1, v0, [I

    const/4 v2, 0x1

    const/16 v3, 0x8

    aput v3, v1, v2

    const/16 v4, 0xf

    filled-new-array {v3, v4}, [I

    move-result-object v3

    const/16 v4, 0xb7

    filled-new-array {v4, v0}, [I

    move-result-object v4

    const/16 v5, 0xb2

    filled-new-array {v5, v2}, [I

    move-result-object v5

    const/16 v6, 0x3b

    filled-new-array {v6, v2}, [I

    move-result-object v6

    const/16 v7, 0x96

    filled-new-array {v7, v2}, [I

    move-result-object v7

    const/16 v8, 0xa9

    filled-new-array {v8, v2}, [I

    move-result-object v8

    const/16 v9, 0xba

    filled-new-array {v9, v0}, [I

    move-result-object v0

    const/16 v9, 0xbe

    filled-new-array {v9, v2}, [I

    move-result-object v9

    const/16 v10, 0xc2

    filled-new-array {v10, v2}, [I

    move-result-object v10

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v0

    filled-new-array/range {v1 .. v10}, [[I

    move-result-object v0

    sput-object v0, La/x;->f:[[I

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, La/x;->f:[[I

    iput-object v0, p0, La/x;->b:Ljava/lang/Object;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, La/x;->c:Ljava/lang/Object;

    return-void
.end method

.method public static c(Ljava/lang/String;)La/O1;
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

    invoke-static {v2}, La/y;->c(Ljava/lang/String;)Z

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
    new-instance v3, La/O1;

    aget-object v4, p0, v1

    aget-object v5, p0, v2

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-direct {v3, v4, v5, v2}, La/O1;-><init>(Ljava/lang/String;IZ)V

    invoke-virtual {v3}, La/O1;->b()Z

    move-result v2

    if-eqz v2, :cond_2

    iget-wide v4, v3, La/O1;->a:J

    invoke-static {v4, v5}, La/O1;->a(J)Ljava/lang/String;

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

.method public static g(II)[Ljava/lang/String;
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

.method public static h(Ljava/util/ArrayList;Ljava/lang/String;)Z
    .locals 8

    invoke-static {p1}, La/f0;->g(Ljava/lang/String;)J

    move-result-wide v0

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    move v4, v2

    :cond_0
    :goto_0
    if-lt v4, p1, :cond_2

    if-eqz v3, :cond_1

    iget-boolean p0, v3, La/O1;->d:Z

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v2

    :cond_2
    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, La/O1;

    iget-wide v6, v5, La/O1;->a:J

    cmp-long v6, v6, v0

    if-gtz v6, :cond_0

    iget-wide v6, v5, La/O1;->b:J

    cmp-long v6, v0, v6

    if-gtz v6, :cond_0

    if-eqz v3, :cond_3

    iget v6, v5, La/O1;->c:I

    iget v7, v3, La/O1;->c:I

    if-gt v6, v7, :cond_3

    if-ne v6, v7, :cond_0

    iget-boolean v6, v5, La/O1;->d:Z

    if-nez v6, :cond_0

    :cond_3
    move-object v3, v5

    goto :goto_0
.end method


# virtual methods
.method public a(I[I)V
    .locals 11

    if-gez p1, :cond_0

    goto/16 :goto_4

    :cond_0
    invoke-virtual {p0}, La/x;->f()[[I

    move-result-object v0

    array-length v0, v0

    if-ge p1, v0, :cond_a

    array-length v0, p2

    invoke-virtual {p0}, La/x;->f()[[I

    move-result-object v1

    aget-object v1, v1, p1

    const/4 v2, 0x1

    aget v1, v1, v2

    if-ne v0, v1, :cond_a

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    array-length v3, p2

    iget-object v4, p0, La/x;->c:Ljava/lang/Object;

    check-cast v4, Ljava/util/HashMap;

    if-lt v1, v3, :cond_9

    if-ne p1, v2, :cond_8

    const/16 p1, 0x17

    new-array p2, p1, [I

    move v1, v0

    :goto_1
    if-lt v1, p1, :cond_7

    aget p1, p2, v0

    const/16 v1, 0x400

    const/4 v3, 0x4

    if-eq p1, v3, :cond_1

    if-eq p1, v1, :cond_1

    goto :goto_2

    :cond_1
    move v0, v2

    :goto_2
    const/4 v4, 0x7

    if-eqz v0, :cond_5

    if-eq p1, v3, :cond_2

    if-ne p1, v1, :cond_4

    :cond_2
    const/16 p1, 0x10

    aget p1, p2, p1

    const/16 v0, 0x57e4

    if-ne p1, v0, :cond_4

    const/16 p1, 0x11

    aget p1, p2, p1

    if-nez p1, :cond_4

    const/16 p1, 0x12

    aget p1, p2, p1

    ushr-int/lit8 v0, p1, 0x8

    and-int/lit8 v0, v0, 0xf

    if-ne v0, v3, :cond_4

    and-int/lit8 p1, p1, 0xf

    if-ne p1, v2, :cond_4

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "micro-2250-4"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x3

    :goto_3
    if-le v0, v4, :cond_3

    new-instance v5, La/q1;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-wide p1, 0x40a1940000000000L    # 2250.0

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v10

    const/4 v9, 0x4

    const-string v6, "micro-2250-4"

    const/4 v8, 0x1

    invoke-direct/range {v5 .. v10}, La/q1;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Double;)V

    iput-object v5, p0, La/x;->d:Ljava/lang/Object;

    iput-boolean v2, p0, La/x;->a:Z

    return-void

    :cond_3
    const/16 v1, 0x2f

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    aget v1, p2, v0

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_4
    new-instance p1, La/t1;

    const-string p2, "micro_variant"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5
    const-string p1, "auto"

    invoke-static {p2, p1}, La/L;->l([ILjava/lang/String;)La/q1;

    move-result-object p1

    iput-object p1, p0, La/x;->d:Ljava/lang/Object;

    iget p2, p1, La/q1;->a:I

    if-ne p2, v2, :cond_6

    iget-object p1, p1, La/q1;->c:Ljava/lang/String;

    if-eqz p1, :cond_6

    const-string p2, "p1-"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6

    iget-object p1, p0, La/x;->d:Ljava/lang/Object;

    check-cast p1, La/q1;

    iget-object p1, p1, La/q1;->c:Ljava/lang/String;

    invoke-static {p1}, La/L;->h(Ljava/lang/String;)La/s1;

    move-result-object p1

    iput-object p1, p0, La/x;->e:Ljava/lang/Object;

    iget-object p1, p0, La/x;->d:Ljava/lang/Object;

    check-cast p1, La/q1;

    iget p1, p1, La/q1;->b:I

    if-lt p1, v2, :cond_8

    if-gt p1, v3, :cond_8

    sget-object p1, La/x;->f:[[I

    invoke-virtual {p1}, [[I->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[I

    iput-object p1, p0, La/x;->b:Ljava/lang/Object;

    iget-object p2, p0, La/x;->d:Ljava/lang/Object;

    check-cast p2, La/q1;

    iget p2, p2, La/q1;->b:I

    const/16 v0, 0xba

    filled-new-array {v0, p2}, [I

    move-result-object p2

    aput-object p2, p1, v4

    return-void

    :cond_6
    new-instance p1, Ljava/io/IOException;

    const-string p2, "profile"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_7
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, p2, v1

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_1

    :cond_8
    :goto_4
    return-void

    :cond_9
    invoke-virtual {p0}, La/x;->f()[[I

    move-result-object v3

    aget-object v3, v3, p1

    aget v3, v3, v0

    add-int/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aget v5, p2, v1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v3, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_a
    new-instance p1, Ljava/io/IOException;

    const-string p2, "length"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public b(Ljava/lang/String;)Z
    .locals 5

    invoke-static {p1}, La/y;->c(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p0, La/x;->d:Ljava/lang/Object;

    check-cast v0, Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, La/x;->b:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    invoke-static {v0, p1}, La/x;->h(Ljava/util/ArrayList;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, La/x;->c:Ljava/lang/Object;

    check-cast v0, Ljava/util/LinkedHashSet;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v2

    const/16 v3, 0x400

    const/4 v4, 0x1

    if-lt v2, v3, :cond_2

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    iput-boolean v4, p0, La/x;->a:Z

    return v1

    :cond_2
    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return v4

    :cond_3
    :goto_0
    return v1
.end method

.method public d(Ljava/lang/String;I)[I
    .locals 11

    invoke-virtual {p0}, La/x;->f()[[I

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x100

    if-gt v1, v2, :cond_13

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "no data"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_12

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "err"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_11

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x4

    if-ge v1, v2, :cond_0

    goto/16 :goto_2

    :cond_0
    const-string v1, "+ok="

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_10

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const/4 v1, -0x1

    const/4 v3, 0x0

    if-ne p2, v1, :cond_1

    const-string p2, "[0-9]{1,10},[0-9]{1,10}"

    invoke-virtual {p1, p2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_7

    new-array p1, v3, [I

    return-object p1

    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v4, 0x6

    if-ge v1, v4, :cond_2

    goto :goto_2

    :cond_2
    const-string v1, "[A-Fa-f0-9]+"

    invoke-virtual {p1, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_f

    aget-object p2, v0, p2

    const/4 v0, 0x1

    aget p2, p2, v0

    const/4 v0, 0x2

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    const/16 v5, 0x10

    invoke-static {v1, v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v1

    const-string v6, "01"

    invoke-virtual {p1, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_e

    const/16 v6, 0x83

    const/4 v7, 0x3

    if-eq v1, v7, :cond_3

    if-ne v1, v6, :cond_e

    :cond_3
    const/4 v8, 0x5

    if-ne v1, v6, :cond_4

    goto :goto_0

    :cond_4
    mul-int/lit8 v9, p2, 0x2

    add-int/2addr v8, v9

    :goto_0
    if-ne v1, v7, :cond_6

    invoke-virtual {p1, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v2

    mul-int/lit8 v4, p2, 0x2

    if-ne v2, v4, :cond_5

    goto :goto_1

    :cond_5
    new-instance p1, Ljava/io/IOException;

    const-string p2, "length"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6
    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    mul-int/lit8 v4, v8, 0x2

    if-ge v2, v4, :cond_8

    :cond_7
    :goto_2
    const/4 p1, 0x0

    return-object p1

    :cond_8
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ne v2, v4, :cond_d

    new-array v2, v8, [B

    move v4, v3

    :goto_3
    if-lt v4, v8, :cond_c

    invoke-static {v2, v3, v8}, La/L;->g([BII)I

    move-result p1

    if-nez p1, :cond_b

    if-eq v1, v6, :cond_a

    new-array p1, p2, [I

    :goto_4
    if-lt v3, p2, :cond_9

    return-object p1

    :cond_9
    mul-int/lit8 v0, v3, 0x2

    add-int/2addr v0, v7

    invoke-static {v2, v0}, La/L;->F([BI)I

    move-result v0

    aput v0, p1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_a
    new-instance p1, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "exception_"

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-byte v0, v2, v0

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_b
    new-instance p1, Ljava/io/IOException;

    const-string p2, "crc"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_c
    mul-int/lit8 v9, v4, 0x2

    add-int/lit8 v10, v9, 0x2

    invoke-virtual {p1, v9, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v9

    int-to-byte v9, v9

    aput-byte v9, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_d
    new-instance p1, Ljava/io/IOException;

    const-string p2, "trailing_bytes"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_e
    new-instance p1, Ljava/io/IOException;

    const-string p2, "unit_function"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_f
    new-instance p1, Ljava/io/IOException;

    const-string p2, "hex"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_10
    new-instance p1, Ljava/io/IOException;

    const-string p2, "prefix"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_11
    new-instance p1, Ljava/io/IOException;

    const-string p2, "logger_error"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_12
    new-instance p1, Ljava/io/IOException;

    const-string p2, "no_data"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_13
    new-instance p1, Ljava/io/IOException;

    const-string p2, "overflow"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public e(La/O1;)V
    .locals 6

    invoke-virtual {p1}, La/O1;->b()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    iget v0, p1, La/O1;->c:I

    const/16 v1, 0x1f

    if-ge v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    int-to-long v0, v0

    iget-wide v2, p1, La/O1;->a:J

    add-long/2addr v2, v0

    :goto_1
    iget-wide v4, p1, La/O1;->b:J

    sub-long/2addr v4, v0

    cmp-long v4, v2, v4

    if-lez v4, :cond_2

    :goto_2
    return-void

    :cond_2
    invoke-static {v2, v3}, La/O1;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, La/x;->b(Ljava/lang/String;)Z

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    goto :goto_1
.end method

.method public f()[[I
    .locals 1

    iget-boolean v0, p0, La/x;->a:Z

    if-eqz v0, :cond_0

    sget-object v0, La/w;->c:[[I

    return-object v0

    :cond_0
    iget-object v0, p0, La/x;->b:Ljava/lang/Object;

    check-cast v0, [[I

    return-object v0
.end method

.method public i([Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 6

    invoke-virtual {p1}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    iput-object v0, p0, La/x;->d:Ljava/lang/Object;

    iput-object p2, p0, La/x;->c:Ljava/lang/Object;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    iget-object v4, p0, La/x;->b:Ljava/lang/Object;

    check-cast v4, La/F0;

    iget-object v4, v4, La/F0;->a:Ljava/lang/Object;

    check-cast v4, Lua/tehnika/monitor/MainActivity;

    if-lt v3, v1, :cond_2

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    iput-object v1, p0, La/x;->c:Ljava/lang/Object;

    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    return-void

    :cond_0
    iget-boolean p1, p0, La/x;->a:Z

    if-eqz p1, :cond_1

    return-void

    :cond_1
    new-array p1, v2, [Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    iput-object p1, p0, La/x;->e:Ljava/lang/Object;

    const/4 p2, 0x1

    iput-boolean p2, p0, La/x;->a:Z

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

    iput-boolean v2, p0, La/x;->a:Z

    iput-object v1, p0, La/x;->c:Ljava/lang/Object;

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

.method public j()Ljava/util/LinkedHashMap;
    .locals 19

    move-object/from16 v0, p0

    iget-object v1, v0, La/x;->d:Ljava/lang/Object;

    check-cast v1, La/q1;

    if-eqz v1, :cond_19

    iget-boolean v1, v0, La/x;->a:Z

    if-nez v1, :cond_0

    iget-object v2, v0, La/x;->e:Ljava/lang/Object;

    check-cast v2, La/s1;

    if-eqz v2, :cond_19

    :cond_0
    iget-object v2, v0, La/x;->c:Ljava/lang/Object;

    check-cast v2, Ljava/util/HashMap;

    const/4 v3, 0x1

    const-string v4, "pv"

    const/16 v5, 0x64

    const-string v6, "gridVoltage"

    const/4 v7, 0x4

    const v9, 0xffff

    if-eqz v1, :cond_8

    new-instance v1, La/w;

    invoke-direct {v1, v2}, La/w;-><init>(Ljava/util/HashMap;)V

    const-string v2, "stateCode"

    const/16 v10, 0x3b

    invoke-virtual {v1, v2, v10, v3, v7}, La/w;->f(Ljava/lang/String;III)V

    const/16 v2, 0x258

    const-string v3, "today"

    const/16 v10, 0x3c

    const/16 v11, 0xa

    invoke-virtual {v1, v3, v10, v11, v2}, La/w;->f(Ljava/lang/String;III)V

    const-string v2, "total"

    const/16 v3, 0x3f

    const-wide/32 v12, 0x989680

    invoke-virtual {v1, v2, v3, v12, v13}, La/w;->d(Ljava/lang/String;IJ)V

    const/16 v2, 0x49

    const/16 v3, 0xdac

    invoke-virtual {v1, v6, v2, v11, v3}, La/w;->f(Ljava/lang/String;III)V

    const/16 v2, 0x4c

    invoke-virtual {v1, v2}, La/w;->k(I)I

    move-result v2

    iget-object v3, v1, La/w;->b:Ljava/lang/Object;

    move-object v10, v3

    check-cast v10, Ljava/util/LinkedHashMap;

    const/16 v12, 0x12c

    if-ltz v2, :cond_1

    if-eq v2, v9, :cond_1

    int-to-short v2, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v3

    if-gt v3, v12, :cond_1

    int-to-double v2, v2

    const-wide/high16 v13, 0x4024000000000000L    # 10.0

    div-double/2addr v2, v13

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    const-string v3, "gridCurrent"

    invoke-interface {v10, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    const/16 v2, 0x4f

    const/16 v3, 0x1b58

    const-string v6, "frequency"

    invoke-virtual {v1, v6, v2, v5, v3}, La/w;->f(Ljava/lang/String;III)V

    const-string v2, "ac"

    const/16 v3, 0x56

    const-wide/16 v5, 0x60ae

    invoke-virtual {v1, v2, v3, v5, v6}, La/w;->d(Ljava/lang/String;IJ)V

    const/16 v2, 0x5a

    invoke-virtual {v1, v2}, La/w;->k(I)I

    move-result v2

    const/16 v13, 0x3e8

    const-wide/high16 v14, 0x4059000000000000L    # 100.0

    if-lez v2, :cond_2

    const/16 v3, 0x36b0

    if-gt v2, v3, :cond_2

    sub-int/2addr v2, v13

    int-to-double v2, v2

    div-double/2addr v2, v14

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    const-string v3, "temperature"

    invoke-interface {v10, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v8, 0x0

    :goto_0
    if-lt v8, v7, :cond_4

    if-ne v2, v7, :cond_3

    int-to-double v1, v3

    div-double/2addr v1, v14

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    const-string v2, "dc"

    invoke-interface {v10, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    return-object v10

    :cond_4
    mul-int/lit8 v5, v8, 0x2

    add-int/lit8 v6, v5, 0x6d

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    move-wide/from16 v16, v14

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    const-string v15, "V"

    invoke-virtual {v14, v15}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14, v6, v11, v13}, La/w;->f(Ljava/lang/String;III)V

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    const-string v13, "A"

    invoke-virtual {v14, v13}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    add-int/lit8 v5, v5, 0x6e

    invoke-virtual {v1, v14, v5, v11, v12}, La/w;->f(Ljava/lang/String;III)V

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14, v15}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-interface {v10, v14}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_7

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14, v13}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-interface {v10, v13}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_5

    goto :goto_1

    :cond_5
    invoke-virtual {v1, v6}, La/w;->k(I)I

    move-result v6

    invoke-virtual {v1, v5}, La/w;->k(I)I

    move-result v5

    mul-int/2addr v5, v6

    const v6, 0x1d4c0

    if-le v5, v6, :cond_6

    goto :goto_1

    :cond_6
    int-to-double v13, v5

    div-double v13, v13, v16

    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    invoke-interface {v10, v9, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/2addr v3, v5

    add-int/lit8 v2, v2, 0x1

    :cond_7
    :goto_1
    move-wide/from16 v14, v16

    const/16 v13, 0x3e8

    goto :goto_0

    :cond_8
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    iget-object v10, v0, La/x;->e:Ljava/lang/Object;

    check-cast v10, La/s1;

    iget-object v10, v10, La/s1;->d:Ljava/util/HashMap;

    check-cast v10, Ljava/util/LinkedHashMap;

    invoke-virtual {v10}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_2
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-nez v11, :cond_a

    const/16 v3, 0xb7

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-eqz v2, :cond_9

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eq v3, v9, :cond_9

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    int-to-double v2, v2

    const-wide v4, 0x3f847ae147ae147bL    # 0.01

    mul-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    const-string v3, "batteryVoltage"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_9
    return-object v1

    :cond_a
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/Map$Entry;

    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    const-string v13, "ratedPower"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_b

    goto :goto_2

    :cond_b
    invoke-virtual {v12, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_13

    iget-object v13, v0, La/x;->d:Ljava/lang/Object;

    check-cast v13, La/q1;

    iget v13, v13, La/q1;->b:I

    if-lt v13, v3, :cond_12

    if-gt v13, v7, :cond_12

    invoke-interface {v11}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, La/p1;

    iget-object v14, v14, La/p1;->m:[La/p1;

    array-length v14, v14

    if-le v13, v14, :cond_c

    goto :goto_2

    :cond_c
    const-wide/16 v14, 0x0

    const/4 v7, 0x0

    :goto_3
    if-lt v7, v13, :cond_e

    const-wide v17, 0x40e1940000000000L    # 36000.0

    cmpg-double v7, v14, v17

    if-gtz v7, :cond_d

    invoke-static {v14, v15}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    invoke-interface {v1, v12, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_d
    :goto_4
    const/4 v7, 0x4

    goto :goto_2

    :cond_e
    invoke-interface {v11}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v17

    const/16 v18, 0x0

    move-object/from16 v8, v17

    check-cast v8, La/p1;

    iget-object v8, v8, La/p1;->m:[La/p1;

    aget-object v8, v8, v7

    iget-object v8, v8, La/p1;->a:[I

    aget v8, v8, v18

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    if-eqz v8, :cond_f

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v3, v9, :cond_10

    :cond_f
    move-object v8, v10

    goto :goto_5

    :cond_10
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v3

    move-object v8, v10

    int-to-double v9, v3

    add-double/2addr v14, v9

    add-int/lit8 v7, v7, 0x1

    move-object v10, v8

    const/4 v3, 0x1

    const v9, 0xffff

    goto :goto_3

    :cond_11
    :goto_5
    move-object v10, v8

    const/4 v3, 0x1

    const/4 v7, 0x4

    const v9, 0xffff

    goto/16 :goto_2

    :cond_12
    const/16 v18, 0x0

    goto/16 :goto_2

    :cond_13
    move-object v8, v10

    const/16 v18, 0x0

    invoke-interface {v11}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La/p1;

    iget-object v3, v3, La/p1;->a:[I

    aget v3, v3, v18

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    if-eqz v3, :cond_11

    const-string v7, "soc"

    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_14

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v7

    if-gt v7, v5, :cond_11

    :cond_14
    invoke-virtual {v12, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_16

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v7

    const v9, 0xffff

    if-eq v7, v9, :cond_15

    goto :goto_7

    :cond_15
    :goto_6
    move-object v10, v8

    const/4 v3, 0x1

    goto :goto_4

    :cond_16
    const v9, 0xffff

    :goto_7
    const-string v7, "gridConnected"

    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_17

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v3, v9, :cond_17

    goto :goto_6

    :cond_17
    invoke-interface {v11}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La/p1;

    iget-object v7, v0, La/x;->d:Ljava/lang/Object;

    check-cast v7, La/q1;

    iget v7, v7, La/q1;->b:I

    const/4 v10, 0x1

    invoke-virtual {v3, v2, v10, v7}, La/p1;->b(Ljava/util/HashMap;II)Ljava/lang/Double;

    move-result-object v3

    if-eqz v3, :cond_18

    invoke-interface {v1, v12, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_18
    move v3, v10

    const/4 v7, 0x4

    move-object v10, v8

    goto/16 :goto_2

    :cond_19
    new-instance v1, Ljava/io/IOException;

    const-string v2, "profile"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
