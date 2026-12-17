.class public final synthetic La/r0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:La/y0;

.field public final synthetic c:Z


# direct methods
.method public synthetic constructor <init>(La/y0;ZI)V
    .locals 0

    iput p3, p0, La/r0;->a:I

    iput-object p1, p0, La/r0;->b:La/y0;

    iput-boolean p2, p0, La/r0;->c:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    const/4 v0, 0x0

    const/4 v1, 0x0

    iget v2, p0, La/r0;->a:I

    packed-switch v2, :pswitch_data_0

    iget-object v0, p0, La/r0;->b:La/y0;

    iget-boolean v2, p0, La/r0;->c:Z

    iget-object v0, v0, La/y0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v3, v0, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v3, :cond_5

    iget-boolean v3, v0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v3, :cond_5

    iget-boolean v3, v0, Lua/tehnika/monitor/MainActivity;->N:Z

    if-eqz v3, :cond_5

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v3

    if-nez v3, :cond_5

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v3

    if-nez v3, :cond_5

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->R()Z

    move-result v3

    if-nez v3, :cond_5

    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->L:Landroid/app/AlertDialog;

    if-eqz v3, :cond_0

    goto/16 :goto_4

    :cond_0
    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->K:La/I;

    monitor-enter v3

    :try_start_0
    new-instance v4, Ljava/util/ArrayList;

    iget-object v5, v3, La/I;->a:Ljava/lang/Object;

    check-cast v5, Ljava/util/ArrayDeque;

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v3

    invoke-static {v4}, La/I;->h(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object v3

    if-eqz v2, :cond_1

    const-string v5, "\u0414\u043e 100 \u043e\u0441\u0442\u0430\u043d\u043d\u0456\u0445 \u043f\u043e\u0434\u0456\u0439 \u0437\u0430 \u0446\u0435\u0439 \u0441\u0435\u0430\u043d\u0441. \u0412\u0438\u0434\u043d\u043e \u043c\u0456\u0441\u0446\u0435\u0432\u0438\u0439 \u0447\u0430\u0441, \u0442\u0438\u043f \u0437\u2019\u0454\u0434\u043d\u0430\u043d\u043d\u044f \u0442\u0430 \u043f\u0440\u0438\u0447\u0438\u043d\u0438 \u043f\u043e\u043c\u0438\u043b\u043e\u043a. \u0411\u0435\u0437 IP, \u043d\u0430\u0437\u0432 \u043c\u0435\u0440\u0435\u0436, \u0441\u0435\u0440\u0456\u0439\u043d\u0438\u0445 \u043d\u043e\u043c\u0435\u0440\u0456\u0432 \u0456 \u043f\u043e\u043a\u0430\u0437\u043d\u0438\u043a\u0456\u0432. \u041e\u0434\u0435\u0440\u0436\u0443\u0432\u0430\u0447\u0430 \u043e\u0431\u0438\u0440\u0430\u0454\u0448 \u0442\u0438."

    goto :goto_0

    :cond_1
    const-string v5, "Up to 100 recent events from this session with local times, connection types and errors. No IPs, network names, serial numbers or readings. You choose the recipient."

    :goto_0
    new-instance v6, Landroid/app/AlertDialog$Builder;

    invoke-direct {v6, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    if-eqz v2, :cond_2

    const-string v7, "\u041f\u0435\u0440\u0435\u0433\u043b\u044f\u0434 \u0437\u0432\u0456\u0442\u0443"

    goto :goto_1

    :cond_2
    const-string v7, "Report preview"

    :goto_1
    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, "\n\n"

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    if-eqz v2, :cond_3

    const-string v6, "\u0421\u043a\u0430\u0441\u0443\u0432\u0430\u0442\u0438"

    goto :goto_2

    :cond_3
    const-string v6, "Cancel"

    :goto_2
    invoke-virtual {v5, v6, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    if-eqz v2, :cond_4

    const-string v5, "\u041f\u043e\u0434\u0456\u043b\u0438\u0442\u0438\u0441\u044f\u2026"

    goto :goto_3

    :cond_4
    const-string v5, "Share\u2026"

    :goto_3
    new-instance v6, La/X;

    invoke-direct {v6, v0, v4, v3, v2}, La/X;-><init>(Lua/tehnika/monitor/MainActivity;Ljava/util/ArrayList;Ljava/lang/String;Z)V

    invoke-virtual {v1, v5, v6}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    iput-object v1, v0, Lua/tehnika/monitor/MainActivity;->L:Landroid/app/AlertDialog;

    new-instance v2, La/Y;

    invoke-direct {v2, v0}, La/Y;-><init>(Lua/tehnika/monitor/MainActivity;)V

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->L:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    goto :goto_4

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :cond_5
    :goto_4
    return-void

    :pswitch_0
    iget-object v1, p0, La/r0;->b:La/y0;

    sget v2, Lua/tehnika/monitor/MainActivity;->T:I

    iget-object v1, v1, La/y0;->a:Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    iget-boolean v3, p0, La/r0;->c:Z

    const/16 v4, 0x1e

    if-lt v2, v4, :cond_7

    invoke-static {v1}, La/N;->d(Landroid/view/View;)Landroid/view/WindowInsetsController;

    move-result-object v1

    if-eqz v1, :cond_9

    if-eqz v3, :cond_6

    const/16 v0, 0x18

    :cond_6
    invoke-static {v1, v0}, La/N;->f(Landroid/view/WindowInsetsController;I)V

    goto :goto_5

    :cond_7
    invoke-virtual {v1}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v2

    and-int/lit16 v2, v2, -0x2011

    if-eqz v3, :cond_8

    const/16 v0, 0x2010

    :cond_8
    or-int/2addr v0, v2

    invoke-virtual {v1, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    :cond_9
    :goto_5
    return-void

    :pswitch_1
    iget-object v2, p0, La/r0;->b:La/y0;

    iget-boolean v3, p0, La/r0;->c:Z

    iget-object v4, v2, La/y0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v5, v4, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v5, :cond_d

    invoke-virtual {v4}, Lua/tehnika/monitor/MainActivity;->R()Z

    move-result v4

    if-nez v4, :cond_d

    iget-object v2, v2, La/y0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v4, v2, Lua/tehnika/monitor/MainActivity;->k:Z

    if-ne v4, v3, :cond_a

    goto :goto_7

    :cond_a
    iget-object v4, v2, Lua/tehnika/monitor/MainActivity;->K:La/I;

    if-eqz v3, :cond_b

    const/4 v5, 0x4

    goto :goto_6

    :cond_b
    const/4 v5, 0x5

    :goto_6
    invoke-virtual {v4, v5}, La/I;->f(I)V

    invoke-virtual {v2}, Lua/tehnika/monitor/MainActivity;->l()V

    invoke-virtual {v2, v0}, Lua/tehnika/monitor/MainActivity;->k(Z)V

    iput-boolean v3, v2, Lua/tehnika/monitor/MainActivity;->k:Z

    iget-object v4, v2, Lua/tehnika/monitor/MainActivity;->o:La/b;

    invoke-virtual {v4}, La/b;->c()V

    iget-object v4, v2, Lua/tehnika/monitor/MainActivity;->e:La/O0;

    invoke-virtual {v4}, La/O0;->k()V

    iget-object v4, v2, Lua/tehnika/monitor/MainActivity;->g:La/P0;

    iput-object v1, v4, La/P0;->c:Ljava/lang/Object;

    new-array v5, v0, [Ljava/lang/String;

    iput-object v5, v4, La/P0;->d:Ljava/lang/Object;

    if-nez v3, :cond_d

    iput-object v1, v2, Lua/tehnika/monitor/MainActivity;->Q:La/a;

    iput-object v1, v2, Lua/tehnika/monitor/MainActivity;->x:La/h1;

    iget-object v1, v2, Lua/tehnika/monitor/MainActivity;->I:La/I;

    iget-object v1, v1, La/I;->b:Ljava/lang/Object;

    check-cast v1, La/a;

    iput-object v1, v2, Lua/tehnika/monitor/MainActivity;->O:La/a;

    iput-object v1, v2, Lua/tehnika/monitor/MainActivity;->P:La/a;

    iget-object v1, v2, Lua/tehnika/monitor/MainActivity;->O:La/a;

    if-eqz v1, :cond_c

    const/4 v0, 0x1

    :cond_c
    iput-boolean v0, v2, Lua/tehnika/monitor/MainActivity;->j:Z

    invoke-virtual {v2}, Lua/tehnika/monitor/MainActivity;->i()V

    :cond_d
    :goto_7
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
