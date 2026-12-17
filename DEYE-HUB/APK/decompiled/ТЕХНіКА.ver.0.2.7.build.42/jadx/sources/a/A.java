package a;

/* JADX INFO: loaded from: classes.dex */
public final class A {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f0a;
    public final String b;
    public final String c;
    public final String d;
    public final String e;
    public final int f;

    public A(String str, String str2, String str3) {
        this(str, str2, str3, "", str3.equals("logger") ? "udp" : "", 0);
    }

    public final boolean a() {
        if (!"logger".equals(this.c)) {
            return false;
        }
        String str = this.e;
        if (!"udp".equals(str) && !"tcp".equals(str)) {
            return false;
        }
        String str2 = this.b;
        return str2.matches("[1-9][0-9]{0,9}") && Long.parseLong(str2) <= 4294967295L;
    }

    public A(String str, String str2, String str3, String str4, String str5, int i) {
        this.f = i;
        this.f0a = str;
        this.b = str2;
        this.c = str3;
        this.d = str4;
        this.e = str5;
    }
}
