package a;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: renamed from: a.e, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0008e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f48a;
    public final int b;
    public final int c;
    public final Map d;
    public final boolean e;

    /* JADX WARN: Failed to find 'out' block for switch in B:19:0x004f. Please report as an issue. */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public C0008e(String str, int i, int i2, String str2, String str3, boolean z, boolean z2) {
        List<Map> list;
        String str4 = str;
        int i3 = 1;
        this.e = z && i == 1 && str4.startsWith("p1");
        this.f48a = str4;
        this.b = i;
        this.c = i2;
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        HashMap map = AbstractC0006d.f45a;
        synchronized (AbstractC0006d.class) {
            HashMap map2 = AbstractC0006d.f45a;
            if (!map2.containsKey(str4)) {
                ArrayList arrayList = new ArrayList();
                switch (str4.hashCode()) {
                    case 3385124:
                        if (str4.equals("p1-0")) {
                            AbstractC0006d.c(arrayList);
                            AbstractC0006d.g(arrayList);
                            AbstractC0006d.l(arrayList);
                            AbstractC0006d.m(arrayList);
                            AbstractC0006d.n(arrayList);
                            AbstractC0006d.o(arrayList);
                            AbstractC0006d.p(arrayList);
                            AbstractC0006d.d(arrayList);
                            AbstractC0006d.e(arrayList);
                            AbstractC0006d.f(arrayList);
                            AbstractC0006d.h(arrayList);
                            AbstractC0006d.i(arrayList);
                            AbstractC0006d.j(arrayList);
                            AbstractC0006d.k(arrayList);
                            List listUnmodifiableList = Collections.unmodifiableList(arrayList);
                            map2.put(str4, listUnmodifiableList);
                            list = listUnmodifiableList;
                        } else {
                            list = Collections.EMPTY_LIST;
                        }
                        break;
                    case 3385125:
                        if (str4.equals("p1-1")) {
                            AbstractC0006d.q(arrayList);
                            AbstractC0006d.u(arrayList);
                            AbstractC0006d.z(arrayList);
                            AbstractC0006d.A(arrayList);
                            AbstractC0006d.B(arrayList);
                            AbstractC0006d.C(arrayList);
                            AbstractC0006d.D(arrayList);
                            AbstractC0006d.r(arrayList);
                            AbstractC0006d.s(arrayList);
                            AbstractC0006d.t(arrayList);
                            AbstractC0006d.v(arrayList);
                            AbstractC0006d.w(arrayList);
                            AbstractC0006d.x(arrayList);
                            AbstractC0006d.y(arrayList);
                            List listUnmodifiableList2 = Collections.unmodifiableList(arrayList);
                            map2.put(str4, listUnmodifiableList2);
                            list = listUnmodifiableList2;
                        } else {
                            list = Collections.EMPTY_LIST;
                        }
                        break;
                    case 3385126:
                        if (str4.equals("p1-2")) {
                            AbstractC0006d.E(arrayList);
                            AbstractC0006d.I(arrayList);
                            AbstractC0006d.N(arrayList);
                            AbstractC0006d.O(arrayList);
                            AbstractC0006d.P(arrayList);
                            AbstractC0006d.Q(arrayList);
                            AbstractC0006d.R(arrayList);
                            AbstractC0006d.F(arrayList);
                            AbstractC0006d.G(arrayList);
                            AbstractC0006d.H(arrayList);
                            AbstractC0006d.J(arrayList);
                            AbstractC0006d.K(arrayList);
                            AbstractC0006d.L(arrayList);
                            AbstractC0006d.M(arrayList);
                            List listUnmodifiableList3 = Collections.unmodifiableList(arrayList);
                            map2.put(str4, listUnmodifiableList3);
                            list = listUnmodifiableList3;
                        } else {
                            list = Collections.EMPTY_LIST;
                        }
                        break;
                    case 3387046:
                        if (str4.equals("p3-0")) {
                            AbstractC0006d.S(arrayList);
                            AbstractC0006d.W(arrayList);
                            AbstractC0006d.h0(arrayList);
                            AbstractC0006d.s0(arrayList);
                            AbstractC0006d.D0(arrayList);
                            AbstractC0006d.G0(arrayList);
                            AbstractC0006d.H0(arrayList);
                            AbstractC0006d.T(arrayList);
                            AbstractC0006d.U(arrayList);
                            AbstractC0006d.V(arrayList);
                            AbstractC0006d.X(arrayList);
                            AbstractC0006d.Y(arrayList);
                            AbstractC0006d.Z(arrayList);
                            AbstractC0006d.a0(arrayList);
                            AbstractC0006d.b0(arrayList);
                            AbstractC0006d.c0(arrayList);
                            AbstractC0006d.d0(arrayList);
                            AbstractC0006d.e0(arrayList);
                            AbstractC0006d.f0(arrayList);
                            AbstractC0006d.g0(arrayList);
                            AbstractC0006d.i0(arrayList);
                            AbstractC0006d.j0(arrayList);
                            AbstractC0006d.k0(arrayList);
                            AbstractC0006d.l0(arrayList);
                            AbstractC0006d.m0(arrayList);
                            AbstractC0006d.n0(arrayList);
                            AbstractC0006d.o0(arrayList);
                            AbstractC0006d.p0(arrayList);
                            AbstractC0006d.q0(arrayList);
                            AbstractC0006d.r0(arrayList);
                            AbstractC0006d.t0(arrayList);
                            AbstractC0006d.u0(arrayList);
                            AbstractC0006d.v0(arrayList);
                            AbstractC0006d.w0(arrayList);
                            AbstractC0006d.x0(arrayList);
                            AbstractC0006d.y0(arrayList);
                            AbstractC0006d.z0(arrayList);
                            AbstractC0006d.A0(arrayList);
                            AbstractC0006d.B0(arrayList);
                            AbstractC0006d.C0(arrayList);
                            AbstractC0006d.E0(arrayList);
                            AbstractC0006d.F0(arrayList);
                            List listUnmodifiableList4 = Collections.unmodifiableList(arrayList);
                            map2.put(str4, listUnmodifiableList4);
                            list = listUnmodifiableList4;
                        } else {
                            list = Collections.EMPTY_LIST;
                        }
                        break;
                    case 3387047:
                        if (str4.equals("p3-1")) {
                            AbstractC0006d.I0(arrayList);
                            AbstractC0006d.M0(arrayList);
                            AbstractC0006d.X0(arrayList);
                            AbstractC0006d.i1(arrayList);
                            AbstractC0006d.t1(arrayList);
                            AbstractC0006d.w1(arrayList);
                            AbstractC0006d.x1(arrayList);
                            AbstractC0006d.J0(arrayList);
                            AbstractC0006d.K0(arrayList);
                            AbstractC0006d.L0(arrayList);
                            AbstractC0006d.N0(arrayList);
                            AbstractC0006d.O0(arrayList);
                            AbstractC0006d.P0(arrayList);
                            AbstractC0006d.Q0(arrayList);
                            AbstractC0006d.R0(arrayList);
                            AbstractC0006d.S0(arrayList);
                            AbstractC0006d.T0(arrayList);
                            AbstractC0006d.U0(arrayList);
                            AbstractC0006d.V0(arrayList);
                            AbstractC0006d.W0(arrayList);
                            AbstractC0006d.Y0(arrayList);
                            AbstractC0006d.Z0(arrayList);
                            AbstractC0006d.a1(arrayList);
                            AbstractC0006d.b1(arrayList);
                            AbstractC0006d.c1(arrayList);
                            AbstractC0006d.d1(arrayList);
                            AbstractC0006d.e1(arrayList);
                            AbstractC0006d.f1(arrayList);
                            AbstractC0006d.g1(arrayList);
                            AbstractC0006d.h1(arrayList);
                            AbstractC0006d.j1(arrayList);
                            AbstractC0006d.k1(arrayList);
                            AbstractC0006d.l1(arrayList);
                            AbstractC0006d.m1(arrayList);
                            AbstractC0006d.n1(arrayList);
                            AbstractC0006d.o1(arrayList);
                            AbstractC0006d.p1(arrayList);
                            AbstractC0006d.q1(arrayList);
                            AbstractC0006d.r1(arrayList);
                            AbstractC0006d.s1(arrayList);
                            AbstractC0006d.u1(arrayList);
                            AbstractC0006d.v1(arrayList);
                            List listUnmodifiableList5 = Collections.unmodifiableList(arrayList);
                            map2.put(str4, listUnmodifiableList5);
                            list = listUnmodifiableList5;
                        } else {
                            list = Collections.EMPTY_LIST;
                        }
                        break;
                    default:
                        list = Collections.EMPTY_LIST;
                        break;
                }
            } else {
                list = (List) map2.get(str4);
            }
        }
        for (Map map3 : list) {
            int[] iArr = (int[]) AbstractC0030p.f71a.get(str2);
            if (iArr != null) {
                Object obj = map3.get("key");
                String strValueOf = obj != null ? String.valueOf(obj) : "";
                LinkedHashMap linkedHashMap2 = new LinkedHashMap(map3);
                int i4 = strValueOf.equals("export_surplus_power_number") ? iArr[6] : strValueOf.matches("program_[1-6]_power_number") ? iArr[5] : strValueOf.equals("battery_max_discharging_current_number") ? iArr[4] : strValueOf.equals("pv_power_number") ? iArr[3] : 0;
                int i5 = i3;
                if (i4 > 0) {
                    LinkedHashMap linkedHashMap3 = new LinkedHashMap(AbstractC0028o.r(linkedHashMap2.get("range")));
                    linkedHashMap3.put("max", Integer.valueOf(i4));
                    linkedHashMap2.put("range", linkedHashMap3);
                }
                i3 = i5;
                if (iArr[i5] == i3 && strValueOf.matches("program_[1-6]_soc_number")) {
                    linkedHashMap2.put("mask", 255);
                    linkedHashMap2.put("range", AbstractC0028o.o("min", 0, "max", 25700));
                    linkedHashMap2.put("validation", AbstractC0028o.o("min", 0, "max", 100));
                }
                map3 = linkedHashMap2;
            }
            C0012g c0012g = new C0012g(map3, i, i2);
            if (!c0012g.b.isEmpty() && (z2 || !"pv_power_sensor".equals(c0012g.b))) {
                linkedHashMap.put(c0012g.b, c0012g);
            }
            str4 = str;
        }
        if (str4.startsWith("p1")) {
            if (linkedHashMap.containsKey("load_l1_current_sensor")) {
                LinkedHashMap linkedHashMap4 = new LinkedHashMap(((C0012g) linkedHashMap.get("output_l1_current_sensor")).f54a);
                linkedHashMap4.put("key", "load_l1_current_sensor");
                linkedHashMap4.put("name", "Load L1 Current (Output, off-grid)");
                linkedHashMap.put("load_l1_current_sensor", new C0012g(linkedHashMap4, i, i2));
            }
            C0012g c0012g2 = (C0012g) linkedHashMap.get("generator_switch");
            if (c0012g2 != null) {
                LinkedHashMap linkedHashMap5 = new LinkedHashMap(c0012g2.f54a);
                linkedHashMap5.put("key", "generator_force_switch");
                linkedHashMap5.put("name", "Gen Force");
                linkedHashMap.put("generator_force_switch", new C0012g(linkedHashMap5, i, i2));
            }
        } else {
            HashMap map4 = AbstractC0030p.f71a;
            if ("p3-1".equals(str4)) {
                String strB = AbstractC0030p.b(str3);
                if (strB.equals("c94b12ba1fea1e78e0f32a0c611f36dd2c039648fff7e4b89852543b5a970910") || strB.equals("f1f3b1f75a57e698a7206163e6ebfb125677a0acfe985bb98b83ca3d506034d2")) {
                    linkedHashMap.put("generator_force_switch", new C0012g(AbstractC0028o.o("key", "generator_force_switch", "name", "Gen Force", "group", "Settings", "platform", "switch", "code", 3, "rule", Integer.valueOf(i3), "registers", new ArrayList(Arrays.asList(93)), "update_interval", 5, "lookup", new ArrayList(Arrays.asList(AbstractC0028o.o("key", 0, "value", Boolean.FALSE), AbstractC0028o.o("key", 17, "value", Boolean.TRUE)))), i, i2));
                }
            }
        }
        this.d = Collections.unmodifiableMap(linkedHashMap);
    }

    public final String a() {
        return String.valueOf(this.f48a) + "/" + this.b + "/" + this.c;
    }
}
