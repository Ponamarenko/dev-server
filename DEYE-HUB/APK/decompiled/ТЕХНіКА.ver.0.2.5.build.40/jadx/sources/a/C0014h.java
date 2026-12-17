package a;

import java.io.IOException;
import java.io.Serializable;
import java.net.DatagramSocket;
import java.net.Socket;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashSet;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: renamed from: a.h, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0014h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f50a;
    public final Object b;
    public final Serializable c;
    public final Object d;

    public C0014h(LinkedHashSet linkedHashSet) {
        this.f50a = System.currentTimeMillis();
        this.c = new HashSet();
        this.d = new HashMap();
        this.b = linkedHashSet == null ? null : new LinkedHashSet(linkedHashSet);
    }

    public void a(O0 o0) {
        for (int i = 0; i < o0.b; i++) {
            ((HashSet) this.c).add(Integer.valueOf(o0.f19a + i));
        }
    }

    public Socket b() {
        if (((MainActivity) this.b).p.d(this.f50a, (String) this.c)) {
            return ((W0) this.d).e();
        }
        throw new IOException("Cancelled");
    }

    public DatagramSocket c() throws IOException {
        if (((MainActivity) this.b).p.d(this.f50a, (String) this.c)) {
            return ((W0) this.d).f();
        }
        throw new IOException("Cancelled");
    }

    public C0014h(MainActivity mainActivity, long j, String str, W0 w0) {
        this.b = mainActivity;
        this.f50a = j;
        this.c = str;
        this.d = w0;
    }
}
