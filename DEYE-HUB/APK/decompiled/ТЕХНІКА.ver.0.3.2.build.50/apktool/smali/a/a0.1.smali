.class public final synthetic La/a0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/BooleanSupplier;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    iput p2, p0, La/a0;->a:I

    iput-object p1, p0, La/a0;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getAsBoolean()Z
    .locals 5

    iget v0, p0, La/a0;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, La/a0;->b:Ljava/lang/Object;

    check-cast v0, La/S1;

    iget-boolean v1, v0, La/S1;->b:Z

    if-nez v1, :cond_0

    sget-object v1, Lua/tehnika/monitor/WidgetRefresh;->c:La/S1;

    if-ne v1, v0, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v3, v0, La/S1;->a:J

    cmp-long v0, v1, v3

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    :pswitch_0
    iget-object v0, p0, La/a0;->b:Ljava/lang/Object;

    check-cast v0, La/e0;

    invoke-virtual {v0}, La/e0;->s()Z

    move-result v0

    return v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
