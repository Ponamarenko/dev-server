package a;

import java.io.IOException;
import org.json.JSONObject;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: renamed from: a.a0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class RunnableC0001a0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f39a = 1;
    public final /* synthetic */ MainActivity b;
    public final /* synthetic */ long c;
    public final /* synthetic */ long d;
    public final /* synthetic */ C0000a e;
    public final /* synthetic */ f1 f;
    public final /* synthetic */ Object g;

    public /* synthetic */ RunnableC0001a0(MainActivity mainActivity, long j, String str, long j2, C0000a c0000a, f1 f1Var) {
        this.b = mainActivity;
        this.c = j;
        this.g = str;
        this.d = j2;
        this.e = c0000a;
        this.f = f1Var;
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
        switch (this.f39a) {
            case 0:
                W0 w0 = (W0) obj;
                C0000a c0000a = this.e;
                f1 f1Var = this.f;
                int i = MainActivity.T;
                MainActivity mainActivity = this.b;
                try {
                    strA = w0.a(c0000a, f1Var.c);
                    break;
                } catch (IOException | RuntimeException unused) {
                } catch (Throwable th) {
                    w0.close();
                    throw th;
                }
                w0.close();
                mainActivity.f92a.post(new RunnableC0001a0(mainActivity, this.c, strA, this.d, c0000a, f1Var));
                return;
            default:
                f1 f1Var2 = this.f;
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
                    if (mainActivity2.H(j, c0000a2)) {
                        try {
                            if (f1Var2.d(f1.c(mainActivity2))) {
                                C0000a c0000a3 = new C0000a(str, c0000a2.d(), c0000a2.e, c0000a2.f, c0000a2.b, false);
                                JSONObject jSONObject = new JSONObject();
                                MainActivity.G(jSONObject, "previous", MainActivity.m(c0000a2));
                                MainActivity.G(jSONObject, "candidate", MainActivity.m(c0000a3));
                                mainActivity2.r("onLoggerRecovered", jSONObject);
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

    public /* synthetic */ RunnableC0001a0(MainActivity mainActivity, W0 w0, C0000a c0000a, f1 f1Var, long j, long j2) {
        this.b = mainActivity;
        this.g = w0;
        this.e = c0000a;
        this.f = f1Var;
        this.c = j;
        this.d = j2;
    }
}
