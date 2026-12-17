package a;

import java.io.IOException;
import java.util.Collections;
import java.util.Map;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class T implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25a;
    public final /* synthetic */ Object b;
    public final /* synthetic */ Object c;

    public /* synthetic */ T(Object obj, Object obj2, int i) {
        this.f25a = i;
        this.b = obj;
        this.c = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        Q0 q0;
        boolean z;
        switch (this.f25a) {
            case 0:
                MainActivity mainActivity = (MainActivity) this.b;
                C0000a c0000a = (C0000a) this.c;
                if (mainActivity.h && mainActivity.j && mainActivity.O == c0000a) {
                    mainActivity.S(c0000a);
                    return;
                }
                return;
            case 1:
                MainActivity mainActivity2 = ((C0019j0) this.b).b;
                if (mainActivity2.h) {
                    d1 d1Var = mainActivity2.z;
                    d1 d1Var2 = (d1) this.c;
                    if (d1Var != d1Var2 || d1Var2.h) {
                        return;
                    }
                    mainActivity2.s(d1Var2);
                    return;
                }
                return;
            default:
                L0 l0 = (L0) this.b;
                J0 j0 = (J0) this.c;
                synchronized (l0) {
                    j0.f = false;
                    if (l0.n == j0 && l0.b(j0.d, j0.f14a)) {
                        U0 u0 = l0.l;
                        if (u0 == null || (q0 = u0.g) == null) {
                            return;
                        }
                        Map mapF = Collections.EMPTY_MAP;
                        boolean z2 = true;
                        if (q0.f22a.equals(j0.b)) {
                            try {
                                z = !u0.j(j0.e, l0.p);
                            } catch (IOException unused) {
                                int i = j0.g + 1;
                                j0.g = i;
                                z = i >= 3;
                                synchronized (l0) {
                                    try {
                                        if (l0.b(j0.d, j0.f14a) && l0.l == u0) {
                                            l0.a();
                                        }
                                    } catch (Throwable th) {
                                        throw th;
                                    }
                                }
                            }
                            z2 = z;
                            mapF = u0.f();
                        }
                        Map map = mapF;
                        boolean z3 = z2;
                        synchronized (l0) {
                            try {
                                if (l0.n == j0 && l0.b(j0.d, j0.f14a)) {
                                    if (z3) {
                                        l0.n = null;
                                    }
                                    l0.e.d(j0.d, j0.f14a, j0.b, j0.c, map, z3);
                                    if (z3 || l0.l != u0) {
                                        return;
                                    }
                                    l0.k();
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
