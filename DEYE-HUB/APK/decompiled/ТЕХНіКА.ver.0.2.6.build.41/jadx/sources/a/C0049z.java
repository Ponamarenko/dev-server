package a;

import java.util.function.BooleanSupplier;

/* JADX INFO: renamed from: a.z, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class C0049z implements BooleanSupplier {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ D f90a;

    public /* synthetic */ C0049z(D d) {
        this.f90a = d;
    }

    @Override // java.util.function.BooleanSupplier
    public final boolean getAsBoolean() {
        return this.f90a.m();
    }
}
