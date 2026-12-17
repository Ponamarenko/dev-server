package a;

import android.os.Handler;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import org.json.JSONObject;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final class F implements E0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f7a;
    public final Object b;

    public /* synthetic */ F(Object obj, int i) {
        this.b = obj;
        this.f7a = i;
    }

    @Override // a.E0
    public void a(final long j, final C0000a c0000a, final C0008e c0008e, final LinkedHashMap linkedHashMap) {
        final long j2 = ((x0) this.b).c[this.f7a].u;
        Handler handler = ((x0) this.b).f.f85a;
        final int i = this.f7a;
        handler.post(new Runnable() { // from class: a.v0
            @Override // java.lang.Runnable
            public final void run() {
                x0 x0Var = (x0) this.f77a.b;
                long j3 = j;
                int i2 = i;
                if (x0Var.a(i2, j3)) {
                    JSONObject jSONObject = new JSONObject();
                    long j4 = j2;
                    x0Var.c(jSONObject, i2, j4);
                    C0000a c0000a2 = c0000a;
                    MainActivity.B(jSONObject, "connection", MainActivity.j(c0000a2));
                    C0008e c0008e2 = c0008e;
                    MainActivity.B(jSONObject, "profile", c0008e2.f44a);
                    LinkedHashMap linkedHashMap2 = linkedHashMap;
                    MainActivity.B(jSONObject, "values", MainActivity.t(linkedHashMap2));
                    MainActivity mainActivity = x0Var.f;
                    mainActivity.o("onGroupEnergy", jSONObject);
                    if (i2 == 0) {
                        mainActivity.I(c0000a2, c0008e2, linkedHashMap2, x0Var.f81a, j4);
                    }
                }
            }
        });
    }

    @Override // a.E0
    public void d(final long j, final C0000a c0000a, final String str, final String str2, final Map map, final boolean z) {
        final int i = this.f7a;
        if (i == 0) {
            ((x0) this.b).f.f85a.post(new Runnable() { // from class: a.u0
                @Override // java.lang.Runnable
                public final void run() {
                    x0 x0Var = (x0) this.f75a.b;
                    if (x0Var.a(i, j)) {
                        x0Var.f.H(c0000a, str, str2, map, z);
                    }
                }
            });
        }
    }

    @Override // a.E0
    public void f(final long j, C0000a c0000a, final String str, final String str2) {
        final long j2 = ((x0) this.b).c[this.f7a].u;
        Handler handler = ((x0) this.b).f.f85a;
        final int i = this.f7a;
        handler.post(new Runnable() { // from class: a.t0
            @Override // java.lang.Runnable
            public final void run() {
                F f = this.f74a;
                x0 x0Var = (x0) f.b;
                long j3 = j;
                int i2 = i;
                if (x0Var.a(i2, j3)) {
                    String str3 = str;
                    x0 x0Var2 = (x0) f.b;
                    x0Var2.getClass();
                    JSONObject jSONObject = new JSONObject();
                    x0Var2.c(jSONObject, i2, j2);
                    MainActivity.B(jSONObject, "kind", str3);
                    MainActivity.B(jSONObject, "message", str2);
                    x0Var2.f.o("onGroupStatus", jSONObject);
                }
            }
        });
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0072  */
    /* JADX WARN: Code duplicated, block: B:7:0x0036  */
    @Override // a.E0
    public void g(final long j, final C0000a c0000a, final M0 m0, final K0 k0, final LinkedHashMap linkedHashMap, final long j2) {
        final boolean z;
        final boolean z2;
        final long j3 = ((x0) this.b).c[this.f7a].u;
        H0 h0 = ((x0) this.b).c[this.f7a];
        if (h0.s) {
            if (Math.max(0L, System.nanoTime() - h0.t) / h0.f11a == h0.u) {
                z = true;
            } else {
                z = false;
            }
        } else {
            z = false;
        }
        if (z) {
            z2 = true;
        } else {
            H0 h1 = ((x0) this.b).c[this.f7a];
            if (h1.s) {
                long jNanoTime = System.nanoTime();
                long j4 = h1.t;
                long j5 = h1.f11a;
                long j6 = (jNanoTime - j4) - (h1.u * j5);
                if (j6 >= 0 && j6 < Math.min(TimeUnit.SECONDS.toNanos(2L), j5 / 4) + j5) {
                    z2 = true;
                }
            }
            z2 = false;
        }
        Handler handler = ((x0) this.b).f.f85a;
        final int i = this.f7a;
        handler.post(new Runnable() { // from class: a.w0
            @Override // java.lang.Runnable
            public final void run() {
                x0 x0Var = (x0) this.f79a.b;
                long j7 = j;
                int i2 = i;
                if (x0Var.a(i2, j7)) {
                    JSONObject jSONObjectA = MainActivity.a(c0000a, m0, k0, linkedHashMap, j2);
                    x0Var.c(jSONObjectA, i2, j3);
                    MainActivity.B(jSONObjectA, "inCycle", Boolean.valueOf(z));
                    MainActivity.B(jSONObjectA, "withinWindow", Boolean.valueOf(z2));
                    x0Var.f.o("onGroupTelemetry", jSONObjectA);
                }
            }
        });
    }
}
