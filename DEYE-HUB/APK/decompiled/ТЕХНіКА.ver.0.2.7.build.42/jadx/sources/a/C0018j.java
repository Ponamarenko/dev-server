package a;

import java.util.AbstractMap;
import java.util.TreeMap;
import java.util.function.Predicate;

/* JADX INFO: renamed from: a.j, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class C0018j implements Predicate {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f63a = 0;
    public final /* synthetic */ C0024m b;
    public final /* synthetic */ long c;
    public final /* synthetic */ AbstractMap d;

    public /* synthetic */ C0018j(C0024m c0024m, long j, TreeMap treeMap) {
        this.b = c0024m;
        this.c = j;
        this.d = treeMap;
    }

    @Override // java.util.function.Predicate
    public final boolean test(Object obj) {
        Integer num = (Integer) obj;
        switch (this.f63a) {
            case 0:
                C0024m c0024m = this.b;
                c0024m.getClass();
                return c0024m.g(num.intValue(), this.c, ((Long) ((TreeMap) this.d).get(num)).longValue());
            default:
                C0024m c0024m2 = this.b;
                return c0024m2.f.contains(num) || c0024m2.j.contains(num) || ((Long) ((C0016i) this.d).getOrDefault(num, 0L)).longValue() > this.c;
        }
    }

    public /* synthetic */ C0018j(C0024m c0024m, C0016i c0016i, long j) {
        this.b = c0024m;
        this.d = c0016i;
        this.c = j;
    }
}
