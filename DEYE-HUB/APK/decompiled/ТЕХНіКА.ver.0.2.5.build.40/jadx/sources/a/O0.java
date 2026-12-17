package a;

/* JADX INFO: loaded from: classes.dex */
public final class O0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f19a;
    public final int b;

    public O0(int i, int i2) {
        if (i < 0 || i2 < 1 || i2 > 125 || i + i2 > 65536) {
            throw new IllegalArgumentException("Invalid read block");
        }
        this.f19a = i;
        this.b = i2;
    }

    public final String toString() {
        return String.valueOf(this.f19a) + "+" + this.b;
    }
}
