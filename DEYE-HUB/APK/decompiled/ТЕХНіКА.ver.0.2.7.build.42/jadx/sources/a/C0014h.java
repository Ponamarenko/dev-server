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
    public final long f57a;
    public final Object b;
    public final Serializable c;
    public final Object d;

    public C0014h(LinkedHashSet linkedHashSet) {
        this.f57a = System.currentTimeMillis();
        this.c = new HashSet();
        this.d = new HashMap();
        this.b = linkedHashSet == null ? null : new LinkedHashSet(linkedHashSet);
    }

    public void a(V0 v0) {
        for (int i = 0; i < v0.b; i++) {
            ((HashSet) this.c).add(Integer.valueOf(v0.f30a + i));
        }
    }

    @Override // a.C
    public Socket g() throws IOException {
        if (((MainActivity) this.b).p.d(this.f57a, (String) this.c)) {
            return ((i1) this.d).e();
        }
        throw new IOException("Cancelled");
    }

    @Override // a.C
    public DatagramSocket k() throws IOException {
        if (((MainActivity) this.b).p.d(this.f57a, (String) this.c)) {
            return ((i1) this.d).f();
        }
        throw new IOException("Cancelled");
    }

    public C0014h(MainActivity mainActivity, long j, String str, i1 i1Var) {
        this.b = mainActivity;
        this.f57a = j;
        this.c = str;
        this.d = i1Var;
    }
}
