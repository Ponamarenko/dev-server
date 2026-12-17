package a;

import java.util.ArrayList;
import java.util.HashSet;

/* JADX INFO: loaded from: classes.dex */
public final class T0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public long f27a;
    public boolean d;
    public boolean e;
    public C f;
    public int g;
    public String b = "";
    public String c = "";
    public final HashSet h = new HashSet();

    public final synchronized boolean a(String str, String str2, String str3, int i, String str4, int i2) {
        if (this.b.equals(str) && e(str2, str3, i) && this.e) {
            if (this.h.contains(String.valueOf(str4) + ":" + i2)) {
                return true;
            }
        }
        return false;
    }

    public final synchronized boolean b(long j, String str, String str2, String str3, int i, C0000a c0000a, ArrayList arrayList) {
        if (d(j, str) && !this.e && e(str2, str3, i) && !c0000a.c && c0000a.e == this.g && this.f.a(c0000a.f37a)) {
            int size = arrayList.size();
            int i2 = 0;
            while (i2 < size) {
                Object obj = arrayList.get(i2);
                i2++;
                A a2 = (A) obj;
                if (a2.a() && a2.f0a.equals(c0000a.f37a) && a2.b.equals(c0000a.d())) {
                    return true;
                }
            }
            return false;
        }
        return false;
    }

    public final void c() {
        this.c = "";
        this.f = null;
        this.g = 0;
        this.e = false;
        this.h.clear();
    }

    public final synchronized boolean d(long j, String str) {
        return this.d && j == this.f27a && this.b.equals(str);
    }

    public final synchronized boolean e(String str, String str2, int i) {
        return this.d && this.f != null && this.c.equals(str) && this.f.f3a.equals(str2) && this.f.d == i;
    }
}
