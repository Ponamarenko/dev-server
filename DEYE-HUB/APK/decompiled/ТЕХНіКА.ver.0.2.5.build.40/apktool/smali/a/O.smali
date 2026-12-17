.class public final synthetic La/O;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# instance fields
.field public final synthetic a:Lua/tehnika/monitor/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lua/tehnika/monitor/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/O;->a:Lua/tehnika/monitor/MainActivity;

    return-void
.end method


# virtual methods
.method public final onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 11

    sget v0, Lua/tehnika/monitor/MainActivity;->Q:I

    iget-object v0, p0, La/O;->a:Lua/tehnika/monitor/MainActivity;

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v2, 0x0

    const/16 v3, 0x1e

    if-lt v1, v3, :cond_0

    invoke-static {}, La/J;->h()I

    move-result v4

    invoke-static {}, La/J;->a()I

    move-result v5

    or-int/2addr v4, v5

    invoke-static {p2, v4}, La/J;->b(Landroid/view/WindowInsets;I)Landroid/graphics/Insets;

    move-result-object v4

    invoke-static {v4}, La/K;->a(Landroid/graphics/Insets;)I

    move-result v5

    invoke-static {v4}, La/K;->c(Landroid/graphics/Insets;)I

    move-result v6

    invoke-static {v4}, La/K;->e(Landroid/graphics/Insets;)I

    move-result v7

    invoke-static {v4}, La/K;->f(Landroid/graphics/Insets;)I

    move-result v4

    invoke-static {}, La/J;->g()I

    move-result v8

    invoke-static {p2, v8}, La/J;->b(Landroid/view/WindowInsets;I)Landroid/graphics/Insets;

    move-result-object v8

    invoke-static {v8}, La/K;->f(Landroid/graphics/Insets;)I

    move-result v8

    goto :goto_1

    :cond_0
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I

    move-result v5

    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v6

    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I

    move-result v7

    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v4

    invoke-virtual {p2}, Landroid/view/WindowInsets;->getStableInsetBottom()I

    move-result v8

    invoke-static {v4, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    if-le v4, v8, :cond_1

    goto :goto_0

    :cond_1
    move v4, v2

    :goto_0
    move v10, v8

    move v8, v4

    move v4, v10

    :goto_1
    if-le v8, v4, :cond_2

    const/4 v9, 0x1

    goto :goto_2

    :cond_2
    move v9, v2

    :goto_2
    if-eqz v9, :cond_3

    goto :goto_3

    :cond_3
    move v8, v2

    :goto_3
    invoke-virtual {p1, v2, v2, v2, v8}, Landroid/view/View;->setPadding(IIII)V

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    iput-object p1, v0, Lua/tehnika/monitor/MainActivity;->c:Lorg/json/JSONObject;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v8, "top"

    invoke-static {p1, v8, v6}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object p1, v0, Lua/tehnika/monitor/MainActivity;->c:Lorg/json/JSONObject;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-string v6, "left"

    invoke-static {p1, v6, v5}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object p1, v0, Lua/tehnika/monitor/MainActivity;->c:Lorg/json/JSONObject;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-string v6, "right"

    invoke-static {p1, v6, v5}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object p1, v0, Lua/tehnika/monitor/MainActivity;->c:Lorg/json/JSONObject;

    if-eqz v9, :cond_4

    goto :goto_4

    :cond_4
    move v2, v4

    :goto_4
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v4, "bottom"

    invoke-static {p1, v4, v2}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object p1, v0, Lua/tehnika/monitor/MainActivity;->c:Lorg/json/JSONObject;

    const-string v2, "onSystemInsets"

    invoke-virtual {v0, v2, p1}, Lua/tehnika/monitor/MainActivity;->o(Ljava/lang/String;Ljava/lang/Object;)V

    if-lt v1, v3, :cond_5

    invoke-static {}, La/J;->c()Landroid/view/WindowInsets;

    move-result-object p1

    return-object p1

    :cond_5
    invoke-virtual {p2}, Landroid/view/WindowInsets;->consumeSystemWindowInsets()Landroid/view/WindowInsets;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/WindowInsets;->consumeStableInsets()Landroid/view/WindowInsets;

    move-result-object p1

    const/16 p2, 0x1c

    if-lt v1, p2, :cond_6

    invoke-static {p1}, La/L;->a(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p1

    :cond_6
    return-object p1
.end method
