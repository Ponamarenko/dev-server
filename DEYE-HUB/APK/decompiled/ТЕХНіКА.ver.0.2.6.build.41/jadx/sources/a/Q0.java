package a;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.TreeSet;

/* JADX INFO: loaded from: classes.dex */
public final class Q0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f22a;
    public final String b;
    public final boolean c;
    public final LinkedHashMap d = new LinkedHashMap();

    public Q0(String str, String str2, boolean z) {
        this.f22a = str;
        this.b = str2;
        this.c = z;
    }

    public static ArrayList b(TreeSet treeSet, int i) {
        ArrayList arrayList = new ArrayList();
        Iterator it = treeSet.iterator();
        int i2 = -1;
        int i3 = -1;
        while (it.hasNext()) {
            int iIntValue = ((Integer) it.next()).intValue();
            if (i2 < 0) {
                i2 = iIntValue;
            } else if (iIntValue - i3 > i || iIntValue - i2 >= 125) {
                arrayList.add(new S0(i2, (i3 - i2) + 1));
                i2 = iIntValue;
            }
            i3 = iIntValue;
        }
        if (i2 >= 0) {
            arrayList.add(new S0(i2, (i3 - i2) + 1));
        }
        return arrayList;
    }

    public final LinkedHashMap a(HashMap map, int i, int i2) throws P0 {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        LinkedHashMap linkedHashMap2 = this.d;
        for (Map.Entry entry : linkedHashMap2.entrySet()) {
            if (!((String) entry.getKey()).equals("ratedPower")) {
                linkedHashMap.put((String) entry.getKey(), ((String) entry.getKey()).equals("pv") ? null : ((N0) entry.getValue()).b(map, i, i2));
            }
        }
        N0 n0 = (N0) linkedHashMap2.get("pv");
        if (i2 >= 1 && i2 <= n0.m.length) {
            double dDoubleValue = 0.0d;
            for (int i3 = 0; i3 < i2; i3++) {
                N0 n1 = n0.m[i3];
                for (int i4 : n1.f17a) {
                    Integer num = (Integer) map.get(Integer.valueOf(i4));
                    if (num != null && num.intValue() != 65535) {
                    }
                }
                Double dB = n1.b(map, i, i2);
                if (dB != null) {
                    dDoubleValue += dB.doubleValue();
                }
            }
            if (!AbstractC0028o.a(dDoubleValue, n0.i, n0.j)) {
                linkedHashMap.put("pv", Double.valueOf(dDoubleValue));
                return linkedHashMap;
            }
            if (!this.c && n0.l) {
                throw new P0("SolarMan validation: PV");
            }
        }
        return linkedHashMap;
    }

    public final ArrayList c(int i, int i2) {
        TreeSet treeSet = new TreeSet();
        for (Map.Entry entry : this.d.entrySet()) {
            if (!((String) entry.getKey()).equals("ratedPower") && (i2 != 0 || !((String) entry.getKey()).equals("pv"))) {
                ((N0) entry.getValue()).a(treeSet, i, i2);
            }
        }
        return b(treeSet, i2 == 0 ? 1 : 9);
    }
}
