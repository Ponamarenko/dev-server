.class public final La/P;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final d:Ljava/util/HashMap;


# instance fields
.field public final a:Landroid/graphics/Canvas;

.field public final b:Landroid/content/Context;

.field public final c:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, La/P;->d:Ljava/util/HashMap;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/graphics/Canvas;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, La/P;->c:Landroid/graphics/Paint;

    iput-object p2, p0, La/P;->a:Landroid/graphics/Canvas;

    iput-object p1, p0, La/P;->b:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final a(DDDDDDI)V
    .locals 2

    invoke-virtual {p0, p13}, La/P;->e(I)V

    move-wide v0, p9

    iget-object p9, p0, La/P;->c:Landroid/graphics/Paint;

    sget-object p10, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p9, p10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    double-to-float p10, p11

    invoke-virtual {p9, p10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object p10, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p9, p10}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    sub-double p10, p1, p5

    double-to-float p10, p10

    sub-double p11, p3, p5

    double-to-float p11, p11

    add-double/2addr p1, p5

    double-to-float p1, p1

    add-double/2addr p3, p5

    double-to-float p5, p3

    double-to-float p6, p7

    double-to-float p7, v0

    move p4, p1

    iget-object p1, p0, La/P;->a:Landroid/graphics/Canvas;

    const/4 p8, 0x0

    move p2, p10

    move p3, p11

    invoke-virtual/range {p1 .. p9}, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V

    return-void
.end method

.method public final b(DDDDDIIID)V
    .locals 17

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-wide/from16 v3, p3

    move/from16 v10, p11

    move-wide/from16 v13, p14

    invoke-virtual {v0, v10}, La/P;->e(I)V

    iget-object v15, v0, La/P;->c:Landroid/graphics/Paint;

    move/from16 v11, p12

    if-eq v10, v11, :cond_0

    const/4 v5, -0x1

    invoke-virtual {v15, v5}, Landroid/graphics/Paint;->setColor(I)V

    new-instance v5, Landroid/graphics/LinearGradient;

    double-to-float v6, v1

    double-to-float v7, v3

    const-wide v8, 0x3fcc28f5c28f5c29L    # 0.22

    mul-double v8, v8, p5

    add-double/2addr v8, v1

    double-to-float v8, v8

    move-object v9, v5

    move v12, v6

    add-double v5, v3, p7

    double-to-float v5, v5

    move v6, v12

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v16, v9

    move v9, v5

    move-object/from16 v5, v16

    invoke-direct/range {v5 .. v12}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v15, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    :cond_0
    new-instance v5, Landroid/graphics/RectF;

    double-to-float v6, v1

    double-to-float v7, v3

    add-double v1, v1, p5

    double-to-float v1, v1

    add-double v2, v3, p7

    double-to-float v2, v2

    invoke-direct {v5, v6, v7, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-wide/from16 v1, p9

    double-to-float v1, v1

    iget-object v2, v0, La/P;->a:Landroid/graphics/Canvas;

    invoke-virtual {v2, v5, v1, v1, v15}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const-wide/16 v3, 0x0

    cmpl-double v3, v13, v3

    if-lez v3, :cond_1

    move/from16 v3, p13

    invoke-virtual {v0, v3}, La/P;->e(I)V

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v15, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    double-to-float v3, v13

    invoke-virtual {v15, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    invoke-virtual {v2, v5, v1, v1, v15}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_1
    return-void
.end method

.method public final c(DDDI)V
    .locals 3

    const/4 v0, -0x1

    invoke-virtual {p0, v0}, La/P;->e(I)V

    iget-object v0, p0, La/P;->c:Landroid/graphics/Paint;

    move-wide v1, p1

    new-instance p1, Landroid/graphics/RadialGradient;

    double-to-float p2, v1

    double-to-float p3, p3

    double-to-float p4, p5

    const p5, 0xffffff

    and-int p6, p7, p5

    move p5, p7

    sget-object p7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {p1 .. p7}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object p1, p0, La/P;->a:Landroid/graphics/Canvas;

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public final d(Ljava/lang/String;DDDZDD)V
    .locals 10

    move-wide/from16 v1, p6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "widget/"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p8, :cond_0

    const-string p1, "-night.png"

    goto :goto_0

    :cond_0
    const-string p1, "-day.png"

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, La/P;->d:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Bitmap;

    const/4 v4, 0x0

    if-nez v3, :cond_4

    :try_start_0
    iget-object v5, p0, La/P;->b:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v5

    invoke-virtual {v5, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-static {v5}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v0, p1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v5, :cond_4

    :try_start_2
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    move-object p1, v0

    move-object v0, v4

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object p1, v0

    if-eqz v5, :cond_1

    :try_start_3
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    goto :goto_1

    :catchall_2
    move-exception v0

    move-object v9, v0

    move-object v0, p1

    move-object p1, v9

    goto :goto_2

    :cond_1
    :goto_1
    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :goto_2
    if-eqz v0, :cond_3

    if-eq v0, p1, :cond_2

    :try_start_4
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    move-object p1, v0

    :cond_3
    throw p1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    :cond_4
    :goto_3
    if-nez v3, :cond_5

    goto :goto_4

    :cond_5
    const/4 p1, -0x1

    invoke-virtual {p0, p1}, La/P;->e(I)V

    iget-object p1, p0, La/P;->c:Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v5, v1

    sub-double/2addr p2, v5

    double-to-float p2, p2

    sub-double v5, p4, v5

    double-to-float p3, v5

    const-wide/16 v5, 0x0

    cmpl-double v5, p9, v5

    if-gtz v5, :cond_6

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    cmpg-double v5, p11, v5

    if-ltz v5, :cond_6

    const/4 v0, 0x0

    :cond_6
    iget-object v5, p0, La/P;->a:Landroid/graphics/Canvas;

    if-eqz v0, :cond_7

    invoke-virtual {v5}, Landroid/graphics/Canvas;->save()I

    mul-double v6, v1, p9

    double-to-float v6, v6

    add-float/2addr v6, p2

    mul-double v7, v1, p11

    double-to-float v7, v7

    add-float/2addr v7, p2

    double-to-float v8, v1

    add-float/2addr v8, p3

    invoke-virtual {v5, v6, p3, v7, v8}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    :cond_7
    new-instance v6, Landroid/graphics/RectF;

    double-to-float v1, v1

    add-float v2, p2, v1

    add-float/2addr v1, p3

    invoke-direct {v6, p2, p3, v2, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v5, v3, v4, v6, p1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    if-eqz v0, :cond_8

    invoke-virtual {v5}, Landroid/graphics/Canvas;->restore()V

    :cond_8
    :goto_4
    return-void
.end method

.method public final e(I)V
    .locals 2

    iget-object v0, p0, La/P;->c:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->reset()V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method public final f(Ljava/lang/String;DDDDIZI)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    move-wide/from16 v4, p4

    move-wide/from16 v6, p6

    move-wide/from16 v8, p8

    move/from16 v10, p10

    invoke-virtual {v0, v10}, La/P;->e(I)V

    iget-object v10, v0, La/P;->c:Landroid/graphics/Paint;

    if-eqz p11, :cond_0

    sget-object v11, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    goto :goto_0

    :cond_0
    sget-object v11, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    :goto_0
    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    double-to-float v11, v6

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setTextSize(F)V

    if-gez p12, :cond_1

    sget-object v12, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    goto :goto_1

    :cond_1
    if-lez p12, :cond_2

    sget-object v12, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    goto :goto_1

    :cond_2
    sget-object v12, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    :goto_1
    invoke-virtual {v10, v12}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/16 v12, 0x20

    invoke-virtual {v1, v12}, Ljava/lang/String;->indexOf(I)I

    move-result v12

    iget-object v13, v0, La/P;->a:Landroid/graphics/Canvas;

    const/high16 v14, 0x3f000000    # 0.5f

    if-eqz p11, :cond_3

    if-nez p12, :cond_3

    if-lez v12, :cond_3

    add-int/lit8 v15, v12, -0x1

    invoke-virtual {v1, v15}, Ljava/lang/String;->charAt(I)C

    move-result v15

    invoke-static {v15}, Ljava/lang/Character;->isDigit(C)Z

    move-result v15

    if-eqz v15, :cond_3

    const/4 v6, 0x0

    invoke-virtual {v1, v6, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    add-int/lit8 v12, v12, 0x1

    invoke-virtual {v1, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10, v6}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v7

    const v12, 0x3e23d70a

    mul-float/2addr v12, v11

    const v15, 0x3f2147ae

    mul-float/2addr v15, v11

    invoke-virtual {v10, v15}, Landroid/graphics/Paint;->setTextSize(F)V

    add-float/2addr v7, v12

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v12

    add-float/2addr v12, v7

    double-to-float v8, v8

    div-float/2addr v8, v12

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-static {v9, v8}, Ljava/lang/Math;->min(FF)F

    move-result v8

    double-to-float v2, v2

    mul-float/2addr v12, v8

    mul-float/2addr v12, v14

    sub-float/2addr v2, v12

    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v10, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    mul-float/2addr v11, v8

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setTextSize(F)V

    double-to-float v3, v4

    invoke-virtual {v10}, Landroid/graphics/Paint;->ascent()F

    move-result v4

    invoke-virtual {v10}, Landroid/graphics/Paint;->descent()F

    move-result v5

    add-float/2addr v5, v4

    mul-float/2addr v5, v14

    sub-float/2addr v3, v5

    invoke-virtual {v13, v6, v2, v3, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    mul-float/2addr v15, v8

    invoke-virtual {v10, v15}, Landroid/graphics/Paint;->setTextSize(F)V

    const/16 v4, 0xdc

    invoke-virtual {v10, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    mul-float/2addr v7, v8

    add-float/2addr v7, v2

    invoke-virtual {v13, v1, v7, v3, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void

    :cond_3
    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v11

    move/from16 p10, v14

    float-to-double v14, v11

    cmpl-double v12, v14, v8

    if-lez v12, :cond_4

    const/4 v12, 0x0

    cmpl-float v11, v11, v12

    if-lez v11, :cond_4

    mul-double/2addr v6, v8

    div-double/2addr v6, v14

    double-to-float v6, v6

    invoke-virtual {v10, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    :cond_4
    double-to-float v2, v2

    double-to-float v3, v4

    invoke-virtual {v10}, Landroid/graphics/Paint;->ascent()F

    move-result v4

    invoke-virtual {v10}, Landroid/graphics/Paint;->descent()F

    move-result v5

    add-float/2addr v5, v4

    mul-float v5, v5, p10

    sub-float/2addr v3, v5

    invoke-virtual {v13, v1, v2, v3, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method
