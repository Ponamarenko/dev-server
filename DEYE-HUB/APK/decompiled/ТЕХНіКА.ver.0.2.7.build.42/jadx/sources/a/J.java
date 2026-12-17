package a;

import android.os.Handler;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import org.json.JSONObject;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final class J implements L0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f15a;
    public final Object b;

    public /* synthetic */ J(Object obj, int i) {
        this.b = obj;
        this.f15a = i;
    }

    @Override // a.L0
    public void a(final long j, final C0000a c0000a, final C0008e c0008e, final LinkedHashMap linkedHashMap) {
        final long j2 = ((F0) this.b).c[this.f15a].y;
        Handler handler = ((F0) this.b).f.f95a;
        final int i = this.f15a;
        handler.post(new Runnable() { // from class: a.E0
            @Override // java.lang.Runnable
            public final void run() {
                F0 f0 = (F0) this.f7a.b;
                long j3 = j;
                int i2 = i;
                if (f0.a(i2, j3)) {
                    JSONObject jSONObject = new JSONObject();
                    long j4 = j2;
                    f0.c(jSONObject, i2, j4);
                    C0000a c0000a2 = c0000a;
                    MainActivity.H(jSONObject, "connection", MainActivity.n(c0000a2));
                    C0008e c0008e2 = c0008e;
                    MainActivity.H(jSONObject, "profile", c0008e2.f48a);
                    LinkedHashMap linkedHashMap2 = linkedHashMap;
                    MainActivity.H(jSONObject, "values", MainActivity.y(linkedHashMap2));
                    MainActivity mainActivity = f0.f;
                    mainActivity.s("onGroupEnergy", jSONObject);
                    if (i2 == 0) {
                        mainActivity.O(c0000a2, c0008e2, linkedHashMap2, f0.f9a, j4);
                    }
                }
            }
        });
    }

    @Override // a.L0
    public void d(final long j, final C0000a c0000a, final String str, final String str2, final Map map, final boolean z) {
        final int i = this.f15a;
        if (i == 0) {
            ((F0) this.b).f.f95a.post(new Runnable() { // from class: a.z0
                @Override // java.lang.Runnable
                public final void run() {
                    F0 f0 = (F0) this.f94a.b;
                    if (f0.a(i, j)) {
                        f0.f.N(c0000a, str, str2, map, z);
                    }
                }
            });
        }
    }

    @Override // a.L0
    public void e(final long j, final C0000a c0000a, boolean z) {
        if (z) {
            return;
        }
        Handler handler = ((F0) this.b).f.f95a;
        final int i = this.f15a;
        handler.post(new Runnable() { // from class: a.D0
            @Override // java.lang.Runnable
            public final void run() {
                F0 f0 = (F0) this.f5a.b;
                int i2 = i;
                if (f0.a(i2, j)) {
                    MainActivity.b(f0.f, c0000a, f0.f9a, i2);
                }
            }
        });
    }

    @Override // a.L0
    public void f(final long j, final C0000a c0000a, final G g) {
        Handler handler = ((F0) this.b).f.f95a;
        final int i = this.f15a;
        handler.post(new Runnable() { // from class: a.C0
            @Override // java.lang.Runnable
            public final void run() {
                F0 f0 = (F0) this.f3a.b;
                long j2 = j;
                int i2 = i;
                if (f0.a(i2, j2)) {
                    MainActivity mainActivity = f0.f;
                    mainActivity.K.d(i2 == 0 ? 2 : 3, c0000a.c, g);
                }
            }
        });
    }

    @Override // a.L0
    public void h(final long j, C0000a c0000a, final String str, final String str2) {
        final long j2 = ((F0) this.b).c[this.f15a].y;
        Handler handler = ((F0) this.b).f.f95a;
        final int i = this.f15a;
        handler.post(new Runnable() { // from class: a.A0
            @Override // java.lang.Runnable
            public final void run() {
                J j3 = this.f1a;
                F0 f0 = (F0) j3.b;
                long j4 = j;
                int i2 = i;
                if (f0.a(i2, j4)) {
                    String str3 = str;
                    F0 f1 = (F0) j3.b;
                    f1.getClass();
                    JSONObject jSONObject = new JSONObject();
                    f1.c(jSONObject, i2, j2);
                    MainActivity.H(jSONObject, "kind", str3);
                    MainActivity.H(jSONObject, "message", str2);
                    f1.f.s("onGroupStatus", jSONObject);
                }
            }
        });
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0072  */
    /* JADX WARN: Code duplicated, block: B:7:0x0036  */
    @Override // a.L0
    public void j(final long j, final C0000a c0000a, final T0 t0, final R0 r0, final LinkedHashMap linkedHashMap, final long j2) {
        final boolean z;
        final boolean z2;
        final long j3 = ((F0) this.b).c[this.f15a].y;
        O0 o0 = ((F0) this.b).c[this.f15a];
        if (o0.w) {
            if (Math.max(0L, System.nanoTime() - o0.x) / o0.f20a == o0.y) {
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
            O0 o1 = ((F0) this.b).c[this.f15a];
            if (o1.w) {
                long jNanoTime = System.nanoTime();
                long j4 = o1.x;
                long j5 = o1.f20a;
                long j6 = (jNanoTime - j4) - (o1.y * j5);
                if (j6 >= 0 && j6 < Math.min(TimeUnit.SECONDS.toNanos(2L), j5 / 4) + j5) {
                    z2 = true;
                }
            }
            z2 = false;
        }
        Handler handler = ((F0) this.b).f.f95a;
        final int i = this.f15a;
        handler.post(new Runnable() { // from class: a.B0
            @Override // java.lang.Runnable
            public final void run() {
                F0 f0 = (F0) this.f2a.b;
                long j7 = j;
                int i2 = i;
                if (f0.a(i2, j7)) {
                    JSONObject jSONObjectC = MainActivity.c(c0000a, t0, r0, linkedHashMap, j2);
                    f0.c(jSONObjectC, i2, j3);
                    MainActivity.H(jSONObjectC, "inCycle", Boolean.valueOf(z));
                    MainActivity.H(jSONObjectC, "withinWindow", Boolean.valueOf(z2));
                    f0.f.s("onGroupTelemetry", jSONObjectC);
                }
            }
        });
    }
}
