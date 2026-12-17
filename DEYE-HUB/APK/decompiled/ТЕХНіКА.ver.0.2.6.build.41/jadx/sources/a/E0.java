package a;

import java.util.function.BooleanSupplier;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class E0 implements BooleanSupplier {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ L0 f6a;
    public final /* synthetic */ long b;
    public final /* synthetic */ C0000a c;

    public /* synthetic */ E0(L0 l0, long j, C0000a c0000a) {
        this.f6a = l0;
        this.b = j;
        this.c = c0000a;
    }

    @Override // java.util.function.BooleanSupplier
    public final boolean getAsBoolean() {
        return this.f6a.b(this.b, this.c);
    }
}
