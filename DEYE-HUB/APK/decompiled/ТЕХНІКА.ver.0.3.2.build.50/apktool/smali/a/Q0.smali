.class public final synthetic La/Q0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:La/X0;

.field public final synthetic c:I


# direct methods
.method public synthetic constructor <init>(La/X0;II)V
    .locals 0

    iput p3, p0, La/Q0;->a:I

    iput-object p1, p0, La/Q0;->b:La/X0;

    iput p2, p0, La/Q0;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    iget v0, p0, La/Q0;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, La/Q0;->b:La/X0;

    iget-object v0, v0, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v1, v0, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v1, :cond_4

    iget-boolean v1, v0, Lua/tehnika/monitor/MainActivity;->R:Z

    if-eqz v1, :cond_4

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_4

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->V:La/C1;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget v4, p0, La/Q0;->c:I

    invoke-virtual {v1, v4, v2, v3}, La/C1;->a(IJ)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne v4, v1, :cond_2

    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    move v1, v2

    :goto_0
    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    const-string v4, "screen.always"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eq v1, v2, :cond_3

    iget-object v2, v0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v4, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_3
    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->P()V

    :cond_4
    :goto_1
    return-void

    :pswitch_0
    iget-object v0, p0, La/Q0;->b:La/X0;

    iget-object v0, v0, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    if-eqz v1, :cond_6

    iget-boolean v1, v0, Lua/tehnika/monitor/MainActivity;->i:Z

    if-nez v1, :cond_5

    goto :goto_2

    :cond_5
    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "fontPercent"

    iget v3, p0, La/Q0;->c:I

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->m()V

    :cond_6
    :goto_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
