package a;

/* JADX INFO: renamed from: a.b, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0002b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public String f39a;
    public C0000a b;
    public boolean c;
    public boolean d;

    public final synchronized String a(C0000a c0000a) {
        try {
        } catch (Throwable th) {
            throw th;
        }
        return this.b == c0000a ? this.f39a : "";
    }

    public final synchronized void b(String str, C0000a c0000a) {
        if (str == null) {
            str = "";
        }
        try {
            this.f39a = str;
            this.b = c0000a;
            this.c = false;
            this.d = false;
        } catch (Throwable th) {
            throw th;
        }
    }

    public final synchronized void c() {
        b("", null);
    }
}
