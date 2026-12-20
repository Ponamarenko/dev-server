.class public final La/m0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:La/d0;

.field public final b:Ljava/util/ArrayList;

.field public final c:I

.field public final d:Ljava/util/Set;

.field public volatile e:Ljava/util/function/Consumer;

.field public final f:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method public constructor <init>(Ljava/util/List;La/d0;)V
    .locals 4

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    invoke-static {p1}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, La/m0;->d:Ljava/util/Set;

    new-instance p1, La/Z;

    invoke-direct {p1}, La/Z;-><init>()V

    iput-object p1, p0, La/m0;->e:Ljava/util/function/Consumer;

    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object p1, p0, La/m0;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, La/m0;->b:Ljava/util/ArrayList;

    const/16 p1, 0x1c2

    iput p1, p0, La/m0;->c:I

    iput-object p2, p0, La/m0;->a:La/d0;

    return-void

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/net/InetAddress;

    instance-of v2, v1, Ljava/net/Inet4Address;

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Ljava/net/InetAddress;->isSiteLocalAddress()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v2, Ljava/net/InetSocketAddress;

    const/16 v3, 0x35

    invoke-direct {v2, v1, v3}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x3

    if-ge v1, v3, :cond_0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public static a([BLjava/lang/String;I)Ljava/lang/String;
    .locals 11

    const-string v0, ""

    const/4 v1, 0x2

    :try_start_0
    invoke-static {p0, v1}, La/m0;->g([BI)I

    move-result v1

    array-length v2, p0

    const/16 v3, 0xc

    if-lt v2, v3, :cond_9

    const/4 v2, 0x0

    invoke-static {p0, v2}, La/m0;->g([BI)I

    move-result v4

    const v5, 0xffff

    and-int/2addr p2, v5

    if-ne v4, p2, :cond_9

    const p2, 0x8000

    and-int/2addr p2, v1

    if-eqz p2, :cond_9

    and-int/lit16 p2, v1, 0x7a0f

    if-nez p2, :cond_9

    const/4 p2, 0x4

    invoke-static {p0, p2}, La/m0;->g([BI)I

    move-result v1

    const/4 v4, 0x1

    if-eq v1, v4, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-static {p1}, La/m0;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v3}, La/m0;->c([BI)La/l0;

    move-result-object v1

    iget v5, v1, La/l0;->a:I

    iget-object v1, v1, La/l0;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-static {p0, v5}, La/m0;->g([BI)I

    move-result v1

    if-ne v1, v3, :cond_9

    add-int/lit8 v1, v5, 0x2

    invoke-static {p0, v1}, La/m0;->g([BI)I

    move-result v1

    if-eq v1, v4, :cond_1

    goto :goto_3

    :cond_1
    add-int/2addr v5, p2

    const/4 p2, 0x6

    invoke-static {p0, p2}, La/m0;->g([BI)I

    move-result p2

    const/16 v1, 0x80

    if-le p2, v1, :cond_2

    return-object v0

    :cond_2
    move-object v1, v0

    :goto_0
    if-lt v2, p2, :cond_3

    return-object v1

    :cond_3
    invoke-static {p0, v5}, La/m0;->c([BI)La/l0;

    move-result-object v5

    iget v6, v5, La/l0;->a:I

    invoke-static {p0, v6}, La/m0;->g([BI)I

    move-result v7

    add-int/lit8 v8, v6, 0x2

    invoke-static {p0, v8}, La/m0;->g([BI)I

    move-result v8

    add-int/lit8 v9, v6, 0x8

    invoke-static {p0, v9}, La/m0;->g([BI)I

    move-result v9

    add-int/lit8 v6, v6, 0xa

    add-int/2addr v9, v6

    array-length v10, p0

    if-le v9, v10, :cond_4

    return-object v0

    :cond_4
    if-ne v7, v3, :cond_8

    if-ne v8, v4, :cond_8

    iget-object v5, v5, La/l0;->b:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v5, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-static {p0, v6}, La/m0;->c([BI)La/l0;

    move-result-object v5
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v6, v5, La/l0;->b:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    :try_start_1
    iget v5, v5, La/l0;->a:I

    if-ne v5, v9, :cond_7

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_5

    goto :goto_1

    :cond_5
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_6

    invoke-virtual {v1, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0

    if-nez v1, :cond_6

    return-object v0

    :cond_6
    move-object v1, v6

    goto :goto_2

    :cond_7
    :goto_1
    return-object v0

    :cond_8
    :goto_2
    add-int/lit8 v2, v2, 0x1

    move v5, v9

    goto :goto_0

    :catch_0
    :cond_9
    :goto_3
    return-object v0
.end method

.method public static c([BI)La/l0;
    .locals 10

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    array-length v1, p0

    new-array v1, v1, [Z

    const/4 v2, -0x1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const/16 v5, 0x80

    if-ge v4, v5, :cond_f

    if-ltz p1, :cond_e

    array-length v5, p0

    if-ge p1, v5, :cond_e

    aget-boolean v5, v1, p1

    if-nez v5, :cond_e

    const/4 v5, 0x1

    aput-boolean v5, v1, p1

    add-int/lit8 v5, p1, 0x1

    aget-byte v6, p0, p1

    and-int/lit16 v7, v6, 0xff

    if-nez v7, :cond_1

    new-instance p0, La/l0;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    if-gez v2, :cond_0

    move v2, v5

    :cond_0
    invoke-direct {p0, p1, v2}, La/l0;-><init>(Ljava/lang/Object;I)V

    return-object p0

    :cond_1
    and-int/lit16 v8, v6, 0xc0

    const/16 v9, 0xc0

    if-ne v8, v9, :cond_4

    array-length v7, p0

    if-ge v5, v7, :cond_3

    if-gez v2, :cond_2

    add-int/lit8 v2, p1, 0x2

    :cond_2
    and-int/lit8 p1, v6, 0x3f

    shl-int/lit8 p1, p1, 0x8

    aget-byte v5, p0, v5

    and-int/lit16 v5, v5, 0xff

    or-int/2addr p1, v5

    goto :goto_2

    :cond_3
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Truncated DNS pointer"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    const/16 p1, 0x3f

    if-gt v7, p1, :cond_d

    add-int p1, v5, v7

    array-length v6, p0

    if-gt p1, v6, :cond_d

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-lez p1, :cond_5

    const/16 p1, 0x2e

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_5
    move p1, v3

    :goto_1
    if-lt p1, v7, :cond_7

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    const/16 v6, 0xfd

    if-gt p1, v6, :cond_6

    move p1, v5

    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_6
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Hostname too long"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_7
    add-int/lit8 v6, v5, 0x1

    aget-byte v5, p0, v5

    and-int/lit16 v5, v5, 0xff

    int-to-char v5, v5

    const/16 v8, 0x61

    if-lt v5, v8, :cond_8

    const/16 v8, 0x7a

    if-le v5, v8, :cond_c

    :cond_8
    const/16 v8, 0x41

    if-lt v5, v8, :cond_9

    const/16 v8, 0x5a

    if-le v5, v8, :cond_c

    :cond_9
    const/16 v8, 0x30

    if-lt v5, v8, :cond_a

    const/16 v8, 0x39

    if-le v5, v8, :cond_c

    :cond_a
    const/16 v8, 0x2d

    if-eq v5, v8, :cond_c

    const/16 v8, 0x5f

    if-ne v5, v8, :cond_b

    goto :goto_3

    :cond_b
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid hostname"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_c
    :goto_3
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 p1, p1, 0x1

    move v5, v6

    goto :goto_1

    :cond_d
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid DNS label"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_e
    new-instance p0, Ljava/io/IOException;

    const-string p1, "DNS name loop"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_f
    new-instance p0, Ljava/io/IOException;

    const-string p1, "DNS name too deep"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static d(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    const-string v0, "\\."

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x4

    const-string v2, "IPv4 required"

    if-ne v0, v1, :cond_2

    array-length v0, p0

    const/4 v1, 0x0

    move v3, v1

    :goto_0
    if-lt v3, v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v2, 0x3

    aget-object v2, p0, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x2

    aget-object v3, p0, v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x1

    aget-object v3, p0, v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object p0, p0, v1

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ".in-addr.arpa"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    aget-object v4, p0, v3

    const-string v5, "[0-9]{1,3}"

    invoke-virtual {v4, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    const/16 v5, 0xff

    if-gt v4, v5, :cond_1

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static e(Ljava/lang/String;I)[B
    .locals 7

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    new-instance v1, Ljava/io/DataOutputStream;

    invoke-direct {v1, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-virtual {v1, p1}, Ljava/io/DataOutputStream;->writeShort(I)V

    const/16 p1, 0x100

    invoke-virtual {v1, p1}, Ljava/io/DataOutputStream;->writeShort(I)V

    const/4 p1, 0x1

    invoke-virtual {v1, p1}, Ljava/io/DataOutputStream;->writeShort(I)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/io/DataOutputStream;->writeShort(I)V

    invoke-virtual {v1, v2}, Ljava/io/DataOutputStream;->writeShort(I)V

    invoke-virtual {v1, v2}, Ljava/io/DataOutputStream;->writeShort(I)V

    invoke-static {p0}, La/m0;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v3, "\\."

    invoke-virtual {p0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v3, p0

    move v4, v2

    :goto_0
    if-lt v4, v3, :cond_0

    invoke-virtual {v1, v2}, Ljava/io/DataOutputStream;->writeByte(I)V

    const/16 p0, 0xc

    invoke-virtual {v1, p0}, Ljava/io/DataOutputStream;->writeShort(I)V

    invoke-virtual {v1, p1}, Ljava/io/DataOutputStream;->writeShort(I)V

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    :cond_0
    aget-object v5, p0, v4

    sget-object v6, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v5, v6}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    array-length v6, v5

    invoke-virtual {v1, v6}, Ljava/io/DataOutputStream;->writeByte(I)V

    invoke-virtual {v1, v5}, Ljava/io/OutputStream;->write([B)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0
.end method

.method public static f(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const-string v1, "\\."

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    aget-object v2, p0, v1

    const/4 v6, 0x0

    const/4 v7, 0x3

    const/4 v3, 0x1

    const/4 v4, 0x0

    const-string v5, "AP_"

    invoke-virtual/range {v2 .. v7}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x3

    invoke-virtual {v2, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    :cond_1
    const-string p0, "[0-9]{8,10}"

    invoke-virtual {v2, p0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2

    return-object v0

    :cond_2
    :try_start_0
    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long p0, v1, v3

    if-lez p0, :cond_3

    const-wide v3, 0xffffffffL

    cmp-long p0, v1, v3

    if-gtz p0, :cond_3

    invoke-static {v1, v2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    :cond_3
    return-object v0
.end method

.method public static g([BI)I
    .locals 2

    if-ltz p1, :cond_0

    add-int/lit8 v0, p1, 0x2

    array-length v1, p0

    if-gt v0, v1, :cond_0

    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v0

    return p0

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Truncated DNS"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public final b()V
    .locals 2

    iget-object v0, p0, La/m0;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p0, La/m0;->d:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/net/DatagramSocket;

    invoke-virtual {v1}, Ljava/net/DatagramSocket;->close()V

    goto :goto_0
.end method
