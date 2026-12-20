.class public final synthetic La/H0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:La/F0;

.field public final synthetic b:J

.field public final synthetic c:La/y;

.field public final synthetic d:La/q1;

.field public final synthetic e:Ljava/util/LinkedHashMap;

.field public final synthetic f:La/s1;

.field public final synthetic g:J

.field public final synthetic h:J

.field public final synthetic i:Z


# direct methods
.method public synthetic constructor <init>(La/F0;JLa/y;La/q1;Ljava/util/LinkedHashMap;La/s1;JJZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/H0;->a:La/F0;

    iput-wide p2, p0, La/H0;->b:J

    iput-object p4, p0, La/H0;->c:La/y;

    iput-object p5, p0, La/H0;->d:La/q1;

    iput-object p6, p0, La/H0;->e:Ljava/util/LinkedHashMap;

    iput-object p7, p0, La/H0;->f:La/s1;

    iput-wide p8, p0, La/H0;->g:J

    iput-wide p10, p0, La/H0;->h:J

    iput-boolean p12, p0, La/H0;->i:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 15

    iget-object v0, p0, La/H0;->a:La/F0;

    iget-wide v1, p0, La/H0;->b:J

    iget-object v3, p0, La/H0;->c:La/y;

    iget-object v5, p0, La/H0;->d:La/q1;

    iget-object v6, p0, La/H0;->e:Ljava/util/LinkedHashMap;

    iget-object v4, p0, La/H0;->f:La/s1;

    iget-wide v7, p0, La/H0;->g:J

    iget-wide v9, p0, La/H0;->h:J

    iget-boolean v11, p0, La/H0;->i:Z

    iget-object v12, v0, La/F0;->a:Ljava/lang/Object;

    check-cast v12, Lua/tehnika/monitor/MainActivity;

    iget-object v12, v12, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    invoke-virtual {v12, v1, v2, v3}, La/m1;->b(JLa/y;)Z

    move-result v12

    if-eqz v12, :cond_5

    iget-object v12, v0, La/F0;->a:Ljava/lang/Object;

    check-cast v12, Lua/tehnika/monitor/MainActivity;

    iget-boolean v13, v12, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v13, :cond_5

    iget-boolean v13, v12, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v13, :cond_5

    iget-object v12, v12, Lua/tehnika/monitor/MainActivity;->X:La/y;

    if-eq v12, v3, :cond_0

    goto/16 :goto_3

    :cond_0
    iget-object v12, v0, La/F0;->a:Ljava/lang/Object;

    check-cast v12, Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v12}, Lua/tehnika/monitor/MainActivity;->t()Z

    move-result v12

    if-eqz v12, :cond_4

    iget-object v12, v0, La/F0;->a:Ljava/lang/Object;

    check-cast v12, Lua/tehnika/monitor/MainActivity;

    iget-object v12, v12, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    if-eqz v12, :cond_1

    iget-object v12, v0, La/F0;->a:Ljava/lang/Object;

    check-cast v12, Lua/tehnika/monitor/MainActivity;

    iget-object v12, v12, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    iget-object v12, v12, La/V1;->f:La/E1;

    if-eqz v12, :cond_1

    invoke-virtual {v12, v5}, La/E1;->d(La/q1;)Z

    move-result v12

    if-eqz v12, :cond_4

    invoke-static {v6}, La/F1;->b(Ljava/util/LinkedHashMap;)Z

    move-result v12

    if-nez v12, :cond_1

    goto/16 :goto_2

    :cond_1
    iget-object v12, v0, La/F0;->a:Ljava/lang/Object;

    check-cast v12, Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v12}, Lua/tehnika/monitor/MainActivity;->o()V

    iget-object v12, v0, La/F0;->a:Ljava/lang/Object;

    check-cast v12, Lua/tehnika/monitor/MainActivity;

    iget-object v13, v12, Lua/tehnika/monitor/MainActivity;->s:La/z1;

    const/4 v14, 0x0

    iput v14, v13, La/z1;->b:I

    iget-object v12, v12, Lua/tehnika/monitor/MainActivity;->q:La/z;

    monitor-enter v12

    :try_start_0
    iget-object v13, v12, La/z;->b:La/y;

    if-ne v3, v13, :cond_2

    iget-object v13, v12, La/z;->a:Ljava/lang/String;

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_2

    iget-boolean v13, v12, La/z;->d:Z

    if-nez v13, :cond_2

    const/4 v13, 0x1

    iput-boolean v13, v12, La/z;->c:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto/16 :goto_1

    :cond_2
    :goto_0
    monitor-exit v12

    invoke-static/range {v3 .. v8}, Lua/tehnika/monitor/MainActivity;->d(La/y;La/s1;La/q1;Ljava/util/LinkedHashMap;J)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "generation"

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v4, v5, v1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "sequence"

    iget-object v2, v0, La/F0;->a:Ljava/lang/Object;

    check-cast v2, Lua/tehnika/monitor/MainActivity;

    iget-wide v5, v2, Lua/tehnika/monitor/MainActivity;->p:J

    const-wide/16 v7, 0x1

    add-long/2addr v5, v7

    iput-wide v5, v2, Lua/tehnika/monitor/MainActivity;->p:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v4, v1, v2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "elapsedMs"

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v4, v1, v2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "ageMs"

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    sub-long/2addr v5, v9

    const-wide/16 v7, 0x0

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v4, v1, v2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "viaVpn"

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v4, v1, v2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "attempt"

    iget-object v2, v0, La/F0;->a:Ljava/lang/Object;

    check-cast v2, Lua/tehnika/monitor/MainActivity;

    iget-object v2, v2, Lua/tehnika/monitor/MainActivity;->q:La/z;

    invoke-virtual {v2, v3}, La/z;->a(La/y;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v1, v2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v1, v0, La/F0;->a:Ljava/lang/Object;

    check-cast v1, Lua/tehnika/monitor/MainActivity;

    iget-object v1, v1, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    if-eqz v1, :cond_3

    iget-object v1, v0, La/F0;->a:Ljava/lang/Object;

    check-cast v1, Lua/tehnika/monitor/MainActivity;

    iget-object v1, v1, Lua/tehnika/monitor/MainActivity;->q:La/z;

    invoke-virtual {v1, v3}, La/z;->a(La/y;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "requiresConfirmation"

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v4, v1, v2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_3
    iget-object v0, v0, La/F0;->a:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    const-string v1, "onTelemetry"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v4, v2}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;Ljava/lang/Object;La/t0;)V

    return-void

    :goto_1
    :try_start_1
    monitor-exit v12
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :cond_4
    :goto_2
    iget-object v0, v0, La/F0;->a:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v0, v3}, Lua/tehnika/monitor/MainActivity;->R(La/y;)V

    :cond_5
    :goto_3
    return-void
.end method
