.class public final synthetic La/T;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic a:Lua/tehnika/monitor/MainActivity;

.field public final synthetic b:Ljava/util/ArrayList;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Z


# direct methods
.method public synthetic constructor <init>(Lua/tehnika/monitor/MainActivity;Ljava/util/ArrayList;Ljava/lang/String;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/T;->a:Lua/tehnika/monitor/MainActivity;

    iput-object p2, p0, La/T;->b:Ljava/util/ArrayList;

    iput-object p3, p0, La/T;->c:Ljava/lang/String;

    iput-boolean p4, p0, La/T;->d:Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    iget-object p1, p0, La/T;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean p2, p1, Lua/tehnika/monitor/MainActivity;->L:Z

    if-eqz p2, :cond_3

    iget-boolean p2, p1, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz p2, :cond_3

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result p2

    if-nez p2, :cond_3

    invoke-virtual {p1}, Landroid/app/Activity;->isDestroyed()Z

    move-result p2

    if-nez p2, :cond_3

    iget-object p2, p0, La/T;->b:Ljava/util/ArrayList;

    invoke-static {p2}, La/c0;->j(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, La/T;->c:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_2

    :cond_0
    new-instance p2, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEND"

    invoke-direct {p2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "text/plain"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    const-string v1, "android.intent.extra.TEXT"

    invoke-virtual {p2, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    iget-boolean v0, p0, La/T;->d:Z

    if-eqz v0, :cond_1

    :try_start_0
    const-string v1, "\u041f\u043e\u0434\u0456\u043b\u0438\u0442\u0438\u0441\u044f \u0437\u0432\u0456\u0442\u043e\u043c"

    goto :goto_0

    :cond_1
    const-string v1, "Share report"

    :goto_0
    invoke-static {p2, v1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    if-eqz v0, :cond_2

    const-string p2, "\u041d\u0435\u043c\u0430\u0454 \u0434\u043e\u0441\u0442\u0443\u043f\u043d\u0438\u0445 \u0437\u0430\u0441\u0442\u043e\u0441\u0443\u043d\u043a\u0456\u0432"

    goto :goto_1

    :cond_2
    const-string p2, "No sharing apps available"

    :goto_1
    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_3
    :goto_2
    return-void
.end method
