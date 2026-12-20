.class public final synthetic La/Z0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:La/l0;

.field public final synthetic b:I

.field public final synthetic c:J

.field public final synthetic d:J

.field public final synthetic e:Ljava/lang/String;

.field public final synthetic f:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(La/l0;IJJLjava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/Z0;->a:La/l0;

    iput p2, p0, La/Z0;->b:I

    iput-wide p3, p0, La/Z0;->c:J

    iput-wide p5, p0, La/Z0;->d:J

    iput-object p7, p0, La/Z0;->e:Ljava/lang/String;

    iput-object p8, p0, La/Z0;->f:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    iget-object v0, p0, La/Z0;->a:La/l0;

    iget-object v1, v0, La/l0;->b:Ljava/lang/Object;

    check-cast v1, La/d1;

    iget-wide v2, p0, La/Z0;->c:J

    iget v4, p0, La/Z0;->b:I

    invoke-virtual {v1, v4, v2, v3}, La/d1;->a(IJ)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, La/Z0;->e:Ljava/lang/String;

    iget-object v0, v0, La/l0;->b:Ljava/lang/Object;

    check-cast v0, La/d1;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    iget-wide v5, p0, La/Z0;->d:J

    invoke-virtual {v0, v2, v4, v5, v6}, La/d1;->c(Lorg/json/JSONObject;IJ)V

    const-string v3, "kind"

    invoke-static {v2, v3, v1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "message"

    iget-object v3, p0, La/Z0;->f:Ljava/lang/String;

    invoke-static {v2, v1, v3}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v0, v0, La/d1;->f:Lua/tehnika/monitor/MainActivity;

    const-string v1, "onGroupStatus"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;Ljava/lang/Object;La/t0;)V

    :cond_0
    return-void
.end method
