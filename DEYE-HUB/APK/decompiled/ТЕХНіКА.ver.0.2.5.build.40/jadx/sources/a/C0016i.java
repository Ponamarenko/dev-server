package a;

import java.util.HashMap;

/* JADX INFO: renamed from: a.i, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0016i extends HashMap {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final HashMap f52a = new HashMap();

    public final void a(O0 o0) {
        for (int i = 0; i < o0.b; i++) {
            int i2 = o0.f19a + i;
            remove(Integer.valueOf(i2));
            this.f52a.remove(Integer.valueOf(i2));
        }
    }

    @Override // java.util.HashMap, java.util.AbstractMap, java.util.Map
    public final void clear() {
        super.clear();
        this.f52a.clear();
    }
}
