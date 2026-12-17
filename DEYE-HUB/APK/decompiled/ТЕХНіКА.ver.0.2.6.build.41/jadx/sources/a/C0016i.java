package a;

import java.util.HashMap;

/* JADX INFO: renamed from: a.i, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0016i extends HashMap {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final HashMap f58a = new HashMap();

    public final void a(S0 s0) {
        for (int i = 0; i < s0.b; i++) {
            int i2 = s0.f24a + i;
            remove(Integer.valueOf(i2));
            this.f58a.remove(Integer.valueOf(i2));
        }
    }

    @Override // java.util.HashMap, java.util.AbstractMap, java.util.Map
    public final void clear() {
        super.clear();
        this.f58a.clear();
    }
}
