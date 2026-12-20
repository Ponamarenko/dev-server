.class public final La/E;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements La/d0;


# instance fields
.field public final a:J

.field public final b:Ljava/lang/Object;

.field public final c:Ljava/io/Serializable;

.field public final d:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/util/Set;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, La/E;->a:J

    .line 3
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, La/E;->c:Ljava/io/Serializable;

    .line 4
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, La/E;->d:Ljava/lang/Object;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 5
    :cond_0
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0, p1}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    move-object p1, v0

    :goto_0
    iput-object p1, p0, La/E;->b:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lua/tehnika/monitor/MainActivity;JLjava/lang/String;La/W1;)V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/E;->b:Ljava/lang/Object;

    iput-wide p2, p0, La/E;->a:J

    iput-object p4, p0, La/E;->c:Ljava/io/Serializable;

    iput-object p5, p0, La/E;->d:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(La/v1;)V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    iget v1, p1, La/v1;->b:I

    if-lt v0, v1, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, La/E;->c:Ljava/io/Serializable;

    check-cast v1, Ljava/util/HashSet;

    iget v2, p1, La/v1;->a:I

    add-int/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public l(Ljava/lang/String;)Ljava/net/Socket;
    .locals 4

    iget-object v0, p0, La/E;->b:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->r:La/G1;

    iget-wide v1, p0, La/E;->a:J

    iget-object v3, p0, La/E;->c:Ljava/io/Serializable;

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, La/G1;->d(JLjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, La/E;->d:Ljava/lang/Object;

    check-cast v0, La/W1;

    invoke-virtual {v0, p1}, La/W1;->f(Ljava/lang/String;)Ljava/net/Socket;

    move-result-object p1

    return-object p1

    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Cancelled"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public m()Ljava/net/DatagramSocket;
    .locals 4

    iget-object v0, p0, La/E;->b:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->r:La/G1;

    iget-wide v1, p0, La/E;->a:J

    iget-object v3, p0, La/E;->c:Ljava/io/Serializable;

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, La/G1;->d(JLjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, La/E;->d:Ljava/lang/Object;

    check-cast v0, La/W1;

    invoke-virtual {v0}, La/W1;->g()Ljava/net/DatagramSocket;

    move-result-object v0

    return-object v0

    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Cancelled"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
