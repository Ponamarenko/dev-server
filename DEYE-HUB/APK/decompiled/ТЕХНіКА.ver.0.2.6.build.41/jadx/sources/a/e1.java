package a;

import java.io.IOException;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final class e1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final f1 f50a;
    public final d1 b;
    public final String c;
    public final String d;

    public e1(f1 f1Var, String str) {
        this.f50a = f1Var;
        this.d = str;
        this.b = null;
        this.c = "wifi";
    }

    public final boolean a(MainActivity mainActivity) throws IOException {
        d1 d1Var = this.b;
        if (d1Var != null) {
            return d1Var.a(mainActivity);
        }
        f1 f1VarC = f1.c(mainActivity);
        f1 f1Var = this.f50a;
        return f1Var.d(f1VarC) && f1Var.c.a(this.d);
    }

    public e1(d1 d1Var, String str, String str2) {
        this.b = d1Var;
        this.c = str;
        this.d = str2;
        this.f50a = null;
    }
}
