.class public final synthetic La/v0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:La/F;

.field public final synthetic b:I

.field public final synthetic c:J

.field public final synthetic d:J

.field public final synthetic e:La/a;

.field public final synthetic f:La/e;

.field public final synthetic g:Ljava/util/LinkedHashMap;


# direct methods
.method public synthetic constructor <init>(La/F;IJJLa/a;La/e;Ljava/util/LinkedHashMap;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/v0;->a:La/F;

    iput p2, p0, La/v0;->b:I

    iput-wide p3, p0, La/v0;->c:J

    iput-wide p5, p0, La/v0;->d:J

    iput-object p7, p0, La/v0;->e:La/a;

    iput-object p8, p0, La/v0;->f:La/e;

    iput-object p9, p0, La/v0;->g:Ljava/util/LinkedHashMap;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 11

    iget-object v0, p0, La/v0;->a:La/F;

    iget-object v0, v0, La/F;->b:Ljava/lang/Object;

    check-cast v0, La/x0;

    iget-wide v1, p0, La/v0;->c:J

    iget v3, p0, La/v0;->b:I

    invoke-virtual {v0, v3, v1, v2}, La/x0;->a(IJ)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    iget-wide v9, p0, La/v0;->d:J

    invoke-virtual {v0, v1, v3, v9, v10}, La/x0;->c(Lorg/json/JSONObject;IJ)V

    iget-object v5, p0, La/v0;->e:La/a;

    invoke-static {v5}, Lua/tehnika/monitor/MainActivity;->j(La/a;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v4, "connection"

    invoke-static {v1, v4, v2}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v6, p0, La/v0;->f:La/e;

    iget-object v2, v6, La/e;->a:Ljava/lang/String;

    const-string v4, "profile"

    invoke-static {v1, v4, v2}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v7, p0, La/v0;->g:Ljava/util/LinkedHashMap;

    invoke-static {v7}, Lua/tehnika/monitor/MainActivity;->t(Ljava/util/Map;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v4, "values"

    invoke-static {v1, v4, v2}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "onGroupEnergy"

    iget-object v4, v0, La/x0;->f:Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v4, v2, v1}, Lua/tehnika/monitor/MainActivity;->o(Ljava/lang/String;Ljava/lang/Object;)V

    if-nez v3, :cond_1

    iget-object v8, v0, La/x0;->a:Ljava/lang/String;

    invoke-virtual/range {v4 .. v10}, Lua/tehnika/monitor/MainActivity;->I(La/a;La/e;Ljava/util/LinkedHashMap;Ljava/lang/String;J)V

    :cond_1
    :goto_0
    return-void
.end method
