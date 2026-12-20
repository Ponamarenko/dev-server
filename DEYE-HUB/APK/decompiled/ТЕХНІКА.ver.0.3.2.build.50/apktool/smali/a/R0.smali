.class public final synthetic La/R0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:La/X0;

.field public final synthetic c:Z


# direct methods
.method public synthetic constructor <init>(La/X0;ZI)V
    .locals 0

    iput p3, p0, La/R0;->a:I

    iput-object p1, p0, La/R0;->b:La/X0;

    iput-boolean p2, p0, La/R0;->c:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 10

    const/4 v0, 0x0

    const/4 v1, 0x0

    iget v2, p0, La/R0;->a:I

    packed-switch v2, :pswitch_data_0

    iget-object v0, p0, La/R0;->b:La/X0;

    sget v2, Lua/tehnika/monitor/MainActivity;->e0:I

    iget-object v0, v0, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    iget-boolean v3, p0, La/R0;->c:Z

    const/16 v4, 0x1e

    if-lt v2, v4, :cond_1

    invoke-static {v0}, La/p0;->d(Landroid/view/View;)Landroid/view/WindowInsetsController;

    move-result-object v0

    if-eqz v0, :cond_3

    if-eqz v3, :cond_0

    const/16 v1, 0x18

    :cond_0
    invoke-static {v0, v1}, La/p0;->f(Landroid/view/WindowInsetsController;I)V

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v2

    and-int/lit16 v2, v2, -0x2011

    if-eqz v3, :cond_2

    const/16 v1, 0x2010

    :cond_2
    or-int/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    :cond_3
    :goto_0
    return-void

    :pswitch_0
    iget-object v2, p0, La/R0;->b:La/X0;

    iget-boolean v3, p0, La/R0;->c:Z

    iget-object v4, v2, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v5, v4, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v5, :cond_7

    invoke-virtual {v4}, Lua/tehnika/monitor/MainActivity;->a0()Z

    move-result v4

    if-nez v4, :cond_7

    iget-object v2, v2, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v4, v2, Lua/tehnika/monitor/MainActivity;->k:Z

    if-ne v4, v3, :cond_4

    goto :goto_2

    :cond_4
    iget-object v4, v2, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    if-eqz v3, :cond_5

    const/4 v5, 0x6

    goto :goto_1

    :cond_5
    const/4 v5, 0x7

    :goto_1
    invoke-virtual {v4, v5}, La/k0;->c(I)V

    invoke-virtual {v2}, Lua/tehnika/monitor/MainActivity;->q()V

    invoke-virtual {v2, v1}, Lua/tehnika/monitor/MainActivity;->p(Z)V

    iput-boolean v3, v2, Lua/tehnika/monitor/MainActivity;->k:Z

    iget-object v4, v2, Lua/tehnika/monitor/MainActivity;->q:La/z;

    invoke-virtual {v4}, La/z;->c()V

    iget-object v4, v2, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    invoke-virtual {v4}, La/m1;->n()V

    iget-object v4, v2, Lua/tehnika/monitor/MainActivity;->g:La/x;

    iput-object v0, v4, La/x;->c:Ljava/lang/Object;

    new-array v5, v1, [Ljava/lang/String;

    iput-object v5, v4, La/x;->d:Ljava/lang/Object;

    if-nez v3, :cond_7

    iput-object v0, v2, Lua/tehnika/monitor/MainActivity;->Z:La/y;

    iput-object v0, v2, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->M:La/w;

    iget-object v0, v0, La/w;->a:Ljava/lang/Object;

    check-cast v0, La/y;

    iput-object v0, v2, Lua/tehnika/monitor/MainActivity;->X:La/y;

    iput-object v0, v2, Lua/tehnika/monitor/MainActivity;->Y:La/y;

    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->X:La/y;

    if-eqz v0, :cond_6

    const/4 v1, 0x1

    :cond_6
    iput-boolean v1, v2, Lua/tehnika/monitor/MainActivity;->j:Z

    invoke-virtual {v2}, Lua/tehnika/monitor/MainActivity;->n()V

    :cond_7
    :goto_2
    return-void

    :pswitch_1
    iget-object v1, p0, La/R0;->b:La/X0;

    iget-boolean v7, p0, La/R0;->c:Z

    iget-object v3, v1, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v1, v3, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v1, :cond_1a

    iget-boolean v1, v3, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v1, :cond_1a

    iget-boolean v1, v3, Lua/tehnika/monitor/MainActivity;->R:Z

    if-eqz v1, :cond_1a

    invoke-virtual {v3}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_1a

    invoke-virtual {v3}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-nez v1, :cond_1a

    invoke-virtual {v3}, Lua/tehnika/monitor/MainActivity;->a0()Z

    move-result v1

    if-nez v1, :cond_1a

    iget-object v1, v3, Lua/tehnika/monitor/MainActivity;->P:Landroid/app/AlertDialog;

    if-eqz v1, :cond_8

    goto/16 :goto_11

    :cond_8
    iget-object v1, v3, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    monitor-enter v1

    :try_start_0
    new-instance v4, Ljava/util/ArrayList;

    iget-object v2, v1, La/k0;->a:Ljava/util/ArrayDeque;

    invoke-direct {v4, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    iget-object v1, v3, Lua/tehnika/monitor/MainActivity;->n:La/l;

    if-nez v1, :cond_9

    iget-object v1, v3, Lua/tehnika/monitor/MainActivity;->o:Ljava/lang/String;

    :goto_3
    move-object v5, v1

    goto :goto_4

    :cond_9
    invoke-virtual {v1}, La/l;->v()Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :goto_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v4}, La/k0;->e(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    if-eqz v7, :cond_a

    const-string v1, "\u0414\u043e 100 \u043e\u0441\u0442\u0430\u043d\u043d\u0456\u0445 \u043f\u043e\u0434\u0456\u0439 \u0437\u0430 \u0446\u0435\u0439 \u0441\u0435\u0430\u043d\u0441. \u0412\u0438\u0434\u043d\u043e \u043c\u0456\u0441\u0446\u0435\u0432\u0438\u0439 \u0447\u0430\u0441, \u0442\u0438\u043f \u0437\u2019\u0454\u0434\u043d\u0430\u043d\u043d\u044f \u0442\u0430 \u043f\u0440\u0438\u0447\u0438\u043d\u0438 \u043f\u043e\u043c\u0438\u043b\u043e\u043a. \u0411\u0435\u0437 IP, \u043d\u0430\u0437\u0432 \u043c\u0435\u0440\u0435\u0436, \u0441\u0435\u0440\u0456\u0439\u043d\u0438\u0445 \u043d\u043e\u043c\u0435\u0440\u0456\u0432 \u0456 \u043f\u043e\u043a\u0430\u0437\u043d\u0438\u043a\u0456\u0432. \u041e\u0434\u0435\u0440\u0436\u0443\u0432\u0430\u0447\u0430 \u043e\u0431\u0438\u0440\u0430\u0454\u0448 \u0442\u0438."

    goto :goto_5

    :cond_a
    const-string v1, "Up to 100 recent events from this session with local times, connection types and errors. No IPs, network names, serial numbers or readings. You choose the recipient."

    :goto_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " BATTERY_CURRENT_LOW_X10"

    invoke-virtual {v6, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v8, " BATTERY_CURRENT_HIGH_X10"

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v1, :cond_c

    if-nez v8, :cond_c

    const-string v9, " BATTERY_POWER_MISMATCH"

    invoke-virtual {v6, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_b

    goto :goto_6

    :cond_b
    const-string v1, ""

    goto :goto_b

    :cond_c
    :goto_6
    if-eqz v7, :cond_d

    const-string v9, "\n\n\u041f\u043e\u043a\u0430\u0437\u043d\u0438\u043a\u0438 \u0410\u041a\u0411 \u043a\u0456\u043b\u044c\u043a\u0430 \u0440\u0430\u0437\u0456\u0432 \u043d\u0435 \u0437\u0431\u0456\u0433\u043b\u0438\u0441\u044f. \u0417\u0432\u0456\u0440\u0442\u0435 \u0441\u0442\u0440\u0443\u043c, \u043d\u0430\u043f\u0440\u0443\u0433\u0443 \u0442\u0430 \u043f\u043e\u0442\u0443\u0436\u043d\u0456\u0441\u0442\u044c \u0437 \u0435\u043a\u0440\u0430\u043d\u043e\u043c \u0456\u043d\u0432\u0435\u0440\u0442\u043e\u0440\u0430."

    goto :goto_7

    :cond_d
    const-string v9, "\n\nBattery readings disagreed repeatedly. Compare current, voltage and power with the inverter display."

    :goto_7
    if-eqz v1, :cond_f

    if-eqz v7, :cond_e

    const-string v1, " LOW_X10 \u2014 \u0441\u0442\u0440\u0443\u043c \u043c\u043e\u0436\u0435 \u0431\u0443\u0442\u0438 \u0437\u0430\u043d\u0438\u0436\u0435\u043d\u043e \u0432\u0434\u0435\u0441\u044f\u0442\u0435\u0440\u043e."

    goto :goto_8

    :cond_e
    const-string v1, " LOW_X10 means current may be ten times too low."

    :goto_8
    invoke-virtual {v9, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_9

    :cond_f
    move-object v1, v9

    :goto_9
    if-eqz v8, :cond_11

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    if-eqz v7, :cond_10

    const-string v8, " HIGH_X10 \u2014 \u0441\u0442\u0440\u0443\u043c \u043c\u043e\u0436\u0435 \u0431\u0443\u0442\u0438 \u0437\u0430\u0432\u0438\u0449\u0435\u043d\u043e \u0432\u0434\u0435\u0441\u044f\u0442\u0435\u0440\u043e."

    goto :goto_a

    :cond_10
    const-string v8, " HIGH_X10 means current may be ten times too high."

    :goto_a
    invoke-virtual {v1, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_11
    :goto_b
    const-string v8, " PV_DAY_ABOVE_TOTAL"

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_13

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    if-eqz v7, :cond_12

    const-string v8, "\n\n\u0413\u0435\u043d\u0435\u0440\u0430\u0446\u0456\u044f \u0437\u0430 \u0434\u0435\u043d\u044c \u043f\u0435\u0440\u0435\u0432\u0438\u0449\u0443\u0432\u0430\u043b\u0430 \u0437\u0430\u0433\u0430\u043b\u044c\u043d\u0443. \u0417\u0432\u0456\u0440\u0442\u0435 \u043e\u0431\u0438\u0434\u0432\u0430 \u043b\u0456\u0447\u0438\u043b\u044c\u043d\u0438\u043a\u0438 \u043d\u0430 \u043e\u0434\u043d\u043e\u043c\u0443 \u0456\u043d\u0432\u0435\u0440\u0442\u043e\u0440\u0456."

    goto :goto_c

    :cond_12
    const-string v8, "\n\nDaily generation exceeded lifetime generation. Check both counters on the same inverter."

    :goto_c
    invoke-virtual {v1, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_13
    const-string v8, " BATTERY_CONSISTENT"

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_14

    const-string v8, " PV_COUNTERS_CONSISTENT"

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_16

    :cond_14
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    if-eqz v7, :cond_15

    const-string v8, "\n\n\u041a\u043e\u0434 \u0456\u0437 \u0437\u0430\u043a\u0456\u043d\u0447\u0435\u043d\u043d\u044f\u043c CONSISTENT \u043f\u043e\u0437\u043d\u0430\u0447\u0430\u0454 \u043f\u043e\u0432\u0435\u0440\u043d\u0435\u043d\u043d\u044f \u0434\u043e \u0443\u0437\u0433\u043e\u0434\u0436\u0435\u043d\u0438\u0445 \u043f\u043e\u043a\u0430\u0437\u043d\u0438\u043a\u0456\u0432 \u043f\u0456\u0434 \u0447\u0430\u0441 \u0446\u044c\u043e\u0433\u043e \u0432\u0438\u043c\u0456\u0440\u0443."

    goto :goto_d

    :cond_15
    const-string v8, "\n\nA code ending in CONSISTENT marks readings that agreed again at that time."

    :goto_d
    invoke-virtual {v1, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_16
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    if-eqz v7, :cond_17

    const-string v8, "\u041f\u0435\u0440\u0435\u0433\u043b\u044f\u0434 \u0437\u0432\u0456\u0442\u0443"

    goto :goto_e

    :cond_17
    const-string v8, "Report preview"

    :goto_e
    invoke-virtual {v2, v8}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v8, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "\n\n"

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    if-eqz v7, :cond_18

    const-string v2, "\u0421\u043a\u0430\u0441\u0443\u0432\u0430\u0442\u0438"

    goto :goto_f

    :cond_18
    const-string v2, "Cancel"

    :goto_f
    invoke-virtual {v1, v2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    if-eqz v7, :cond_19

    const-string v1, "\u041f\u043e\u0434\u0456\u043b\u0438\u0442\u0438\u0441\u044f\u2026"

    goto :goto_10

    :cond_19
    const-string v1, "Share\u2026"

    :goto_10
    new-instance v2, La/y0;

    invoke-direct/range {v2 .. v7}, La/y0;-><init>(Lua/tehnika/monitor/MainActivity;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, v3, Lua/tehnika/monitor/MainActivity;->P:Landroid/app/AlertDialog;

    new-instance v1, La/z0;

    invoke-direct {v1, v3}, La/z0;-><init>(Lua/tehnika/monitor/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iget-object v0, v3, Lua/tehnika/monitor/MainActivity;->P:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    goto :goto_11

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :cond_1a
    :goto_11
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
