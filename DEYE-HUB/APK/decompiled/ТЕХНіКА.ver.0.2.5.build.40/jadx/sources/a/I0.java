package a;

import java.util.ArrayList;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final class I0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final C0005c0 f12a;
    public Runnable b;
    public String[] c = new String[0];
    public String[] d = new String[0];
    public boolean e;

    public I0(C0005c0 c0005c0) {
        this.f12a = c0005c0;
    }

    public static String[] a(int i, int i2) {
        return (i < 37 || i2 < 37) ? new String[0] : new String[]{"android.permission.ACCESS_LOCAL_NETWORK"};
    }

    public final void b(String[] strArr, Runnable runnable) {
        MainActivity mainActivity;
        this.c = (String[]) strArr.clone();
        this.b = runnable;
        ArrayList arrayList = new ArrayList();
        int length = strArr.length;
        int i = 0;
        while (true) {
            mainActivity = (MainActivity) this.f12a.f41a;
            if (i >= length) {
                break;
            }
            String str = strArr[i];
            if (mainActivity.checkSelfPermission(str) != 0) {
                arrayList.add(str);
            }
            i++;
        }
        if (arrayList.isEmpty()) {
            this.b = null;
            runnable.run();
            return;
        }
        if (this.e) {
            return;
        }
        String[] strArr2 = (String[]) arrayList.toArray(new String[0]);
        this.d = strArr2;
        this.e = true;
        try {
            mainActivity.d.edit().putBoolean("lanAsked", true).apply();
            mainActivity.requestPermissions(strArr2, 41);
        } catch (RuntimeException e) {
            this.e = false;
            this.b = null;
            throw e;
        }
    }
}
