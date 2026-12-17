package a;

import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.Map;
import java.util.TreeMap;
import java.util.function.Predicate;

/* JADX INFO: renamed from: a.k, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class C0020k implements Predicate {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f62a = 0;
    public final /* synthetic */ C0024m b;
    public final /* synthetic */ C0016i c;
    public final /* synthetic */ long d;
    public final /* synthetic */ Object e;

    public /* synthetic */ C0020k(C0024m c0024m, C0014h c0014h, C0016i c0016i, long j) {
        this.b = c0024m;
        this.e = c0014h;
        this.c = c0016i;
        this.d = j;
    }

    @Override // java.util.function.Predicate
    public final boolean test(Object obj) {
        switch (this.f62a) {
            case 0:
                Map.Entry entry = (Map.Entry) obj;
                C0024m c0024m = this.b;
                Long l = (Long) c0024m.c.get(entry.getKey());
                if (!c0024m.j.contains(entry.getKey())) {
                    C0014h c0014h = (C0014h) this.e;
                    if (!((HashSet) c0014h.c).contains(entry.getKey())) {
                        long jLongValue = ((Long) this.c.getOrDefault(entry.getKey(), 0L)).longValue();
                        long j = this.d;
                        if (jLongValue <= j && (l == null || (l.longValue() < c0014h.f56a && l.longValue() != j && (((LinkedHashSet) c0014h.b) != null || Math.max(0L, j - l.longValue()) >= Math.max(6000L, ((Long) entry.getValue()).longValue()))))) {
                            return false;
                        }
                    }
                }
                return true;
            default:
                Integer num = (Integer) obj;
                C0024m c0024m2 = this.b;
                if (!c0024m2.f.contains(num)) {
                    long jLongValue2 = ((Long) this.c.getOrDefault(num, 0L)).longValue();
                    long j2 = this.d;
                    if (jLongValue2 <= j2 && !c0024m2.g(num.intValue(), j2, ((Long) ((TreeMap) this.e).get(num)).longValue())) {
                        return false;
                    }
                }
                return true;
        }
    }

    public /* synthetic */ C0020k(C0024m c0024m, C0016i c0016i, long j, TreeMap treeMap) {
        this.b = c0024m;
        this.c = c0016i;
        this.d = j;
        this.e = treeMap;
    }
}
