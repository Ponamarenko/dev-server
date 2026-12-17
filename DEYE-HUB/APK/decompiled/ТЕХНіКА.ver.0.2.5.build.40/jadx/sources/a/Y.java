package a;

import java.io.IOException;
import org.json.JSONObject;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class Y implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f35a = 1;
    public final /* synthetic */ MainActivity b;
    public final /* synthetic */ long c;
    public final /* synthetic */ long d;
    public final /* synthetic */ C0000a e;
    public final /* synthetic */ W0 f;
    public final /* synthetic */ Object g;

    public /* synthetic */ Y(MainActivity mainActivity, long j, String str, long j2, C0000a c0000a, W0 w0) {
        this.b = mainActivity;
        this.c = j;
        this.g = str;
        this.d = j2;
        this.e = c0000a;
        this.f = w0;
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // java.lang.Runnable
    public final void run() {
        Object obj = this.g;
        String strA = null;
        switch (this.f35a) {
            case 0:
                S0 s0 = (S0) obj;
                C0000a c0000a = this.e;
                W0 w0 = this.f;
                int i = MainActivity.Q;
                MainActivity mainActivity = this.b;
                try {
                    strA = s0.a(c0000a, w0.c);
                    break;
                } catch (IOException | RuntimeException unused) {
                } catch (Throwable th) {
                    s0.close();
                    throw th;
                }
                s0.close();
                mainActivity.f85a.post(new Y(mainActivity, this.c, strA, this.d, c0000a, w0));
                return;
            default:
                W0 w1 = this.f;
                MainActivity mainActivity2 = this.b;
                if (this.c != mainActivity2.t) {
                    return;
                }
                mainActivity2.s = null;
                mainActivity2.q.d = false;
                String str = (String) obj;
                if (str != null) {
                    long j = this.d;
                    C0000a c0000a2 = this.e;
                    if (mainActivity2.C(j, c0000a2)) {
                        try {
                            if (w1.d(W0.c(mainActivity2))) {
                                C0000a c0000a3 = new C0000a(str, c0000a2.d(), c0000a2.e, c0000a2.f, c0000a2.b, false);
                                JSONObject jSONObject = new JSONObject();
                                MainActivity.B(jSONObject, "previous", MainActivity.j(c0000a2));
                                MainActivity.B(jSONObject, "candidate", MainActivity.j(c0000a3));
                                mainActivity2.o("onLoggerRecovered", jSONObject);
                                return;
                            }
                            return;
                        } catch (IOException | RuntimeException unused2) {
                            return;
                        }
                    }
                    return;
                }
                return;
        }
    }

    public /* synthetic */ Y(MainActivity mainActivity, S0 s0, C0000a c0000a, W0 w0, long j, long j2) {
        this.b = mainActivity;
        this.g = s0;
        this.e = c0000a;
        this.f = w0;
        this.c = j;
        this.d = j2;
    }
}
