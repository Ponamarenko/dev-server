package a;

import java.net.Socket;
import java.util.concurrent.TimeUnit;
import org.json.JSONObject;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final class x0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f81a;
    public final C0000a[] b;
    public final H0[] c = new H0[2];
    public final C0 d;
    public final boolean e;
    public final /* synthetic */ MainActivity f;

    public x0(MainActivity mainActivity, String str, C0000a c0000a, C0000a c0000a2, boolean z) {
        this.f = mainActivity;
        C0 c0 = new C0();
        c0.d = TimeUnit.SECONDS.toNanos(8L);
        this.d = c0;
        this.e = z;
        this.f81a = str;
        this.b = new C0000a[]{c0000a, c0000a2};
        for (int i = 0; i < 2; i++) {
            final C0000a c0000a3 = this.b[i];
            this.c[i] = new H0(new F(this, i), new B0() { // from class: a.s0
                @Override // a.B0
                public final Socket h() {
                    x0 x0Var = this.f72a;
                    x0Var.getClass();
                    int i2 = MainActivity.Q;
                    MainActivity mainActivity2 = x0Var.f;
                    C0000a c0000a4 = c0000a3;
                    return mainActivity2.R(c0000a4, c0000a4, null);
                }
            });
        }
    }

    public final boolean a(int i, long j) {
        MainActivity mainActivity = this.f;
        return mainActivity.f == this && mainActivity.h && mainActivity.i && this.c[i].b(j, this.b[i]);
    }

    public final void b() {
        for (H0 h0 : this.c) {
            h0.j();
        }
        long jNanoTime = System.nanoTime();
        C0 c0 = this.d;
        if (c0.c) {
            c0.f4a = (Math.max(0L, jNanoTime - c0.b) / c0.d) + 1;
            c0.c = false;
        }
    }

    public final void c(JSONObject jSONObject, int i, long j) {
        MainActivity.B(jSONObject, "groupId", this.f81a);
        MainActivity.B(jSONObject, "member", Integer.valueOf(i));
        MainActivity.B(jSONObject, "cycle", Long.valueOf(j));
    }
}
