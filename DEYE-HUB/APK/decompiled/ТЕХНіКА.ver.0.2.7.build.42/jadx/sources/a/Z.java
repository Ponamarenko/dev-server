package a;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.LinkedHashMap;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class Z implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f36a;
    public final /* synthetic */ long b;
    public final /* synthetic */ Object c;
    public final /* synthetic */ Object d;
    public final /* synthetic */ Object e;
    public final /* synthetic */ Object f;

    public /* synthetic */ Z(C0015h0 c0015h0, long j, C0000a c0000a, String str, String str2) {
        this.f36a = 1;
        this.d = c0015h0;
        this.b = j;
        this.e = c0000a;
        this.c = str;
        this.f = str2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        String str;
        switch (this.f36a) {
            case 0:
                MainActivity mainActivity = (MainActivity) this.d;
                long j = this.b;
                String str2 = (String) this.c;
                D d = (D) this.e;
                E e = (E) this.f;
                if (mainActivity.p.d(j, str2) && mainActivity.h) {
                    mainActivity.v = null;
                    if (!mainActivity.M()) {
                        mainActivity.A();
                        return;
                    }
                    a1 a1Var = mainActivity.p;
                    ArrayList arrayListJ = d.j();
                    synchronized (a1Var) {
                        try {
                            if (a1Var.d(j, str2) && a1Var.f != null && !a1Var.e) {
                                a1Var.e = true;
                                HashSet hashSet = new HashSet(a1Var.f.e());
                                int size = arrayListJ.size();
                                int i = 0;
                                while (i < size) {
                                    Object obj = arrayListJ.get(i);
                                    i++;
                                    A a2 = (A) obj;
                                    if (hashSet.contains(a2.f0a)) {
                                        HashSet hashSet2 = a1Var.h;
                                        StringBuilder sb = new StringBuilder(String.valueOf(a2.f0a));
                                        sb.append(":");
                                        int i2 = a2.f;
                                        if (i2 == 0) {
                                            i2 = a1Var.g;
                                        }
                                        sb.append(i2);
                                        hashSet2.add(sb.toString());
                                    }
                                }
                                if (d.r) {
                                    str = d.j().isEmpty() ? "Пошук обмежено часом. Результати неповні." : "Пошук завершено частково. Можна обрати знайдений пристрій.";
                                } else {
                                    str = "Пошук завершено";
                                }
                                mainActivity.u("done", str, d, e);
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
                MainActivity mainActivity2 = (MainActivity) ((C0015h0) this.d).f58a;
                O0 o0 = mainActivity2.e;
                long j2 = this.b;
                C0000a c0000a = (C0000a) this.e;
                if (o0.b(j2, c0000a)) {
                    mainActivity2.Q((String) this.c, (String) this.f, c0000a, mainActivity2.o.a(c0000a));
                    return;
                }
                return;
            default:
                C0015h0 c0015h0 = (C0015h0) this.d;
                long j3 = this.b;
                C0000a c0000a2 = (C0000a) this.c;
                C0008e c0008e = (C0008e) this.e;
                LinkedHashMap linkedHashMap = (LinkedHashMap) this.f;
                if (((MainActivity) c0015h0.f58a).e.b(j3, c0000a2)) {
                    MainActivity mainActivity3 = (MainActivity) c0015h0.f58a;
                    if (!mainActivity3.h || mainActivity3.k || mainActivity3.l || mainActivity3.O != c0000a2) {
                        return;
                    }
                    ((MainActivity) c0015h0.f58a).O(c0000a2, c0008e, linkedHashMap, null, 0L);
                    return;
                }
                return;
        }
    }

    public /* synthetic */ Z(Object obj, long j, Object obj2, Object obj3, Object obj4, int i) {
        this.f36a = i;
        this.d = obj;
        this.b = j;
        this.c = obj2;
        this.e = obj3;
        this.f = obj4;
    }
}
