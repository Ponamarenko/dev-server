.class public final synthetic La/t0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:La/u0;

.field public final synthetic b:I


# direct methods
.method public synthetic constructor <init>(La/u0;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/t0;->a:La/u0;

    iput p2, p0, La/t0;->b:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, La/t0;->a:La/u0;

    iget-object v0, v0, La/u0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    if-eqz v1, :cond_1

    iget-boolean v1, v0, Lua/tehnika/monitor/MainActivity;->i:Z

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "fontPercent"

    iget v3, p0, La/t0;->b:I

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->g()V

    :cond_1
    :goto_0
    return-void
.end method
