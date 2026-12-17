.class public final synthetic La/v0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:La/y0;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:I


# direct methods
.method public synthetic constructor <init>(La/y0;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/v0;->a:La/y0;

    iput-object p2, p0, La/v0;->b:Ljava/lang/String;

    iput-object p3, p0, La/v0;->c:Ljava/lang/String;

    iput p4, p0, La/v0;->d:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 9

    const/4 v0, 0x5

    const/16 v1, 0x10

    iget-object v2, p0, La/v0;->a:La/y0;

    iget-object v3, p0, La/v0;->b:Ljava/lang/String;

    iget-object v4, p0, La/v0;->c:Ljava/lang/String;

    iget v5, p0, La/v0;->d:I

    iget-object v2, v2, La/y0;->a:Lua/tehnika/monitor/MainActivity;

    sget v6, Lua/tehnika/monitor/MainActivity;->T:I

    const-string v6, "wideTiles"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_3

    if-eq v5, v1, :cond_0

    if-ltz v5, :cond_10

    const/16 v2, 0x400

    if-ge v5, v2, :cond_10

    and-int/lit8 v2, v5, 0x10

    if-nez v2, :cond_10

    shr-int/lit8 v0, v5, 0x5

    and-int/lit8 v0, v0, 0x3

    const/4 v2, 0x2

    if-gt v0, v2, :cond_10

    shr-int/lit8 v0, v5, 0x7

    and-int/lit8 v0, v0, 0x3

    if-le v0, v2, :cond_0

    goto/16 :goto_6

    :cond_0
    if-eq v5, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    move v0, v7

    :goto_0
    sput-boolean v0, La/o;->e:Z

    if-ne v5, v1, :cond_2

    move v5, v7

    :cond_2
    sput v5, La/o;->d:I

    return-void

    :cond_3
    iget-boolean v1, v2, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v1, :cond_10

    iget-boolean v1, v2, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v1, :cond_10

    invoke-virtual {v2}, Lua/tehnika/monitor/MainActivity;->R()Z

    move-result v1

    if-nez v1, :cond_10

    if-nez v4, :cond_4

    goto/16 :goto_6

    :cond_4
    iget-boolean v1, v2, Lua/tehnika/monitor/MainActivity;->k:Z

    const-string v6, "changed"

    if-eqz v1, :cond_5

    invoke-virtual {v2, v3, v6}, Lua/tehnika/monitor/MainActivity;->q(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_5
    if-eqz v1, :cond_6

    const/4 v1, 0x0

    goto :goto_1

    :cond_6
    iget-object v1, v2, Lua/tehnika/monitor/MainActivity;->f:La/F0;

    if-nez v1, :cond_7

    iget-object v1, v2, Lua/tehnika/monitor/MainActivity;->I:La/I;

    iget-object v1, v1, La/I;->b:Ljava/lang/Object;

    check-cast v1, La/a;

    goto :goto_1

    :cond_7
    iget-object v1, v1, La/F0;->b:[La/a;

    aget-object v1, v1, v7

    :goto_1
    const-string v7, "interval"

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const-string v8, "panel"

    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v7, :cond_8

    if-lt v5, v0, :cond_8

    const/16 v0, 0x3c

    if-gt v5, v0, :cond_8

    invoke-virtual {v2}, Lua/tehnika/monitor/MainActivity;->F()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    :cond_8
    if-eqz v8, :cond_f

    if-ltz v5, :cond_f

    const/16 v0, 0x9

    if-gt v5, v0, :cond_f

    if-nez v1, :cond_9

    const-string v0, "default"

    goto :goto_2

    :cond_9
    invoke-virtual {v1}, La/a;->b()Ljava/lang/String;

    move-result-object v0

    :goto_2
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    goto :goto_5

    :cond_a
    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-eqz v7, :cond_b

    const-string v1, "poll."

    goto :goto_3

    :cond_b
    const-string v1, "tiles."

    :goto_3
    invoke-virtual {v1, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-boolean v0, v2, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v0, :cond_e

    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->O:La/a;

    if-eqz v0, :cond_e

    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->f:La/F0;

    if-nez v0, :cond_c

    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->O:La/a;

    iget-object v1, v2, Lua/tehnika/monitor/MainActivity;->I:La/I;

    iget-object v1, v1, La/I;->b:Ljava/lang/Object;

    check-cast v1, La/a;

    if-ne v0, v1, :cond_e

    :cond_c
    if-eqz v7, :cond_d

    invoke-virtual {v2}, Lua/tehnika/monitor/MainActivity;->i()V

    goto :goto_4

    :cond_d
    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->O:La/a;

    invoke-virtual {v2, v0}, Lua/tehnika/monitor/MainActivity;->J(La/a;)V

    :cond_e
    :goto_4
    const-string v0, ""

    invoke-virtual {v2, v3, v0}, Lua/tehnika/monitor/MainActivity;->q(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_f
    :goto_5
    invoke-virtual {v2, v3, v6}, Lua/tehnika/monitor/MainActivity;->q(Ljava/lang/String;Ljava/lang/String;)V

    :cond_10
    :goto_6
    return-void
.end method
