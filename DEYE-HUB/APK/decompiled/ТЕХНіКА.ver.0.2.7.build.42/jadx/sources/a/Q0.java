package a;

import java.util.HashMap;
import java.util.TreeSet;

/* JADX INFO: loaded from: classes.dex */
public final class Q0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int[] f23a;
    public final boolean b;
    public final double c;
    public final int d;
    public final int e;
    public final Double f;
    public final Double g;
    public final Double i;
    public final Double j;
    public final boolean l;
    public final Q0[] m;
    public final Double h = null;
    public final Double k = null;

    public Q0(int[] iArr, boolean z, double d, int i, int i2, Integer num, Integer num2, Integer num3, Integer num4, boolean z2, Q0[] q0Arr) {
        this.f23a = iArr;
        this.b = z;
        this.c = d;
        this.d = i;
        this.e = i2;
        this.f = c(num);
        this.g = c(num2);
        this.i = c(num3);
        this.j = c(num4);
        this.l = z2;
        this.m = q0Arr;
    }

    public static Double c(Integer num) {
        if (num == null) {
            return null;
        }
        return Double.valueOf(num.doubleValue());
    }

    public final void a(TreeSet treeSet, int i, int i2) {
        if (1 > i || this.e > i2) {
            return;
        }
        for (int i3 : this.f23a) {
            treeSet.add(Integer.valueOf(i3));
        }
        for (Q0 q0 : this.m) {
            q0.a(treeSet, i, i2);
        }
    }

    /* JADX WARN: Code duplicated, block: B:24:0x002b  */
    /* JADX WARN: Code duplicated, block: B:27:0x0032  */
    /* JADX WARN: Code duplicated, block: B:64:0x0040 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:66:0x0038 A[SYNTHETIC] */
    public final Double b(HashMap map, int i, int i2) {
        double dDoubleValue;
        boolean z;
        Double dB;
        if (!(1 <= i && this.e <= i2)) {
            return null;
        }
        Q0[] q0Arr = this.m;
        if (q0Arr.length > 0) {
            dDoubleValue = 0.0d;
            for (Q0 q0 : q0Arr) {
                if (1 <= i) {
                    z = q0.e <= i2;
                    if (z) {
                        dB = q0.b(map, i, i2);
                        if (dB == null) {
                            return null;
                        }
                        dDoubleValue = dB.doubleValue() + dDoubleValue;
                    }
                } else {
                    q0.getClass();
                }
                if (z) {
                    dB = q0.b(map, i, i2);
                    if (dB == null) {
                        return null;
                    }
                    dDoubleValue = dB.doubleValue() + dDoubleValue;
                }
            }
        } else {
            int[] iArr = this.f23a;
            if (iArr.length == 0) {
                return null;
            }
            int i3 = 0;
            long jIntValue = 0;
            for (int i4 : iArr) {
                Integer num = (Integer) map.get(Integer.valueOf(i4));
                if (num == null) {
                    throw new S0("Немає регістра " + i4);
                }
                jIntValue |= (((long) num.intValue()) & 65535) << i3;
                i3 += 16;
            }
            if (this.b && ((1 << (i3 - 1)) & jIntValue) != 0) {
                jIntValue -= 1 << i3;
            }
            if (AbstractC0028o.a(jIntValue, this.f, this.g)) {
                return this.h;
            }
            int i5 = this.d;
            if (i5 >= 0) {
                jIntValue = (jIntValue >> i5) & 1;
            }
            dDoubleValue = jIntValue * this.c;
        }
        Double d = this.i;
        Double d2 = this.j;
        if (!AbstractC0028o.a(dDoubleValue, d, d2)) {
            return Double.valueOf(dDoubleValue);
        }
        if (!this.l) {
            return this.k;
        }
        throw new S0("SolarMan validation: " + dDoubleValue + " поза діапазоном " + d + "…" + d2);
    }
}
