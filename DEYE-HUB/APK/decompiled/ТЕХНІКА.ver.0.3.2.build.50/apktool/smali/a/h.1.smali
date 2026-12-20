.class public final synthetic La/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:I

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(La/X0;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 1

    .line 2
    const/4 v0, 0x1

    iput v0, p0, La/h;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/h;->c:Ljava/lang/Object;

    iput-object p2, p0, La/h;->d:Ljava/lang/Object;

    iput-object p3, p0, La/h;->e:Ljava/lang/Object;

    iput p4, p0, La/h;->b:I

    return-void
.end method

.method public synthetic constructor <init>(La/l;ILa/E1;La/q1;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    iput v0, p0, La/h;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/h;->c:Ljava/lang/Object;

    iput p2, p0, La/h;->b:I

    iput-object p3, p0, La/h;->d:Ljava/lang/Object;

    iput-object p4, p0, La/h;->e:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 9

    const/4 v0, 0x5

    const/16 v1, 0x10

    iget v2, p0, La/h;->a:I

    packed-switch v2, :pswitch_data_0

    iget-object v2, p0, La/h;->c:Ljava/lang/Object;

    check-cast v2, La/X0;

    iget-object v3, p0, La/h;->d:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v4, p0, La/h;->e:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget v5, p0, La/h;->b:I

    iget-object v2, v2, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    sget v6, Lua/tehnika/monitor/MainActivity;->e0:I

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
    sput-boolean v0, La/L;->e:Z

    if-ne v5, v1, :cond_2

    move v5, v7

    :cond_2
    sput v5, La/L;->d:I

    goto/16 :goto_6

    :cond_3
    iget-boolean v1, v2, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v1, :cond_10

    iget-boolean v1, v2, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v1, :cond_10

    invoke-virtual {v2}, Lua/tehnika/monitor/MainActivity;->a0()Z

    move-result v1

    if-nez v1, :cond_10

    if-nez v4, :cond_4

    goto/16 :goto_6

    :cond_4
    iget-boolean v1, v2, Lua/tehnika/monitor/MainActivity;->k:Z

    const-string v6, "changed"

    if-eqz v1, :cond_5

    invoke-virtual {v2, v3, v6}, Lua/tehnika/monitor/MainActivity;->v(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    :cond_5
    if-eqz v1, :cond_6

    const/4 v1, 0x0

    goto :goto_1

    :cond_6
    iget-object v1, v2, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    if-nez v1, :cond_7

    iget-object v1, v2, Lua/tehnika/monitor/MainActivity;->M:La/w;

    iget-object v1, v1, La/w;->a:Ljava/lang/Object;

    check-cast v1, La/y;

    goto :goto_1

    :cond_7
    iget-object v1, v1, La/d1;->b:[La/y;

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

    invoke-virtual {v2}, Lua/tehnika/monitor/MainActivity;->L()Ljava/lang/String;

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
    invoke-virtual {v1}, La/y;->b()Ljava/lang/String;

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

    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->X:La/y;

    if-eqz v0, :cond_e

    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    if-nez v0, :cond_c

    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->X:La/y;

    iget-object v1, v2, Lua/tehnika/monitor/MainActivity;->M:La/w;

    iget-object v1, v1, La/w;->a:Ljava/lang/Object;

    check-cast v1, La/y;

    if-ne v0, v1, :cond_e

    :cond_c
    if-eqz v7, :cond_d

    invoke-virtual {v2}, Lua/tehnika/monitor/MainActivity;->n()V

    goto :goto_4

    :cond_d
    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->X:La/y;

    invoke-virtual {v2, v0}, Lua/tehnika/monitor/MainActivity;->Q(La/y;)V

    :cond_e
    :goto_4
    const-string v0, ""

    invoke-virtual {v2, v3, v0}, Lua/tehnika/monitor/MainActivity;->v(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6

    :cond_f
    :goto_5
    invoke-virtual {v2, v3, v6}, Lua/tehnika/monitor/MainActivity;->v(Ljava/lang/String;Ljava/lang/String;)V

    :cond_10
    :goto_6
    return-void

    :pswitch_0
    iget v0, p0, La/h;->b:I

    iget-object v1, p0, La/h;->c:Ljava/lang/Object;

    check-cast v1, La/l;

    invoke-virtual {v1, v0}, La/l;->k(I)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, La/h;->d:Ljava/lang/Object;

    check-cast v0, La/E1;

    iget-object v2, p0, La/h;->e:Ljava/lang/Object;

    check-cast v2, La/q1;

    invoke-virtual {v0, v2}, La/E1;->b(La/q1;)V

    iget-object v0, v1, La/l;->e:La/F1;

    iget v2, v0, La/F1;->e:I

    iget-object v0, v0, La/F1;->b:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v0

    add-int/2addr v0, v2

    const-string v3, "reading"

    invoke-virtual {v1, v3, v2, v0}, La/l;->A(Ljava/lang/String;II)V

    :cond_11
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
