.class public final La/R1;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final n:[Ljava/lang/String;


# instance fields
.field public final a:La/P;

.field public final b:La/Q1;

.field public final c:Z

.field public final d:I

.field public final e:I

.field public final f:I

.field public final g:I

.field public final h:I

.field public final i:D

.field public final j:D

.field public final k:Ljava/lang/String;

.field public l:I

.field public final m:[I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const-string v0, "battery"

    const-string v1, "house"

    const-string v2, "solar"

    const-string v3, "grid"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/R1;->n:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(La/P;La/Q1;ZDDLjava/util/TimeZone;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/R1;->a:La/P;

    iput-object p2, p0, La/R1;->b:La/Q1;

    iput-boolean p3, p0, La/R1;->c:Z

    iput-wide p4, p0, La/R1;->i:D

    iput-wide p6, p0, La/R1;->j:D

    new-instance p1, Ljava/text/SimpleDateFormat;

    const-string p4, "dd.MM \u00b7 HH:mm"

    sget-object p5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {p1, p4, p5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {p1, p8}, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    new-instance p4, Ljava/util/Date;

    iget-wide p5, p2, La/Q1;->d:J

    invoke-direct {p4, p5, p6}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p1, p4}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, La/R1;->k:Ljava/lang/String;

    if-eqz p3, :cond_0

    const p1, -0xc0501

    goto :goto_0

    :cond_0
    const p1, -0xf5dec6

    :goto_0
    iput p1, p0, La/R1;->d:I

    if-eqz p3, :cond_1

    const p1, -0x392114

    goto :goto_1

    :cond_1
    const p1, -0xcfb19a

    :goto_1
    iput p1, p0, La/R1;->e:I

    if-eqz p3, :cond_2

    const p1, 0x45c6eaff

    goto :goto_2

    :cond_2
    const p1, 0x4890a7bd

    :goto_2
    iput p1, p0, La/R1;->f:I

    if-eqz p3, :cond_3

    const p1, 0x526e99bc

    goto :goto_3

    :cond_3
    const p1, 0x37557492

    :goto_3
    iput p1, p0, La/R1;->g:I

    if-eqz p3, :cond_4

    const p1, -0x5c1c01

    goto :goto_4

    :cond_4
    const p1, -0xdc8c60

    :goto_4
    iput p1, p0, La/R1;->h:I

    const/4 p1, 0x3

    const/4 p4, 0x4

    const/4 p5, 0x2

    const/4 p6, 0x1

    const/4 p7, 0x0

    if-eqz p3, :cond_5

    new-array p4, p4, [I

    const/16 p8, -0x33a0

    aput p8, p4, p7

    const p8, -0x793001

    aput p8, p4, p6

    const p8, -0x9a1442

    aput p8, p4, p5

    const/16 p8, -0x547e

    aput p8, p4, p1

    goto :goto_5

    :cond_5
    new-array p4, p4, [I

    const p8, -0x2874ee

    aput p8, p4, p7

    const p8, -0xd87939

    aput p8, p4, p6

    const p8, -0xff799a

    aput p8, p4, p5

    const p8, -0x2699d0

    aput p8, p4, p1

    :goto_5
    iput-object p4, p0, La/R1;->m:[I

    iget-object p1, p2, La/Q1;->k:Ljava/lang/Double;

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmpl-double p1, v0, v2

    if-nez p1, :cond_7

    if-eqz p3, :cond_6

    const/16 p1, -0x777c

    goto :goto_6

    :cond_6
    const p1, -0x4ad4cc

    :goto_6
    aput p1, p4, p6

    :cond_7
    iget-boolean p1, p2, La/Q1;->b:Z

    if-nez p1, :cond_8

    iget-object p1, p2, La/Q1;->j:Ljava/lang/Double;

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p1

    const-wide/high16 v0, 0x4034000000000000L    # 20.0

    cmpg-double p1, p1, v0

    if-gtz p1, :cond_8

    aget p1, p4, p7

    aput p1, p4, p5

    :cond_8
    return-void
.end method


# virtual methods
.method public final a(DDDDI)V
    .locals 20

    invoke-static/range {p5 .. p8}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    div-double v13, v0, v2

    move-object/from16 v0, p0

    iget-object v4, v0, La/R1;->a:La/P;

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    move/from16 v16, p9

    move-wide/from16 v5, p1

    move-wide/from16 v7, p3

    move-wide/from16 v9, p5

    move-wide/from16 v11, p7

    move/from16 v15, p9

    invoke-virtual/range {v4 .. v19}, La/P;->b(DDDDDIIID)V

    return-void
.end method

.method public final b(IJI)V
    .locals 81

    move-object/from16 v0, p0

    move/from16 v10, p1

    move-wide/from16 v1, p2

    move/from16 v11, p4

    iget-object v12, v0, La/R1;->b:La/Q1;

    iget-boolean v13, v0, La/R1;->c:Z

    const/4 v14, 0x2

    if-eq v11, v14, :cond_1

    iget-wide v3, v12, La/Q1;->d:J

    sub-long v3, v1, v3

    const-wide/32 v5, 0xdbba0

    cmp-long v3, v3, v5

    if-ltz v3, :cond_0

    goto :goto_0

    :cond_0
    iget v3, v0, La/R1;->e:I

    goto :goto_1

    :cond_1
    :goto_0
    if-eqz v13, :cond_2

    const/16 v3, -0x316f

    goto :goto_1

    :cond_2
    const v3, -0x80c1f0

    :goto_1
    iput v3, v0, La/R1;->l:I

    iget-wide v7, v0, La/R1;->i:D

    iget-wide v3, v0, La/R1;->j:D

    invoke-static {v7, v8, v3, v4}, Ljava/lang/Math;->min(DD)D

    move-result-wide v5

    const-wide v15, 0x3fd28f5c28f5c28fL    # 0.29

    mul-double/2addr v5, v15

    move-wide/from16 v17, v15

    const-wide/high16 v14, 0x4039000000000000L    # 25.0

    invoke-static {v14, v15, v5, v6}, Ljava/lang/Math;->min(DD)D

    move-result-wide v28

    const-wide v5, 0x3ff6666666666666L    # 1.4

    sub-double v24, v7, v5

    sub-double v26, v3, v5

    if-eqz v13, :cond_3

    const v5, -0x49cda98c

    :goto_2
    move/from16 v30, v5

    goto :goto_3

    :cond_3
    const v5, -0x370a0301

    goto :goto_2

    :goto_3
    if-eqz v13, :cond_4

    const v5, -0x28f6e5cf

    :goto_4
    move/from16 v31, v5

    goto :goto_5

    :cond_4
    const v5, -0x35422615    # -6221045.5f

    goto :goto_4

    :goto_5
    if-eqz v13, :cond_5

    const v5, -0x63230301

    :goto_6
    move/from16 v32, v5

    goto :goto_7

    :cond_5
    const v5, -0x19000001

    goto :goto_6

    :goto_7
    iget-object v5, v0, La/R1;->a:La/P;

    const-wide v20, 0x3fe6666666666666L    # 0.7

    const-wide v22, 0x3fe6666666666666L    # 0.7

    const-wide v33, 0x3ff1eb851eb851ecL    # 1.12

    move-object/from16 v19, v5

    invoke-virtual/range {v19 .. v34}, La/P;->b(DDDDDIIID)V

    move-object/from16 v33, v19

    const-wide/high16 v14, 0x4010000000000000L    # 4.0

    sub-double v38, v7, v14

    sub-double v40, v3, v14

    const-wide/high16 v5, 0x3ff8000000000000L    # 1.5

    sub-double v42, v28, v5

    if-eqz v13, :cond_6

    const v5, 0x2565a5d3

    :goto_8
    move/from16 v46, v5

    goto :goto_9

    :cond_6
    const v5, 0x235ea0ba

    goto :goto_8

    :goto_9
    const v44, 0x15ffffff

    const/high16 v45, 0x1000000

    const-wide/high16 v34, 0x4000000000000000L    # 2.0

    const-wide/high16 v36, 0x4000000000000000L    # 2.0

    const-wide v47, 0x3fe3333333333333L    # 0.6

    invoke-virtual/range {v33 .. v48}, La/P;->b(DDDDDIIID)V

    const-wide/high16 v49, 0x4000000000000000L    # 2.0

    mul-double v5, v28, v49

    sub-double v24, v7, v5

    if-eqz v13, :cond_7

    const v5, -0x79140501

    :goto_a
    move/from16 v30, v5

    goto :goto_b

    :cond_7
    const v5, -0x27000001

    goto :goto_a

    :goto_b
    const v31, 0x11ffffff

    const/16 v32, 0x0

    const-wide v22, 0x3feb333333333333L    # 0.85

    const-wide v26, 0x3ff147ae147ae148L    # 1.08

    move-wide/from16 v20, v28

    const-wide/high16 v28, 0x3fe0000000000000L    # 0.5

    move-object/from16 v19, v33

    const-wide/16 v33, 0x0

    invoke-virtual/range {v19 .. v34}, La/P;->b(DDDDDIIID)V

    move-object/from16 v33, v19

    invoke-virtual {v12, v1, v2}, La/Q1;->a(J)Z

    move-result v1

    const-wide v19, 0x3fe0a3d70a3d70a4L    # 0.52

    const-wide v21, 0x3fe47ae147ae147bL    # 0.64

    move-wide/from16 v23, v14

    const-wide v25, 0x3fc3333333333333L    # 0.15

    const-wide v27, 0x3fe11eb851eb851fL    # 0.535

    const-wide/high16 v31, 0x4034000000000000L    # 20.0

    move-wide/from16 v46, v7

    const-wide/high16 v51, 0x4036000000000000L    # 22.0

    const/4 v9, 0x1

    iget-boolean v2, v12, La/Q1;->a:Z

    const-wide/high16 v5, 0x403a000000000000L    # 26.0

    const-wide v55, 0x3fcccccccccccccdL    # 0.225

    const-wide/high16 v59, 0x402c000000000000L    # 14.0

    const-wide/high16 v14, 0x402a000000000000L    # 13.0

    const-wide/high16 v61, 0x3fe0000000000000L    # 0.5

    if-nez v1, :cond_13

    const-wide v23, 0x3fd5c28f5c28f5c3L    # 0.34

    mul-double v7, v3, v23

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->min(DD)D

    move-result-wide v5

    invoke-virtual {v12}, La/Q1;->h()Z

    move-result v1

    const-wide v23, 0x3fd47ae147ae147bL    # 0.32

    const-wide/high16 v7, 0x4032000000000000L    # 18.0

    if-eqz v1, :cond_f

    if-eqz v2, :cond_8

    const-string v1, "\u0414\u0430\u043d\u0456 \u0437\u0430\u0441\u0442\u0430\u0440\u0456\u043b\u0438"

    :goto_c
    move-object/from16 v34, v1

    goto :goto_d

    :cond_8
    const-string v1, "Outdated readings"

    goto :goto_c

    :goto_d
    if-ne v11, v9, :cond_a

    if-eqz v2, :cond_9

    const-string v1, "\u041e\u043d\u043e\u0432\u043b\u0435\u043d\u043d\u044f\u2026"

    goto :goto_e

    :cond_9
    const-string v1, "Refreshing\u2026"

    goto :goto_e

    :cond_a
    const/4 v1, 0x2

    if-ne v11, v1, :cond_c

    if-eqz v2, :cond_b

    const-string v1, "\u041f\u043e\u0432\u0442\u043e\u0440\u0438 \u0437\u0430\u043f\u0438\u0442"

    goto :goto_e

    :cond_b
    const-string v1, "Try again"

    goto :goto_e

    :cond_c
    if-eqz v2, :cond_d

    const-string v1, "\u041e\u043d\u043e\u0432\u0438 \u0441\u0442\u0440\u0456\u043b\u043a\u043e\u044e"

    goto :goto_e

    :cond_d
    const-string v1, "Tap refresh"

    :goto_e
    if-ne v10, v9, :cond_e

    mul-double v37, v3, v23

    const-wide/high16 v5, 0x402e000000000000L    # 15.0

    mul-double v7, v3, v17

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->min(DD)D

    move-result-wide v39

    const-wide/high16 v5, 0x404f000000000000L    # 62.0

    sub-double v41, v46, v5

    iget v2, v0, La/R1;->d:I

    const/16 v44, 0x1

    const-wide/high16 v35, 0x402c000000000000L    # 14.0

    const/16 v45, -0x1

    move/from16 v43, v2

    invoke-virtual/range {v33 .. v45}, La/P;->f(Ljava/lang/String;DDDDIZI)V

    const-wide v5, 0x3fe6b851eb851eb8L    # 0.71

    mul-double v37, v3, v5

    const-wide v5, 0x3fceb851eb851eb8L    # 0.24

    mul-double/2addr v5, v3

    invoke-static {v14, v15, v5, v6}, Ljava/lang/Math;->min(DD)D

    move-result-wide v39

    iget v2, v0, La/R1;->e:I

    const/16 v44, 0x0

    move-object/from16 v34, v1

    move/from16 v43, v2

    invoke-virtual/range {v33 .. v45}, La/P;->f(Ljava/lang/String;DDDDIZI)V

    move-wide/from16 v17, v3

    move/from16 v75, v9

    move/from16 v78, v13

    move-wide/from16 v31, v46

    const-wide/high16 v13, 0x4042000000000000L    # 36.0

    const-wide/high16 v63, 0x4031000000000000L    # 17.0

    goto/16 :goto_1a

    :cond_e
    move-object/from16 v16, v1

    mul-double v35, v46, v61

    const-wide v1, 0x3fd3c6a7ef9db22dL    # 0.309

    mul-double/2addr v1, v3

    move-wide/from16 v17, v3

    move-wide v3, v1

    move-wide/from16 v1, v35

    invoke-virtual/range {v0 .. v6}, La/R1;->f(DDD)V

    const-wide v1, 0x3fe2c8b439581062L    # 0.587

    mul-double v37, v17, v1

    const-wide v1, 0x3fc28f5c28f5c28fL    # 0.145

    mul-double v3, v17, v1

    const-wide/high16 v5, 0x4031000000000000L    # 17.0

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->min(DD)D

    move-result-wide v39

    sub-double v41, v46, v7

    iget v1, v0, La/R1;->d:I

    const/16 v44, 0x1

    const/16 v45, 0x0

    move/from16 v43, v1

    invoke-virtual/range {v33 .. v45}, La/P;->f(Ljava/lang/String;DDDDIZI)V

    const-wide v1, 0x3fe9a9fbe76c8b44L    # 0.802

    mul-double v37, v17, v1

    const-wide v1, 0x3fbef9db22d0e560L    # 0.121

    mul-double v3, v17, v1

    invoke-static {v14, v15, v3, v4}, Ljava/lang/Math;->min(DD)D

    move-result-wide v39

    iget v1, v0, La/R1;->e:I

    const/16 v44, 0x0

    move/from16 v43, v1

    move-object/from16 v34, v16

    invoke-virtual/range {v33 .. v45}, La/P;->f(Ljava/lang/String;DDDDIZI)V

    move-wide/from16 v63, v5

    :goto_f
    move/from16 v75, v9

    move/from16 v78, v13

    move-wide/from16 v31, v46

    :goto_10
    const-wide/high16 v13, 0x4042000000000000L    # 36.0

    goto/16 :goto_1a

    :cond_f
    move-wide/from16 v17, v3

    const-wide/high16 v63, 0x4031000000000000L    # 17.0

    if-ne v10, v9, :cond_11

    mul-double v3, v5, v61

    add-double/2addr v3, v14

    mul-double v37, v17, v61

    move/from16 v16, v2

    move-wide v1, v3

    move-wide/from16 v3, v37

    invoke-virtual/range {v0 .. v6}, La/R1;->f(DDD)V

    if-eqz v16, :cond_10

    const-string v1, "\u0412\u0456\u0434\u043a\u0440\u0438\u0442\u0438 \u0422\u0415\u0425\u041d\u0456\u041a\u0423"

    :goto_11
    move-object/from16 v34, v1

    goto :goto_12

    :cond_10
    const-string v1, "Open \u0422\u0415\u0425\u041d\u0456\u041a\u0410"

    goto :goto_11

    :goto_12
    add-double v35, v5, v51

    mul-double v1, v17, v23

    invoke-static {v7, v8, v1, v2}, Ljava/lang/Math;->min(DD)D

    move-result-wide v39

    sub-double v7, v46, v5

    const-wide v1, 0x404f800000000000L    # 63.0

    sub-double v41, v7, v1

    iget v1, v0, La/R1;->d:I

    const/16 v44, 0x1

    const/16 v45, -0x1

    move/from16 v43, v1

    move-wide/from16 v37, v3

    invoke-virtual/range {v33 .. v45}, La/P;->f(Ljava/lang/String;DDDDIZI)V

    goto :goto_f

    :cond_11
    move/from16 v16, v2

    mul-double v35, v46, v61

    const-wide v1, 0x3fd374bc6a7ef9dbL    # 0.304

    mul-double v3, v17, v1

    const-wide v1, 0x3ff3333333333333L    # 1.2

    mul-double/2addr v5, v1

    move-wide/from16 v1, v35

    invoke-virtual/range {v0 .. v6}, La/R1;->f(DDD)V

    const-wide v1, 0x3fe22d0e56041893L    # 0.568

    mul-double v37, v17, v1

    const-wide v1, 0x3fc45a1cac083127L    # 0.159

    mul-double v3, v17, v1

    invoke-static {v7, v8, v3, v4}, Ljava/lang/Math;->min(DD)D

    move-result-wide v39

    sub-double v41, v46, v31

    iget v1, v0, La/R1;->d:I

    const/16 v44, 0x1

    const-string v34, "\u0422\u0415\u0425\u041d\u0456\u041a\u0410"

    const/16 v45, 0x0

    move/from16 v43, v1

    invoke-virtual/range {v33 .. v45}, La/P;->f(Ljava/lang/String;DDDDIZI)V

    if-eqz v16, :cond_12

    const-string v1, "\u0412\u0456\u0434\u043a\u0440\u0438\u0442\u0438 \u0437\u0430\u0441\u0442\u043e\u0441\u0443\u043d\u043e\u043a"

    :goto_13
    move-object/from16 v34, v1

    goto :goto_14

    :cond_12
    const-string v1, "Open the app"

    goto :goto_13

    :goto_14
    const-wide v1, 0x3fe8bc6a7ef9db23L    # 0.773

    mul-double v37, v17, v1

    const-wide v1, 0x3fc04189374bc6a8L    # 0.127

    mul-double v3, v17, v1

    invoke-static {v14, v15, v3, v4}, Ljava/lang/Math;->min(DD)D

    move-result-wide v39

    sub-double v41, v46, v7

    iget v1, v0, La/R1;->e:I

    const/16 v44, 0x0

    const/16 v45, 0x0

    move/from16 v43, v1

    invoke-virtual/range {v33 .. v45}, La/P;->f(Ljava/lang/String;DDDDIZI)V

    goto/16 :goto_f

    :cond_13
    move/from16 v16, v2

    move-wide/from16 v17, v3

    const-wide/high16 v63, 0x4031000000000000L    # 17.0

    const v48, 0xffffff

    iget-object v7, v0, La/R1;->m:[I

    const/4 v1, 0x0

    const-wide/high16 v53, 0x4014000000000000L    # 5.0

    const-wide/high16 v67, 0x4018000000000000L    # 6.0

    const/4 v2, 0x2

    if-ne v10, v2, :cond_15

    mul-double v3, v17, v55

    const-wide/high16 v5, 0x403e000000000000L    # 30.0

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->min(DD)D

    move-result-wide v14

    sub-double v2, v46, v67

    div-double v69, v2, v49

    sub-double v34, v17, v14

    sub-double v2, v34, v23

    div-double v71, v2, v49

    move v3, v1

    mul-double v1, v14, v27

    const-wide v4, 0x3fda1cac083126e9L    # 0.408

    mul-double/2addr v4, v14

    const-wide/high16 v8, 0x4027000000000000L    # 11.5

    invoke-static {v8, v9, v4, v5}, Ljava/lang/Math;->min(DD)D

    move-result-wide v4

    move v6, v3

    move-wide v3, v4

    const/4 v5, 0x1

    invoke-virtual/range {v0 .. v5}, La/R1;->c(DDZ)V

    sub-double v1, v46, v31

    move v3, v6

    move-wide v5, v1

    const-wide/high16 v1, 0x4024000000000000L    # 10.0

    move-object v4, v7

    const-wide v7, 0x3fe999999999999aL    # 0.8

    iget v9, v0, La/R1;->f:I

    move-wide/from16 v31, v46

    move-object/from16 v47, v4

    move-wide/from16 v79, v14

    move v14, v3

    move-wide/from16 v3, v79

    const/4 v15, 0x4

    invoke-virtual/range {v0 .. v9}, La/R1;->a(DDDDI)V

    move-wide/from16 v73, v3

    mul-double v1, v31, v61

    add-double v3, v73, v53

    sub-double v7, v34, v59

    iget v9, v0, La/R1;->f:I

    const-wide v5, 0x3fe8f5c28f5c28f6L    # 0.78

    invoke-virtual/range {v0 .. v9}, La/R1;->a(DDDDI)V

    add-double v3, v73, v71

    const-wide/high16 v1, 0x4038000000000000L    # 24.0

    sub-double v5, v31, v1

    const-wide/high16 v1, 0x4028000000000000L    # 12.0

    const-wide v7, 0x3fe8f5c28f5c28f6L    # 0.78

    iget v9, v0, La/R1;->f:I

    invoke-virtual/range {v0 .. v9}, La/R1;->a(DDDDI)V

    move v7, v14

    :goto_15
    if-lt v7, v15, :cond_14

    move-object/from16 v0, p0

    move/from16 v78, v13

    const-wide/high16 v13, 0x4042000000000000L    # 36.0

    const/16 v75, 0x1

    goto/16 :goto_1a

    :cond_14
    rem-int/lit8 v0, v7, 0x2

    int-to-double v0, v0

    add-double v0, v0, v61

    mul-double v0, v0, v69

    const-wide/high16 v2, 0x4008000000000000L    # 3.0

    add-double v1, v0, v2

    div-int/lit8 v0, v7, 0x2

    int-to-double v3, v0

    mul-double v3, v3, v71

    add-double v8, v3, v73

    const-wide/high16 v3, 0x3fe4000000000000L    # 0.625

    mul-double v3, v3, v69

    const-wide v5, 0x3fe2d0e560418937L    # 0.588

    mul-double v5, v5, v71

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(DD)D

    move-result-wide v5

    const-wide v3, 0x3fd6666666666666L    # 0.35

    mul-double v3, v3, v71

    add-double v36, v3, v8

    const-wide v3, 0x3fe75c28f5c28f5cL    # 0.73

    mul-double v38, v5, v3

    aget v0, v47, v7

    and-int v0, v0, v48

    const/high16 v3, 0x31000000

    or-int v40, v0, v3

    move-wide/from16 v34, v1

    invoke-virtual/range {v33 .. v40}, La/P;->c(DDDI)V

    const-wide v3, 0x3fd5916872b020c5L    # 0.337

    mul-double v3, v3, v71

    add-double/2addr v3, v8

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v7}, La/R1;->d(DDDI)V

    invoke-virtual {v0, v7}, La/R1;->e(I)Ljava/lang/String;

    move-result-object v34

    const-wide v3, 0x3fe8cccccccccccdL    # 0.775

    mul-double v3, v3, v71

    add-double v37, v3, v8

    const-wide v3, 0x3fd27ef9db22d0e5L    # 0.289

    mul-double v3, v3, v69

    const-wide v5, 0x3fd2f1a9fbe76c8bL    # 0.296

    mul-double v5, v5, v71

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(DD)D

    move-result-wide v3

    const-wide/high16 v5, 0x4035000000000000L    # 21.0

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->min(DD)D

    move-result-wide v39

    const-wide/high16 v3, 0x401c000000000000L    # 7.0

    sub-double v41, v69, v3

    const/16 v44, 0x1

    const/16 v45, 0x0

    iget v3, v0, La/R1;->d:I

    move-wide/from16 v35, v1

    move/from16 v43, v3

    invoke-virtual/range {v33 .. v45}, La/P;->f(Ljava/lang/String;DDDDIZI)V

    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_15

    :cond_15
    move-wide/from16 v31, v14

    move v14, v1

    move-wide/from16 v1, v31

    move v15, v9

    move-wide/from16 v31, v46

    const/4 v3, 0x4

    move-object/from16 v47, v7

    const-wide v69, 0x3fbd70a3d70a3d71L    # 0.115

    if-ne v10, v15, :cond_1a

    mul-double v1, v31, v25

    const-wide/high16 v7, 0x4047000000000000L    # 46.0

    const-wide/high16 v34, 0x4020000000000000L    # 8.0

    invoke-static {v7, v8, v1, v2}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    const-wide/high16 v7, 0x404d000000000000L    # 58.0

    invoke-static {v7, v8, v1, v2}, Ljava/lang/Math;->min(DD)D

    move-result-wide v71

    sub-double v1, v31, v71

    sub-double v7, v1, v34

    div-double v73, v7, v23

    const-wide v7, 0x3fe147ae147ae148L    # 0.54

    mul-double v7, v7, v17

    const-wide v23, 0x3fe6147ae147ae14L    # 0.69

    move/from16 v75, v15

    mul-double v14, v73, v23

    invoke-static {v7, v8, v14, v15}, Ljava/lang/Math;->min(DD)D

    move-result-wide v14

    const-wide v7, 0x3fd3a5e353f7ced9L    # 0.307

    mul-double v7, v7, v17

    const-wide v23, 0x3fd3f7ced916872bL    # 0.312

    mul-double v3, v73, v23

    invoke-static {v7, v8, v3, v4}, Ljava/lang/Math;->min(DD)D

    move-result-wide v3

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->min(DD)D

    move-result-wide v39

    const/4 v3, 0x0

    const/4 v4, 0x4

    :goto_16
    if-lt v3, v4, :cond_18

    mul-double v3, v17, v69

    const-wide v5, 0x3fe8a3d70a3d70a4L    # 0.77

    mul-double v7, v17, v5

    iget v9, v0, La/R1;->f:I

    const-wide v5, 0x3feb333333333333L    # 0.85

    invoke-virtual/range {v0 .. v9}, La/R1;->a(DDDDI)V

    mul-double v1, v71, v61

    sub-double v35, v31, v1

    const-string v1, "sum"

    iget-object v2, v12, La/Q1;->c:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    const-string v1, "\u03a3 "

    goto :goto_17

    :cond_16
    const-string v1, "first"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    const-string v1, "\u21161 "

    goto :goto_17

    :cond_17
    const-string v1, ""

    :goto_17
    iget-object v2, v0, La/R1;->k:Ljava/lang/String;

    const/16 v3, 0x20

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    invoke-virtual {v2, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v34

    const-wide v5, 0x3fe3645a1cac0831L    # 0.606

    mul-double v37, v17, v5

    const-wide v5, 0x3fca9fbe76c8b439L    # 0.208

    mul-double v5, v5, v17

    move-wide/from16 v7, v59

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->min(DD)D

    move-result-wide v39

    sub-double v41, v71, v53

    iget v3, v0, La/R1;->l:I

    const/16 v44, 0x1

    const/16 v45, 0x0

    move/from16 v43, v3

    invoke-virtual/range {v33 .. v45}, La/P;->f(Ljava/lang/String;DDDDIZI)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v2, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v34

    const-wide v1, 0x3fea147ae147ae14L    # 0.815

    mul-double v37, v17, v1

    const-wide v1, 0x3fc624dd2f1a9fbeL    # 0.173

    mul-double v3, v17, v1

    const-wide/high16 v1, 0x4026000000000000L    # 11.0

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(DD)D

    move-result-wide v39

    sub-double v41, v71, v67

    iget v1, v0, La/R1;->l:I

    const/16 v44, 0x0

    move/from16 v43, v1

    invoke-virtual/range {v33 .. v45}, La/P;->f(Ljava/lang/String;DDDDIZI)V

    move/from16 v78, v13

    goto/16 :goto_10

    :cond_18
    move-wide/from16 v76, v1

    const/4 v1, 0x0

    int-to-double v5, v3

    add-double v5, v5, v61

    mul-double v5, v5, v73

    add-double v23, v5, v53

    if-lez v3, :cond_19

    mul-double v5, v73, v61

    sub-double v5, v23, v5

    const-wide v7, 0x3fc70a3d70a3d70aL    # 0.18

    mul-double v7, v7, v17

    move/from16 v46, v3

    move/from16 v37, v4

    move-wide v3, v7

    mul-double v7, v17, v21

    iget v9, v0, La/R1;->f:I

    move/from16 v16, v1

    move-wide v1, v5

    const-wide v5, 0x3fe999999999999aL    # 0.8

    move/from16 v41, v46

    move/from16 v46, v16

    move/from16 v16, v41

    move/from16 v78, v13

    move-wide/from16 v41, v14

    move-wide/from16 v13, v34

    move/from16 v15, v37

    invoke-virtual/range {v0 .. v9}, La/R1;->a(DDDDI)V

    goto :goto_18

    :cond_19
    move/from16 v46, v1

    move/from16 v16, v3

    move/from16 v78, v13

    move-wide/from16 v41, v14

    move-wide/from16 v13, v34

    move v15, v4

    :goto_18
    const-wide v0, 0x3fd624dd2f1a9fbeL    # 0.346

    mul-double v3, v17, v0

    move-object/from16 v0, p0

    move/from16 v7, v16

    move-wide/from16 v1, v23

    move-wide/from16 v5, v41

    invoke-virtual/range {v0 .. v7}, La/R1;->d(DDDI)V

    invoke-virtual {v0, v7}, La/R1;->e(I)Ljava/lang/String;

    move-result-object v34

    const-wide v3, 0x3fe883126e978d50L    # 0.766

    mul-double v37, v17, v3

    mul-double v3, v73, v69

    invoke-static {v13, v14, v3, v4}, Ljava/lang/Math;->min(DD)D

    move-result-wide v3

    sub-double v41, v73, v3

    const/16 v44, 0x1

    const/16 v45, 0x0

    iget v3, v0, La/R1;->d:I

    move-wide/from16 v35, v1

    move/from16 v43, v3

    invoke-virtual/range {v33 .. v45}, La/P;->f(Ljava/lang/String;DDDDIZI)V

    add-int/lit8 v3, v7, 0x1

    move-wide/from16 v34, v13

    move v4, v15

    move-wide/from16 v1, v76

    move/from16 v13, v78

    const-wide/high16 v51, 0x4036000000000000L    # 22.0

    const-wide/high16 v59, 0x402c000000000000L    # 14.0

    move-wide v14, v5

    goto/16 :goto_16

    :cond_1a
    move/from16 v78, v13

    move/from16 v46, v14

    move/from16 v75, v15

    const-wide/high16 v13, 0x4020000000000000L    # 8.0

    move v15, v3

    mul-double v3, v17, v55

    const-wide/high16 v6, 0x4042000000000000L    # 36.0

    invoke-static {v3, v4, v6, v7}, Ljava/lang/Math;->min(DD)D

    move-result-wide v8

    const-wide/high16 v34, 0x4037000000000000L    # 23.0

    div-double v3, v31, v34

    const-wide v36, 0x3fd999999999999aL    # 0.4

    mul-double v6, v8, v36

    invoke-static {v3, v4, v6, v7}, Ljava/lang/Math;->min(DD)D

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(DD)D

    move-result-wide v3

    mul-double v1, v8, v19

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, La/R1;->c(DDZ)V

    const-wide/high16 v1, 0x403c000000000000L    # 28.0

    sub-double v5, v31, v1

    const-wide/high16 v1, 0x402c000000000000L    # 14.0

    move-wide v3, v8

    const-wide v7, 0x3fea3d70a3d70a3dL    # 0.82

    iget v9, v0, La/R1;->f:I

    move-wide/from16 v71, v13

    const-wide/high16 v13, 0x4042000000000000L    # 36.0

    invoke-virtual/range {v0 .. v9}, La/R1;->a(DDDDI)V

    move-wide/from16 v65, v3

    const-wide/high16 v1, 0x4028000000000000L    # 12.0

    sub-double v7, v31, v1

    div-double v23, v7, v23

    sub-double v73, v17, v65

    const-wide v1, 0x3fd75c28f5c28f5cL    # 0.365

    mul-double v1, v1, v23

    const-wide v3, 0x3fcfdf3b645a1cacL    # 0.249

    mul-double v3, v3, v73

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(DD)D

    move-result-wide v41

    move/from16 v1, v46

    :goto_19
    if-lt v1, v15, :cond_2c

    :goto_1a
    invoke-virtual {v12}, La/Q1;->h()Z

    move-result v1

    if-eqz v1, :cond_2b

    const/4 v1, 0x2

    if-ne v10, v1, :cond_1b

    move-wide/from16 v7, v63

    goto :goto_1b

    :cond_1b
    move/from16 v15, v75

    if-ne v10, v15, :cond_1c

    mul-double v7, v31, v25

    const-wide/high16 v2, 0x4047000000000000L    # 46.0

    invoke-static {v2, v3, v7, v8}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    const-wide/high16 v4, 0x404d000000000000L    # 58.0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v2

    mul-double v7, v2, v61

    goto :goto_1b

    :cond_1c
    const-wide/high16 v7, 0x4036000000000000L    # 22.0

    :goto_1b
    sub-double v7, v31, v7

    if-ne v10, v1, :cond_1d

    mul-double v3, v17, v55

    const-wide/high16 v1, 0x403e000000000000L    # 30.0

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    mul-double v1, v1, v27

    :goto_1c
    const/4 v3, 0x2

    goto :goto_1d

    :cond_1d
    const/4 v15, 0x1

    if-ne v10, v15, :cond_1e

    const-wide v1, 0x3fd083126e978d50L    # 0.258

    mul-double v3, v17, v1

    const-wide/high16 v1, 0x4036000000000000L    # 22.0

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    goto :goto_1c

    :cond_1e
    mul-double v3, v17, v55

    invoke-static {v3, v4, v13, v14}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    mul-double v1, v1, v19

    goto :goto_1c

    :goto_1d
    if-ne v10, v3, :cond_1f

    const-wide v14, 0x402799999999999aL    # 11.8

    goto :goto_1e

    :cond_1f
    const-wide/high16 v14, 0x402c000000000000L    # 14.0

    :goto_1e
    const-wide v4, 0x3fe8f5c28f5c28f6L    # 0.78

    mul-double/2addr v4, v1

    invoke-static {v14, v15, v4, v5}, Ljava/lang/Math;->min(DD)D

    move-result-wide v42

    if-ne v11, v3, :cond_21

    if-eqz v78, :cond_20

    const/16 v3, -0x437f

    goto :goto_1f

    :cond_20
    const v3, -0x69c8f8

    goto :goto_1f

    :cond_21
    iget v3, v0, La/R1;->d:I

    :goto_1f
    sub-double v34, v7, v42

    sub-double v36, v1, v42

    mul-double v38, v42, v49

    if-eqz v78, :cond_22

    const v4, 0x634b7796

    :goto_20
    move/from16 v44, v4

    goto :goto_21

    :cond_22
    const v4, -0x3b000001

    goto :goto_20

    :goto_21
    if-eqz v78, :cond_23

    const v4, 0x57122643

    :goto_22
    move/from16 v45, v4

    const/4 v4, 0x2

    goto :goto_23

    :cond_23
    const v4, 0x7898c7e2

    goto :goto_22

    :goto_23
    if-ne v11, v4, :cond_24

    move/from16 v46, v3

    goto :goto_25

    :cond_24
    if-eqz v78, :cond_25

    const v4, -0x66794724

    :goto_24
    move/from16 v46, v4

    goto :goto_25

    :cond_25
    const v4, 0x68467b9b

    goto :goto_24

    :goto_25
    const-wide v47, 0x3feb333333333333L    # 0.85

    move-wide/from16 v40, v38

    invoke-virtual/range {v33 .. v48}, La/P;->b(DDDDDIIID)V

    move-wide/from16 v4, v42

    const/4 v6, -0x1

    const/4 v15, 0x1

    if-ne v11, v15, :cond_27

    :goto_26
    if-le v6, v15, :cond_26

    goto/16 :goto_2b

    :cond_26
    int-to-double v9, v6

    mul-double/2addr v9, v4

    const-wide/high16 v11, 0x3fd8000000000000L    # 0.375

    mul-double/2addr v9, v11

    add-double/2addr v9, v7

    const-wide v11, 0x3fb916872b020c4aL    # 0.098

    mul-double v42, v4, v11

    sub-double v34, v9, v42

    sub-double v36, v1, v42

    const-wide v9, 0x3fc916872b020c4aL    # 0.196

    mul-double v38, v4, v9

    const-wide/16 v47, 0x0

    const/16 v46, 0x0

    move-wide/from16 v40, v38

    move/from16 v45, v3

    move/from16 v44, v3

    invoke-virtual/range {v33 .. v48}, La/P;->b(DDDDDIIID)V

    add-int/lit8 v6, v6, 0x1

    const/4 v15, 0x1

    goto :goto_26

    :cond_27
    const/4 v3, 0x2

    if-ne v11, v3, :cond_28

    const-string v9, "retry"

    :goto_27
    move-object/from16 v34, v9

    goto :goto_28

    :cond_28
    const-string v9, "refresh"

    goto :goto_27

    :goto_28
    const-wide v9, 0x3ff851eb851eb852L    # 1.52

    mul-double v39, v4, v9

    const-wide/16 v42, 0x0

    const-wide/high16 v44, 0x3ff0000000000000L    # 1.0

    iget-boolean v9, v0, La/R1;->c:Z

    move-wide/from16 v37, v1

    move-wide/from16 v35, v7

    move/from16 v41, v9

    invoke-virtual/range {v33 .. v45}, La/P;->d(Ljava/lang/String;DDDZDD)V

    if-ne v11, v3, :cond_2b

    const-wide v1, 0x3fe5c28f5c28f5c3L    # 0.68

    mul-double v42, v4, v1

    add-double v1, v42, v35

    mul-double v42, v4, v21

    add-double v7, v42, v37

    const-wide v9, 0x3fdc7ae147ae147bL    # 0.445

    mul-double v42, v4, v9

    if-eqz v78, :cond_29

    const/16 v3, -0x4076

    :goto_29
    move/from16 v44, v3

    goto :goto_2a

    :cond_29
    const v3, -0x5bc8f4

    goto :goto_29

    :goto_2a
    if-eqz v78, :cond_2a

    const v6, -0xdae6f1

    :cond_2a
    move/from16 v46, v6

    sub-double v34, v1, v42

    sub-double v36, v7, v42

    mul-double v38, v42, v49

    const-wide v47, 0x3fe4cccccccccccdL    # 0.65

    move-wide/from16 v40, v38

    move/from16 v45, v44

    invoke-virtual/range {v33 .. v48}, La/P;->b(DDDDDIIID)V

    const-wide v9, 0x3fe7ae147ae147aeL    # 0.74

    mul-double v39, v4, v9

    const/16 v44, 0x1

    const/16 v45, 0x0

    const-string v34, "!"

    move-wide/from16 v35, v1

    move-wide/from16 v37, v7

    move-wide/from16 v41, v42

    move/from16 v43, v46

    invoke-virtual/range {v33 .. v45}, La/P;->f(Ljava/lang/String;DDDDIZI)V

    :cond_2b
    :goto_2b
    return-void

    :cond_2c
    const-wide/high16 v2, 0x4047000000000000L    # 46.0

    const-wide/high16 v4, 0x404d000000000000L    # 58.0

    const-wide/high16 v51, 0x4036000000000000L    # 22.0

    const-wide/high16 v57, 0x403e000000000000L    # 30.0

    int-to-double v6, v1

    add-double v6, v6, v61

    mul-double v6, v6, v23

    add-double v34, v6, v67

    const-wide v6, 0x3fd4189374bc6a7fL    # 0.314

    mul-double v6, v6, v73

    add-double v36, v6, v65

    if-eqz v1, :cond_2d

    mul-double v6, v23, v61

    sub-double v6, v34, v6

    mul-double v8, v73, v69

    add-double v8, v8, v65

    const-wide v29, 0x3fe828f5c28f5c29L    # 0.755

    mul-double v29, v29, v73

    move-wide/from16 v43, v2

    move-wide/from16 v38, v4

    move-wide v3, v8

    iget v9, v0, La/R1;->f:I

    move-wide/from16 v79, v6

    move v7, v1

    move-wide/from16 v1, v79

    const-wide v5, 0x3fe8f5c28f5c28f6L    # 0.78

    move v13, v7

    move-wide/from16 v7, v29

    move-wide/from16 v29, v38

    move-wide/from16 v76, v43

    invoke-virtual/range {v0 .. v9}, La/R1;->a(DDDDI)V

    goto :goto_2c

    :cond_2d
    move v13, v1

    move-wide/from16 v76, v2

    move-wide/from16 v29, v4

    :goto_2c
    if-nez v13, :cond_2e

    iget-object v1, v12, La/Q1;->f:Ljava/lang/Double;

    goto :goto_2d

    :cond_2e
    const/4 v1, 0x1

    if-ne v13, v1, :cond_2f

    iget-object v1, v12, La/Q1;->g:Ljava/lang/Double;

    goto :goto_2d

    :cond_2f
    const/4 v1, 0x2

    if-ne v13, v1, :cond_30

    iget-object v1, v12, La/Q1;->h:Ljava/lang/Double;

    goto :goto_2d

    :cond_30
    iget-object v1, v12, La/Q1;->i:Ljava/lang/Double;

    :goto_2d
    const-wide v2, 0x3ff570a3d70a3d71L    # 1.34

    mul-double v38, v41, v2

    aget v2, v47, v13

    and-int v2, v2, v48

    if-eqz v78, :cond_31

    const/high16 v3, 0x38000000

    goto :goto_2e

    :cond_31
    const/high16 v3, 0x24000000

    :goto_2e
    or-int v40, v2, v3

    invoke-virtual/range {v33 .. v40}, La/P;->c(DDDI)V

    const-wide v2, 0x3fbe76c8b4395810L    # 0.119

    mul-double v44, v41, v2

    move-wide/from16 v38, v41

    const-wide v42, 0x406f400000000000L    # 250.0

    iget v2, v0, La/R1;->g:I

    const-wide v40, 0x4062200000000000L    # 145.0

    move/from16 v46, v2

    invoke-virtual/range {v33 .. v46}, La/P;->a(DDDDDDI)V

    if-eqz v1, :cond_32

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmpl-double v2, v2, v4

    if-eqz v2, :cond_32

    iget-object v2, v12, La/Q1;->e:Ljava/lang/Double;

    if-eqz v2, :cond_32

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(D)D

    move-result-wide v3

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    div-double/2addr v3, v1

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    const-wide v3, 0x406f400000000000L    # 250.0

    mul-double v42, v1, v3

    const-wide v1, 0x3fbeb851eb851eb8L    # 0.12

    mul-double v44, v38, v1

    aget v46, v47, v13

    const-wide v40, 0x4062200000000000L    # 145.0

    invoke-virtual/range {v33 .. v46}, La/P;->a(DDDDDDI)V

    :cond_32
    move-wide/from16 v8, v38

    const-wide v1, 0x3ff8a3d70a3d70a4L    # 1.54

    mul-double v5, v8, v1

    move v7, v13

    move-wide/from16 v1, v34

    move-wide/from16 v3, v36

    invoke-virtual/range {v0 .. v7}, La/R1;->d(DDDI)V

    const/4 v1, 0x1

    if-ne v7, v1, :cond_33

    invoke-virtual {v12}, La/Q1;->e()Ljava/lang/String;

    move-result-object v1

    goto :goto_2f

    :cond_33
    invoke-virtual {v0, v7}, La/R1;->e(I)Ljava/lang/String;

    move-result-object v1

    :goto_2f
    const-wide v2, 0x3fe50624dd2f1aa0L    # 0.657

    mul-double v2, v2, v73

    add-double v37, v2, v65

    const-wide v2, 0x3fd147ae147ae148L    # 0.27

    mul-double v2, v2, v23

    const-wide v4, 0x3fc74bc6a7ef9db2L    # 0.182

    mul-double v4, v4, v73

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(DD)D

    move-result-wide v2

    const-wide/high16 v4, 0x4037000000000000L    # 23.0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v39

    sub-double v41, v23, v71

    const/16 v44, 0x1

    const/16 v45, 0x0

    iget v2, v0, La/R1;->d:I

    move/from16 v43, v2

    move-wide/from16 v35, v34

    move-object/from16 v34, v1

    invoke-virtual/range {v33 .. v45}, La/P;->f(Ljava/lang/String;DDDDIZI)V

    move-wide/from16 v34, v35

    if-eqz v7, :cond_3a

    const/4 v1, 0x1

    if-eq v7, v1, :cond_39

    const/4 v3, 0x2

    if-eq v7, v3, :cond_35

    if-eqz v16, :cond_34

    const-string v2, "\u0414\u0456\u043c"

    goto :goto_31

    :cond_34
    const-string v2, "Home"

    goto :goto_31

    :cond_35
    iget-object v2, v12, La/Q1;->j:Ljava/lang/Double;

    if-eqz v2, :cond_37

    iget-object v2, v12, La/Q1;->h:Ljava/lang/Double;

    if-nez v2, :cond_36

    goto :goto_30

    :cond_36
    invoke-virtual {v12}, La/Q1;->b()Ljava/lang/String;

    move-result-object v2

    goto :goto_31

    :cond_37
    :goto_30
    if-eqz v16, :cond_38

    const-string v2, "\u0410\u041a\u0411"

    goto :goto_31

    :cond_38
    const-string v2, "Battery"

    goto :goto_31

    :cond_39
    const/4 v3, 0x2

    invoke-virtual {v12}, La/Q1;->g()Ljava/lang/String;

    move-result-object v2

    goto :goto_31

    :cond_3a
    const/4 v1, 0x1

    const/4 v3, 0x2

    if-eqz v16, :cond_3b

    const-string v2, "\u0421\u043e\u043d\u0446\u0435"

    goto :goto_31

    :cond_3b
    const-string v2, "Solar"

    :goto_31
    const-wide v13, 0x3feb9db22d0e5604L    # 0.863

    mul-double v13, v13, v73

    add-double v37, v13, v65

    const-wide v13, 0x3fc4dd2f1a9fbe77L    # 0.163

    mul-double v13, v13, v23

    const-wide v39, 0x3fc020c49ba5e354L    # 0.126

    move-object v6, v2

    mul-double v1, v73, v39

    invoke-static {v13, v14, v1, v2}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    const-wide/high16 v13, 0x402c000000000000L    # 14.0

    invoke-static {v13, v14, v1, v2}, Ljava/lang/Math;->min(DD)D

    move-result-wide v39

    sub-double v41, v23, v53

    const/16 v44, 0x0

    const/16 v45, 0x0

    iget v1, v0, La/R1;->e:I

    move/from16 v43, v1

    move-wide/from16 v35, v34

    move-object/from16 v34, v6

    invoke-virtual/range {v33 .. v45}, La/P;->f(Ljava/lang/String;DDDDIZI)V

    add-int/lit8 v1, v7, 0x1

    move-wide/from16 v41, v8

    const-wide/high16 v13, 0x4042000000000000L    # 36.0

    const/16 v75, 0x1

    goto/16 :goto_19
.end method

.method public final c(DDZ)V
    .locals 37

    move-object/from16 v0, p0

    move-wide/from16 v7, p3

    iget-wide v13, v0, La/R1;->i:D

    if-eqz p5, :cond_0

    const-wide v1, 0x3fadb22d0e560419L    # 0.058

    mul-double/2addr v1, v13

    const-wide/high16 v3, 0x4024000000000000L    # 10.0

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    :goto_0
    move-wide/from16 v17, v1

    goto :goto_1

    :cond_0
    const-wide/high16 v1, 0x402e000000000000L    # 15.0

    goto :goto_0

    :goto_1
    iget-object v15, v0, La/R1;->a:La/P;

    iget-object v9, v0, La/R1;->b:La/Q1;

    const-wide v33, 0x401999999999999aL    # 6.4

    const-wide v35, 0x3fed1eb851eb851fL    # 0.91

    const-string v10, "\u21161"

    const-string v11, "\u03a3"

    const-string v12, "sum"

    const-string v1, "single"

    iget-object v2, v9, La/Q1;->c:Ljava/lang/String;

    if-eqz p5, :cond_3

    const-wide v3, 0x4062800000000000L    # 148.0

    cmpg-double v3, v13, v3

    if-gez v3, :cond_3

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-wide v28, 0x3ffa666666666666L    # 1.65

    if-eqz v1, :cond_1

    const-wide v1, 0x3fe6666666666666L    # 0.7

    mul-double/2addr v1, v7

    add-double v1, v1, v17

    const-wide v3, 0x3ff6666666666666L    # 1.4

    mul-double v5, v7, v3

    move-wide/from16 v3, p1

    invoke-virtual/range {v0 .. v6}, La/R1;->f(DDD)V

    :goto_2
    move-object/from16 v19, v15

    goto :goto_4

    :cond_1
    invoke-virtual {v2, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    move-object/from16 v16, v11

    goto :goto_3

    :cond_2
    move-object/from16 v16, v10

    :goto_3
    mul-double v21, v7, v35

    mul-double v23, v7, v28

    iget v1, v0, La/R1;->h:I

    const/16 v26, 0x1

    const/16 v27, -0x1

    move-wide/from16 v19, p1

    move/from16 v25, v1

    invoke-virtual/range {v15 .. v27}, La/P;->f(Ljava/lang/String;DDDDIZI)V

    goto :goto_2

    :goto_4
    const-wide/high16 v1, 0x4041000000000000L    # 34.0

    sub-double v2, v13, v1

    sub-double v4, v2, v17

    mul-double v9, v7, v28

    sub-double/2addr v4, v9

    const-wide/high16 v9, 0x4008000000000000L    # 3.0

    sub-double/2addr v4, v9

    div-double v9, v4, v33

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->min(DD)D

    move-result-wide v6

    iget v10, v0, La/R1;->l:I

    iget-object v1, v0, La/R1;->k:Ljava/lang/String;

    const/4 v11, 0x0

    const/4 v12, 0x1

    move-wide v8, v4

    move-object/from16 v0, v19

    move-wide/from16 v4, p1

    invoke-virtual/range {v0 .. v12}, La/P;->f(Ljava/lang/String;DDDDIZI)V

    return-void

    :cond_3
    move-object/from16 v19, v15

    const-wide v3, 0x3fe8a3d70a3d70a4L    # 0.77

    mul-double/2addr v3, v7

    add-double v3, v3, v17

    const-wide v5, 0x3ff8a3d70a3d70a4L    # 1.54

    mul-double/2addr v5, v7

    move-object/from16 v0, p0

    move-object v15, v1

    move-object/from16 v16, v11

    move-object v11, v2

    move-wide v1, v3

    move-wide/from16 v3, p1

    invoke-virtual/range {v0 .. v6}, La/R1;->f(DDD)V

    if-nez p5, :cond_5

    invoke-virtual {v9}, La/Q1;->i()Ljava/lang/String;

    move-result-object v20

    const-wide/high16 v1, 0x4000000000000000L    # 2.0

    mul-double/2addr v1, v7

    add-double v21, v17, v1

    const-wide v3, 0x3ff1eb851eb851ecL    # 1.12

    mul-double v25, v7, v3

    const-wide/high16 v3, 0x4046000000000000L    # 44.0

    sub-double v3, v13, v3

    const-wide/high16 v5, 0x4020000000000000L    # 8.0

    mul-double/2addr v5, v7

    sub-double/2addr v3, v5

    sub-double v3, v3, v17

    sub-double v27, v3, v1

    iget v1, v0, La/R1;->d:I

    const/16 v30, 0x1

    const/16 v31, -0x1

    move-wide/from16 v23, p1

    move/from16 v29, v1

    invoke-virtual/range {v19 .. v31}, La/P;->f(Ljava/lang/String;DDDDIZI)V

    :cond_4
    move-wide/from16 v20, v13

    move-object v13, v0

    move-object v14, v11

    goto :goto_6

    :cond_5
    invoke-virtual {v11, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    move-object/from16 v1, v16

    goto :goto_5

    :cond_6
    move-object v1, v10

    :goto_5
    const-wide v2, 0x4000666666666666L    # 2.05

    mul-double/2addr v2, v7

    add-double v2, v2, v17

    const-wide v4, 0x3fc851eb851eb852L    # 0.19

    mul-double/2addr v4, v13

    iget v10, v0, La/R1;->h:I

    move-object v6, v11

    const/4 v11, 0x1

    const/4 v12, -0x1

    move-wide/from16 v20, v13

    move-object v13, v0

    move-object v14, v6

    move-wide v6, v7

    move-object/from16 v0, v19

    move-wide v8, v4

    move-wide/from16 v4, p1

    invoke-virtual/range {v0 .. v12}, La/P;->f(Ljava/lang/String;DDDDIZI)V

    :goto_6
    if-eqz p5, :cond_8

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-wide v0, 0x3ffe666666666666L    # 1.9

    goto :goto_7

    :cond_7
    const-wide v0, 0x400acccccccccccdL    # 3.35

    :goto_7
    mul-double v0, v0, p3

    add-double v0, v0, v17

    goto :goto_8

    :cond_8
    const-wide/16 v0, 0x0

    :goto_8
    if-eqz p5, :cond_9

    const/16 v2, 0x21

    goto :goto_9

    :cond_9
    const/16 v2, 0x2c

    :goto_9
    int-to-double v2, v2

    sub-double v10, v20, v2

    if-eqz p5, :cond_a

    mul-double v2, p3, v35

    const-wide v4, 0x4041800000000000L    # 35.0

    sub-double v4, v20, v4

    sub-double/2addr v4, v0

    const-wide v0, 0x401f99999999999aL    # 7.9

    div-double/2addr v4, v0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    :goto_a
    move-wide v14, v0

    goto :goto_b

    :cond_a
    const-wide v0, 0x3feccccccccccccdL    # 0.9

    mul-double v0, v0, p3

    goto :goto_a

    :goto_b
    const-wide v0, 0x401d333333333333L    # 7.3

    mul-double/2addr v0, v14

    sub-double v20, v10, v0

    const-wide v0, 0x3fdeb851eb851eb8L    # 0.48

    mul-double v24, v14, v0

    iget v2, v13, La/R1;->l:I

    const-wide/high16 v30, 0x3ff0000000000000L    # 1.0

    const-wide/16 v26, 0x0

    const-wide v28, 0x4076800000000000L    # 360.0

    move-wide/from16 v22, p1

    move/from16 v32, v2

    invoke-virtual/range {v19 .. v32}, La/P;->a(DDDDDDI)V

    sub-double v1, v20, v0

    const-wide v3, 0x3fd28f5c28f5c28fL    # 0.29

    mul-double/2addr v3, v14

    sub-double v3, p1, v3

    const-wide v5, 0x3fd5c28f5c28f5c3L    # 0.34

    mul-double v7, v14, v5

    iget v9, v13, La/R1;->l:I

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    move-object v0, v13

    invoke-virtual/range {v0 .. v9}, La/R1;->a(DDDDI)V

    const-wide v3, 0x3fdae147ae147ae1L    # 0.42

    sub-double v3, p1, v3

    const-wide v5, 0x3fd51eb851eb851fL    # 0.33

    mul-double/2addr v5, v14

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    iget v9, v0, La/R1;->l:I

    invoke-virtual/range {v0 .. v9}, La/R1;->a(DDDDI)V

    mul-double v8, v14, v33

    move-wide v2, v10

    iget v10, v13, La/R1;->l:I

    const/4 v11, 0x0

    const/4 v12, 0x1

    iget-object v1, v13, La/R1;->k:Ljava/lang/String;

    move-wide/from16 v4, p1

    move-wide v6, v14

    move-object/from16 v0, v19

    invoke-virtual/range {v0 .. v12}, La/P;->f(Ljava/lang/String;DDDDIZI)V

    return-void
.end method

.method public final d(DDDI)V
    .locals 20

    move-object/from16 v0, p0

    move/from16 v1, p7

    iget-object v2, v0, La/R1;->b:La/Q1;

    iget-object v3, v0, La/R1;->a:La/P;

    const/4 v4, 0x2

    const-wide/16 v16, 0x0

    if-ne v1, v4, :cond_5

    iget-boolean v4, v2, La/Q1;->b:Z

    if-nez v4, :cond_4

    iget-object v4, v2, La/Q1;->j:Ljava/lang/Double;

    if-eqz v4, :cond_4

    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v5

    cmpl-double v5, v5, v16

    if-nez v5, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    const-wide/high16 v6, 0x403e000000000000L    # 30.0

    cmpg-double v6, v4, v6

    const-wide/high16 v7, 0x4049000000000000L    # 50.0

    if-gez v6, :cond_1

    const-string v6, "battery-low"

    goto :goto_0

    :cond_1
    cmpg-double v6, v4, v7

    if-gez v6, :cond_2

    const-string v6, "battery-mid"

    goto :goto_0

    :cond_2
    const-string v6, "battery-ok"

    :goto_0
    const-wide/high16 v9, 0x4059000000000000L    # 100.0

    cmpl-double v11, v4, v9

    const-wide/high16 v18, 0x3ff0000000000000L    # 1.0

    if-ltz v11, :cond_3

    move-wide/from16 v12, v18

    goto :goto_1

    :cond_3
    const-wide v11, 0x4041666666666666L    # 34.8

    mul-double/2addr v4, v11

    div-double/2addr v4, v9

    const-wide v9, 0x401a666666666666L    # 6.6

    add-double/2addr v4, v9

    div-double/2addr v4, v7

    move-wide v12, v4

    :goto_1
    iget-boolean v11, v0, La/R1;->c:Z

    move-wide v14, v12

    const-wide/16 v12, 0x0

    move-wide/from16 v7, p3

    move-wide/from16 v9, p5

    move-object v4, v6

    move-wide/from16 v5, p1

    invoke-virtual/range {v3 .. v15}, La/P;->d(Ljava/lang/String;DDDZDD)V

    cmpg-double v4, v14, v18

    if-gez v4, :cond_6

    iget-boolean v11, v0, La/R1;->c:Z

    move-wide v12, v14

    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    const-string v4, "battery-empty"

    move-wide/from16 v5, p1

    move-wide/from16 v7, p3

    move-wide/from16 v9, p5

    invoke-virtual/range {v3 .. v15}, La/P;->d(Ljava/lang/String;DDDZDD)V

    goto :goto_3

    :cond_4
    :goto_2
    const-string v4, "battery-empty"

    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    iget-boolean v11, v0, La/R1;->c:Z

    const-wide/16 v12, 0x0

    move-wide/from16 v5, p1

    move-wide/from16 v7, p3

    move-wide/from16 v9, p5

    invoke-virtual/range {v3 .. v15}, La/P;->d(Ljava/lang/String;DDDZDD)V

    goto :goto_3

    :cond_5
    sget-object v4, La/R1;->n:[Ljava/lang/String;

    aget-object v4, v4, v1

    iget-boolean v11, v0, La/R1;->c:Z

    const-wide/16 v12, 0x0

    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    move-wide/from16 v5, p1

    move-wide/from16 v7, p3

    move-wide/from16 v9, p5

    invoke-virtual/range {v3 .. v15}, La/P;->d(Ljava/lang/String;DDDZDD)V

    :cond_6
    :goto_3
    const/4 v4, 0x1

    if-ne v1, v4, :cond_8

    iget-object v1, v2, La/Q1;->k:Ljava/lang/Double;

    if-eqz v1, :cond_8

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    cmpl-double v1, v1, v16

    if-nez v1, :cond_8

    const-wide v1, 0x3fc0624dd2f1a9fcL    # 0.128

    mul-double v12, p5, v1

    const-wide v1, 0x3fd051eb851eb852L    # 0.255

    mul-double v1, v1, p5

    add-double v1, v1, p1

    const-wide v5, 0x3fde147ae147ae14L    # 0.47

    mul-double v5, v5, p5

    sub-double v6, p3, v5

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    mul-double/2addr v8, v12

    iget-object v5, v0, La/R1;->m:[I

    aget v14, v5, v4

    iget-boolean v4, v0, La/R1;->c:Z

    if-eqz v4, :cond_7

    const v4, -0xc5c9b9

    :goto_4
    move/from16 v16, v4

    goto :goto_5

    :cond_7
    const/4 v4, -0x1

    goto :goto_4

    :goto_5
    const-wide v17, 0x3fe999999999999aL    # 0.8

    move-wide v10, v8

    move v15, v14

    move-wide v4, v1

    invoke-virtual/range {v3 .. v18}, La/P;->b(DDDDDIIID)V

    :cond_8
    return-void
.end method

.method public final e(I)Ljava/lang/String;
    .locals 3

    iget-object v0, p0, La/R1;->b:La/Q1;

    const/4 v1, 0x2

    if-ne p1, v1, :cond_0

    iget-object v2, v0, La/Q1;->j:Ljava/lang/Double;

    if-eqz v2, :cond_0

    invoke-virtual {v0}, La/Q1;->c()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    if-nez p1, :cond_1

    iget-object p1, v0, La/Q1;->f:Ljava/lang/Double;

    goto :goto_0

    :cond_1
    const/4 v2, 0x1

    if-ne p1, v2, :cond_2

    iget-object p1, v0, La/Q1;->g:Ljava/lang/Double;

    goto :goto_0

    :cond_2
    if-ne p1, v1, :cond_3

    iget-object p1, v0, La/Q1;->h:Ljava/lang/Double;

    goto :goto_0

    :cond_3
    iget-object p1, v0, La/Q1;->i:Ljava/lang/Double;

    :goto_0
    invoke-virtual {v0, p1}, La/Q1;->f(Ljava/lang/Double;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final f(DDD)V
    .locals 29

    move-object/from16 v0, p0

    const-wide v1, 0x3fe999999999999aL    # 0.8

    mul-double v11, p5, v1

    iget-boolean v1, v0, La/R1;->c:Z

    if-eqz v1, :cond_0

    const v2, 0x644ac4ff

    :goto_0
    move v10, v2

    goto :goto_1

    :cond_0
    const v2, 0x724798d3

    goto :goto_0

    :goto_1
    iget-object v13, v0, La/R1;->a:La/P;

    move-wide/from16 v4, p1

    move-wide/from16 v6, p3

    move-wide v8, v11

    move-object v3, v13

    invoke-virtual/range {v3 .. v10}, La/P;->c(DDDI)V

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    div-double v22, p5, v2

    sub-double v14, p1, v22

    sub-double v16, p3, v22

    if-eqz v1, :cond_1

    const v1, -0x487a4427

    :goto_2
    move/from16 v24, v1

    goto :goto_3

    :cond_1
    const v1, -0x22986854

    goto :goto_2

    :goto_3
    const v25, -0x20e6c5ab

    const v26, -0x19210901

    const-wide/high16 v27, 0x3ff0000000000000L    # 1.0

    move-wide/from16 v20, p5

    move-wide/from16 v18, p5

    invoke-virtual/range {v13 .. v28}, La/P;->b(DDDDDIIID)V

    const-wide v1, 0x3fd851eb851eb852L    # 0.38

    mul-double v18, p5, v1

    const-wide v22, 0x4076800000000000L    # 360.0

    const-wide/high16 v24, 0x3fe0000000000000L    # 0.5

    const-wide/16 v20, 0x0

    const v26, -0x661e0501

    move-wide/from16 v14, p1

    move-wide/from16 v16, p3

    invoke-virtual/range {v13 .. v26}, La/P;->a(DDDDDDI)V

    const-wide v1, 0x3fe6147ae147ae14L    # 0.69

    mul-double v9, p5, v1

    move-object v3, v13

    const/4 v13, -0x1

    const/4 v14, 0x1

    const-string v4, "\u0422"

    const/4 v15, 0x0

    move-wide/from16 v5, p1

    move-wide/from16 v7, p3

    invoke-virtual/range {v3 .. v15}, La/P;->f(Ljava/lang/String;DDDDIZI)V

    return-void
.end method
