package a;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class c1 extends IOException {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f45a;

    public c1(int i) {
        super("Modbus exception " + i);
        this.f45a = i;
    }
}
