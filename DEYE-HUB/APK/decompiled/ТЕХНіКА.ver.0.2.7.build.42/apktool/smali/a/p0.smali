.class public final synthetic La/p0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    iput p2, p0, La/p0;->a:I

    iput-object p1, p0, La/p0;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    iget v3, p0, La/p0;->a:I

    packed-switch v3, :pswitch_data_0

    iget-object v0, p0, La/p0;->b:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    iget-boolean v3, v0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-eqz v3, :cond_1

    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->w:La/i1;

    if-nez v3, :cond_0

    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->z:La/g1;

    if-eqz v3, :cond_1

    :cond_0
    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->M()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->A()V

    :cond_1
    const-string v3, "connectivity"

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/ConnectivityManager;

    invoke-static {v3}, Lua/tehnika/monitor/MainActivity;->g(Landroid/net/ConnectivityManager;)Z

    move-result v3

    iget-boolean v4, v0, Lua/tehnika/monitor/MainActivity;->D:Z

    if-ne v4, v3, :cond_2

    goto :goto_5

    :cond_2
    iput-boolean v3, v0, Lua/tehnika/monitor/MainActivity;->D:Z

    iget-object v4, v0, Lua/tehnika/monitor/MainActivity;->K:La/I;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v3, :cond_3

    const/16 v3, 0x10

    goto :goto_0

    :cond_3
    const/16 v3, 0x11

    :goto_0
    invoke-virtual {v4, v3}, La/I;->f(I)V

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->j()V

    iget-boolean v3, v0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v3, :cond_8

    iget-boolean v3, v0, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v3, :cond_8

    iget-boolean v3, v0, Lua/tehnika/monitor/MainActivity;->j:Z

    if-eqz v3, :cond_8

    iget-boolean v3, v0, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v3, :cond_8

    iget-boolean v3, v0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-nez v3, :cond_8

    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->x:La/h1;

    if-eqz v3, :cond_4

    move v3, v1

    goto :goto_1

    :cond_4
    move v3, v2

    :goto_1
    iget-object v4, v0, Lua/tehnika/monitor/MainActivity;->O:La/a;

    iget-object v5, v0, Lua/tehnika/monitor/MainActivity;->P:La/a;

    if-nez v3, :cond_5

    if-eqz v4, :cond_5

    if-ne v4, v5, :cond_5

    goto :goto_3

    :cond_5
    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->o:La/b;

    iget-object v4, v0, Lua/tehnika/monitor/MainActivity;->x:La/h1;

    if-eqz v4, :cond_6

    goto :goto_2

    :cond_6
    move v1, v2

    :goto_2
    iget-object v2, v0, Lua/tehnika/monitor/MainActivity;->O:La/a;

    invoke-virtual {v3, v2, v1}, La/b;->d(La/a;Z)Z

    move-result v1

    if-eqz v1, :cond_8

    :goto_3
    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->f:La/F0;

    if-eqz v1, :cond_7

    invoke-virtual {v1}, La/F0;->b()V

    goto :goto_4

    :cond_7
    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->e:La/O0;

    invoke-virtual {v1}, La/O0;->k()V

    :goto_4
    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->i()V

    :cond_8
    :goto_5
    return-void

    :pswitch_0
    iget-object v0, p0, La/p0;->b:Ljava/lang/Object;

    check-cast v0, La/y0;

    iget-object v0, v0, La/y0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v2, v0, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v2, :cond_b

    iget-boolean v2, v0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v2, :cond_b

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->R()Z

    move-result v2

    if-eqz v2, :cond_b

    iget-boolean v2, v0, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v2, :cond_b

    iget-object v2, v0, Lua/tehnika/monitor/MainActivity;->O:La/a;

    if-nez v2, :cond_9

    goto :goto_7

    :cond_9
    iget-object v2, v0, Lua/tehnika/monitor/MainActivity;->f:La/F0;

    if-nez v2, :cond_a

    iget-object v2, v0, Lua/tehnika/monitor/MainActivity;->e:La/O0;

    invoke-virtual {v2}, La/O0;->k()V

    goto :goto_6

    :cond_a
    invoke-virtual {v2}, La/F0;->b()V

    :goto_6
    iput-boolean v1, v0, Lua/tehnika/monitor/MainActivity;->j:Z

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->i()V

    :cond_b
    :goto_7
    return-void

    :pswitch_1
    iget-object v0, p0, La/p0;->b:Ljava/lang/Object;

    check-cast v0, La/y0;

    iget-object v0, v0, La/y0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v1, v0, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v1, :cond_f

    iget-boolean v1, v0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v1, :cond_f

    iget-boolean v1, v0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-nez v1, :cond_c

    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->O:La/a;

    if-nez v1, :cond_c

    goto/16 :goto_8

    :cond_c
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x25

    if-lt v1, v3, :cond_d

    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    const-string v4, "lanAsked"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_d

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->v()Z

    move-result v3

    if-nez v3, :cond_d

    const-string v3, "android.permission.ACCESS_LOCAL_NETWORK"

    invoke-virtual {v0, v3}, Landroid/app/Activity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_d

    const-string v1, "permission-settings"

    const-string v2, "\u0423\u0432\u0456\u043c\u043a\u043d\u0438 \u0434\u043e\u0441\u0442\u0443\u043f \u0434\u043e \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u0457 \u043c\u0435\u0440\u0435\u0436\u0456 \u0432 \u043d\u0430\u043b\u0430\u0448\u0442\u0443\u0432\u0430\u043d\u043d\u044f\u0445 Android"

    invoke-virtual {v0, v1, v2}, Lua/tehnika/monitor/MainActivity;->P(Ljava/lang/String;Ljava/lang/String;)V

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

    goto :goto_8

    :cond_d
    iget-boolean v3, v0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-eqz v3, :cond_e

    iget-wide v2, v0, Lua/tehnika/monitor/MainActivity;->F:J

    iget-object v4, v0, Lua/tehnika/monitor/MainActivity;->m:Ljava/lang/String;

    iget-object v5, v0, Lua/tehnika/monitor/MainActivity;->g:La/P0;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v6

    iget v6, v6, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    invoke-static {v1, v6}, La/P0;->d(II)[Ljava/lang/String;

    move-result-object v1

    new-instance v6, La/U;

    invoke-direct {v6, v0, v2, v3, v4}, La/U;-><init>(Lua/tehnika/monitor/MainActivity;JLjava/lang/String;)V

    invoke-virtual {v5, v1, v6}, La/P0;->e([Ljava/lang/String;Ljava/lang/Runnable;)V

    goto :goto_8

    :cond_e
    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->O:La/a;

    iget-object v4, v0, Lua/tehnika/monitor/MainActivity;->g:La/P0;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v5

    iget v5, v5, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    invoke-static {v1, v5}, La/P0;->d(II)[Ljava/lang/String;

    move-result-object v1

    new-instance v5, La/V;

    invoke-direct {v5, v0, v3, v2}, La/V;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v4, v1, v5}, La/P0;->e([Ljava/lang/String;Ljava/lang/Runnable;)V

    :cond_f
    :goto_8
    return-void

    :pswitch_2
    iget-object v1, p0, La/p0;->b:Ljava/lang/Object;

    check-cast v1, La/y0;

    iget-object v1, v1, La/y0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v3, v1, Lua/tehnika/monitor/MainActivity;->l:Z

    const-string v4, "permission-denied"

    if-eqz v3, :cond_10

    invoke-virtual {v1, v2}, Lua/tehnika/monitor/MainActivity;->k(Z)V

    const-string v2, "\u0414\u043e\u0441\u0442\u0443\u043f \u043d\u0435 \u043d\u0430\u0434\u0430\u043d\u043e. \u041f\u043e\u0432\u0442\u043e\u0440\u0438 \u043f\u043e\u0448\u0443\u043a"

    invoke-virtual {v1, v4, v2, v0, v0}, Lua/tehnika/monitor/MainActivity;->u(Ljava/lang/String;Ljava/lang/String;La/D;La/E;)V

    goto :goto_9

    :cond_10
    iget-object v3, v1, Lua/tehnika/monitor/MainActivity;->g:La/P0;

    iput-object v0, v3, La/P0;->c:Ljava/lang/Object;

    new-array v0, v2, [Ljava/lang/String;

    iput-object v0, v3, La/P0;->d:Ljava/lang/Object;

    iget-object v0, v1, Lua/tehnika/monitor/MainActivity;->f:La/F0;

    if-eqz v0, :cond_11

    invoke-static {v1}, Lua/tehnika/monitor/MainActivity;->d(Lua/tehnika/monitor/MainActivity;)V

    goto :goto_9

    :cond_11
    iget-object v0, v1, Lua/tehnika/monitor/MainActivity;->e:La/O0;

    invoke-virtual {v0}, La/O0;->k()V

    iput-boolean v2, v1, Lua/tehnika/monitor/MainActivity;->j:Z

    const-string v0, "\u0414\u043e\u0441\u0442\u0443\u043f \u043d\u0435 \u043d\u0430\u0434\u0430\u043d\u043e. \u041f\u043e\u0432\u0442\u043e\u0440\u0438 \u043f\u0456\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u043d\u044f, \u043a\u043e\u043b\u0438 \u0431\u0443\u0434\u0435\u0448 \u0433\u043e\u0442\u043e\u0432\u0438\u0439"

    invoke-virtual {v1, v4, v0}, Lua/tehnika/monitor/MainActivity;->P(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v1, Lua/tehnika/monitor/MainActivity;->o:La/b;

    invoke-virtual {v0}, La/b;->c()V

    :goto_9
    return-void

    :pswitch_3
    iget-object v0, p0, La/p0;->b:Ljava/lang/Object;

    check-cast v0, La/y0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget v2, Lua/tehnika/monitor/MainActivity;->T:I

    iget-object v0, v0, La/y0;->a:Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->R()Z

    move-result v2

    if-nez v2, :cond_12

    invoke-virtual {v0, v1}, Lua/tehnika/monitor/MainActivity;->k(Z)V

    :cond_12
    return-void

    :pswitch_4
    iget-object v3, p0, La/p0;->b:Ljava/lang/Object;

    check-cast v3, La/y0;

    iget-object v3, v3, La/y0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v4, v3, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v4, :cond_13

    goto/16 :goto_c

    :cond_13
    iput-boolean v1, v3, Lua/tehnika/monitor/MainActivity;->i:Z

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    iget-object v4, v3, Lua/tehnika/monitor/MainActivity;->I:La/I;

    iget-object v4, v4, La/I;->b:Ljava/lang/Object;

    check-cast v4, La/a;

    if-nez v4, :cond_14

    goto :goto_a

    :cond_14
    invoke-static {v4}, Lua/tehnika/monitor/MainActivity;->n(La/a;)Lorg/json/JSONObject;

    move-result-object v0

    :goto_a
    const-string v4, "connection"

    invoke-static {v1, v4, v0}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v0, v3, Lua/tehnika/monitor/MainActivity;->I:La/I;

    invoke-static {v0}, Lua/tehnika/monitor/MainActivity;->L(La/I;)Lorg/json/JSONArray;

    move-result-object v0

    const-string v4, "connections"

    invoke-static {v1, v4, v0}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v4, "uk"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_b

    :cond_15
    const-string v4, "en"

    :goto_b
    const-string v0, "language"

    invoke-static {v1, v0, v4}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v0, v3, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    const-string v4, "install022.english"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v2, "freshLanguage"

    invoke-static {v1, v2, v0}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v3}, Lua/tehnika/monitor/MainActivity;->r()Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "display"

    invoke-static {v1, v2, v0}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "onReady"

    invoke-virtual {v3, v0, v1}, Lua/tehnika/monitor/MainActivity;->s(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v0, v3, Lua/tehnika/monitor/MainActivity;->c:Lorg/json/JSONObject;

    if-eqz v0, :cond_16

    const-string v1, "onSystemInsets"

    invoke-virtual {v3, v1, v0}, Lua/tehnika/monitor/MainActivity;->s(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_16
    invoke-virtual {v3}, Lua/tehnika/monitor/MainActivity;->V()V

    invoke-virtual {v3}, Lua/tehnika/monitor/MainActivity;->i()V

    :goto_c
    return-void

    :pswitch_5
    iget-object v0, p0, La/p0;->b:Ljava/lang/Object;

    check-cast v0, La/y0;

    iget-object v0, v0, La/y0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v3, v0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v3, :cond_19

    iget-boolean v3, v0, Lua/tehnika/monitor/MainActivity;->N:Z

    if-nez v3, :cond_17

    goto :goto_e

    :cond_17
    const-string v3, "android.settings.WIFI_SETTINGS"

    const-string v4, "android.settings.WIRELESS_SETTINGS"

    const-string v5, "android.settings.SETTINGS"

    filled-new-array {v3, v4, v5}, [Ljava/lang/String;

    move-result-object v3

    :goto_d
    const/4 v4, 0x3

    if-lt v2, v4, :cond_18

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v2, "onWifiSettingsUnavailable"

    invoke-virtual {v0, v2, v1}, Lua/tehnika/monitor/MainActivity;->s(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_e

    :cond_18
    aget-object v4, v3, v2

    :try_start_0
    new-instance v5, Landroid/content/Intent;

    invoke-direct {v5, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_e

    :catch_0
    add-int/2addr v2, v1

    goto :goto_d

    :cond_19
    :goto_e
    return-void

    :pswitch_6
    iget-object v0, p0, La/p0;->b:Ljava/lang/Object;

    check-cast v0, La/y0;

    sget v2, Lua/tehnika/monitor/MainActivity;->T:I

    iget-object v0, v0, La/y0;->a:Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->R()Z

    move-result v2

    if-nez v2, :cond_1b

    iget-object v2, v0, Lua/tehnika/monitor/MainActivity;->f:La/F0;

    if-nez v2, :cond_1a

    goto :goto_f

    :cond_1a
    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->l()V

    invoke-virtual {v0, v1}, Lua/tehnika/monitor/MainActivity;->k(Z)V

    :cond_1b
    :goto_f
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
