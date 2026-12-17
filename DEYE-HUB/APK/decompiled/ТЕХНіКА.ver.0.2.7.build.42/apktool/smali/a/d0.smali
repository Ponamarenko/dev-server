.class public final synthetic La/d0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lua/tehnika/monitor/MainActivity;

.field public final synthetic b:J

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Z

.field public final synthetic e:J

.field public final synthetic f:La/a;

.field public final synthetic g:La/i1;


# direct methods
.method public synthetic constructor <init>(Lua/tehnika/monitor/MainActivity;JLjava/lang/String;ZJLa/a;La/i1;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/d0;->a:Lua/tehnika/monitor/MainActivity;

    iput-wide p2, p0, La/d0;->b:J

    iput-object p4, p0, La/d0;->c:Ljava/lang/String;

    iput-boolean p5, p0, La/d0;->d:Z

    iput-wide p6, p0, La/d0;->e:J

    iput-object p8, p0, La/d0;->f:La/a;

    iput-object p9, p0, La/d0;->g:La/i1;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 12

    iget-object v0, p0, La/d0;->g:La/i1;

    iget-object v1, p0, La/d0;->a:Lua/tehnika/monitor/MainActivity;

    iget-wide v2, v1, Lua/tehnika/monitor/MainActivity;->t:J

    iget-wide v4, p0, La/d0;->b:J

    cmp-long v2, v4, v2

    if-eqz v2, :cond_0

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    iput-object v2, v1, Lua/tehnika/monitor/MainActivity;->s:La/Z0;

    const/4 v2, 0x0

    iget-object v3, v1, Lua/tehnika/monitor/MainActivity;->q:La/Y0;

    iput-boolean v2, v3, La/Y0;->d:Z

    iget-object v5, p0, La/d0;->c:Ljava/lang/String;

    iget-object v2, v1, Lua/tehnika/monitor/MainActivity;->K:La/I;

    if-nez v5, :cond_2

    iget-boolean v0, p0, La/d0;->d:Z

    if-eqz v0, :cond_1

    const/16 v0, 0x26

    goto :goto_0

    :cond_1
    const/16 v0, 0x27

    :goto_0
    invoke-virtual {v2, v0}, La/I;->f(I)V

    return-void

    :cond_2
    iget-wide v3, p0, La/d0;->e:J

    iget-object v11, p0, La/d0;->f:La/a;

    invoke-virtual {v1, v3, v4, v11}, Lua/tehnika/monitor/MainActivity;->I(JLa/a;)Z

    move-result v3

    const/16 v4, 0x25

    if-nez v3, :cond_3

    invoke-virtual {v2, v4}, La/I;->f(I)V

    return-void

    :cond_3
    :try_start_0
    invoke-static {v1}, La/i1;->c(Landroid/content/Context;)La/i1;

    move-result-object v3

    invoke-virtual {v0, v3}, La/i1;->d(La/i1;)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {v2, v4}, La/I;->f(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :cond_4
    const/16 v0, 0x28

    invoke-virtual {v2, v0}, La/I;->f(I)V

    new-instance v4, La/a;

    invoke-virtual {v11}, La/a;->d()Ljava/lang/String;

    move-result-object v6

    iget v8, v11, La/a;->f:I

    iget-object v9, v11, La/a;->b:Ljava/lang/String;

    iget v7, v11, La/a;->e:I

    const/4 v10, 0x0

    invoke-direct/range {v4 .. v10}, La/a;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Z)V

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-static {v11}, Lua/tehnika/monitor/MainActivity;->n(La/a;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "previous"

    invoke-static {v0, v3, v2}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v4}, Lua/tehnika/monitor/MainActivity;->n(La/a;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "candidate"

    invoke-static {v0, v3, v2}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "onLoggerRecovered"

    invoke-virtual {v1, v2, v0}, Lua/tehnika/monitor/MainActivity;->s(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :catch_0
    const/16 v0, 0x24

    invoke-virtual {v2, v0}, La/I;->f(I)V

    :goto_1
    return-void
.end method
