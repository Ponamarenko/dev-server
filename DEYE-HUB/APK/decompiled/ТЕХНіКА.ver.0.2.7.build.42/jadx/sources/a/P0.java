package a;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.LinkedHashSet;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final class P0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f21a;
    public final Object b;
    public Object c;
    public Object d;
    public Object e;

    public P0(C0015h0 c0015h0) {
        this.d = new String[0];
        this.e = new String[0];
        this.b = c0015h0;
    }

    public static e1 b(String str) {
        if (str != null && str.length() <= 18) {
            String[] strArrSplit = str.split("/", -1);
            if (strArrSplit.length == 2 && C0000a.c(strArrSplit[0]) && strArrSplit[1].matches("2[2-9]|3[012]")) {
                e1 e1Var = new e1(strArrSplit[0], Integer.parseInt(strArrSplit[1]), true);
                if (e1Var.b() && e1.a(e1Var.f50a).equals(strArrSplit[0])) {
                    return e1Var;
                }
            }
        }
        return null;
    }

    public static String[] d(int i, int i2) {
        return (i < 37 || i2 < 37) ? new String[0] : new String[]{"android.permission.ACCESS_LOCAL_NETWORK"};
    }

    public boolean a(String str) {
        int i;
        int i2;
        if (C0000a.c(str) && !((HashSet) this.d).contains(str)) {
            long jG = E.g(str);
            ArrayList arrayList = (ArrayList) this.b;
            int size = arrayList.size();
            e1 e1Var = null;
            int i3 = 0;
            while (i3 < size) {
                Object obj = arrayList.get(i3);
                i3++;
                e1 e1Var2 = (e1) obj;
                if (e1Var2.f50a <= jG && jG <= e1Var2.b && (e1Var == null || (i = e1Var2.c) > (i2 = e1Var.c) || (i == i2 && !e1Var2.d))) {
                    e1Var = e1Var2;
                }
            }
            if (e1Var != null && e1Var.d) {
                LinkedHashSet linkedHashSet = (LinkedHashSet) this.c;
                if (linkedHashSet.size() < 1024 || linkedHashSet.contains(str)) {
                    linkedHashSet.add(str);
                    return true;
                }
                this.f21a = true;
                return false;
            }
        }
        return false;
    }

    public void c(e1 e1Var) {
        if (e1Var.b()) {
            long j = e1Var.c < 31 ? 1 : 0;
            for (long j2 = e1Var.f50a + j; j2 <= e1Var.b - j; j2++) {
                a(e1.a(j2));
            }
        }
    }

    public void e(String[] strArr, Runnable runnable) {
        MainActivity mainActivity;
        this.d = (String[]) strArr.clone();
        this.c = runnable;
        ArrayList arrayList = new ArrayList();
        int length = strArr.length;
        int i = 0;
        while (true) {
            mainActivity = (MainActivity) ((C0015h0) this.b).f58a;
            if (i >= length) {
                break;
            }
            String str = strArr[i];
            if (mainActivity.checkSelfPermission(str) != 0) {
                arrayList.add(str);
            }
            i++;
        }
        if (arrayList.isEmpty()) {
            this.c = null;
            runnable.run();
            return;
        }
        if (this.f21a) {
            return;
        }
        String[] strArr2 = (String[]) arrayList.toArray(new String[0]);
        this.e = strArr2;
        this.f21a = true;
        try {
            mainActivity.d.edit().putBoolean("lanAsked", true).apply();
            mainActivity.requestPermissions(strArr2, 41);
        } catch (RuntimeException e) {
            this.f21a = false;
            this.c = null;
            throw e;
        }
    }

    public P0(ArrayList arrayList, HashSet hashSet, ArrayList arrayList2, String str, E e) {
        this.c = new LinkedHashSet();
        this.e = new LinkedHashSet();
        this.b = arrayList;
        this.d = hashSet;
        int size = arrayList2.size();
        int i = 0;
        int i2 = 0;
        while (i2 < size) {
            Object obj = arrayList2.get(i2);
            i2++;
            C0000a c0000a = (C0000a) obj;
            if (!c0000a.c) {
                String str2 = c0000a.f38a;
                if (a(str2)) {
                    ((LinkedHashSet) this.e).add(str2);
                }
            }
        }
        e1 e1VarB = b(str);
        if (e1VarB != null) {
            c(e1VarB);
        }
        ArrayList arrayList3 = new ArrayList();
        int size2 = arrayList.size();
        int i3 = 0;
        while (i3 < size2) {
            Object obj2 = arrayList.get(i3);
            i3++;
            e1 e1Var = (e1) obj2;
            if (e1Var.d && e1Var.b()) {
                arrayList3.add(e1Var);
            }
        }
        arrayList3.sort(new d1());
        int size3 = arrayList3.size();
        while (i < size3) {
            Object obj3 = arrayList3.get(i);
            i++;
            c((e1) obj3);
        }
        if (e != null) {
            c(new e1(e.f6a, e.d, true));
        }
    }
}
