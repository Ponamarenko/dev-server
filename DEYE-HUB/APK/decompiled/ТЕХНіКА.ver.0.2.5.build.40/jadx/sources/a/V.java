package a;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.LinkedHashMap;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class V implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30a;
    public final /* synthetic */ long b;
    public final /* synthetic */ Object c;
    public final /* synthetic */ Object d;
    public final /* synthetic */ Object e;
    public final /* synthetic */ Object f;

    public /* synthetic */ V(C0005c0 c0005c0, long j, C0000a c0000a, String str, String str2) {
        this.f30a = 1;
        this.d = c0005c0;
        this.b = j;
        this.e = c0000a;
        this.c = str;
        this.f = str2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        String str;
        switch (this.f30a) {
            case 0:
                MainActivity mainActivity = (MainActivity) this.d;
                long j = this.b;
                String str2 = (String) this.c;
                B b = (B) this.e;
                C c = (C) this.f;
                if (mainActivity.p.d(j, str2) && mainActivity.h) {
                    mainActivity.v = null;
                    if (!mainActivity.G()) {
                        mainActivity.v();
                        return;
                    }
                    T0 t0 = mainActivity.p;
                    ArrayList arrayListH = b.h();
                    synchronized (t0) {
                        try {
                            if (t0.d(j, str2) && t0.f != null && !t0.e) {
                                t0.e = true;
                                HashSet hashSet = new HashSet(t0.f.e());
                                int size = arrayListH.size();
                                int i = 0;
                                while (i < size) {
                                    Object obj = arrayListH.get(i);
                                    i++;
                                    A a2 = (A) obj;
                                    if (hashSet.contains(a2.f0a)) {
                                        HashSet hashSet2 = t0.h;
                                        StringBuilder sb = new StringBuilder(String.valueOf(a2.f0a));
                                        sb.append(":");
                                        int i2 = a2.f;
                                        if (i2 == 0) {
                                            i2 = t0.g;
                                        }
                                        sb.append(i2);
                                        hashSet2.add(sb.toString());
                                    }
                                }
                                if (b.r) {
                                    str = b.h().isEmpty() ? "Пошук обмежено часом. Результати неповні." : "Пошук завершено частково. Можна обрати знайдений пристрій.";
                                } else {
                                    str = "Пошук завершено";
                                }
                                mainActivity.p("done", str, b, c);
                                return;
                            }
                            return;
                        } catch (Throwable th) {
                            throw th;
                        }
                    }
                }
                return;
            case 1:
                MainActivity mainActivity2 = (MainActivity) ((C0005c0) this.d).f41a;
                H0 h0 = mainActivity2.e;
                long j2 = this.b;
                C0000a c0000a = (C0000a) this.e;
                if (h0.b(j2, c0000a)) {
                    mainActivity2.K((String) this.c, (String) this.f, c0000a, mainActivity2.o.a(c0000a));
                    return;
                }
                return;
            default:
                C0005c0 c0005c0 = (C0005c0) this.d;
                long j3 = this.b;
                C0000a c0000a2 = (C0000a) this.c;
                C0008e c0008e = (C0008e) this.e;
                LinkedHashMap linkedHashMap = (LinkedHashMap) this.f;
                if (((MainActivity) c0005c0.f41a).e.b(j3, c0000a2)) {
                    MainActivity mainActivity3 = (MainActivity) c0005c0.f41a;
                    if (!mainActivity3.h || mainActivity3.k || mainActivity3.l || mainActivity3.M != c0000a2) {
                        return;
                    }
                    ((MainActivity) c0005c0.f41a).I(c0000a2, c0008e, linkedHashMap, null, 0L);
                    return;
                }
                return;
        }
    }

    public /* synthetic */ V(Object obj, long j, Object obj2, Object obj3, Object obj4, int i) {
        this.f30a = i;
        this.d = obj;
        this.b = j;
        this.c = obj2;
        this.e = obj3;
        this.f = obj4;
    }
}
