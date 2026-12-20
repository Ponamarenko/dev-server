.class public final synthetic La/D0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lua/tehnika/monitor/MainActivity;

.field public final synthetic b:J

.field public final synthetic c:J

.field public final synthetic d:La/y;

.field public final synthetic e:La/W1;

.field public final synthetic f:Z

.field public final synthetic g:La/A1;

.field public final synthetic h:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lua/tehnika/monitor/MainActivity;JJLa/y;La/W1;ZLa/A1;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/D0;->a:Lua/tehnika/monitor/MainActivity;

    iput-wide p2, p0, La/D0;->b:J

    iput-wide p4, p0, La/D0;->c:J

    iput-object p6, p0, La/D0;->d:La/y;

    iput-object p7, p0, La/D0;->e:La/W1;

    iput-boolean p8, p0, La/D0;->f:Z

    iput-object p9, p0, La/D0;->g:La/A1;

    iput-object p10, p0, La/D0;->h:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 13

    iget-object v0, p0, La/D0;->e:La/W1;

    iget-object v1, p0, La/D0;->a:Lua/tehnika/monitor/MainActivity;

    iget-wide v2, v1, Lua/tehnika/monitor/MainActivity;->v:J

    iget-wide v7, p0, La/D0;->b:J

    cmp-long v2, v7, v2

    if-eqz v2, :cond_0

    goto/16 :goto_2

    :cond_0
    const/4 v2, 0x0

    iput-object v2, v1, Lua/tehnika/monitor/MainActivity;->u:La/A1;

    const/4 v3, 0x0

    iget-object v4, v1, Lua/tehnika/monitor/MainActivity;->s:La/z1;

    iput-boolean v3, v4, La/z1;->d:Z

    iget-wide v5, p0, La/D0;->c:J

    iget-object v9, p0, La/D0;->d:La/y;

    invoke-virtual {v1, v5, v6, v9}, Lua/tehnika/monitor/MainActivity;->O(JLa/y;)Z

    move-result v3

    const/16 v4, 0x27

    iget-object v10, v1, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    if-nez v3, :cond_1

    invoke-virtual {v10, v4}, La/k0;->c(I)V

    return-void

    :cond_1
    :try_start_0
    invoke-static {v1}, La/W1;->d(Landroid/content/Context;)La/W1;

    move-result-object v3

    invoke-virtual {v0, v3}, La/W1;->e(La/W1;)Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {v10, v4}, La/k0;->c(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-object v11, v10

    goto :goto_1

    :cond_2
    iget-object v3, p0, La/D0;->g:La/A1;

    iget-boolean v4, p0, La/D0;->f:Z

    if-eqz v4, :cond_3

    const/16 v11, 0x28

    goto :goto_0

    :cond_3
    iget v11, v3, La/A1;->e:I

    :goto_0
    invoke-virtual {v10, v11}, La/k0;->c(I)V

    move-object v11, v10

    iget-object v10, p0, La/D0;->h:Ljava/lang/String;

    if-nez v10, :cond_4

    if-nez v4, :cond_5

    iget v0, v3, La/A1;->e:I

    const/16 v2, 0x2a

    if-ne v0, v2, :cond_5

    iget-object v0, v1, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    invoke-virtual {v0, v9}, La/m1;->i(La/y;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/16 v0, 0x35

    invoke-virtual {v11, v0}, La/k0;->c(I)V

    return-void

    :cond_4
    new-instance v4, La/y1;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    invoke-direct/range {v4 .. v12}, La/y1;-><init>(JJLa/y;Ljava/lang/String;J)V

    iput-object v4, v1, Lua/tehnika/monitor/MainActivity;->w:La/y1;

    new-instance v3, La/V1;

    const/4 v4, 0x1

    invoke-direct {v3, v0, v10, v4}, La/V1;-><init>(La/W1;Ljava/lang/String;Z)V

    iput-object v3, v1, Lua/tehnika/monitor/MainActivity;->x:La/V1;

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-static {v9}, Lua/tehnika/monitor/MainActivity;->s(La/y;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "previous"

    invoke-static {v0, v4, v3}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v3, v1, Lua/tehnika/monitor/MainActivity;->w:La/y1;

    iget-object v3, v3, La/y1;->d:La/y;

    invoke-static {v3}, Lua/tehnika/monitor/MainActivity;->s(La/y;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "candidate"

    invoke-static {v0, v4, v3}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v3, v1, Lua/tehnika/monitor/MainActivity;->w:La/y1;

    iget-object v3, v3, La/y1;->b:Ljava/lang/String;

    const-string v4, "offer"

    invoke-static {v0, v4, v3}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v3, "onLoggerRecovered"

    invoke-virtual {v1, v3, v0, v2}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;Ljava/lang/Object;La/t0;)V

    return-void

    :goto_1
    const/16 v0, 0x26

    invoke-virtual {v11, v0}, La/k0;->c(I)V

    :cond_5
    :goto_2
    return-void
.end method
