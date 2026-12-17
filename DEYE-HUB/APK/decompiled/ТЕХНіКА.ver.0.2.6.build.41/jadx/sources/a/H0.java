package a;

import java.util.ArrayList;
import java.util.LinkedHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class H0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public C0000a f11a;
    public final Object b;

    public H0(ArrayList arrayList, C0000a c0000a) {
        this.b = new LinkedHashMap();
        int size = arrayList.size();
        int i = 0;
        while (i < size) {
            Object obj = arrayList.get(i);
            i++;
            C0000a c0000a2 = (C0000a) obj;
            if (c0000a2 != null) {
                ((LinkedHashMap) this.b).put(c0000a2.b(), c0000a2);
            }
        }
        if (c0000a != null) {
            ((LinkedHashMap) this.b).put(c0000a.b(), c0000a);
            this.f11a = c0000a;
        }
    }

    public C0000a a(String str, int i) {
        return (C0000a) ((LinkedHashMap) this.b).get(String.valueOf(str) + ":" + i);
    }

    public ArrayList b() {
        return new ArrayList(((LinkedHashMap) this.b).values());
    }

    public H0(C0000a c0000a, String[] strArr) {
        this.f11a = c0000a;
        this.b = (String[]) strArr.clone();
    }
}
