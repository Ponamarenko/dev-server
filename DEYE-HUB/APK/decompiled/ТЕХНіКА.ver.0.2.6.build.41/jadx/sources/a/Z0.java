package a;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class Z0 extends IOException {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f37a;

    public Z0(int i) {
        super("Modbus exception " + i);
        this.f37a = i;
    }
}
