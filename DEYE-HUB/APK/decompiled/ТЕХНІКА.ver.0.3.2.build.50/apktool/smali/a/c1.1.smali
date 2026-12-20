.class public final synthetic La/c1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:La/l0;

.field public final synthetic b:I

.field public final synthetic c:J

.field public final synthetic d:J

.field public final synthetic e:La/y;

.field public final synthetic f:La/B;

.field public final synthetic g:Ljava/util/LinkedHashMap;


# direct methods
.method public synthetic constructor <init>(La/l0;IJJLa/y;La/B;Ljava/util/LinkedHashMap;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/c1;->a:La/l0;

    iput p2, p0, La/c1;->b:I

    iput-wide p3, p0, La/c1;->c:J

    iput-wide p5, p0, La/c1;->d:J

    iput-object p7, p0, La/c1;->e:La/y;

    iput-object p8, p0, La/c1;->f:La/B;

    iput-object p9, p0, La/c1;->g:Ljava/util/LinkedHashMap;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 11

    iget-object v0, p0, La/c1;->a:La/l0;

    iget-object v0, v0, La/l0;->b:Ljava/lang/Object;

    check-cast v0, La/d1;

    iget-wide v1, p0, La/c1;->c:J

    iget v3, p0, La/c1;->b:I

    invoke-virtual {v0, v3, v1, v2}, La/d1;->a(IJ)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    iget-wide v9, p0, La/c1;->d:J

    invoke-virtual {v0, v1, v3, v9, v10}, La/d1;->c(Lorg/json/JSONObject;IJ)V

    iget-object v5, p0, La/c1;->e:La/y;

    invoke-static {v5}, Lua/tehnika/monitor/MainActivity;->s(La/y;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v4, "connection"

    invoke-static {v1, v4, v2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v6, p0, La/c1;->f:La/B;

    iget-object v2, v6, La/B;->a:Ljava/lang/String;

    const-string v4, "profile"

    invoke-static {v1, v4, v2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v7, p0, La/c1;->g:Ljava/util/LinkedHashMap;

    invoke-static {v7}, Lua/tehnika/monitor/MainActivity;->D(Ljava/util/Map;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v4, "values"

    invoke-static {v1, v4, v2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v4, v0, La/d1;->f:Lua/tehnika/monitor/MainActivity;

    const/4 v2, 0x0

    const-string v8, "onGroupEnergy"

    invoke-virtual {v4, v8, v1, v2}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;Ljava/lang/Object;La/t0;)V

    if-nez v3, :cond_1

    iget-object v8, v0, La/d1;->a:Ljava/lang/String;

    invoke-virtual/range {v4 .. v10}, Lua/tehnika/monitor/MainActivity;->X(La/y;La/B;Ljava/util/LinkedHashMap;Ljava/lang/String;J)V

    :cond_1
    :goto_0
    return-void
.end method
