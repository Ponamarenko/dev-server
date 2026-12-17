.class public final synthetic La/Y;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lua/tehnika/monitor/MainActivity;

.field public final synthetic c:J

.field public final synthetic d:J

.field public final synthetic e:La/a;

.field public final synthetic f:La/W0;

.field public final synthetic g:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lua/tehnika/monitor/MainActivity;JLjava/lang/String;JLa/a;La/W0;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    iput v0, p0, La/Y;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/Y;->b:Lua/tehnika/monitor/MainActivity;

    iput-wide p2, p0, La/Y;->c:J

    iput-object p4, p0, La/Y;->g:Ljava/lang/Object;

    iput-wide p5, p0, La/Y;->d:J

    iput-object p7, p0, La/Y;->e:La/a;

    iput-object p8, p0, La/Y;->f:La/W0;

    return-void
.end method

.method public synthetic constructor <init>(Lua/tehnika/monitor/MainActivity;La/S0;La/a;La/W0;JJ)V
    .locals 1

    .line 2
    const/4 v0, 0x0

    iput v0, p0, La/Y;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/Y;->b:Lua/tehnika/monitor/MainActivity;

    iput-object p2, p0, La/Y;->g:Ljava/lang/Object;

    iput-object p3, p0, La/Y;->e:La/a;

    iput-object p4, p0, La/Y;->f:La/W0;

    iput-wide p5, p0, La/Y;->c:J

    iput-wide p7, p0, La/Y;->d:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 12

    iget-object v0, p0, La/Y;->g:Ljava/lang/Object;

    const/4 v1, 0x0

    iget v2, p0, La/Y;->a:I

    packed-switch v2, :pswitch_data_0

    iget-object v2, p0, La/Y;->f:La/W0;

    iget-object v3, p0, La/Y;->b:Lua/tehnika/monitor/MainActivity;

    iget-wide v4, v3, Lua/tehnika/monitor/MainActivity;->t:J

    iget-wide v6, p0, La/Y;->c:J

    cmp-long v4, v6, v4

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_0
    iput-object v1, v3, Lua/tehnika/monitor/MainActivity;->s:La/S0;

    const/4 v1, 0x0

    iget-object v4, v3, Lua/tehnika/monitor/MainActivity;->q:La/R0;

    iput-boolean v1, v4, La/R0;->d:Z

    move-object v6, v0

    check-cast v6, Ljava/lang/String;

    if-eqz v6, :cond_3

    iget-wide v0, p0, La/Y;->d:J

    iget-object v4, p0, La/Y;->e:La/a;

    invoke-virtual {v3, v0, v1, v4}, Lua/tehnika/monitor/MainActivity;->C(JLa/a;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    :try_start_0
    invoke-static {v3}, La/W0;->c(Landroid/content/Context;)La/W0;

    move-result-object v0

    invoke-virtual {v2, v0}, La/W0;->d(La/W0;)Z

    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    new-instance v5, La/a;

    invoke-virtual {v4}, La/a;->d()Ljava/lang/String;

    move-result-object v7

    iget v8, v4, La/a;->e:I

    const/4 v11, 0x0

    iget v9, v4, La/a;->f:I

    iget-object v10, v4, La/a;->b:Ljava/lang/String;

    invoke-direct/range {v5 .. v11}, La/a;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Z)V

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-static {v4}, Lua/tehnika/monitor/MainActivity;->j(La/a;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "previous"

    invoke-static {v0, v2, v1}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v5}, Lua/tehnika/monitor/MainActivity;->j(La/a;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "candidate"

    invoke-static {v0, v2, v1}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "onLoggerRecovered"

    invoke-virtual {v3, v1, v0}, Lua/tehnika/monitor/MainActivity;->o(Ljava/lang/String;Ljava/lang/Object;)V

    :catch_0
    :cond_3
    :goto_0
    return-void

    :pswitch_0
    move-object v2, v0

    check-cast v2, La/S0;

    iget-object v10, p0, La/Y;->e:La/a;

    iget-object v11, p0, La/Y;->f:La/W0;

    sget v0, Lua/tehnika/monitor/MainActivity;->Q:I

    iget-object v4, p0, La/Y;->b:Lua/tehnika/monitor/MainActivity;

    :try_start_1
    iget-object v0, v11, La/W0;->c:La/C;

    invoke-virtual {v2, v10, v0}, La/S0;->a(La/a;La/C;)Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catch_1
    invoke-virtual {v2}, La/S0;->close()V

    move-object v7, v1

    goto :goto_1

    :catchall_0
    move-exception v0

    invoke-virtual {v2}, La/S0;->close()V

    throw v0

    :goto_1
    iget-object v0, v4, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v3, La/Y;

    iget-wide v5, p0, La/Y;->c:J

    iget-wide v8, p0, La/Y;->d:J

    invoke-direct/range {v3 .. v11}, La/Y;-><init>(Lua/tehnika/monitor/MainActivity;JLjava/lang/String;JLa/a;La/W0;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
