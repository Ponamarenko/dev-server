package a;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class V0 extends IOException {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f31a;

    public V0(int i) {
        super("Modbus exception " + i);
        this.f31a = i;
    }
}
