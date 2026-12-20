.class public final synthetic La/S0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:La/X0;


# direct methods
.method public synthetic constructor <init>(La/X0;I)V
    .locals 0

    iput p2, p0, La/S0;->a:I

    iput-object p1, p0, La/S0;->b:La/X0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    iget v3, p0, La/S0;->a:I

    packed-switch v3, :pswitch_data_0

    iget-object v0, p0, La/S0;->b:La/X0;

    iget-object v0, v0, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v1, v0, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v1, :cond_2

    iget-boolean v1, v0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->a0()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-boolean v1, v0, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v1, :cond_2

    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->X:La/y;

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    if-nez v1, :cond_1

    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    invoke-virtual {v1}, La/m1;->n()V

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, La/d1;->b()V

    :goto_0
    iput-boolean v2, v0, Lua/tehnika/monitor/MainActivity;->j:Z

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->n()V

    :cond_2
    :goto_1
    return-void

    :pswitch_0
    iget-object v0, p0, La/S0;->b:La/X0;

    iget-object v0, v0, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v2, v0, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v2, :cond_4

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_2

    :cond_3
    iget-object v2, v0, Lua/tehnika/monitor/MainActivity;->H:La/n1;

    iput-boolean v1, v2, La/n1;->a:Z

    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->g:La/x;

    iget-boolean v1, v1, La/x;->a:Z

    if-nez v1, :cond_4

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->n()V

    :cond_4
    :goto_2
    return-void

    :pswitch_1
    iget-object v0, p0, La/S0;->b:La/X0;

    iget-object v0, v0, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v3, v0, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v3, :cond_8

    iget-boolean v3, v0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v3, :cond_8

    iget-boolean v3, v0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-nez v3, :cond_5

    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->X:La/y;

    if-nez v3, :cond_5

    goto/16 :goto_3

    :cond_5
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x25

    if-lt v3, v4, :cond_6

    iget-object v4, v0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    const-string v5, "lanAsked"

    invoke-interface {v4, v5, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->A()Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "android.permission.ACCESS_LOCAL_NETWORK"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "permission-settings"

    const-string v2, "\u0423\u0432\u0456\u043c\u043a\u043d\u0438 \u0434\u043e\u0441\u0442\u0443\u043f \u0434\u043e \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u0457 \u043c\u0435\u0440\u0435\u0436\u0456 \u0432 \u043d\u0430\u043b\u0430\u0448\u0442\u0443\u0432\u0430\u043d\u043d\u044f\u0445 Android"

    invoke-virtual {v0, v1, v2}, Lua/tehnika/monitor/MainActivity;->Y(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Landroid/content/Intent;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "package:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const-string v3, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v1, v3, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_3

    :cond_6
    iget-boolean v1, v0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-eqz v1, :cond_7

    iget-wide v1, v0, Lua/tehnika/monitor/MainActivity;->J:J

    iget-object v4, v0, Lua/tehnika/monitor/MainActivity;->m:Ljava/lang/String;

    iget-object v5, v0, Lua/tehnika/monitor/MainActivity;->g:La/x;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v6

    iget v6, v6, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    invoke-static {v3, v6}, La/x;->g(II)[Ljava/lang/String;

    move-result-object v3

    new-instance v6, La/w0;

    invoke-direct {v6, v0, v1, v2, v4}, La/w0;-><init>(Lua/tehnika/monitor/MainActivity;JLjava/lang/String;)V

    invoke-virtual {v5, v3, v6}, La/x;->i([Ljava/lang/String;Ljava/lang/Runnable;)V

    goto :goto_3

    :cond_7
    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->X:La/y;

    iget-object v4, v0, Lua/tehnika/monitor/MainActivity;->g:La/x;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v5

    iget v5, v5, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    invoke-static {v3, v5}, La/x;->g(II)[Ljava/lang/String;

    move-result-object v3

    new-instance v5, La/q;

    invoke-direct {v5, v0, v1, v2}, La/q;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v4, v3, v5}, La/x;->i([Ljava/lang/String;Ljava/lang/Runnable;)V

    :cond_8
    :goto_3
    return-void

    :pswitch_2
    iget-object v2, p0, La/S0;->b:La/X0;

    iget-object v2, v2, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v3, v2, Lua/tehnika/monitor/MainActivity;->l:Z

    const-string v4, "permission-denied"

    if-eqz v3, :cond_9

    invoke-virtual {v2, v1}, Lua/tehnika/monitor/MainActivity;->p(Z)V

    const-string v1, "\u0414\u043e\u0441\u0442\u0443\u043f \u043d\u0435 \u043d\u0430\u0434\u0430\u043d\u043e. \u041f\u043e\u0432\u0442\u043e\u0440\u0438 \u043f\u043e\u0448\u0443\u043a"

    invoke-virtual {v2, v4, v1, v0, v0}, Lua/tehnika/monitor/MainActivity;->z(Ljava/lang/String;Ljava/lang/String;La/e0;La/f0;)V

    goto :goto_4

    :cond_9
    iget-object v3, v2, Lua/tehnika/monitor/MainActivity;->g:La/x;

    iput-object v0, v3, La/x;->c:Ljava/lang/Object;

    new-array v0, v1, [Ljava/lang/String;

    iput-object v0, v3, La/x;->d:Ljava/lang/Object;

    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    if-eqz v0, :cond_a

    invoke-static {v2}, Lua/tehnika/monitor/MainActivity;->g(Lua/tehnika/monitor/MainActivity;)V

    goto :goto_4

    :cond_a
    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    invoke-virtual {v0}, La/m1;->n()V

    iput-boolean v1, v2, Lua/tehnika/monitor/MainActivity;->j:Z

    const-string v0, "\u0414\u043e\u0441\u0442\u0443\u043f \u043d\u0435 \u043d\u0430\u0434\u0430\u043d\u043e. \u041f\u043e\u0432\u0442\u043e\u0440\u0438 \u043f\u0456\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u043d\u044f, \u043a\u043e\u043b\u0438 \u0431\u0443\u0434\u0435\u0448 \u0433\u043e\u0442\u043e\u0432\u0438\u0439"

    invoke-virtual {v2, v4, v0}, Lua/tehnika/monitor/MainActivity;->Y(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->q:La/z;

    invoke-virtual {v0}, La/z;->c()V

    :goto_4
    return-void

    :pswitch_3
    iget-object v3, p0, La/S0;->b:La/X0;

    iget-object v4, v3, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v5, v4, Lua/tehnika/monitor/MainActivity;->i:Z

    if-nez v5, :cond_f

    iget-object v5, v4, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    if-eqz v5, :cond_f

    invoke-virtual {v4}, Landroid/app/Activity;->isDestroyed()Z

    move-result v5

    if-eqz v5, :cond_b

    goto/16 :goto_7

    :cond_b
    iput-boolean v2, v4, Lua/tehnika/monitor/MainActivity;->i:Z

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    iget-object v6, v4, Lua/tehnika/monitor/MainActivity;->M:La/w;

    iget-object v6, v6, La/w;->a:Ljava/lang/Object;

    check-cast v6, La/y;

    if-nez v6, :cond_c

    move-object v6, v0

    goto :goto_5

    :cond_c
    invoke-static {v6}, Lua/tehnika/monitor/MainActivity;->s(La/y;)Lorg/json/JSONObject;

    move-result-object v6

    :goto_5
    const-string v7, "connection"

    invoke-static {v5, v7, v6}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v6, v4, Lua/tehnika/monitor/MainActivity;->M:La/w;

    invoke-static {v6}, Lua/tehnika/monitor/MainActivity;->U(La/w;)Lorg/json/JSONArray;

    move-result-object v6

    const-string v7, "connections"

    invoke-static {v5, v7, v6}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v7, "quickSearch"

    invoke-static {v5, v7, v6}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v6

    invoke-virtual {v6, v1}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    const-string v6, "uk"

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    goto :goto_6

    :cond_d
    const-string v6, "en"

    :goto_6
    const-string v1, "language"

    invoke-static {v5, v1, v6}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v4}, Lua/tehnika/monitor/MainActivity;->w()Lorg/json/JSONObject;

    move-result-object v1

    const-string v6, "display"

    invoke-static {v5, v6, v1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v1, La/t0;

    invoke-direct {v1, v3, v2}, La/t0;-><init>(Ljava/lang/Object;I)V

    const-string v2, "onReady"

    invoke-virtual {v4, v2, v5, v1}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;Ljava/lang/Object;La/t0;)V

    invoke-static {v4}, La/Q;->d(Landroid/content/Context;)Z

    move-result v1

    iput-boolean v1, v4, Lua/tehnika/monitor/MainActivity;->d0:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "onWidgetEnabled"

    invoke-virtual {v4, v2, v1, v0}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;Ljava/lang/Object;La/t0;)V

    invoke-virtual {v4}, Lua/tehnika/monitor/MainActivity;->P()V

    iget-object v1, v4, Lua/tehnika/monitor/MainActivity;->c:Lorg/json/JSONObject;

    if-eqz v1, :cond_e

    const-string v2, "onSystemInsets"

    invoke-virtual {v4, v2, v1, v0}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;Ljava/lang/Object;La/t0;)V

    :cond_e
    invoke-virtual {v4}, Lua/tehnika/monitor/MainActivity;->d0()V

    :cond_f
    :goto_7
    return-void

    :pswitch_4
    iget-object v0, p0, La/S0;->b:La/X0;

    iget-object v0, v0, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    invoke-static {v0}, Lua/tehnika/monitor/MainActivity;->f(Lua/tehnika/monitor/MainActivity;)V

    return-void

    :pswitch_5
    iget-object v0, p0, La/S0;->b:La/X0;

    sget v1, Lua/tehnika/monitor/MainActivity;->e0:I

    iget-object v0, v0, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->a0()Z

    move-result v1

    if-nez v1, :cond_11

    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    if-nez v1, :cond_10

    goto :goto_8

    :cond_10
    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->q()V

    invoke-virtual {v0, v2}, Lua/tehnika/monitor/MainActivity;->p(Z)V

    :cond_11
    :goto_8
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
