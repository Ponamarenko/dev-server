package a;

import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.Map;
import java.util.Set;
import java.util.TimeZone;
import java.util.TreeMap;
import java.util.TreeSet;

/* JADX INFO: renamed from: a.m, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0024m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final C0008e f68a;
    public Boolean g;
    public long h;
    public boolean i;
    public final HashMap b = new HashMap();
    public final HashMap c = new HashMap();
    public final HashMap d = new HashMap();
    public final HashMap e = new HashMap();
    public final HashSet f = new HashSet();
    public final HashSet j = new HashSet();
    public final TreeSet k = new TreeSet();

    public C0024m(C0008e c0008e) {
        C0012g c0012g;
        this.f68a = c0008e;
        String[] strArr = AbstractC0028o.f72a;
        for (int i = 0; i < 32; i++) {
            String str = strArr[i];
            if ((str.startsWith("program_") || str.equals("time_of_use_select")) && (c0012g = (C0012g) c0008e.d.get(str)) != null && c0012g.i) {
                this.k.addAll(c0012g.f);
            }
        }
    }

    public static void c(C0016i c0016i, V0 v0, long j) {
        if (c0016i == null) {
            for (int i = 0; i < v0.b; i++) {
                c0016i.put(Integer.valueOf(v0.f30a + i), Long.valueOf(j + 60000));
            }
            return;
        }
        c0016i.getClass();
        for (int i2 = 0; i2 < v0.b; i2++) {
            int i3 = v0.f30a + i2;
            HashMap map = c0016i.f60a;
            int iMin = Math.min(4, ((Integer) map.getOrDefault(Integer.valueOf(i3), 0)).intValue() + 1);
            map.put(Integer.valueOf(i3), Integer.valueOf(iMin));
            c0016i.put(Integer.valueOf(i3), Long.valueOf(Math.min(60000L, 8000 << (iMin - 1)) + j));
        }
    }

    public static ArrayList d(TreeMap treeMap) {
        ArrayList arrayList = new ArrayList();
        Iterator it = treeMap.keySet().iterator();
        int i = -1;
        int i2 = -1;
        while (it.hasNext()) {
            int iIntValue = ((Integer) it.next()).intValue();
            if (i >= 0 && (iIntValue != i2 + 1 || iIntValue - i >= 32)) {
                arrayList.add(new V0(i, (i2 - i) + 1));
                i = -1;
            }
            if (i < 0) {
                i = iIntValue;
            }
            i2 = iIntValue;
        }
        if (i >= 0) {
            arrayList.add(new V0(i, (i2 - i) + 1));
        }
        return arrayList;
    }

    public static void e(Map map, LinkedHashSet linkedHashSet) {
        linkedHashSet.addAll(AbstractC0028o.r(map.get("enabled_lookup")).keySet());
        Object obj = AbstractC0028o.r(map.get("validation")).get("lookup");
        String strValueOf = obj == null ? "" : String.valueOf(obj);
        if (!strValueOf.isEmpty()) {
            linkedHashSet.add(strValueOf);
        }
        Iterator it = AbstractC0028o.c(map.get("sensors")).iterator();
        while (it.hasNext()) {
            e(AbstractC0028o.r(it.next()), linkedHashSet);
        }
    }

    public final void a(int i, int[] iArr, long j) {
        for (int i2 = 0; i2 < iArr.length; i2++) {
            int i3 = i + i2;
            this.b.put(Integer.valueOf(i3), Integer.valueOf(iArr[i2]));
            this.c.put(Integer.valueOf(i3), Long.valueOf(j));
            this.f.add(Integer.valueOf(i3));
        }
    }

    public final void b(HashMap map, long j) {
        this.b.putAll(map);
        this.f.addAll(map.keySet());
        for (Integer num : map.keySet()) {
            num.getClass();
            this.c.put(num, Long.valueOf(j));
        }
    }

    public final void f() {
        HashSet hashSet = this.f;
        TreeSet<Integer> treeSet = this.k;
        if (hashSet.containsAll(treeSet)) {
            this.i = false;
            return;
        }
        for (Integer num : treeSet) {
            num.getClass();
            this.c.remove(num);
            this.b.remove(num);
            hashSet.remove(num);
        }
        this.i = true;
    }

    public final boolean g(int i, long j, long j2) {
        Long l = (Long) this.c.get(Integer.valueOf(i));
        return l != null && j >= l.longValue() && j - l.longValue() < j2;
    }

    public final boolean h() {
        if (this.f68a.e && this.f.contains(194)) {
            Integer num = 0;
            if (num.equals(this.b.get(194))) {
                return true;
            }
        }
        return false;
    }

    public final void i(LinkedHashMap linkedHashMap, long j) {
        Double d = (Double) linkedHashMap.get("gridConnected");
        Double d2 = (Double) linkedHashMap.get("battery");
        if (d == null || d2 == null) {
            return;
        }
        boolean z = d.doubleValue() == 1.0d && d2.doubleValue() < -30.0d;
        if (Boolean.FALSE.equals(this.g) && z && j - this.h >= 60000) {
            this.i = true;
            this.h = j;
        }
        this.g = Boolean.valueOf(z);
    }

    public final int j() {
        int iIntValue = ((Integer) this.b.getOrDefault(10002, -1)).intValue();
        if (iIntValue < 0 || iIntValue > 20) {
            return -1;
        }
        return iIntValue;
    }

    public final ArrayList k(C0016i c0016i, long j) {
        TreeMap treeMap = new TreeMap();
        HashSet hashSet = new HashSet();
        String[] strArr = AbstractC0028o.b;
        int i = 0;
        while (i < 8) {
            p((C0012g) this.f68a.d.get(strArr[i]), treeMap, hashSet);
            i++;
            c0016i = c0016i;
            j = j;
        }
        treeMap.keySet().removeIf(new C0020k(this, c0016i, j, treeMap));
        return d(treeMap);
    }

    /* JADX WARN: Code duplicated, block: B:71:0x0157  */
    /* JADX WARN: Code duplicated, block: B:74:0x0160 A[LOOP:3: B:72:0x015d->B:74:0x0160, LOOP_END] */
    /* JADX WARN: Instruction removed from duplicated block: B:71:0x0157, please report this as an issue */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r7v1 */
    /* JADX WARN: Type inference failed for: r7v2, types: [int] */
    /* JADX WARN: Type inference failed for: r7v4 */
    /* JADX WARN: Type inference failed for: r7v5, types: [int] */
    /* JADX WARN: Type inference failed for: r7v8 */
    /* JADX WARN: Type inference failed for: r7v9 */
    /* JADX WARN: Type inference failed for: r9v13, types: [int] */
    public final ArrayList l(String[] strArr, C0016i c0016i, long j) {
        int i;
        TreeMap treeMap = new TreeMap();
        HashSet hashSet = new HashSet();
        String[] strArr2 = AbstractC0028o.f72a;
        boolean z = false;
        int i2 = 0;
        while (i2 < 32) {
            p((C0012g) this.f68a.d.get(strArr2[i2]), treeMap, hashSet);
            i2++;
            z = false;
        }
        int i3 = AbstractC0028o.d;
        ?? r7 = z;
        while (true) {
            if (r7 >= 4) {
                break;
            }
            if (((1 << r7) & i3) != 0) {
                if (r7 != 0 || (i3 & 512) == 0) {
                    C0008e c0008e = this.f68a;
                    if (c0008e.b == 3 && (r7 == 1 || r7 == 3)) {
                        boolean z2 = r7 == 1 ? true : z;
                        int i4 = (i3 >> (z2 ? 5 : 7)) & 3;
                        if (i4 == 1 || i4 == 2) {
                            p((C0012g) c0008e.d.get(z2 ? "grid_frequency_sensor" : "today_load_consumption_sensor"), treeMap, hashSet);
                            for (int i5 = 1; i5 <= 3; i5++) {
                                p((C0012g) this.f68a.d.get(i4 == 2 ? (z2 ? "grid_l" : "load_ups_l") + i5 + "_power_sensor" : (z2 ? "internal_ct" : "output_l") + i5 + "_current_sensor"), treeMap, hashSet);
                            }
                        } else {
                            for (String str : AbstractC0028o.f[r7]) {
                                p((C0012g) this.f68a.d.get(str), treeMap, hashSet);
                            }
                        }
                    } else {
                        while (i < r9) {
                            p((C0012g) this.f68a.d.get(str), treeMap, hashSet);
                        }
                    }
                } else {
                    p((C0012g) this.f68a.d.get("today_production_sensor"), treeMap, hashSet);
                }
            }
            z = false;
            r7++;
        }
        if (AbstractC0028o.e) {
            for (?? r8 = z; r8 < Math.min(9, strArr.length); r8++) {
                p((C0012g) this.f68a.d.get(strArr[r8]), treeMap, hashSet);
            }
        }
        treeMap.keySet().removeIf(new C0018j(this, j, treeMap));
        if (this.i || !Collections.disjoint(this.k, treeMap.keySet())) {
            for (Integer num : this.k) {
                num.getClass();
                if (((Long) c0016i.getOrDefault(num, 0L)).longValue() > j) {
                    treeMap.keySet().removeAll(this.k);
                    this.i = true;
                }
            }
            for (Integer num2 : this.k) {
                num2.getClass();
                treeMap.put(num2, 0L);
            }
            this.i = z;
        }
        treeMap.keySet().removeIf(new C0018j(this, c0016i, j));
        return d(treeMap);
    }

    public final V0 m(C0014h c0014h, C0016i c0016i, long j) {
        TreeMap treeMap = new TreeMap();
        HashSet hashSet = new HashSet();
        LinkedHashSet linkedHashSet = (LinkedHashSet) c0014h.b;
        C0008e c0008e = this.f68a;
        if (linkedHashSet == null) {
            Iterator it = c0008e.d.values().iterator();
            while (it.hasNext()) {
                p((C0012g) it.next(), treeMap, hashSet);
            }
        } else {
            Iterator it2 = linkedHashSet.iterator();
            while (it2.hasNext()) {
                C0016i c0016i2 = c0016i;
                p((C0012g) c0008e.d.get((String) it2.next()), treeMap, hashSet);
                c0014h = c0014h;
                c0016i = c0016i2;
                j = j;
            }
        }
        C0014h c0014h2 = c0014h;
        treeMap.entrySet().removeIf(new C0020k(this, c0014h2, c0016i, j));
        if (treeMap.isEmpty()) {
            return null;
        }
        Integer num = (Integer) treeMap.firstKey();
        int iIntValue = num.intValue();
        HashMap map = (HashMap) c0014h2.d;
        int iIntValue2 = ((Integer) map.getOrDefault(num, 32)).intValue();
        int i = 1;
        while (i < iIntValue2) {
            int i2 = iIntValue + i;
            if (!treeMap.containsKey(Integer.valueOf(i2)) || map.containsKey(Integer.valueOf(i2))) {
                break;
            }
            i++;
        }
        return new V0(iIntValue, i);
    }

    public final C0026n n(C0012g c0012g, HashMap map, long j) {
        if (c0012g.i) {
            int i = c0012g.g;
            if (i != 0 && i > j()) {
                return null;
            }
            String str = c0012g.b;
            boolean zEndsWith = str.endsWith("_power_sensor");
            Set<Integer> set = c0012g.f;
            boolean z = zEndsWith && set.size() > 1;
            HashMap map2 = this.e;
            HashSet hashSet = this.f;
            long j2 = 30000;
            if (!z || hashSet.containsAll(set)) {
                if (z) {
                    map2.remove(str);
                }
                boolean zStartsWith = str.startsWith("pv");
                HashMap map3 = this.b;
                if (zStartsWith && str.endsWith("_power_sensor")) {
                    if (!hashSet.containsAll(set)) {
                        return null;
                    }
                    for (Integer num : set) {
                        num.getClass();
                        Integer num2 = 65535;
                        if (num2.equals(map3.get(num))) {
                            return null;
                        }
                    }
                }
                C0008e c0008e = this.f68a;
                if (c0008e.b == 1 && "load_l1_current_sensor".equals(str) && (!h() || !hashSet.contains(164))) {
                    return null;
                }
                long jMin = Long.MAX_VALUE;
                for (Integer num3 : set) {
                    boolean z2 = z;
                    Set set2 = set;
                    long j3 = jMin;
                    HashMap map4 = map2;
                    num3.getClass();
                    Long l = (Long) this.c.get(num3);
                    if (l == null) {
                        return null;
                    }
                    map2 = map4;
                    jMin = Math.min(j3, l.longValue());
                    set = set2;
                    z = z2;
                    j2 = 30000;
                }
                if (jMin == Long.MAX_VALUE || jMin > j) {
                    return null;
                }
                long j4 = j - jMin;
                boolean zContains = str.contains("temperature");
                long j5 = c0012g.h;
                if (!zContains) {
                    j5 *= 2;
                }
                Set set3 = set;
                HashMap map5 = map2;
                if (j4 > Math.max(30000L, j5)) {
                    return null;
                }
                if (str.startsWith("today_") || str.startsWith("generator_energy_today")) {
                    TimeZone timeZone = TimeZone.getDefault();
                    if (Math.floorDiv(((long) timeZone.getOffset(jMin)) + jMin, 86400000L) != Math.floorDiv(j + ((long) timeZone.getOffset(j)), 86400000L)) {
                        return null;
                    }
                }
                Map map6 = c0012g.f54a;
                Iterator it = AbstractC0028o.r(map6.get("enabled_lookup")).keySet().iterator();
                while (it.hasNext()) {
                    Set set4 = set3;
                    long j6 = jMin;
                    HashMap map7 = map5;
                    if (!map.containsKey((String) it.next())) {
                        return null;
                    }
                    set3 = set4;
                    map5 = map7;
                    jMin = j6;
                }
                try {
                    Object objH = AbstractC0028o.h(c0012g.f54a, map3, c0008e.b, c0008e.c, map, this.d);
                    if ("device_phases_sensor".equals(str) && c0008e.b == 1) {
                        objH = Double.valueOf(1.0d);
                    }
                    if (set3.size() == 1) {
                        int iIntValue = ((Integer) map3.get(set3.iterator().next())).intValue();
                        if (c0012g.j && iIntValue >= 0 && iIntValue <= 63) {
                            objH = AbstractC0028o.c[iIntValue & 3];
                        }
                        if ("time_of_use_select".equals(str)) {
                            if (iIntValue >= 0 && iIntValue <= 511) {
                                if (objH == null) {
                                    objH = (iIntValue & 1) == 0 ? "Disabled" : "Enabled";
                                }
                            }
                            return null;
                        }
                    }
                    if (objH == null) {
                        return null;
                    }
                    if ((objH instanceof Number) && !Double.isFinite(((Number) objH).doubleValue())) {
                        return null;
                    }
                    if (objH instanceof Number) {
                        String strValueOf = "";
                        Object obj = map6.get("platform");
                        if (obj != null) {
                            strValueOf = String.valueOf(obj);
                        }
                        if ("binary_sensor".equals(strValueOf)) {
                            objH = Boolean.valueOf(((Number) objH).doubleValue() != 0.0d);
                        }
                    }
                    C0026n c0026n = new C0026n(objH, jMin, (set3.size() == 1 && ("time_of_use_select".equals(str) || "battery_bms_type_select".equals(str))) ? (Integer) map3.get(set3.iterator().next()) : null, !hashSet.containsAll(set3));
                    if (z) {
                        map5.put(str, c0026n);
                    }
                    return c0026n;
                } catch (ArithmeticException | IllegalArgumentException unused) {
                    return null;
                }
            }
            if (str.startsWith("pv") || hashSet.contains(set.iterator().next()) || !Collections.disjoint(set, this.j)) {
                map2.remove(str);
                return null;
            }
            C0026n c0026n2 = (C0026n) map2.get(str);
            if (c0026n2 != null) {
                long j7 = c0026n2.b;
                if (j >= j7 && j - j7 <= 30000) {
                    return new C0026n(c0026n2.f70a, j7, c0026n2.c, true);
                }
            }
        }
        return null;
    }

    public final void o(V0 v0) {
        for (int i = 0; i < v0.b; i++) {
            int i2 = v0.f30a + i;
            this.j.add(Integer.valueOf(i2));
            this.b.remove(Integer.valueOf(i2));
            this.c.remove(Integer.valueOf(i2));
            this.f.remove(Integer.valueOf(i2));
        }
    }

    public final void p(C0012g c0012g, TreeMap treeMap, HashSet hashSet) {
        if (c0012g == null || !c0012g.i) {
            return;
        }
        String str = c0012g.b;
        if (hashSet.add(str)) {
            C0008e c0008e = this.f68a;
            if (c0008e.b == 1 && "load_l1_current_sensor".equals(str) && !h()) {
                return;
            }
            int i = c0012g.g;
            if (i > 0 && j() < 0) {
                treeMap.put(10002, Long.MAX_VALUE);
                return;
            }
            if (i == 0 || i <= j()) {
                for (Integer num : c0012g.f) {
                    num.getClass();
                    treeMap.merge(num, Long.valueOf(c0012g.h), new C0022l());
                }
                LinkedHashSet linkedHashSet = new LinkedHashSet();
                e(c0012g.f54a, linkedHashSet);
                linkedHashSet.remove(str);
                Iterator it = linkedHashSet.iterator();
                while (it.hasNext()) {
                    p((C0012g) c0008e.d.get((String) it.next()), treeMap, hashSet);
                }
            }
        }
    }
}
