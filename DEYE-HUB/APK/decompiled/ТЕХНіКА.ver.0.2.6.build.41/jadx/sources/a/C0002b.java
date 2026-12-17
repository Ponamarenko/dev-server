package a;

/* JADX INFO: renamed from: a.b, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0002b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public String f40a;
    public C0000a b;
    public boolean c;
    public boolean d;
    public boolean e;

    public final synchronized String a(C0000a c0000a) {
        try {
        } catch (Throwable th) {
            throw th;
        }
        return this.b == c0000a ? this.f40a : "";
    }

    public final synchronized void b(String str, C0000a c0000a, boolean z) {
        if (str == null) {
            str = "";
        }
        try {
            this.f40a = str;
            this.b = c0000a;
            boolean z2 = false;
            this.c = false;
            this.d = false;
            if (z && !str.isEmpty() && c0000a != null && !c0000a.c) {
                z2 = true;
            }
            this.e = z2;
        } catch (Throwable th) {
            throw th;
        }
    }

    public final synchronized void c() {
        b("", null, false);
    }

    public final synchronized boolean d(C0000a c0000a, boolean z) {
        if (!z) {
            if (this.e && !this.d && this.b == c0000a) {
                return true;
            }
        }
        return false;
    }
}
