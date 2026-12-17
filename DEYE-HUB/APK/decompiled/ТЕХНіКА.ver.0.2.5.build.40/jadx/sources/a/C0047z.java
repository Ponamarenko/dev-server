package a;

import java.util.function.BooleanSupplier;

/* JADX INFO: renamed from: a.z, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class C0047z implements BooleanSupplier {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ B f84a;

    public /* synthetic */ C0047z(B b) {
        this.f84a = b;
    }

    @Override // java.util.function.BooleanSupplier
    public final boolean getAsBoolean() {
        return this.f84a.k();
    }
}
