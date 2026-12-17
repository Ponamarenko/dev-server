package a;

import java.util.function.Predicate;

/* JADX INFO: renamed from: a.f, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class C0010f implements Predicate {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f51a;

    public /* synthetic */ C0010f(int i) {
        this.f51a = i;
    }

    @Override // java.util.function.Predicate
    public final boolean test(Object obj) {
        switch (this.f51a) {
            case 0:
                Integer num = (Integer) obj;
                return num.intValue() >= 0 && num.intValue() <= 65535;
            default:
                return ((Long) obj).longValue() <= System.currentTimeMillis();
        }
    }
}
