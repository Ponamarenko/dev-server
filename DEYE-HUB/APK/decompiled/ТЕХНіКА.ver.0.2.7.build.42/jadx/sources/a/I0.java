package a;

import java.util.function.BooleanSupplier;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class I0 implements BooleanSupplier {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ O0 f14a;
    public final /* synthetic */ long b;
    public final /* synthetic */ C0000a c;

    public /* synthetic */ I0(O0 o0, long j, C0000a c0000a) {
        this.f14a = o0;
        this.b = j;
        this.c = c0000a;
    }

    @Override // java.util.function.BooleanSupplier
    public final boolean getAsBoolean() {
        return this.f14a.b(this.b, this.c);
    }
}
