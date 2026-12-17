.class public final La/B0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:[La/a;

.field public final c:[La/L0;

.field public final d:La/G0;

.field public final e:Z

.field public final synthetic f:Lua/tehnika/monitor/MainActivity;


# direct methods
.method public constructor <init>(Lua/tehnika/monitor/MainActivity;Ljava/lang/String;La/a;La/a;Z)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/B0;->f:Lua/tehnika/monitor/MainActivity;

    const/4 p1, 0x2

    new-array v0, p1, [La/L0;

    iput-object v0, p0, La/B0;->c:[La/L0;

    new-instance v0, La/G0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x8

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v1

    iput-wide v1, v0, La/G0;->d:J

    iput-object v0, p0, La/B0;->d:La/G0;

    iput-boolean p5, p0, La/B0;->e:Z

    iput-object p2, p0, La/B0;->a:Ljava/lang/String;

    filled-new-array {p3, p4}, [La/a;

    move-result-object p2

    iput-object p2, p0, La/B0;->b:[La/a;

    const/4 p2, 0x0

    :goto_0
    if-lt p2, p1, :cond_0

    return-void

    :cond_0
    iget-object p3, p0, La/B0;->b:[La/a;

    aget-object p3, p3, p2

    iget-object p4, p0, La/B0;->c:[La/L0;

    new-instance p5, La/L0;

    new-instance v0, La/H;

    invoke-direct {v0, p0, p2}, La/H;-><init>(Ljava/lang/Object;I)V

    new-instance v1, La/v0;

    invoke-direct {v1, p0, p3}, La/v0;-><init>(La/B0;La/a;)V

    invoke-direct {p5, v0, v1}, La/L0;-><init>(La/I0;La/F0;)V

    aput-object p5, p4, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_0
.end method


# virtual methods
.method public final a(IJ)Z
    .locals 2

    iget-object v0, p0, La/B0;->f:Lua/tehnika/monitor/MainActivity;

    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->f:La/B0;

    if-ne v1, p0, :cond_0

    iget-boolean v1, v0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v1, :cond_0

    iget-boolean v0, v0, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, La/B0;->c:[La/L0;

    aget-object v0, v0, p1

    iget-object v1, p0, La/B0;->b:[La/a;

    aget-object p1, v1, p1

    invoke-virtual {v0, p2, p3, p1}, La/L0;->b(JLa/a;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final b()V
    .locals 10

    iget-object v0, p0, La/B0;->c:[La/L0;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-lt v3, v1, :cond_1

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iget-object v3, p0, La/B0;->d:La/G0;

    iget-boolean v4, v3, La/G0;->c:Z

    if-eqz v4, :cond_0

    iget-wide v4, v3, La/G0;->b:J

    iget-wide v6, v3, La/G0;->d:J

    const-wide/16 v8, 0x0

    sub-long/2addr v0, v4

    invoke-static {v8, v9, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    div-long/2addr v0, v6

    const-wide/16 v4, 0x1

    add-long/2addr v0, v4

    iput-wide v0, v3, La/G0;->a:J

    iput-boolean v2, v3, La/G0;->c:Z

    :cond_0
    return-void

    :cond_1
    aget-object v4, v0, v3

    invoke-virtual {v4}, La/L0;->j()V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method public final c(Lorg/json/JSONObject;IJ)V
    .locals 2

    const-string v0, "groupId"

    iget-object v1, p0, La/B0;->a:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lua/tehnika/monitor/MainActivity;->G(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v0, "member"

    invoke-static {p1, v0, p2}, Lua/tehnika/monitor/MainActivity;->G(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string p3, "cycle"

    invoke-static {p1, p3, p2}, Lua/tehnika/monitor/MainActivity;->G(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method
