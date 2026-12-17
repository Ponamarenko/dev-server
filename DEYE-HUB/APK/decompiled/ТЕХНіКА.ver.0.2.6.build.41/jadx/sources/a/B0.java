package a;

import java.net.Socket;
import java.util.concurrent.TimeUnit;
import org.json.JSONObject;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final class B0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f2a;
    public final C0000a[] b;
    public final L0[] c = new L0[2];
    public final G0 d;
    public final boolean e;
    public final /* synthetic */ MainActivity f;

    public B0(MainActivity mainActivity, String str, C0000a c0000a, C0000a c0000a2, boolean z) {
        this.f = mainActivity;
        G0 g0 = new G0();
        g0.d = TimeUnit.SECONDS.toNanos(8L);
        this.d = g0;
        this.e = z;
        this.f2a = str;
        this.b = new C0000a[]{c0000a, c0000a2};
        for (int i = 0; i < 2; i++) {
            final C0000a c0000a3 = this.b[i];
            this.c[i] = new L0(new H(this, i), new F0() { // from class: a.v0
                @Override // a.F0
                public final Socket h() {
                    B0 b0 = this.f83a;
                    b0.getClass();
                    int i2 = MainActivity.T;
                    MainActivity mainActivity2 = b0.f;
                    C0000a c0000a4 = c0000a3;
                    return mainActivity2.W(c0000a4, c0000a4, null);
                }
            });
        }
    }

    public final boolean a(int i, long j) {
        MainActivity mainActivity = this.f;
        return mainActivity.f == this && mainActivity.h && mainActivity.i && this.c[i].b(j, this.b[i]);
    }

    public final void b() {
        for (L0 l0 : this.c) {
            l0.j();
        }
        long jNanoTime = System.nanoTime();
        G0 g0 = this.d;
        if (g0.c) {
            g0.f9a = (Math.max(0L, jNanoTime - g0.b) / g0.d) + 1;
            g0.c = false;
        }
    }

    public final void c(JSONObject jSONObject, int i, long j) {
        MainActivity.G(jSONObject, "groupId", this.f2a);
        MainActivity.G(jSONObject, "member", Integer.valueOf(i));
        MainActivity.G(jSONObject, "cycle", Long.valueOf(j));
    }
}
