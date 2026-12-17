.class public final synthetic La/f0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:La/h0;

.field public final synthetic b:J

.field public final synthetic c:La/a;

.field public final synthetic d:La/T0;

.field public final synthetic e:La/R0;

.field public final synthetic f:Ljava/util/LinkedHashMap;

.field public final synthetic g:J

.field public final synthetic h:J

.field public final synthetic i:Z


# direct methods
.method public synthetic constructor <init>(La/h0;JLa/a;La/T0;La/R0;Ljava/util/LinkedHashMap;JJZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/f0;->a:La/h0;

    iput-wide p2, p0, La/f0;->b:J

    iput-object p4, p0, La/f0;->c:La/a;

    iput-object p5, p0, La/f0;->d:La/T0;

    iput-object p6, p0, La/f0;->e:La/R0;

    iput-object p7, p0, La/f0;->f:Ljava/util/LinkedHashMap;

    iput-wide p8, p0, La/f0;->g:J

    iput-wide p10, p0, La/f0;->h:J

    iput-boolean p12, p0, La/f0;->i:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 16

    move-object/from16 v1, p0

    iget-object v0, v1, La/f0;->a:La/h0;

    iget-wide v2, v1, La/f0;->b:J

    iget-object v4, v1, La/f0;->c:La/a;

    iget-object v5, v1, La/f0;->d:La/T0;

    iget-object v6, v1, La/f0;->e:La/R0;

    iget-object v7, v1, La/f0;->f:Ljava/util/LinkedHashMap;

    iget-wide v8, v1, La/f0;->g:J

    iget-wide v10, v1, La/f0;->h:J

    iget-boolean v12, v1, La/f0;->i:Z

    iget-object v13, v0, La/h0;->a:Ljava/lang/Object;

    check-cast v13, Lua/tehnika/monitor/MainActivity;

    iget-object v13, v13, Lua/tehnika/monitor/MainActivity;->e:La/O0;

    invoke-virtual {v13, v2, v3, v4}, La/O0;->b(JLa/a;)Z

    move-result v13

    if-eqz v13, :cond_3

    iget-object v13, v0, La/h0;->a:Ljava/lang/Object;

    check-cast v13, Lua/tehnika/monitor/MainActivity;

    iget-boolean v14, v13, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v14, :cond_3

    iget-boolean v14, v13, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v14, :cond_3

    iget-object v13, v13, Lua/tehnika/monitor/MainActivity;->O:La/a;

    if-eq v13, v4, :cond_0

    goto/16 :goto_2

    :cond_0
    iget-object v13, v0, La/h0;->a:Ljava/lang/Object;

    check-cast v13, Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v13}, Lua/tehnika/monitor/MainActivity;->o()Z

    move-result v13

    const/4 v14, 0x1

    if-nez v13, :cond_1

    iget-object v0, v0, La/h0;->a:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    const/16 v2, 0x14

    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->K:La/I;

    invoke-virtual {v3, v2}, La/I;->f(I)V

    iget-object v2, v0, Lua/tehnika/monitor/MainActivity;->o:La/b;

    invoke-virtual {v2, v4}, La/b;->a(La/a;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "error"

    const-string v5, "\u041c\u0435\u0440\u0435\u0436\u0430 \u0437\u043c\u0456\u043d\u0438\u043b\u0430\u0441\u044f. \u041f\u043e\u0432\u0442\u043e\u0440\u0438 \u043f\u043e\u0448\u0443\u043a"

    invoke-virtual {v0, v3, v5, v4, v2}, Lua/tehnika/monitor/MainActivity;->Q(Ljava/lang/String;Ljava/lang/String;La/a;Ljava/lang/String;)V

    invoke-virtual {v0, v14}, Lua/tehnika/monitor/MainActivity;->k(Z)V

    return-void

    :cond_1
    iget-object v13, v0, La/h0;->a:Ljava/lang/Object;

    check-cast v13, Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v13}, Lua/tehnika/monitor/MainActivity;->j()V

    iget-object v13, v0, La/h0;->a:Ljava/lang/Object;

    check-cast v13, Lua/tehnika/monitor/MainActivity;

    iget-object v15, v13, Lua/tehnika/monitor/MainActivity;->q:La/Y0;

    const/4 v14, 0x0

    iput v14, v15, La/Y0;->b:I

    iget-object v13, v13, Lua/tehnika/monitor/MainActivity;->o:La/b;

    monitor-enter v13

    :try_start_0
    iget-object v14, v13, La/b;->b:La/a;

    if-ne v4, v14, :cond_2

    iget-object v14, v13, La/b;->a:Ljava/lang/String;

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_2

    iget-boolean v14, v13, La/b;->d:Z

    if-nez v14, :cond_2

    const/4 v14, 0x1

    iput-boolean v14, v13, La/b;->c:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_2
    :goto_0
    monitor-exit v13

    invoke-static/range {v4 .. v9}, Lua/tehnika/monitor/MainActivity;->c(La/a;La/T0;La/R0;Ljava/util/LinkedHashMap;J)Lorg/json/JSONObject;

    move-result-object v5

    const-string v6, "generation"

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v5, v6, v2}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "sequence"

    iget-object v3, v0, La/h0;->a:Ljava/lang/Object;

    check-cast v3, Lua/tehnika/monitor/MainActivity;

    iget-wide v6, v3, Lua/tehnika/monitor/MainActivity;->n:J

    const-wide/16 v8, 0x1

    add-long/2addr v6, v8

    iput-wide v6, v3, Lua/tehnika/monitor/MainActivity;->n:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v5, v2, v3}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "elapsedMs"

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v5, v2, v3}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "ageMs"

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    sub-long/2addr v6, v10

    const-wide/16 v8, 0x0

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v5, v2, v3}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "viaVpn"

    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v5, v2, v3}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "attempt"

    iget-object v3, v0, La/h0;->a:Ljava/lang/Object;

    check-cast v3, Lua/tehnika/monitor/MainActivity;

    iget-object v3, v3, Lua/tehnika/monitor/MainActivity;->o:La/b;

    invoke-virtual {v3, v4}, La/b;->a(La/a;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v2, v3}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v0, v0, La/h0;->a:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    const-string v2, "onTelemetry"

    invoke-virtual {v0, v2, v5}, Lua/tehnika/monitor/MainActivity;->s(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :goto_1
    :try_start_1
    monitor-exit v13
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :cond_3
    :goto_2
    return-void
.end method
