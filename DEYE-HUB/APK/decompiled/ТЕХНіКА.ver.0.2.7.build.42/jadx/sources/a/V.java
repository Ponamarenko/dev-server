package a;

import java.io.IOException;
import java.util.Collections;
import java.util.Map;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class V implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f29a;
    public final /* synthetic */ Object b;
    public final /* synthetic */ Object c;

    public /* synthetic */ V(Object obj, Object obj2, int i) {
        this.f29a = i;
        this.b = obj;
        this.c = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        T0 t0;
        switch (this.f29a) {
            case 0:
                MainActivity mainActivity = (MainActivity) this.b;
                C0000a c0000a = (C0000a) this.c;
                if (mainActivity.h && mainActivity.j && mainActivity.O == c0000a) {
                    mainActivity.T(c0000a);
                    return;
                }
                return;
            case 1:
                MainActivity mainActivity2 = ((C0027n0) this.b).b;
                if (mainActivity2.h) {
                    g1 g1Var = mainActivity2.z;
                    g1 g1Var2 = (g1) this.c;
                    if (g1Var != g1Var2 || g1Var2.h) {
                        return;
                    }
                    mainActivity2.t(g1Var2);
                    return;
                }
                return;
            default:
                O0 o0 = (O0) this.b;
                M0 m0 = (M0) this.c;
                synchronized (o0) {
                    m0.f = false;
                    if (o0.r == m0 && o0.b(m0.d, m0.f19a)) {
                        X0 x0 = o0.p;
                        if (x0 == null || (t0 = x0.g) == null) {
                            return;
                        }
                        Map mapF = Collections.EMPTY_MAP;
                        boolean z = true;
                        if (t0.f27a.equals(m0.b)) {
                            o0.d.a(7);
                            try {
                                z = !x0.j(m0.e, o0.t);
                            } catch (IOException e) {
                                o0.c(m0.d, m0.f19a, 46, e);
                                int i = m0.g + 1;
                                m0.g = i;
                                boolean z2 = i >= 3;
                                synchronized (o0) {
                                    try {
                                        if (o0.b(m0.d, m0.f19a) && o0.p == x0) {
                                            o0.a();
                                        }
                                        z = z2;
                                    } catch (Throwable th) {
                                        throw th;
                                    }
                                }
                            }
                            mapF = x0.f();
                        }
                        Map map = mapF;
                        boolean z3 = z;
                        synchronized (o0) {
                            try {
                                if (o0.r == m0 && o0.b(m0.d, m0.f19a)) {
                                    if (z3) {
                                        o0.r = null;
                                    }
                                    o0.i.d(m0.d, m0.f19a, m0.b, m0.c, map, z3);
                                    if (z3 || o0.p != x0) {
                                        return;
                                    }
                                    o0.l();
                                    return;
                                }
                                return;
                            } catch (Throwable th2) {
                                throw th2;
                            }
                        }
                    }
                    return;
                }
        }
    }
}
