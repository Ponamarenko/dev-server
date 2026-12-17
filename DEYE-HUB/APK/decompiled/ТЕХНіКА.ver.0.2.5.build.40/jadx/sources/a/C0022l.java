package a;

import java.util.function.BiFunction;

/* JADX INFO: renamed from: a.l, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class C0022l implements BiFunction {
    @Override // java.util.function.BiFunction
    public final Object apply(Object obj, Object obj2) {
        return Long.valueOf(Math.min(((Long) obj).longValue(), ((Long) obj2).longValue()));
    }
}
