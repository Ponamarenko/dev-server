.class public final synthetic La/a1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:La/l0;

.field public final synthetic b:I

.field public final synthetic c:J

.field public final synthetic d:La/y;

.field public final synthetic e:La/s1;

.field public final synthetic f:La/q1;

.field public final synthetic g:Ljava/util/LinkedHashMap;

.field public final synthetic h:J

.field public final synthetic i:J

.field public final synthetic j:Z

.field public final synthetic k:Z


# direct methods
.method public synthetic constructor <init>(La/l0;IJLa/y;La/s1;La/q1;Ljava/util/LinkedHashMap;JJZZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/a1;->a:La/l0;

    iput p2, p0, La/a1;->b:I

    iput-wide p3, p0, La/a1;->c:J

    iput-object p5, p0, La/a1;->d:La/y;

    iput-object p6, p0, La/a1;->e:La/s1;

    iput-object p7, p0, La/a1;->f:La/q1;

    iput-object p8, p0, La/a1;->g:Ljava/util/LinkedHashMap;

    iput-wide p9, p0, La/a1;->h:J

    iput-wide p11, p0, La/a1;->i:J

    iput-boolean p13, p0, La/a1;->j:Z

    iput-boolean p14, p0, La/a1;->k:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 10

    iget-object v0, p0, La/a1;->a:La/l0;

    iget-object v0, v0, La/l0;->b:Ljava/lang/Object;

    check-cast v0, La/d1;

    iget-wide v1, p0, La/a1;->c:J

    iget v3, p0, La/a1;->b:I

    invoke-virtual {v0, v3, v1, v2}, La/d1;->a(IJ)Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    iget-object v7, p0, La/a1;->g:Ljava/util/LinkedHashMap;

    iget-wide v8, p0, La/a1;->h:J

    iget-object v4, p0, La/a1;->d:La/y;

    iget-object v5, p0, La/a1;->e:La/s1;

    iget-object v6, p0, La/a1;->f:La/q1;

    invoke-static/range {v4 .. v9}, Lua/tehnika/monitor/MainActivity;->d(La/y;La/s1;La/q1;Ljava/util/LinkedHashMap;J)Lorg/json/JSONObject;

    move-result-object v1

    iget-wide v4, p0, La/a1;->i:J

    invoke-virtual {v0, v1, v3, v4, v5}, La/d1;->c(Lorg/json/JSONObject;IJ)V

    iget-boolean v2, p0, La/a1;->j:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "inCycle"

    invoke-static {v1, v3, v2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-boolean v2, p0, La/a1;->k:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "withinWindow"

    invoke-static {v1, v3, v2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v0, v0, La/d1;->f:Lua/tehnika/monitor/MainActivity;

    const/4 v2, 0x0

    const-string v3, "onGroupTelemetry"

    invoke-virtual {v0, v3, v1, v2}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;Ljava/lang/Object;La/t0;)V

    return-void
.end method
