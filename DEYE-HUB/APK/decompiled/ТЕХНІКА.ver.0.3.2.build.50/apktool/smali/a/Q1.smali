.class public final La/Q1;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Z

.field public final b:Z

.field public final c:Ljava/lang/String;

.field public final d:J

.field public final e:Ljava/lang/Double;

.field public final f:Ljava/lang/Double;

.field public final g:Ljava/lang/Double;

.field public final h:Ljava/lang/Double;

.field public final i:Ljava/lang/Double;

.field public final j:Ljava/lang/Double;

.field public final k:Ljava/lang/Double;


# direct methods
.method public constructor <init>(ZJLjava/lang/String;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;ZLjava/lang/Double;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, La/Q1;->a:Z

    iput-wide p2, p0, La/Q1;->d:J

    const-string p1, "sum"

    invoke-virtual {p1, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "first"

    invoke-virtual {p1, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    const-string p1, "single"

    :goto_0
    iput-object p1, p0, La/Q1;->c:Ljava/lang/String;

    iput-boolean p11, p0, La/Q1;->b:Z

    const-wide/high16 p1, 0x3ff0000000000000L    # 1.0

    const-wide p3, 0x416312d000000000L    # 1.0E7

    invoke-static {p5, p1, p2, p3, p4}, La/Q1;->k(Ljava/lang/Double;DD)Ljava/lang/Double;

    move-result-object p5

    iput-object p5, p0, La/Q1;->e:Ljava/lang/Double;

    const-wide v0, -0x3e9ced3000000000L    # -1.0E7

    invoke-static {p6, v0, v1, p3, p4}, La/Q1;->k(Ljava/lang/Double;DD)Ljava/lang/Double;

    move-result-object p5

    iput-object p5, p0, La/Q1;->f:Ljava/lang/Double;

    invoke-static {p7, v0, v1, p3, p4}, La/Q1;->k(Ljava/lang/Double;DD)Ljava/lang/Double;

    move-result-object p5

    iput-object p5, p0, La/Q1;->g:Ljava/lang/Double;

    invoke-static {p8, v0, v1, p3, p4}, La/Q1;->k(Ljava/lang/Double;DD)Ljava/lang/Double;

    move-result-object p5

    iput-object p5, p0, La/Q1;->h:Ljava/lang/Double;

    invoke-static {p9, v0, v1, p3, p4}, La/Q1;->k(Ljava/lang/Double;DD)Ljava/lang/Double;

    move-result-object p3

    iput-object p3, p0, La/Q1;->i:Ljava/lang/Double;

    const/4 p3, 0x0

    const-wide/16 p4, 0x0

    if-eqz p11, :cond_3

    if-eqz p10, :cond_3

    invoke-virtual {p10}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p6

    cmpg-double p6, p6, p4

    if-lez p6, :cond_2

    invoke-virtual {p10}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p6

    const-wide/high16 p8, 0x4059000000000000L    # 100.0

    mul-double/2addr p6, p8

    invoke-static {p6, p7}, Ljava/lang/Math;->round(D)J

    move-result-wide p6

    const-wide/32 p8, 0xffff

    cmp-long p6, p6, p8

    if-eqz p6, :cond_2

    invoke-virtual {p10}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p6

    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    mul-double/2addr p6, v0

    invoke-static {p6, p7}, Ljava/lang/Math;->round(D)J

    move-result-wide p6

    cmp-long p6, p6, p8

    if-nez p6, :cond_3

    :cond_2
    move-object p6, p3

    goto :goto_2

    :cond_3
    if-eqz p11, :cond_4

    const/16 p6, 0x7d0

    goto :goto_1

    :cond_4
    const/16 p6, 0x64

    :goto_1
    int-to-double p6, p6

    invoke-static {p10, p4, p5, p6, p7}, La/Q1;->k(Ljava/lang/Double;DD)Ljava/lang/Double;

    move-result-object p6

    :goto_2
    iput-object p6, p0, La/Q1;->j:Ljava/lang/Double;

    if-eqz p12, :cond_5

    invoke-virtual {p12}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p6

    cmpl-double p4, p6, p4

    if-eqz p4, :cond_6

    invoke-virtual {p12}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p4

    cmpl-double p1, p4, p1

    if-nez p1, :cond_5

    goto :goto_3

    :cond_5
    move-object p12, p3

    :cond_6
    :goto_3
    iput-object p12, p0, La/Q1;->k:Ljava/lang/Double;

    return-void
.end method

.method public static k(Ljava/lang/Double;DD)Ljava/lang/Double;
    .locals 2

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    cmpl-double p1, v0, p1

    if-ltz p1, :cond_0

    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p1

    cmpg-double p1, p1, p3

    if-gtz p1, :cond_0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public final a(J)Z
    .locals 4

    invoke-virtual {p0}, La/Q1;->h()Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide/32 v0, 0xea60

    add-long/2addr v0, p1

    iget-wide v2, p0, La/Q1;->d:J

    cmp-long v0, v2, v0

    if-gtz v0, :cond_0

    const-wide/32 v0, 0x5265c00

    sub-long/2addr p1, v0

    cmp-long p1, v2, p1

    if-lez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final b()Ljava/lang/String;
    .locals 7

    iget-object v0, p0, La/Q1;->h:Ljava/lang/Double;

    if-nez v0, :cond_0

    const-string v0, "\u2014"

    return-object v0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmpl-double v1, v1, v3

    iget-boolean v2, p0, La/Q1;->a:Z

    if-nez v1, :cond_2

    if-eqz v2, :cond_1

    const-string v0, "\u0421\u043f\u043e\u043a\u0456\u0439"

    return-object v0

    :cond_1
    const-string v0, "Idle"

    return-object v0

    :cond_2
    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v5

    cmpg-double v1, v5, v3

    if-gez v1, :cond_4

    if-eqz v2, :cond_3

    const-string v1, "\u0417\u0430\u0440\u044f\u0434"

    goto :goto_0

    :cond_3
    const-string v1, "Charge"

    goto :goto_0

    :cond_4
    if-eqz v2, :cond_5

    const-string v1, "\u0420\u043e\u0437\u0440\u044f\u0434"

    goto :goto_0

    :cond_5
    const-string v1, "Discharge"

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {p0, v0}, La/Q1;->f(Ljava/lang/Double;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final c()Ljava/lang/String;
    .locals 7

    iget-object v0, p0, La/Q1;->j:Ljava/lang/Double;

    if-nez v0, :cond_0

    const-string v0, "\u2014"

    return-object v0

    :cond_0
    iget-boolean v1, p0, La/Q1;->b:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    const-wide/high16 v5, 0x4059000000000000L    # 100.0

    cmpl-double v0, v0, v5

    if-ltz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x1

    :goto_0
    invoke-virtual {p0, v3, v4, v2}, La/Q1;->j(DI)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-boolean v1, p0, La/Q1;->a:Z

    if-eqz v1, :cond_2

    const-string v1, " \u0412"

    goto :goto_1

    :cond_2
    const-string v1, " V"

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_3
    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-virtual {p0, v0, v1, v2}, La/Q1;->j(DI)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final d(JLjava/util/TimeZone;)Ljava/lang/String;
    .locals 6

    invoke-virtual {p0}, La/Q1;->h()Z

    move-result v0

    iget-boolean v1, p0, La/Q1;->a:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0, p1, p2}, La/Q1;->a(J)Z

    move-result v0

    if-nez v0, :cond_1

    if-eqz v1, :cond_0

    const-string p1, "\u0414\u0430\u043d\u0456 \u0437\u0430\u0441\u0442\u0430\u0440\u0456\u043b\u0438. \u041d\u0430\u0442\u0438\u0441\u043d\u0438 \u0441\u0442\u0440\u0456\u043b\u043a\u0443 \u043e\u043d\u043e\u0432\u043b\u0435\u043d\u043d\u044f \u0430\u0431\u043e \u0432\u0456\u0434\u043a\u0440\u0438\u0439 \u0437\u0430\u0441\u0442\u043e\u0441\u0443\u043d\u043e\u043a"

    return-object p1

    :cond_0
    const-string p1, "Readings are out of date. Tap refresh or open the app"

    return-object p1

    :cond_1
    invoke-virtual {p0, p1, p2}, La/Q1;->a(J)Z

    move-result v0

    if-nez v0, :cond_3

    if-eqz v1, :cond_2

    const-string p1, "\u0412\u0456\u0434\u043a\u0440\u0438\u0439 \u0422\u0415\u0425\u041d\u0456\u041a\u0423 \u0434\u043b\u044f \u043e\u043d\u043e\u0432\u043b\u0435\u043d\u043d\u044f"

    return-object p1

    :cond_2
    const-string p1, "Open \u0422\u0415\u0425\u041d\u0456\u041a\u0410 to update"

    return-object p1

    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, La/Q1;->i()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " \u00b7 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, La/Q1;->d:J

    sub-long/2addr p1, v2

    const-wide/32 v4, 0xdbba0

    cmp-long p1, p1, v4

    if-ltz p1, :cond_5

    if-eqz v1, :cond_4

    const-string p1, "\u0417\u0430\u0441\u0442\u0430\u0440\u0456\u043b\u0456 \u0434\u0430\u043d\u0456 "

    goto :goto_0

    :cond_4
    const-string p1, "Outdated reading "

    goto :goto_0

    :cond_5
    if-eqz v1, :cond_6

    const-string p1, "\u041e\u0441\u0442\u0430\u043d\u043d\u0456 \u0434\u0430\u043d\u0456 "

    goto :goto_0

    :cond_6
    const-string p1, "Last reading "

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance p1, Ljava/text/SimpleDateFormat;

    const-string p2, "dd.MM \u00b7 HH:mm"

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {p1, p2, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {p1, p3}, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    new-instance p2, Ljava/util/Date;

    invoke-direct {p2, v2, v3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p1, p2}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v1, :cond_7

    const-string p2, "\u0421\u043e\u043d\u0446\u0435 "

    goto :goto_1

    :cond_7
    const-string p2, "Solar "

    :goto_1
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, La/Q1;->f:Ljava/lang/Double;

    invoke-virtual {p0, p2}, La/Q1;->f(Ljava/lang/Double;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ", "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, La/Q1;->g()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, La/Q1;->e()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v1, :cond_8

    const-string p3, ", \u0410\u041a\u0411 "

    goto :goto_2

    :cond_8
    const-string p3, ", Battery "

    :goto_2
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, La/Q1;->c()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, La/Q1;->b()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v1, :cond_9

    const-string p2, ", \u0414\u0456\u043c "

    goto :goto_3

    :cond_9
    const-string p2, ", Home "

    :goto_3
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, La/Q1;->i:Ljava/lang/Double;

    invoke-virtual {p0, p2}, La/Q1;->f(Ljava/lang/Double;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v1, :cond_a

    const-string p1, "\u0412\u0456\u0434\u043a\u0440\u0438\u0442\u0438 \u0437\u0430\u0441\u0442\u043e\u0441\u0443\u043d\u043e\u043a"

    goto :goto_4

    :cond_a
    const-string p1, "Open the app"

    :goto_4
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final e()Ljava/lang/String;
    .locals 5

    iget-object v0, p0, La/Q1;->g:Ljava/lang/Double;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmpg-double v1, v1, v3

    if-gez v1, :cond_1

    iget-object v1, p0, La/Q1;->k:Ljava/lang/Double;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    cmpl-double v1, v1, v3

    if-eqz v1, :cond_1

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    neg-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {p0, v0}, La/Q1;->f(Ljava/lang/Double;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1
    invoke-virtual {p0, v0}, La/Q1;->f(Ljava/lang/Double;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final f(Ljava/lang/Double;)Ljava/lang/String;
    .locals 14

    new-instance v0, Ljava/lang/StringBuilder;

    iget-boolean v1, p0, La/Q1;->a:Z

    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    const-wide/16 v4, 0x0

    if-nez p1, :cond_0

    const-string v6, "\u2014"

    goto :goto_3

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v6

    cmpl-double v6, v6, v4

    const/4 v7, 0x1

    if-eqz v6, :cond_3

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Math;->abs(D)D

    move-result-wide v8

    cmpg-double v6, v8, v2

    if-gez v6, :cond_3

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v8

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Math;->abs(D)D

    move-result-wide v10

    const-wide/high16 v12, 0x3ff0000000000000L    # 1.0

    cmpg-double v6, v10, v12

    if-gez v6, :cond_1

    goto :goto_0

    :cond_1
    const/4 v7, 0x0

    :goto_0
    invoke-virtual {p0, v8, v9, v7}, La/Q1;->j(DI)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    if-eqz v1, :cond_2

    const-string v7, " \u0412\u0442"

    goto :goto_1

    :cond_2
    const-string v7, " W"

    :goto_1
    invoke-virtual {v6, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_3

    :cond_3
    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v8

    const-wide v10, 0x408f400000000000L    # 1000.0

    div-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->abs(D)D

    move-result-wide v10

    const-wide/high16 v12, 0x4059000000000000L    # 100.0

    cmpl-double v6, v10, v12

    if-ltz v6, :cond_4

    goto :goto_2

    :cond_4
    const/4 v7, 0x2

    :goto_2
    invoke-virtual {p0, v8, v9, v7}, La/Q1;->j(DI)Ljava/lang/String;

    move-result-object v6

    :goto_3
    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v6

    cmpl-double v4, v6, v4

    if-eqz v4, :cond_5

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    cmpg-double p1, v4, v2

    if-gez p1, :cond_5

    goto :goto_5

    :cond_5
    if-eqz v1, :cond_6

    const-string p1, "\u043a\u0412\u0442"

    goto :goto_4

    :cond_6
    const-string p1, "kW"

    :goto_4
    const-string v1, " "

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_6

    :cond_7
    :goto_5
    const-string p1, ""

    :goto_6
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final g()Ljava/lang/String;
    .locals 6

    const-wide/16 v0, 0x0

    iget-boolean v2, p0, La/Q1;->a:Z

    iget-object v3, p0, La/Q1;->k:Ljava/lang/Double;

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    cmpl-double v3, v3, v0

    if-nez v3, :cond_1

    if-eqz v2, :cond_0

    const-string v0, "\u0411\u0435\u0437 \u043c\u0435\u0440\u0435\u0436\u0456"

    return-object v0

    :cond_0
    const-string v0, "Off-grid"

    return-object v0

    :cond_1
    iget-object v3, p0, La/Q1;->g:Ljava/lang/Double;

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    cmpg-double v4, v4, v0

    if-gez v4, :cond_3

    if-eqz v2, :cond_2

    const-string v0, "\u0423 \u043c\u0435\u0440\u0435\u0436\u0443"

    return-object v0

    :cond_2
    const-string v0, "Export"

    return-object v0

    :cond_3
    if-eqz v3, :cond_5

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    cmpl-double v0, v3, v0

    if-lez v0, :cond_5

    if-eqz v2, :cond_4

    const-string v0, "\u0417 \u043c\u0435\u0440\u0435\u0436\u0456"

    return-object v0

    :cond_4
    const-string v0, "Import"

    return-object v0

    :cond_5
    if-eqz v2, :cond_6

    const-string v0, "\u041c\u0435\u0440\u0435\u0436\u0430"

    return-object v0

    :cond_6
    const-string v0, "Grid"

    return-object v0
.end method

.method public final h()Z
    .locals 4

    iget-wide v0, p0, La/Q1;->d:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_1

    iget-object v0, p0, La/Q1;->f:Ljava/lang/Double;

    if-nez v0, :cond_0

    iget-object v0, p0, La/Q1;->g:Ljava/lang/Double;

    if-nez v0, :cond_0

    iget-object v0, p0, La/Q1;->i:Ljava/lang/Double;

    if-nez v0, :cond_0

    iget-object v0, p0, La/Q1;->j:Ljava/lang/Double;

    if-nez v0, :cond_0

    iget-object v0, p0, La/Q1;->h:Ljava/lang/Double;

    if-nez v0, :cond_0

    iget-object v0, p0, La/Q1;->k:Ljava/lang/Double;

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public final i()Ljava/lang/String;
    .locals 3

    const-string v0, "sum"

    iget-object v1, p0, La/Q1;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iget-boolean v2, p0, La/Q1;->a:Z

    if-eqz v0, :cond_1

    if-eqz v2, :cond_0

    const-string v0, "\u0421\u0443\u043c\u0430"

    return-object v0

    :cond_0
    const-string v0, "Total"

    return-object v0

    :cond_1
    const-string v0, "first"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    if-eqz v2, :cond_2

    const-string v0, "\u0406\u043d\u0432\u0435\u0440\u0442\u043e\u0440 1"

    return-object v0

    :cond_2
    const-string v0, "Inverter 1"

    return-object v0

    :cond_3
    const-string v0, "\u0422\u0415\u0425\u041d\u0456\u041a\u0410"

    return-object v0
.end method

.method public final j(DI)Ljava/lang/String;
    .locals 4

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "%."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, "f"

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-wide/16 v1, 0x0

    cmpl-double v3, p1, v1

    if-nez v3, :cond_0

    move-wide p1, v1

    :cond_0
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p3, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x2d

    const/16 p3, 0x2212

    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    iget-boolean p2, p0, La/Q1;->a:Z

    if-eqz p2, :cond_1

    const/16 p2, 0x2e

    const/16 p3, 0x2c

    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    :cond_1
    return-object p1
.end method
