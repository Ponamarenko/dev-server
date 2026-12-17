package a;

import java.io.IOException;
import java.util.Collections;
import java.util.Map;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class Q implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f21a;
    public final /* synthetic */ Object b;
    public final /* synthetic */ Object c;

    public /* synthetic */ Q(Object obj, Object obj2, int i) {
        this.f21a = i;
        this.b = obj;
        this.c = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        M0 m0;
        boolean z;
        switch (this.f21a) {
            case 0:
                MainActivity mainActivity = (MainActivity) this.b;
                C0000a c0000a = (C0000a) this.c;
                if (mainActivity.h && mainActivity.j && mainActivity.M == c0000a) {
                    mainActivity.N(c0000a);
                    return;
                }
                return;
            default:
                H0 h0 = (H0) this.b;
                F0 f0 = (F0) this.c;
                synchronized (h0) {
                    f0.f = false;
                    if (h0.n == f0 && h0.b(f0.d, f0.f8a)) {
                        Q0 q0 = h0.l;
                        if (q0 == null || (m0 = q0.g) == null) {
                            return;
                        }
                        Map mapF = Collections.EMPTY_MAP;
                        boolean z2 = true;
                        if (m0.f16a.equals(f0.b)) {
                            try {
                                z = !q0.j(f0.e, h0.p);
                            } catch (IOException unused) {
                                int i = f0.g + 1;
                                f0.g = i;
                                z = i >= 3;
                                synchronized (h0) {
                                    try {
                                        if (h0.b(f0.d, f0.f8a) && h0.l == q0) {
                                            h0.a();
                                        }
                                    } catch (Throwable th) {
                                        throw th;
                                    }
                                }
                            }
                            z2 = z;
                            mapF = q0.f();
                        }
                        Map map = mapF;
                        boolean z3 = z2;
                        synchronized (h0) {
                            try {
                                if (h0.n == f0 && h0.b(f0.d, f0.f8a)) {
                                    if (z3) {
                                        h0.n = null;
                                    }
                                    h0.e.d(f0.d, f0.f8a, f0.b, f0.c, map, z3);
                                    if (z3 || h0.l != q0) {
                                        return;
                                    }
                                    h0.k();
                                    return;
                                }
                                return;
                            } catch (Throwable th2) {
                                throw th2;
                            }
                        }
                        break;
                    }
                    return;
                }
        }
    }
}
