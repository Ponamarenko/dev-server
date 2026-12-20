.class public final La/B;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:I

.field public final c:I

.field public final d:Ljava/util/Map;

.field public final e:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;ZZ)V
    .locals 30

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move/from16 v2, p2

    move/from16 v3, p3

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x1

    if-eqz p6, :cond_0

    if-ne v2, v6, :cond_0

    const-string v7, "p1"

    invoke-virtual {v0, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    move v7, v6

    goto :goto_0

    :cond_0
    move v7, v4

    :goto_0
    iput-boolean v7, v1, La/B;->e:Z

    iput-object v0, v1, La/B;->a:Ljava/lang/String;

    iput v2, v1, La/B;->b:I

    iput v3, v1, La/B;->c:I

    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v8, La/A;->a:Ljava/util/HashMap;

    const-class v8, La/A;

    monitor-enter v8

    :try_start_0
    sget-object v9, La/A;->a:Ljava/util/HashMap;

    invoke-virtual {v9, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1

    invoke-virtual {v9, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v8

    goto/16 :goto_3

    :catchall_0
    move-exception v0

    goto/16 :goto_c

    :cond_1
    :try_start_1
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v11

    sparse-switch v11, :sswitch_data_0

    goto/16 :goto_1

    :sswitch_0
    const-string v11, "p3-1"

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_2

    goto/16 :goto_1

    :cond_2
    invoke-static {v10}, La/A;->I0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->M0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->X0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->i1(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->t1(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->w1(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->x1(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->J0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->K0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->L0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->N0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->O0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->P0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->Q0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->R0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->S0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->T0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->U0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->V0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->W0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->Y0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->Z0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->a1(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->b1(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->c1(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->d1(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->e1(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->f1(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->g1(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->h1(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->j1(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->k1(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->l1(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->m1(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->n1(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->o1(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->p1(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->q1(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->r1(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->s1(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->u1(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->v1(Ljava/util/ArrayList;)V

    goto/16 :goto_2

    :sswitch_1
    const-string v11, "p3-0"

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_3

    goto/16 :goto_1

    :cond_3
    invoke-static {v10}, La/A;->S(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->W(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->h0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->s0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->D0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->G0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->H0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->T(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->U(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->V(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->X(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->Y(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->Z(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->a0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->b0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->c0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->d0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->e0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->f0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->g0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->i0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->j0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->k0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->l0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->m0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->n0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->o0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->p0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->q0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->r0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->t0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->u0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->v0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->w0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->x0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->y0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->z0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->A0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->B0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->C0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->E0(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->F0(Ljava/util/ArrayList;)V

    goto/16 :goto_2

    :sswitch_2
    const-string v11, "p1-2"

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_4

    goto :goto_1

    :cond_4
    invoke-static {v10}, La/A;->E(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->I(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->N(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->O(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->P(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->Q(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->R(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->F(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->G(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->H(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->J(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->K(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->L(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->M(Ljava/util/ArrayList;)V

    goto :goto_2

    :sswitch_3
    const-string v11, "p1-1"

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_5

    goto :goto_1

    :cond_5
    invoke-static {v10}, La/A;->q(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->u(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->z(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->A(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->B(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->C(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->D(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->r(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->s(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->t(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->v(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->w(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->x(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->y(Ljava/util/ArrayList;)V

    goto :goto_2

    :sswitch_4
    const-string v11, "p1-0"

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_6

    :goto_1
    sget-object v9, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v8

    goto :goto_3

    :cond_6
    :try_start_2
    invoke-static {v10}, La/A;->c(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->g(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->l(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->m(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->n(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->o(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->p(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->d(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->e(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->f(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->h(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->i(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->j(Ljava/util/ArrayList;)V

    invoke-static {v10}, La/A;->k(Ljava/util/ArrayList;)V

    :goto_2
    invoke-static {v10}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v10

    invoke-virtual {v9, v0, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v8

    move-object v9, v10

    :goto_3
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_4
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const/4 v10, 0x5

    const/4 v11, 0x3

    if-nez v8, :cond_c

    const-string v4, "p1"

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8

    const-string v0, "load_l1_current_sensor"

    invoke-interface {v7, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    new-instance v0, Ljava/util/LinkedHashMap;

    const-string v4, "output_l1_current_sensor"

    invoke-virtual {v7, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La/D;

    iget-object v4, v4, La/D;->a:Ljava/util/Map;

    invoke-direct {v0, v4}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    const-string v4, "key"

    const-string v5, "load_l1_current_sensor"

    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "name"

    const-string v5, "Load L1 Current (Output, off-grid)"

    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "load_l1_current_sensor"

    new-instance v5, La/D;

    invoke-direct {v5, v0, v2, v3}, La/D;-><init>(Ljava/util/Map;II)V

    invoke-interface {v7, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    const-string v0, "generator_switch"

    invoke-virtual {v7, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/D;

    if-eqz v0, :cond_b

    new-instance v4, Ljava/util/LinkedHashMap;

    iget-object v0, v0, La/D;->a:Ljava/util/Map;

    invoke-direct {v4, v0}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    const-string v0, "key"

    const-string v5, "generator_force_switch"

    invoke-interface {v4, v0, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "name"

    const-string v5, "Gen Force"

    invoke-interface {v4, v0, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "generator_force_switch"

    new-instance v5, La/D;

    invoke-direct {v5, v4, v2, v3}, La/D;-><init>(Ljava/util/Map;II)V

    invoke-interface {v7, v0, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_5

    :cond_8
    sget-object v4, La/M;->a:Ljava/util/HashMap;

    const-string v4, "p3-1"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    goto/16 :goto_5

    :cond_9
    invoke-static/range {p5 .. p5}, La/M;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "c94b12ba1fea1e78e0f32a0c611f36dd2c039648fff7e4b89852543b5a970910"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_a

    const-string v4, "f1f3b1f75a57e698a7206163e6ebfb125677a0acfe985bb98b83ca3d506034d2"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    goto/16 :goto_5

    :cond_a
    const-string v12, "key"

    const-string v13, "generator_force_switch"

    const-string v14, "name"

    const-string v15, "Gen Force"

    const-string v16, "group"

    const-string v17, "Settings"

    const-string v18, "platform"

    const-string v19, "switch"

    const-string v20, "code"

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    const-string v22, "rule"

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    const-string v24, "registers"

    const/16 v0, 0x5d

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    new-instance v4, Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const-string v26, "update_interval"

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v27

    const-string v28, "lookup"

    const-string v0, "key"

    const-string v6, "value"

    sget-object v8, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {v0, v5, v6, v8}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, La/L;->p([Ljava/lang/Object;)Ljava/util/LinkedHashMap;

    move-result-object v0

    const-string v5, "key"

    const/16 v6, 0x11

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v8, "value"

    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {v5, v6, v8, v9}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, La/L;->p([Ljava/lang/Object;)Ljava/util/LinkedHashMap;

    move-result-object v5

    filled-new-array {v0, v5}, [Ljava/lang/Object;

    move-result-object v0

    new-instance v5, Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v5, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object/from16 v25, v4

    move-object/from16 v29, v5

    filled-new-array/range {v12 .. v29}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, La/L;->p([Ljava/lang/Object;)Ljava/util/LinkedHashMap;

    move-result-object v0

    const-string v4, "generator_force_switch"

    new-instance v5, La/D;

    invoke-direct {v5, v0, v2, v3}, La/D;-><init>(Ljava/util/Map;II)V

    invoke-interface {v7, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_b
    :goto_5
    invoke-static {v7}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, v1, La/B;->d:Ljava/util/Map;

    return-void

    :cond_c
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map;

    new-instance v12, La/D;

    sget-object v13, La/M;->a:Ljava/util/HashMap;

    move-object/from16 v14, p4

    invoke-virtual {v13, v14}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, [I

    if-nez v13, :cond_d

    goto/16 :goto_9

    :cond_d
    const-string v15, "key"

    const-string v16, ""

    invoke-interface {v8, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    if-nez v15, :cond_e

    :goto_6
    move-object/from16 v15, v16

    goto :goto_7

    :cond_e
    invoke-static {v15}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v16

    goto :goto_6

    :goto_7
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4, v8}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    const-string v8, "pv_power_number"

    invoke-virtual {v15, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_f

    aget v8, v13, v11

    goto :goto_8

    :cond_f
    const/4 v8, 0x0

    :goto_8
    const-string v11, "battery_max_discharging_current_number"

    invoke-virtual {v15, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_10

    const/4 v8, 0x4

    aget v8, v13, v8

    :cond_10
    const-string v11, "program_[1-6]_power_number"

    invoke-virtual {v15, v11}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_11

    aget v8, v13, v10

    :cond_11
    const-string v10, "export_surplus_power_number"

    invoke-virtual {v15, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_12

    const/4 v8, 0x6

    aget v8, v13, v8

    :cond_12
    const-string v10, "max"

    const-string v11, "range"

    move/from16 v17, v6

    if-lez v8, :cond_13

    new-instance v6, Ljava/util/LinkedHashMap;

    invoke-virtual {v4, v11}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v18

    invoke-static/range {v18 .. v18}, La/L;->s(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    invoke-direct {v6, v0}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v6, v10, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v4, v11, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_13
    aget v0, v13, v17

    move/from16 v6, v17

    if-ne v0, v6, :cond_14

    const-string v0, "program_[1-6]_soc_number"

    invoke-virtual {v15, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    const/16 v0, 0xff

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v8, "mask"

    invoke-interface {v4, v8, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v0, 0x6464

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v8, "min"

    filled-new-array {v8, v5, v10, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, La/L;->p([Ljava/lang/Object;)Ljava/util/LinkedHashMap;

    move-result-object v0

    invoke-interface {v4, v11, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v0, 0x64

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v8, v5, v10, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, La/L;->p([Ljava/lang/Object;)Ljava/util/LinkedHashMap;

    move-result-object v0

    const-string v8, "validation"

    invoke-interface {v4, v8, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_14
    move-object v8, v4

    :goto_9
    invoke-direct {v12, v8, v2, v3}, La/D;-><init>(Ljava/util/Map;II)V

    iget-object v0, v12, La/D;->b:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_15

    if-nez p7, :cond_16

    const-string v0, "pv_power_sensor"

    iget-object v4, v12, La/D;->b:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    goto :goto_b

    :cond_15
    :goto_a
    move-object/from16 v0, p1

    const/4 v4, 0x0

    goto/16 :goto_4

    :cond_16
    :goto_b
    iget-object v0, v12, La/D;->b:Ljava/lang/String;

    invoke-interface {v7, v0, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a

    :goto_c
    :try_start_3
    monitor-exit v8
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x33a724 -> :sswitch_4
        0x33a725 -> :sswitch_3
        0x33a726 -> :sswitch_2
        0x33aea6 -> :sswitch_1
        0x33aea7 -> :sswitch_0
    .end sparse-switch
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, La/B;->a:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, La/B;->b:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, La/B;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
