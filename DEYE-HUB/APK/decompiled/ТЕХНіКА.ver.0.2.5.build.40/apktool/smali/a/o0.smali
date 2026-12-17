.class public final synthetic La/o0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:La/r0;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:I


# direct methods
.method public synthetic constructor <init>(La/r0;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/o0;->a:La/r0;

    iput-object p2, p0, La/o0;->b:Ljava/lang/String;

    iput-object p3, p0, La/o0;->c:Ljava/lang/String;

    iput p4, p0, La/o0;->d:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 9

    iget-object v0, p0, La/o0;->a:La/r0;

    iget-object v1, p0, La/o0;->b:Ljava/lang/String;

    iget-object v2, p0, La/o0;->c:Ljava/lang/String;

    iget v3, p0, La/o0;->d:I

    iget-object v0, v0, La/r0;->a:Lua/tehnika/monitor/MainActivity;

    sget v4, Lua/tehnika/monitor/MainActivity;->Q:I

    const-string v4, "wideTiles"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_1

    if-ltz v3, :cond_e

    const/16 v0, 0x10

    if-gt v3, v0, :cond_e

    if-eq v3, v0, :cond_0

    const/4 v5, 0x1

    :cond_0
    sput-boolean v5, La/o;->e:Z

    and-int/lit8 v0, v3, 0xf

    sput v0, La/o;->d:I

    return-void

    :cond_1
    iget-boolean v4, v0, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v4, :cond_e

    iget-boolean v4, v0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v4, :cond_e

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->L()Z

    move-result v4

    if-nez v4, :cond_e

    if-nez v2, :cond_2

    goto/16 :goto_5

    :cond_2
    iget-boolean v4, v0, Lua/tehnika/monitor/MainActivity;->k:Z

    const-string v6, "changed"

    if-eqz v4, :cond_3

    invoke-virtual {v0, v1, v6}, Lua/tehnika/monitor/MainActivity;->m(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_3
    if-eqz v4, :cond_4

    const/4 v4, 0x0

    goto :goto_0

    :cond_4
    iget-object v4, v0, Lua/tehnika/monitor/MainActivity;->f:La/x0;

    if-nez v4, :cond_5

    iget-object v4, v0, Lua/tehnika/monitor/MainActivity;->G:La/D0;

    iget-object v4, v4, La/D0;->a:La/a;

    goto :goto_0

    :cond_5
    iget-object v4, v4, La/x0;->b:[La/a;

    aget-object v4, v4, v5

    :goto_0
    const-string v5, "interval"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v7, "panel"

    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v5, :cond_6

    const/4 v8, 0x5

    if-lt v3, v8, :cond_6

    const/16 v8, 0x3c

    if-gt v3, v8, :cond_6

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->z()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_8

    :cond_6
    if-eqz v7, :cond_d

    if-ltz v3, :cond_d

    const/16 v7, 0x9

    if-gt v3, v7, :cond_d

    if-nez v4, :cond_7

    const-string v4, "default"

    goto :goto_1

    :cond_7
    invoke-virtual {v4}, La/a;->b()Ljava/lang/String;

    move-result-object v4

    :goto_1
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8

    goto :goto_4

    :cond_8
    iget-object v4, v0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    if-eqz v5, :cond_9

    const-string v6, "poll."

    goto :goto_2

    :cond_9
    const-string v6, "tiles."

    :goto_2
    invoke-virtual {v6, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v4, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-boolean v2, v0, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v2, :cond_c

    iget-object v2, v0, Lua/tehnika/monitor/MainActivity;->M:La/a;

    if-eqz v2, :cond_c

    iget-object v2, v0, Lua/tehnika/monitor/MainActivity;->f:La/x0;

    if-nez v2, :cond_a

    iget-object v2, v0, Lua/tehnika/monitor/MainActivity;->M:La/a;

    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->G:La/D0;

    iget-object v3, v3, La/D0;->a:La/a;

    if-ne v2, v3, :cond_c

    :cond_a
    if-eqz v5, :cond_b

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->f()V

    goto :goto_3

    :cond_b
    iget-object v2, v0, Lua/tehnika/monitor/MainActivity;->M:La/a;

    invoke-virtual {v0, v2}, Lua/tehnika/monitor/MainActivity;->D(La/a;)V

    :cond_c
    :goto_3
    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lua/tehnika/monitor/MainActivity;->m(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_d
    :goto_4
    invoke-virtual {v0, v1, v6}, Lua/tehnika/monitor/MainActivity;->m(Ljava/lang/String;Ljava/lang/String;)V

    :cond_e
    :goto_5
    return-void
.end method
