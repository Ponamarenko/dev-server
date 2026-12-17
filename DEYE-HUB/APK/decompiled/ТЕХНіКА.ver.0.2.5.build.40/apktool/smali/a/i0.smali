.class public final synthetic La/i0;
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

    iput p2, p0, La/i0;->a:I

    iput-object p1, p0, La/i0;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    iget v3, p0, La/i0;->a:I

    packed-switch v3, :pswitch_data_0

    iget-object v0, p0, La/i0;->b:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    iget-boolean v3, v0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-eqz v3, :cond_0

    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->w:La/W0;

    if-eqz v3, :cond_0

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->G()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->v()V

    :cond_0
    const-string v3, "connectivity"

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/ConnectivityManager;

    invoke-static {v3}, Lua/tehnika/monitor/MainActivity;->d(Landroid/net/ConnectivityManager;)Z

    move-result v3

    iget-boolean v4, v0, Lua/tehnika/monitor/MainActivity;->B:Z

    if-ne v4, v3, :cond_1

    goto :goto_1

    :cond_1
    iput-boolean v3, v0, Lua/tehnika/monitor/MainActivity;->B:Z

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->g()V

    iget-boolean v3, v0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v3, :cond_4

    iget-boolean v3, v0, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v3, :cond_4

    iget-boolean v3, v0, Lua/tehnika/monitor/MainActivity;->j:Z

    if-eqz v3, :cond_4

    iget-boolean v3, v0, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v3, :cond_4

    iget-boolean v3, v0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-nez v3, :cond_4

    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->x:La/W0;

    if-eqz v3, :cond_2

    move v1, v2

    :cond_2
    iget-object v2, v0, Lua/tehnika/monitor/MainActivity;->M:La/a;

    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->N:La/a;

    if-nez v1, :cond_4

    if-eqz v2, :cond_4

    if-ne v2, v3, :cond_4

    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->f:La/x0;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, La/x0;->b()V

    goto :goto_0

    :cond_3
    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->e:La/H0;

    invoke-virtual {v1}, La/H0;->j()V

    :goto_0
    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->f()V

    :cond_4
    :goto_1
    return-void

    :pswitch_0
    iget-object v0, p0, La/i0;->b:Ljava/lang/Object;

    check-cast v0, La/r0;

    iget-object v0, v0, La/r0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v1, v0, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v1, :cond_7

    iget-boolean v1, v0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v1, :cond_7

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->L()Z

    move-result v1

    if-eqz v1, :cond_7

    iget-boolean v1, v0, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v1, :cond_7

    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->M:La/a;

    if-nez v1, :cond_5

    goto :goto_3

    :cond_5
    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->f:La/x0;

    if-nez v1, :cond_6

    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->e:La/H0;

    invoke-virtual {v1}, La/H0;->j()V

    goto :goto_2

    :cond_6
    invoke-virtual {v1}, La/x0;->b()V

    :goto_2
    iput-boolean v2, v0, Lua/tehnika/monitor/MainActivity;->j:Z

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->f()V

    :cond_7
    :goto_3
    return-void

    :pswitch_1
    iget-object v0, p0, La/i0;->b:Ljava/lang/Object;

    check-cast v0, La/r0;

    iget-object v0, v0, La/r0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v2, v0, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v2, :cond_b

    iget-boolean v2, v0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v2, :cond_b

    iget-boolean v2, v0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-nez v2, :cond_8

    iget-object v2, v0, Lua/tehnika/monitor/MainActivity;->M:La/a;

    if-nez v2, :cond_8

    goto/16 :goto_4

    :cond_8
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x25

    if-lt v2, v3, :cond_9

    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    const-string v4, "lanAsked"

    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->q()Z

    move-result v3

    if-nez v3, :cond_9

    const-string v3, "android.permission.ACCESS_LOCAL_NETWORK"

    invoke-virtual {v0, v3}, Landroid/app/Activity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_9

    const-string v1, "permission-settings"

    const-string v2, "\u0423\u0432\u0456\u043c\u043a\u043d\u0438 \u0434\u043e\u0441\u0442\u0443\u043f \u0434\u043e \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u0457 \u043c\u0435\u0440\u0435\u0436\u0456 \u0432 \u043d\u0430\u043b\u0430\u0448\u0442\u0443\u0432\u0430\u043d\u043d\u044f\u0445 Android"

    invoke-virtual {v0, v1, v2}, Lua/tehnika/monitor/MainActivity;->J(Ljava/lang/String;Ljava/lang/String;)V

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

    goto :goto_4

    :cond_9
    iget-boolean v3, v0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-eqz v3, :cond_a

    iget-wide v3, v0, Lua/tehnika/monitor/MainActivity;->D:J

    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->m:Ljava/lang/String;

    iget-object v5, v0, Lua/tehnika/monitor/MainActivity;->g:La/I0;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v6

    iget v6, v6, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    invoke-static {v2, v6}, La/I0;->a(II)[Ljava/lang/String;

    move-result-object v2

    new-instance v6, La/P;

    invoke-direct {v6, v0, v3, v4, v1}, La/P;-><init>(Lua/tehnika/monitor/MainActivity;JLjava/lang/String;)V

    invoke-virtual {v5, v2, v6}, La/I0;->b([Ljava/lang/String;Ljava/lang/Runnable;)V

    goto :goto_4

    :cond_a
    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->M:La/a;

    iget-object v4, v0, Lua/tehnika/monitor/MainActivity;->g:La/I0;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v5

    iget v5, v5, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    invoke-static {v2, v5}, La/I0;->a(II)[Ljava/lang/String;

    move-result-object v2

    new-instance v5, La/Q;

    invoke-direct {v5, v0, v3, v1}, La/Q;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v4, v2, v5}, La/I0;->b([Ljava/lang/String;Ljava/lang/Runnable;)V

    :cond_b
    :goto_4
    return-void

    :pswitch_2
    iget-object v2, p0, La/i0;->b:Ljava/lang/Object;

    check-cast v2, La/r0;

    iget-object v2, v2, La/r0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v3, v2, Lua/tehnika/monitor/MainActivity;->l:Z

    const-string v4, "permission-denied"

    if-eqz v3, :cond_c

    invoke-virtual {v2, v1}, Lua/tehnika/monitor/MainActivity;->h(Z)V

    const-string v1, "\u0414\u043e\u0441\u0442\u0443\u043f \u043d\u0435 \u043d\u0430\u0434\u0430\u043d\u043e. \u041f\u043e\u0432\u0442\u043e\u0440\u0438 \u043f\u043e\u0448\u0443\u043a"

    invoke-virtual {v2, v4, v1, v0, v0}, Lua/tehnika/monitor/MainActivity;->p(Ljava/lang/String;Ljava/lang/String;La/B;La/C;)V

    goto :goto_5

    :cond_c
    iget-object v3, v2, Lua/tehnika/monitor/MainActivity;->g:La/I0;

    iput-object v0, v3, La/I0;->b:Ljava/lang/Runnable;

    new-array v0, v1, [Ljava/lang/String;

    iput-object v0, v3, La/I0;->c:[Ljava/lang/String;

    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->f:La/x0;

    if-eqz v0, :cond_d

    invoke-static {v2}, Lua/tehnika/monitor/MainActivity;->b(Lua/tehnika/monitor/MainActivity;)V

    goto :goto_5

    :cond_d
    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->e:La/H0;

    invoke-virtual {v0}, La/H0;->j()V

    iput-boolean v1, v2, Lua/tehnika/monitor/MainActivity;->j:Z

    const-string v0, "\u0414\u043e\u0441\u0442\u0443\u043f \u043d\u0435 \u043d\u0430\u0434\u0430\u043d\u043e. \u041f\u043e\u0432\u0442\u043e\u0440\u0438 \u043f\u0456\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u043d\u044f, \u043a\u043e\u043b\u0438 \u0431\u0443\u0434\u0435\u0448 \u0433\u043e\u0442\u043e\u0432\u0438\u0439"

    invoke-virtual {v2, v4, v0}, Lua/tehnika/monitor/MainActivity;->J(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->o:La/b;

    invoke-virtual {v0}, La/b;->c()V

    :goto_5
    return-void

    :pswitch_3
    iget-object v0, p0, La/i0;->b:Ljava/lang/Object;

    check-cast v0, La/r0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget v1, Lua/tehnika/monitor/MainActivity;->Q:I

    iget-object v0, v0, La/r0;->a:Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->L()Z

    move-result v1

    if-nez v1, :cond_e

    invoke-virtual {v0, v2}, Lua/tehnika/monitor/MainActivity;->h(Z)V

    :cond_e
    return-void

    :pswitch_4
    iget-object v3, p0, La/i0;->b:Ljava/lang/Object;

    check-cast v3, La/r0;

    iget-object v3, v3, La/r0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v4, v3, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v4, :cond_f

    goto :goto_8

    :cond_f
    iput-boolean v2, v3, Lua/tehnika/monitor/MainActivity;->i:Z

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    iget-object v4, v3, Lua/tehnika/monitor/MainActivity;->G:La/D0;

    iget-object v4, v4, La/D0;->a:La/a;

    if-nez v4, :cond_10

    goto :goto_6

    :cond_10
    invoke-static {v4}, Lua/tehnika/monitor/MainActivity;->j(La/a;)Lorg/json/JSONObject;

    move-result-object v0

    :goto_6
    const-string v4, "connection"

    invoke-static {v2, v4, v0}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v0, v3, Lua/tehnika/monitor/MainActivity;->G:La/D0;

    invoke-static {v0}, Lua/tehnika/monitor/MainActivity;->F(La/D0;)Lorg/json/JSONArray;

    move-result-object v0

    const-string v4, "connections"

    invoke-static {v2, v4, v0}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v4, "uk"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_7

    :cond_11
    const-string v4, "en"

    :goto_7
    const-string v0, "language"

    invoke-static {v2, v0, v4}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v0, v3, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    const-string v4, "install022.english"

    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "freshLanguage"

    invoke-static {v2, v1, v0}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v3}, Lua/tehnika/monitor/MainActivity;->n()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "display"

    invoke-static {v2, v1, v0}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "onReady"

    invoke-virtual {v3, v0, v2}, Lua/tehnika/monitor/MainActivity;->o(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v0, v3, Lua/tehnika/monitor/MainActivity;->c:Lorg/json/JSONObject;

    if-eqz v0, :cond_12

    const-string v1, "onSystemInsets"

    invoke-virtual {v3, v1, v0}, Lua/tehnika/monitor/MainActivity;->o(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_12
    invoke-virtual {v3}, Lua/tehnika/monitor/MainActivity;->P()V

    invoke-virtual {v3}, Lua/tehnika/monitor/MainActivity;->f()V

    :goto_8
    return-void

    :pswitch_5
    iget-object v0, p0, La/i0;->b:Ljava/lang/Object;

    check-cast v0, La/r0;

    iget-object v0, v0, La/r0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v1, v0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v1, :cond_13

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.WIFI_SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :cond_13
    return-void

    :pswitch_6
    iget-object v0, p0, La/i0;->b:Ljava/lang/Object;

    check-cast v0, La/r0;

    sget v1, Lua/tehnika/monitor/MainActivity;->Q:I

    iget-object v0, v0, La/r0;->a:Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->L()Z

    move-result v1

    if-nez v1, :cond_15

    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->f:La/x0;

    if-nez v1, :cond_14

    goto :goto_9

    :cond_14
    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->i()V

    invoke-virtual {v0, v2}, Lua/tehnika/monitor/MainActivity;->h(Z)V

    :cond_15
    :goto_9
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
