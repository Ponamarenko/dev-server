package a;

import java.util.function.BooleanSupplier;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class A0 implements BooleanSupplier {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ H0 f1a;
    public final /* synthetic */ long b;
    public final /* synthetic */ C0000a c;

    public /* synthetic */ A0(H0 h0, long j, C0000a c0000a) {
        this.f1a = h0;
        this.b = j;
        this.c = c0000a;
    }

    @Override // java.util.function.BooleanSupplier
    public final boolean getAsBoolean() {
        return this.f1a.b(this.b, this.c);
    }
}
