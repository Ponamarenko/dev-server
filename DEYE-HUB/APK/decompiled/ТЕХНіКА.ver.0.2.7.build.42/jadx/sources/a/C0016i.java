package a;

import java.util.HashMap;

/* JADX INFO: renamed from: a.i, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0016i extends HashMap {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final HashMap f60a = new HashMap();

    public final void a(V0 v0) {
        for (int i = 0; i < v0.b; i++) {
            int i2 = v0.f30a + i;
            remove(Integer.valueOf(i2));
            this.f60a.remove(Integer.valueOf(i2));
        }
    }

    @Override // java.util.HashMap, java.util.AbstractMap, java.util.Map
    public final void clear() {
        super.clear();
        this.f60a.clear();
    }
}
