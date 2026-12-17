.class public final La/b1;
.super Ljava/io/InputStream;
.source "SourceFile"


# instance fields
.field public final a:Ljava/net/Socket;

.field public final b:Ljava/io/InputStream;

.field public final c:J

.field public final d:I


# direct methods
.method public constructor <init>(Ljava/net/Socket;JI)V
    .locals 0

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    iput-object p1, p0, La/b1;->a:Ljava/net/Socket;

    invoke-virtual {p1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    iput-object p1, p0, La/b1;->b:Ljava/io/InputStream;

    iput-wide p2, p0, La/b1;->c:J

    iput p4, p0, La/b1;->d:I

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 6

    iget-wide v0, p0, La/b1;->c:J

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_1

    iget v2, p0, La/b1;->d:I

    if-gtz v2, :cond_0

    const/16 v2, 0x1388

    :cond_0
    int-to-long v2, v2

    const-wide/32 v4, 0xf423f

    add-long/2addr v0, v4

    const-wide/32 v4, 0xf4240

    div-long/2addr v0, v4

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    const-wide/16 v2, 0x1

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    iget-object v1, p0, La/b1;->a:Ljava/net/Socket;

    invoke-virtual {v1, v0}, Ljava/net/Socket;->setSoTimeout(I)V

    return-void

    :cond_1
    new-instance v0, Ljava/net/SocketTimeoutException;

    const-string v1, "Frame deadline exceeded"

    invoke-direct {v0, v1}, Ljava/net/SocketTimeoutException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final read()I
    .locals 1

    .line 1
    invoke-virtual {p0}, La/b1;->a()V

    iget-object v0, p0, La/b1;->b:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    return v0
.end method

.method public final read([BII)I
    .locals 1

    .line 2
    invoke-virtual {p0}, La/b1;->a()V

    iget-object v0, p0, La/b1;->b:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p1

    return p1
.end method
