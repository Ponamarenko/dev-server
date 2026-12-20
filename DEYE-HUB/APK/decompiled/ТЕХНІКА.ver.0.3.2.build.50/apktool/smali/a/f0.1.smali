.class public final La/f0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public final d:I

.field public final e:I

.field public final f:Z

.field public final g:J

.field public final h:J

.field public final i:J


# direct methods
.method public constructor <init>(Ljava/net/InetAddress;I)V
    .locals 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, La/f0;->a:Ljava/lang/String;

    iput p2, p0, La/f0;->e:I

    const/16 v0, 0x16

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, La/f0;->d:I

    if-eq v0, p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    iput-boolean p2, p0, La/f0;->f:Z

    invoke-virtual {p1}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object p1

    invoke-static {p1}, La/f0;->h([B)J

    move-result-wide p1

    iput-wide p1, p0, La/f0;->i:J

    rsub-int/lit8 v1, v0, 0x20

    const-wide v2, 0xffffffffL

    shl-long v4, v2, v1

    and-long/2addr v4, v2

    and-long/2addr p1, v4

    iput-wide p1, p0, La/f0;->g:J

    not-long v4, v4

    and-long v1, v4, v2

    or-long/2addr v1, p1

    iput-wide v1, p0, La/f0;->h:J

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {p1, p2}, La/f0;->b(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v3, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, "/"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, La/f0;->b:Ljava/lang/String;

    invoke-static {v1, v2}, La/f0;->b(J)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, La/f0;->c:Ljava/lang/String;

    return-void
.end method

.method public static b(J)Ljava/lang/String;
    .locals 7

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x18

    ushr-long v1, p0, v1

    const-wide/16 v3, 0xff

    and-long/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x10

    ushr-long v5, p0, v2

    and-long/2addr v5, v3

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x8

    ushr-long v5, p0, v2

    and-long/2addr v5, v3

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    and-long/2addr p0, v3

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static c(Ljava/net/InetAddress;I)La/f0;
    .locals 1

    instance-of v0, p0, Ljava/net/Inet4Address;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/net/InetAddress;->isSiteLocalAddress()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    if-lt p1, v0, :cond_0

    const/16 v0, 0x1e

    if-gt p1, v0, :cond_0

    new-instance v0, La/f0;

    invoke-direct {v0, p0, p1}, La/f0;-><init>(Ljava/net/InetAddress;I)V

    return-object v0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "\u041f\u043e\u0442\u0440\u0456\u0431\u043d\u0430 \u043f\u0440\u0438\u0432\u0430\u0442\u043d\u0430 IPv4-\u043f\u0456\u0434\u043c\u0435\u0440\u0435\u0436\u0430 Wi-Fi"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static d(IIII)La/f0;
    .locals 12

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p0, :cond_5

    if-eqz p2, :cond_5

    if-lt p3, v0, :cond_5

    const/16 v2, 0x1e

    if-le p3, v2, :cond_0

    goto/16 :goto_2

    :cond_0
    const-wide/16 v2, 0x0

    const-wide v4, 0xffffffffL

    if-eqz p1, :cond_3

    int-to-byte v6, p1

    ushr-int/lit8 v7, p1, 0x8

    int-to-byte v7, v7

    ushr-int/lit8 v8, p1, 0x10

    int-to-byte v8, v8

    ushr-int/lit8 p1, p1, 0x18

    int-to-byte p1, p1

    const/4 v9, 0x4

    new-array v9, v9, [B

    const/4 v10, 0x0

    aput-byte v6, v9, v10

    aput-byte v7, v9, v0

    const/4 v0, 0x2

    aput-byte v8, v9, v0

    const/4 v0, 0x3

    aput-byte p1, v9, v0

    invoke-static {v9}, La/f0;->h([B)J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->bitCount(J)I

    move-result p1

    if-nez p1, :cond_1

    move-wide v8, v2

    goto :goto_0

    :cond_1
    rsub-int/lit8 v0, p1, 0x20

    shl-long v8, v4, v0

    and-long/2addr v8, v4

    :goto_0
    cmp-long v0, v6, v8

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    const/4 p1, -0x1

    :goto_1
    if-eq p1, p3, :cond_3

    return-object v1

    :cond_3
    invoke-static {p0}, La/f0;->f(I)Ljava/net/InetAddress;

    move-result-object p1

    invoke-virtual {p1}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object p1

    invoke-static {p1}, La/f0;->h([B)J

    move-result-wide v6

    invoke-static {p2}, La/f0;->f(I)Ljava/net/InetAddress;

    move-result-object p1

    invoke-virtual {p1}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object p1

    invoke-static {p1}, La/f0;->h([B)J

    move-result-wide p1

    rsub-int/lit8 v0, p3, 0x20

    shl-long v8, v4, v0

    and-long/2addr v8, v4

    cmp-long v0, p1, v6

    if-eqz v0, :cond_5

    and-long v10, p1, v8

    and-long/2addr v6, v8

    cmp-long v0, v10, v6

    if-nez v0, :cond_5

    not-long v6, v8

    and-long/2addr p1, v6

    cmp-long v0, p1, v2

    if-eqz v0, :cond_5

    and-long v2, v6, v4

    cmp-long p1, p1, v2

    if-nez p1, :cond_4

    goto :goto_2

    :cond_4
    :try_start_0
    invoke-static {p0}, La/f0;->f(I)Ljava/net/InetAddress;

    move-result-object p0

    invoke-static {p0, p3}, La/f0;->c(Ljava/net/InetAddress;I)La/f0;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    :cond_5
    :goto_2
    return-object v1
.end method

.method public static f(I)Ljava/net/InetAddress;
    .locals 5

    int-to-byte v0, p0

    ushr-int/lit8 v1, p0, 0x8

    int-to-byte v1, v1

    ushr-int/lit8 v2, p0, 0x10

    int-to-byte v2, v2

    ushr-int/lit8 p0, p0, 0x18

    int-to-byte p0, p0

    const/4 v3, 0x4

    new-array v3, v3, [B

    const/4 v4, 0x0

    aput-byte v0, v3, v4

    const/4 v0, 0x1

    aput-byte v1, v3, v0

    const/4 v0, 0x2

    aput-byte v2, v3, v0

    const/4 v0, 0x3

    aput-byte p0, v3, v0

    invoke-static {v3}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object p0

    return-object p0
.end method

.method public static g(Ljava/lang/String;)J
    .locals 6

    const-string v0, "\\."

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    :goto_0
    if-lt v3, v0, :cond_0

    return-wide v1

    :cond_0
    aget-object v4, p0, v3

    const/16 v5, 0x8

    shl-long/2addr v1, v5

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    int-to-long v4, v4

    or-long/2addr v1, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method public static h([B)J
    .locals 8

    array-length v0, p0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    :goto_0
    if-lt v3, v0, :cond_0

    return-wide v1

    :cond_0
    aget-byte v4, p0, v3

    const/16 v5, 0x8

    shl-long/2addr v1, v5

    int-to-long v4, v4

    const-wide/16 v6, 0xff

    and-long/2addr v4, v6

    or-long/2addr v1, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Z
    .locals 4

    invoke-static {p1}, La/f0;->g(Ljava/lang/String;)J

    move-result-wide v0

    iget-wide v2, p0, La/f0;->g:J

    cmp-long p1, v0, v2

    if-lez p1, :cond_0

    iget-wide v2, p0, La/f0;->h:J

    cmp-long p1, v0, v2

    if-gez p1, :cond_0

    iget-wide v2, p0, La/f0;->i:J

    cmp-long p1, v0, v2

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final e()Ljava/util/ArrayList;
    .locals 7

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-wide v1, p0, La/f0;->g:J

    const-wide/16 v3, 0x1

    :cond_0
    :goto_0
    add-long/2addr v1, v3

    iget-wide v5, p0, La/f0;->h:J

    cmp-long v5, v1, v5

    if-ltz v5, :cond_1

    return-object v0

    :cond_1
    iget-wide v5, p0, La/f0;->i:J

    cmp-long v5, v1, v5

    if-eqz v5, :cond_0

    invoke-static {v1, v2}, La/f0;->b(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method
