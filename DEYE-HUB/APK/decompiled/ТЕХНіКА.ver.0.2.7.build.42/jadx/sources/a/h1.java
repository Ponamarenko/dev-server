package a;

import java.io.IOException;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final class h1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final i1 f59a;
    public final g1 b;
    public final String c;
    public final String d;

    public h1(i1 i1Var, String str) {
        this.f59a = i1Var;
        this.d = str;
        this.b = null;
        this.c = "wifi";
    }

    public final boolean a(MainActivity mainActivity) throws IOException {
        g1 g1Var = this.b;
        if (g1Var != null) {
            return g1Var.a(mainActivity);
        }
        i1 i1VarC = i1.c(mainActivity);
        i1 i1Var = this.f59a;
        return i1Var.d(i1VarC) && i1Var.c.a(this.d);
    }

    public h1(g1 g1Var, String str, String str2) {
        this.b = g1Var;
        this.c = str;
        this.d = str2;
        this.f59a = null;
    }
}
