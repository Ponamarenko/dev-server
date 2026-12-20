.class public final synthetic La/A0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:J

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    iput p6, p0, La/A0;->a:I

    iput-object p1, p0, La/A0;->c:Ljava/lang/Object;

    iput-wide p2, p0, La/A0;->b:J

    iput-object p4, p0, La/A0;->d:Ljava/lang/Object;

    iput-object p5, p0, La/A0;->e:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    iget v0, p0, La/A0;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, La/A0;->c:Ljava/lang/Object;

    check-cast v0, La/m1;

    iget-wide v2, p0, La/A0;->b:J

    iget-object v1, p0, La/A0;->d:Ljava/lang/Object;

    move-object v4, v1

    check-cast v4, La/y;

    invoke-virtual {v0, v2, v3, v4}, La/m1;->b(JLa/y;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, La/A0;->e:Ljava/lang/Object;

    check-cast v1, La/x1;

    iget-object v5, v1, La/x1;->i:La/J;

    iget-object v5, v5, La/J;->a:La/B;

    invoke-virtual {v1}, La/x1;->f()Ljava/util/LinkedHashMap;

    move-result-object v6

    iget-object v1, v0, La/m1;->n:La/j1;

    invoke-interface/range {v1 .. v6}, La/j1;->a(JLa/y;La/B;Ljava/util/LinkedHashMap;)V

    :cond_0
    return-void

    :pswitch_0
    iget-object v0, p0, La/A0;->c:Ljava/lang/Object;

    check-cast v0, La/F0;

    iget-wide v1, p0, La/A0;->b:J

    iget-object v3, p0, La/A0;->d:Ljava/lang/Object;

    check-cast v3, La/y;

    iget-object v4, p0, La/A0;->e:Ljava/lang/Object;

    check-cast v4, La/i0;

    iget-object v5, v0, La/F0;->a:Ljava/lang/Object;

    check-cast v5, Lua/tehnika/monitor/MainActivity;

    iget-object v5, v5, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    invoke-virtual {v5, v1, v2, v3}, La/m1;->b(JLa/y;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, v0, La/F0;->a:Ljava/lang/Object;

    check-cast v1, Lua/tehnika/monitor/MainActivity;

    iget-object v1, v1, Lua/tehnika/monitor/MainActivity;->X:La/y;

    if-ne v1, v3, :cond_1

    iget-object v0, v0, La/F0;->a:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    if-nez v1, :cond_1

    iget-boolean v1, v0, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v1, :cond_1

    iget-boolean v1, v0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-nez v1, :cond_1

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    const/4 v1, 0x1

    iget-boolean v2, v3, La/y;->c:Z

    invoke-virtual {v0, v1, v2, v4}, La/k0;->b(IZLa/i0;)V

    :cond_1
    return-void

    :pswitch_1
    iget-object v0, p0, La/A0;->c:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    iget-wide v1, p0, La/A0;->b:J

    iget-object v3, p0, La/A0;->d:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v4, p0, La/A0;->e:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Exception;

    iget-object v5, v0, Lua/tehnika/monitor/MainActivity;->r:La/G1;

    invoke-virtual {v5, v1, v2, v3}, La/G1;->d(JLjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-boolean v1, v0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v1, :cond_3

    const/4 v1, 0x0

    iput-object v1, v0, Lua/tehnika/monitor/MainActivity;->z:La/e0;

    instance-of v2, v4, Ljava/io/IOException;

    if-eqz v2, :cond_2

    invoke-virtual {v4}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "VPN "

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v4}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_2
    const-string v2, "\u041d\u0435 \u0432\u0434\u0430\u043b\u043e\u0441\u044f \u0437\u0430\u0432\u0435\u0440\u0448\u0438\u0442\u0438 \u043f\u043e\u0448\u0443\u043a. \u041f\u043e\u0432\u0442\u043e\u0440\u0438 \u0430\u0431\u043e \u0432\u0432\u0435\u0434\u0438 IP \u0432\u0440\u0443\u0447\u043d\u0443"

    :goto_0
    const-string v3, "error"

    invoke-virtual {v0, v3, v2, v1, v1}, Lua/tehnika/monitor/MainActivity;->z(Ljava/lang/String;Ljava/lang/String;La/e0;La/f0;)V

    :cond_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
