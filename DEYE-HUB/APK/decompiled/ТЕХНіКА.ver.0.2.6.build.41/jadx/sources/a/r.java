package a;

import java.util.ArrayList;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicInteger;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class r implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f75a = 0;
    public final /* synthetic */ D b;
    public final /* synthetic */ boolean c;
    public final /* synthetic */ Object d;
    public final /* synthetic */ Object e;

    public /* synthetic */ r(D d, String str, B b, boolean z) {
        this.b = d;
        this.d = str;
        this.e = b;
        this.c = z;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i;
        int i2;
        int i3;
        int i4;
        switch (this.f75a) {
            case 0:
                D d = this.b;
                boolean z = d.v;
                ConcurrentHashMap concurrentHashMap = d.k;
                ConcurrentHashMap concurrentHashMap2 = d.x;
                ArrayList arrayList = d.b;
                AtomicInteger atomicInteger = d.n;
                B b = (B) this.e;
                int i5 = 1;
                String str = (String) this.d;
                boolean z2 = this.c;
                boolean zE = false;
                int i6 = d.i;
                int i7 = 2;
                if (z) {
                    int iIntValue = z2 ? ((Integer) concurrentHashMap2.getOrDefault(str, 0)).intValue() : 3;
                    if (!z2) {
                        d.h(str);
                    }
                    int i8 = 0;
                    int i9 = 0;
                    boolean z3 = false;
                    while (i8 < i7) {
                        if (!d.m()) {
                            int i10 = i5 << i8;
                            if ((iIntValue & i10) == 0) {
                                i = iIntValue;
                                i2 = i6;
                                i3 = i7;
                                i4 = i8;
                            } else {
                                int i11 = D.z[i8];
                                int iG = d.g(str, i11, z2 ? 850 : i6);
                                if (iG != i7 || d.m()) {
                                    i = iIntValue;
                                    i2 = i6;
                                    i3 = i7;
                                    i4 = i8;
                                    if (iG <= 0) {
                                        i9 |= i10;
                                    }
                                } else {
                                    StringBuilder sb = new StringBuilder(String.valueOf(str));
                                    sb.append(":");
                                    sb.append(i11);
                                    i2 = i6;
                                    i4 = i8;
                                    i = iIntValue;
                                    i3 = i7;
                                    z3 |= concurrentHashMap.putIfAbsent(sb.toString(), new A(str, "", "possible", "", "port", i11)) == null;
                                }
                            }
                            i8 = i4 + 1;
                            i6 = i2;
                            i7 = i3;
                            iIntValue = i;
                            i5 = 1;
                        }
                        break;
                    }
                    if (!z2 && i9 != 0) {
                        concurrentHashMap2.put(str, Integer.valueOf(i9));
                    }
                    int iIncrementAndGet = z2 ? atomicInteger.get() : atomicInteger.incrementAndGet();
                    if (z3 || (!z2 && iIncrementAndGet % 8 == 0)) {
                        arrayList.size();
                        b.a();
                    }
                    break;
                } else {
                    int i12 = d.e;
                    if (!z2) {
                        if (!d.m()) {
                            d.h(str);
                            int iG2 = d.g(str, i12, i6);
                            if (iG2 == 2) {
                                zE = d.e(new A(str, "", "possible"));
                            } else if (iG2 == 1 || d.g(str, d.g, i6) > 0 || d.g(str, d.h, i6) > 0) {
                                zE = d.e(new A(str, "", "device"));
                            }
                            if (iG2 < 0 && !d.m() && (zE || arrayList.size() <= 12)) {
                                concurrentHashMap2.put(str, 1);
                            }
                            int iIncrementAndGet2 = atomicInteger.incrementAndGet();
                            if (zE || iIncrementAndGet2 % 8 == 0) {
                                arrayList.size();
                                b.a();
                            }
                            break;
                        }
                    } else if (!d.m()) {
                        A a2 = (A) concurrentHashMap.get(str);
                        if ((a2 == null || !a2.a()) && d.g(str, i12, Math.min(i6 * 2, 500)) == 2 && !d.m() && d.e(new A(str, "", "possible"))) {
                            atomicInteger.get();
                            arrayList.size();
                            b.a();
                        }
                        break;
                    }
                }
                break;
            default:
                MainActivity mainActivity = (MainActivity) this.d;
                d1 d1Var = (d1) this.e;
                D d2 = this.b;
                boolean z4 = this.c;
                if (mainActivity.h && mainActivity.z == d1Var) {
                    if (!d1Var.a(mainActivity)) {
                        mainActivity.z();
                    } else {
                        d1Var.i = (z4 || d2.r) | d1Var.i;
                        int i13 = d1Var.j - 1;
                        d1Var.j = i13;
                        d1Var.h = i13 == 0;
                        mainActivity.s(d1Var);
                    }
                    break;
                }
                break;
        }
    }

    public /* synthetic */ r(MainActivity mainActivity, d1 d1Var, D d, boolean z) {
        this.d = mainActivity;
        this.e = d1Var;
        this.b = d;
        this.c = z;
    }
}
