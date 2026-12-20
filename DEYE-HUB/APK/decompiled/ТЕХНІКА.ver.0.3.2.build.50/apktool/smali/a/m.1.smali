.class public final La/m;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field public d:J

.field public e:Z


# direct methods
.method public static c(La/K;J)Z
    .locals 4

    if-eqz p0, :cond_0

    iget-boolean v0, p0, La/K;->d:Z

    if-nez v0, :cond_0

    const-wide/16 v0, 0x0

    iget-wide v2, p0, La/K;->b:J

    cmp-long v0, v2, v0

    if-ltz v0, :cond_0

    cmp-long v0, v2, p1

    if-gtz v0, :cond_0

    sub-long/2addr p1, v2

    const-wide/16 v0, 0x2710

    cmp-long p1, p1, v0

    if-gtz p1, :cond_0

    iget-object p0, p0, La/K;->a:Ljava/lang/Object;

    instance-of p1, p0, Ljava/lang/Number;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->isFinite(D)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public final a(Ljava/util/LinkedHashMap;JLjava/lang/Double;)I
    .locals 10

    iget-boolean v0, p0, La/m;->e:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iput-boolean v1, p0, La/m;->e:Z

    const-string v0, "battery_voltage_sensor"

    invoke-virtual {p1, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/K;

    const-string v2, "battery_current_sensor"

    invoke-virtual {p1, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La/K;

    const-string v3, "battery_power_sensor"

    invoke-virtual {p1, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La/K;

    const-string v4, "battery_operation_mode_select"

    invoke-virtual {p1, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, La/K;

    if-eqz p1, :cond_1

    iget-object p1, p1, La/K;->a:Ljava/lang/Object;

    const-string v4, "No Battery"

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_15

    :cond_1
    invoke-static {v0, p2, p3}, La/m;->c(La/K;J)Z

    move-result p1

    if-eqz p1, :cond_15

    invoke-static {v2, p2, p3}, La/m;->c(La/K;J)Z

    move-result p1

    if-eqz p1, :cond_15

    invoke-static {v3, p2, p3}, La/m;->c(La/K;J)Z

    move-result p1

    if-nez p1, :cond_2

    goto/16 :goto_7

    :cond_2
    iget-wide p1, v0, La/K;->b:J

    iget-wide v4, v2, La/K;->b:J

    iget-wide v6, v3, La/K;->b:J

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    invoke-static {p1, p2, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    iget-wide v4, v2, La/K;->b:J

    iget-wide v6, v3, La/K;->b:J

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    iget-wide v6, v0, La/K;->b:J

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    sub-long v6, v4, p1

    const-wide/16 v8, 0xbb8

    cmp-long p3, v6, v8

    const-wide/high16 v6, -0x8000000000000000L

    if-gtz p3, :cond_13

    iget-wide v8, p0, La/m;->d:J

    cmp-long p1, p1, v8

    if-gtz p1, :cond_3

    goto/16 :goto_6

    :cond_3
    cmp-long p1, v8, v6

    if-eqz p1, :cond_4

    sub-long p1, v4, v8

    const-wide/32 v6, 0x249f0

    cmp-long p1, p1, v6

    if-lez p1, :cond_4

    invoke-virtual {p0}, La/m;->b()V

    :cond_4
    iput-wide v4, p0, La/m;->d:J

    iget-object p1, v0, La/K;->a:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p1

    iget-object p3, v2, La/K;->a:Ljava/lang/Object;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v4

    iget-object p3, v3, La/K;->a:Ljava/lang/Object;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    if-eqz p4, :cond_5

    invoke-virtual {p4}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Double;->isFinite(D)Z

    move-result p3

    if-eqz p3, :cond_5

    invoke-virtual {p4}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p3

    const-wide v8, 0x3f747ae147ae147bL    # 0.005

    mul-double/2addr p3, v8

    invoke-static {v6, v7, p3, p4}, Ljava/lang/Math;->max(DD)D

    move-result-wide p3

    goto :goto_0

    :cond_5
    move-wide p3, v6

    :goto_0
    const-wide/16 v8, 0x0

    cmpg-double v0, p1, v8

    if-lez v0, :cond_12

    mul-double/2addr v6, p1

    invoke-static {v6, v7}, Ljava/lang/Math;->round(D)J

    move-result-wide v6

    const-wide/32 v8, 0xffff

    cmp-long v0, v6, v8

    if-eqz v0, :cond_12

    const-wide/high16 v6, 0x4024000000000000L    # 10.0

    mul-double/2addr v6, p1

    invoke-static {v6, v7}, Ljava/lang/Math;->round(D)J

    move-result-wide v6

    cmp-long v0, v6, v8

    if-eqz v0, :cond_12

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    cmpg-double p3, v6, p3

    if-gez p3, :cond_6

    goto/16 :goto_5

    :cond_6
    mul-double/2addr p1, v4

    invoke-static {p1, p2}, Ljava/lang/Double;->isFinite(D)Z

    move-result p3

    if-nez p3, :cond_7

    invoke-virtual {p0}, La/m;->b()V

    return v1

    :cond_7
    div-double p3, p1, v2

    const-wide v4, 0x3fb3333333333333L    # 0.075

    cmpl-double v0, p3, v4

    const/16 v4, 0x46

    if-ltz v0, :cond_8

    const-wide/high16 v5, 0x3fc0000000000000L    # 0.125

    cmpg-double v0, p3, v5

    if-gtz v0, :cond_8

    const/16 p1, 0x43

    goto :goto_1

    :cond_8
    const-wide/high16 v5, 0x401e000000000000L    # 7.5

    cmpl-double v0, p3, v5

    if-ltz v0, :cond_9

    const-wide/high16 v5, 0x4029000000000000L    # 12.5

    cmpg-double p3, p3, v5

    if-gtz p3, :cond_9

    const/16 p1, 0x44

    goto :goto_1

    :cond_9
    sub-double/2addr p1, v2

    invoke-static {p1, p2}, Ljava/lang/Math;->abs(D)D

    move-result-wide p3

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(D)D

    move-result-wide v5

    const-wide v7, 0x3fd6666666666666L    # 0.35

    mul-double/2addr v5, v7

    const-wide/high16 v7, 0x4044000000000000L    # 40.0

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    cmpl-double p3, p3, v5

    if-lez p3, :cond_a

    const/16 p1, 0x45

    goto :goto_1

    :cond_a
    invoke-static {p1, p2}, Ljava/lang/Math;->abs(D)D

    move-result-wide p1

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(D)D

    move-result-wide p3

    const-wide v2, 0x3fc999999999999aL    # 0.2

    mul-double/2addr p3, v2

    cmpg-double p1, p1, p3

    if-gtz p1, :cond_11

    move p1, v4

    :goto_1
    iget p2, p0, La/m;->a:I

    if-eq p1, p2, :cond_10

    if-nez p2, :cond_b

    if-ne p1, v4, :cond_b

    goto :goto_4

    :cond_b
    iget p2, p0, La/m;->b:I

    if-eq p2, p1, :cond_c

    iput p1, p0, La/m;->b:I

    iput v1, p0, La/m;->c:I

    :cond_c
    iget p2, p0, La/m;->c:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p0, La/m;->c:I

    if-ne p1, v4, :cond_d

    const/4 p3, 0x2

    goto :goto_2

    :cond_d
    const/4 p3, 0x3

    :goto_2
    if-ge p2, p3, :cond_e

    return v1

    :cond_e
    invoke-virtual {p0}, La/m;->b()V

    if-ne p1, v4, :cond_f

    goto :goto_3

    :cond_f
    move v1, p1

    :goto_3
    iput v1, p0, La/m;->a:I

    return p1

    :cond_10
    :goto_4
    invoke-virtual {p0}, La/m;->b()V

    return v1

    :cond_11
    invoke-virtual {p0}, La/m;->b()V

    return v1

    :cond_12
    :goto_5
    invoke-virtual {p0}, La/m;->b()V

    return v1

    :cond_13
    :goto_6
    invoke-virtual {p0}, La/m;->b()V

    iget-wide p1, p0, La/m;->d:J

    cmp-long p1, v4, p1

    if-gez p1, :cond_14

    iput-wide v6, p0, La/m;->d:J

    :cond_14
    return v1

    :cond_15
    :goto_7
    invoke-virtual {p0}, La/m;->b()V

    return v1
.end method

.method public final b()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, La/m;->b:I

    iput v0, p0, La/m;->c:I

    return-void
.end method
