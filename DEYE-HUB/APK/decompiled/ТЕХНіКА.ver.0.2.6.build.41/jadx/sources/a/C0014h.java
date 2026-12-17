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
public final class C0014h implements C {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f56a;
    public final Object b;
    public final Serializable c;
    public final Object d;

    public C0014h(LinkedHashSet linkedHashSet) {
        this.f56a = System.currentTimeMillis();
        this.c = new HashSet();
        this.d = new HashMap();
        this.b = linkedHashSet == null ? null : new LinkedHashSet(linkedHashSet);
    }

    @Override // a.C
    public Socket a() throws IOException {
        if (((MainActivity) this.b).p.d(this.f56a, (String) this.c)) {
            return ((f1) this.d).e();
        }
        throw new IOException("Cancelled");
    }

    @Override // a.C
    public DatagramSocket b() throws IOException {
        if (((MainActivity) this.b).p.d(this.f56a, (String) this.c)) {
            return ((f1) this.d).f();
        }
        throw new IOException("Cancelled");
    }

    public void c(S0 s0) {
        for (int i = 0; i < s0.b; i++) {
            ((HashSet) this.c).add(Integer.valueOf(s0.f24a + i));
        }
    }

    public C0014h(MainActivity mainActivity, long j, String str, f1 f1Var) {
        this.b = mainActivity;
        this.f56a = j;
        this.c = str;
        this.d = f1Var;
    }
}
