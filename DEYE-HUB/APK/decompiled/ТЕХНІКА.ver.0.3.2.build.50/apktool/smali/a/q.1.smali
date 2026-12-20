.class public final synthetic La/q;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    iput p3, p0, La/q;->a:I

    iput-object p1, p0, La/q;->b:Ljava/lang/Object;

    iput-object p2, p0, La/q;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 19

    move-object/from16 v1, p0

    iget v0, v1, La/q;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, v1, La/q;->b:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, La/m1;

    iget-object v0, v1, La/q;->c:Ljava/lang/Object;

    move-object v8, v0

    check-cast v8, La/k1;

    monitor-enter v2

    const/4 v9, 0x0

    :try_start_0
    iput-boolean v9, v8, La/k1;->f:Z

    iget-object v0, v2, La/m1;->w:La/k1;

    if-ne v0, v8, :cond_8

    iget-wide v3, v8, La/k1;->d:J

    iget-object v0, v8, La/k1;->a:La/y;

    invoke-virtual {v2, v3, v4, v0}, La/m1;->b(JLa/y;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_9

    :cond_0
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    iget-object v10, v2, La/m1;->u:La/x1;

    if-eqz v10, :cond_9

    iget-object v0, v10, La/x1;->g:La/s1;

    if-nez v0, :cond_1

    goto/16 :goto_a

    :cond_1
    sget-object v3, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    iget-object v0, v0, La/s1;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v4, v8, La/k1;->b:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v11, 0x1

    if-eqz v0, :cond_4

    iget-object v0, v2, La/m1;->i:La/h0;

    const/4 v3, 0x7

    invoke-virtual {v0, v3}, La/h0;->a(I)V

    :try_start_1
    iget-object v0, v8, La/k1;->e:La/E;

    iget-object v3, v2, La/m1;->z:La/F;

    invoke-virtual {v10, v0, v3}, La/x1;->j(La/E;Ljava/util/HashMap;)Z

    move-result v0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    xor-int/2addr v0, v11

    move v11, v0

    goto :goto_3

    :goto_0
    move-object v7, v0

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    :goto_1
    iget-wide v3, v8, La/k1;->d:J

    iget-object v5, v8, La/k1;->a:La/y;

    const/16 v6, 0x41

    invoke-virtual/range {v2 .. v7}, La/m1;->c(JLa/y;ILjava/lang/Exception;)V

    iget v0, v8, La/k1;->g:I

    add-int/2addr v0, v11

    iput v0, v8, La/k1;->g:I

    const/4 v3, 0x3

    if-lt v0, v3, :cond_2

    move v9, v11

    :cond_2
    monitor-enter v2

    :try_start_2
    iget-wide v3, v8, La/k1;->d:J

    iget-object v0, v8, La/k1;->a:La/y;

    invoke-virtual {v2, v3, v4, v0}, La/m1;->b(JLa/y;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, v2, La/m1;->u:La/x1;

    if-ne v0, v10, :cond_3

    invoke-virtual {v2}, La/m1;->a()V

    goto :goto_2

    :catchall_0
    move-exception v0

    goto :goto_4

    :cond_3
    :goto_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move v11, v9

    :goto_3
    invoke-virtual {v10}, La/x1;->f()Ljava/util/LinkedHashMap;

    move-result-object v3

    :cond_4
    move-object/from16 v17, v3

    move/from16 v18, v11

    goto :goto_5

    :goto_4
    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0

    :goto_5
    monitor-enter v2

    :try_start_4
    iget-object v0, v2, La/m1;->w:La/k1;

    if-ne v0, v8, :cond_7

    iget-wide v3, v8, La/k1;->d:J

    iget-object v0, v8, La/k1;->a:La/y;

    invoke-virtual {v2, v3, v4, v0}, La/m1;->b(JLa/y;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_7

    :cond_5
    if-eqz v18, :cond_6

    const/4 v0, 0x0

    iput-object v0, v2, La/m1;->w:La/k1;

    goto :goto_6

    :catchall_1
    move-exception v0

    goto :goto_8

    :cond_6
    :goto_6
    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    iget-object v11, v2, La/m1;->n:La/j1;

    iget-wide v12, v8, La/k1;->d:J

    iget-object v14, v8, La/k1;->a:La/y;

    iget-object v15, v8, La/k1;->b:Ljava/lang/String;

    iget-object v0, v8, La/k1;->c:Ljava/lang/String;

    move-object/from16 v16, v0

    invoke-interface/range {v11 .. v18}, La/j1;->d(JLa/y;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    if-nez v18, :cond_9

    iget-object v0, v2, La/m1;->u:La/x1;

    if-ne v0, v10, :cond_9

    invoke-virtual {v2}, La/m1;->o()V

    goto :goto_a

    :cond_7
    :goto_7
    :try_start_5
    monitor-exit v2

    goto :goto_a

    :goto_8
    monitor-exit v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw v0

    :catchall_2
    move-exception v0

    goto :goto_b

    :cond_8
    :goto_9
    :try_start_6
    monitor-exit v2

    :cond_9
    :goto_a
    return-void

    :goto_b
    monitor-exit v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    throw v0

    :pswitch_0
    iget-object v0, v1, La/q;->b:Ljava/lang/Object;

    check-cast v0, La/E0;

    iget-object v0, v0, La/E0;->b:Lua/tehnika/monitor/MainActivity;

    iget-boolean v2, v0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v2, :cond_a

    iget-object v2, v0, Lua/tehnika/monitor/MainActivity;->D:La/U1;

    iget-object v3, v1, La/q;->c:Ljava/lang/Object;

    check-cast v3, La/U1;

    if-ne v2, v3, :cond_a

    iget-boolean v2, v3, La/U1;->h:Z

    if-nez v2, :cond_a

    invoke-virtual {v0, v3}, Lua/tehnika/monitor/MainActivity;->y(La/U1;)V

    :cond_a
    return-void

    :pswitch_1
    iget-object v0, v1, La/q;->b:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    iget-object v2, v1, La/q;->c:Ljava/lang/Object;

    check-cast v2, La/y;

    iget-boolean v3, v0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v3, :cond_b

    iget-boolean v3, v0, Lua/tehnika/monitor/MainActivity;->j:Z

    if-eqz v3, :cond_b

    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->X:La/y;

    if-ne v3, v2, :cond_b

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->n()V

    :cond_b
    return-void

    :pswitch_2
    iget-object v0, v1, La/q;->b:Ljava/lang/Object;

    check-cast v0, La/r;

    iget-object v2, v0, La/r;->a:La/v;

    iget-object v3, v2, La/v;->g:La/r;

    if-ne v3, v0, :cond_f

    iget-object v0, v1, La/q;->c:Ljava/lang/Object;

    check-cast v0, Landroid/bluetooth/le/ScanResult;

    invoke-virtual {v0}, Landroid/bluetooth/le/ScanResult;->getScanRecord()Landroid/bluetooth/le/ScanRecord;

    move-result-object v3

    if-nez v3, :cond_c

    goto :goto_c

    :cond_c
    invoke-virtual {v0}, Landroid/bluetooth/le/ScanResult;->getScanRecord()Landroid/bluetooth/le/ScanRecord;

    move-result-object v3

    invoke-virtual {v3}, Landroid/bluetooth/le/ScanRecord;->getDeviceName()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_f

    const-string v4, "(?i)(AP_|DEYE[-_ ]?|WI[-_]?BLE[-_ ]?)[A-Za-z0-9_-]{3,32}"

    invoke-virtual {v3, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_d

    goto :goto_c

    :cond_d
    iget-object v4, v2, La/v;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Landroid/bluetooth/le/ScanResult;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_f

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/16 v6, 0x28

    if-lt v5, v6, :cond_e

    goto :goto_c

    :cond_e
    invoke-virtual {v0}, Landroid/bluetooth/le/ScanResult;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v5, v2, La/v;->c:Ljava/util/ArrayList;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u2026"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v7

    add-int/lit8 v7, v7, -0x4

    const/4 v8, 0x0

    invoke-static {v8, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    invoke-virtual {v3, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/bluetooth/le/ScanResult;->getRssi()I

    move-result v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " dBm"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-string v3, "bleScan"

    iget-object v2, v2, La/v;->b:La/l;

    invoke-virtual {v2, v3, v0, v8}, La/l;->A(Ljava/lang/String;II)V

    :cond_f
    :goto_c
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
