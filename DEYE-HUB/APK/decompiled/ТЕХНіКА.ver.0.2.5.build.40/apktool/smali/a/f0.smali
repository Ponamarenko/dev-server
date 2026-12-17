.class public final synthetic La/f0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:La/g0;

.field public final synthetic c:J

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:La/B;

.field public final synthetic f:La/C;


# direct methods
.method public synthetic constructor <init>(La/g0;JLjava/lang/String;La/B;La/C;I)V
    .locals 0

    iput p7, p0, La/f0;->a:I

    iput-object p1, p0, La/f0;->b:La/g0;

    iput-wide p2, p0, La/f0;->c:J

    iput-object p4, p0, La/f0;->d:Ljava/lang/String;

    iput-object p5, p0, La/f0;->e:La/B;

    iput-object p6, p0, La/f0;->f:La/C;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    iget v0, p0, La/f0;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, La/f0;->b:La/g0;

    iget-wide v1, p0, La/f0;->c:J

    iget-object v3, p0, La/f0;->d:Ljava/lang/String;

    iget-object v4, p0, La/f0;->e:La/B;

    iget-object v5, p0, La/f0;->f:La/C;

    iget-object v6, v0, La/g0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v6, v6, Lua/tehnika/monitor/MainActivity;->p:La/T0;

    invoke-virtual {v6, v1, v2, v3}, La/T0;->d(JLjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, v0, La/g0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v2, v1, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v2, :cond_3

    iget-object v1, v1, Lua/tehnika/monitor/MainActivity;->v:La/B;

    if-ne v1, v4, :cond_3

    iget-object v0, v0, La/g0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v1, v4, La/B;->s:Ljava/lang/String;

    const-string v2, "retry"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "\u041f\u043e\u0432\u0442\u043e\u0440\u043d\u043e \u043f\u0435\u0440\u0435\u0432\u0456\u0440\u044f\u044e \u043f\u043e\u0440\u0442\u0438\u2026"

    goto :goto_0

    :cond_0
    iget-object v1, v4, La/B;->s:Ljava/lang/String;

    const-string v2, "identity"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "\u041e\u0442\u0440\u0438\u043c\u0443\u044e SN \u0456\u0437 \u043f\u0430\u043a\u0435\u0442\u0430 \u043b\u043e\u0433\u0435\u0440\u0430\u2026"

    goto :goto_0

    :cond_1
    iget-object v1, v4, La/B;->s:Ljava/lang/String;

    const-string v2, "names"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "\u0423\u0442\u043e\u0447\u043d\u044e\u044e \u043d\u0430\u0437\u0432\u0438 \u043f\u0440\u0438\u0441\u0442\u0440\u043e\u0457\u0432\u2026"

    goto :goto_0

    :cond_2
    const-string v1, "\u041f\u0435\u0440\u0435\u0432\u0456\u0440\u044f\u044e IP-\u0430\u0434\u0440\u0435\u0441\u0438\u2026"

    :goto_0
    const-string v2, "scanning"

    invoke-virtual {v0, v2, v1, v4, v5}, Lua/tehnika/monitor/MainActivity;->p(Ljava/lang/String;Ljava/lang/String;La/B;La/C;)V

    :cond_3
    return-void

    :pswitch_0
    iget-object v0, p0, La/f0;->b:La/g0;

    iget-wide v1, p0, La/f0;->c:J

    iget-object v3, p0, La/f0;->d:Ljava/lang/String;

    iget-object v4, p0, La/f0;->e:La/B;

    iget-object v5, p0, La/f0;->f:La/C;

    iget-object v6, v0, La/g0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v6, v6, Lua/tehnika/monitor/MainActivity;->p:La/T0;

    invoke-virtual {v6, v1, v2, v3}, La/T0;->d(JLjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, v0, La/g0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v2, v1, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v2, :cond_4

    iget-object v1, v1, Lua/tehnika/monitor/MainActivity;->v:La/B;

    if-ne v1, v4, :cond_4

    iget-object v0, v0, La/g0;->a:Lua/tehnika/monitor/MainActivity;

    const-string v1, "scanning"

    const-string v2, "\u041f\u0435\u0440\u0435\u0432\u0456\u0440\u044f\u044e IP-\u0430\u0434\u0440\u0435\u0441\u0438\u2026"

    invoke-virtual {v0, v1, v2, v4, v5}, Lua/tehnika/monitor/MainActivity;->p(Ljava/lang/String;Ljava/lang/String;La/B;La/C;)V

    :cond_4
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
