package a;

import java.util.LinkedHashMap;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: renamed from: a.h0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class RunnableC0015h0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f51a;
    public final /* synthetic */ C0034r0 b;
    public final /* synthetic */ String c;

    public /* synthetic */ RunnableC0015h0(C0034r0 c0034r0, String str, int i) {
        this.f51a = i;
        this.b = c0034r0;
        this.c = str;
    }

    /* JADX WARN: Code duplicated, block: B:176:0x036a  */
    /* JADX WARN: Code duplicated, block: B:177:0x036f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:178:0x0371  */
    /* JADX WARN: Code duplicated, block: B:179:0x0374  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // java.lang.Runnable
    public final void run() throws Throwable {
        boolean z;
        C0000a c0000a;
        String message;
        Object obj;
        C0000a c0000aA;
        W0 w0;
        boolean zA;
        C0000a c0000a2;
        Object obj2 = null;
        switch (this.f51a) {
            case 0:
                C0034r0 c0034r0 = this.b;
                c0034r0.getClass();
                int i = MainActivity.Q;
                MainActivity mainActivity = c0034r0.f70a;
                mainActivity.getClass();
                mainActivity.l(Integer.toString(8899), this.c, true);
                return;
            case 1:
                C0034r0 c0034r1 = this.b;
                String str = this.c;
                if (str != null) {
                    MainActivity mainActivity2 = c0034r1.f70a;
                    int i2 = MainActivity.Q;
                    x0 x0Var = mainActivity2.f;
                    H0 h0 = x0Var == null ? mainActivity2.e : x0Var.c[0];
                    synchronized (h0) {
                        if (h0.n != null && h0.n.c.equals(str)) {
                            h0.n = null;
                        }
                        break;
                    }
                    return;
                }
                return;
            case 2:
                C0034r0 c0034r2 = this.b;
                String str2 = this.c;
                MainActivity mainActivity3 = c0034r2.f70a;
                if (!mainActivity3.h || mainActivity3.L()) {
                    return;
                }
                MainActivity mainActivity4 = c0034r2.f70a;
                String strOptString = "";
                if (str2 != null) {
                    try {
                        if (str2.length() <= 2048) {
                            JSONObject jSONObject = new JSONObject(str2);
                            boolean zEquals = "modbus-tcp".equals(jSONObject.optString("transport"));
                            try {
                                String strOptString2 = jSONObject.optString("attempt", "");
                                try {
                                    try {
                                        if (jSONObject.optBoolean("fromSaved", false)) {
                                            try {
                                                c0000aA = mainActivity4.G.a(jSONObject.getString("serial"), jSONObject.getInt("unit"));
                                                if (c0000aA == null) {
                                                    throw new IllegalArgumentException("Цей інвертор уже не збережено");
                                                }
                                                if (jSONObject.has("profileChoice")) {
                                                    String string = jSONObject.getString("profileChoice");
                                                    if (!c0000aA.b.equals(string)) {
                                                        c0000aA = c0000aA.c ? new C0000a(c0000aA.f37a, null, c0000aA.e, c0000aA.f, string, true) : new C0000a(c0000aA.f37a, c0000aA.d(), c0000aA.e, c0000aA.f, string, false);
                                                    }
                                                }
                                            } catch (Exception e) {
                                                e = e;
                                                z = zEquals;
                                                strOptString = strOptString2;
                                                c0000a = obj2;
                                                if (e instanceof IllegalArgumentException) {
                                                    message = e.getMessage();
                                                } else if (z) {
                                                    message = "Перевір IP, порт і Unit ID";
                                                } else {
                                                    message = "Перевір IP, SN, порт і Unit ID";
                                                }
                                                mainActivity4.K("error", message, c0000a, strOptString);
                                                return;
                                            }
                                        } else {
                                            c0000aA = MainActivity.x(str2);
                                            strOptString = jSONObject.optString("searchId", "");
                                        }
                                        String str3 = strOptString;
                                        if (str3.isEmpty()) {
                                            w0 = null;
                                        } else {
                                            w0 = mainActivity4.w;
                                            boolean z2 = c0000aA.c;
                                            if (z2 != mainActivity4.F || ((z2 && c0000aA.f != 1) || w0 == null || !mainActivity4.G())) {
                                                zA = false;
                                            } else {
                                                T0 t0 = mainActivity4.p;
                                                String str4 = w0.e;
                                                C c = w0.c;
                                                zA = t0.a(str3, str4, c.f3a, c.d, c0000aA.f37a, c0000aA.e);
                                                str3 = str3;
                                                if (!zA && mainActivity4.v != null && !mainActivity4.F) {
                                                    T0 t1 = mainActivity4.p;
                                                    long j = mainActivity4.D;
                                                    String str5 = w0.e;
                                                    C c2 = w0.c;
                                                    C0000a c0000a3 = c0000aA;
                                                    try {
                                                        zA = t1.b(j, str3, str5, c2.f3a, c2.d, c0000a3, mainActivity4.v.h());
                                                        c0000aA = c0000a3;
                                                    } catch (Exception e2) {
                                                        e = e2;
                                                        obj = c0000a3;
                                                        obj2 = obj;
                                                        z = zEquals;
                                                        strOptString = strOptString2;
                                                        c0000a = obj2;
                                                        if (e instanceof IllegalArgumentException) {
                                                            message = e.getMessage();
                                                        } else if (z) {
                                                            message = "Перевір IP, порт і Unit ID";
                                                        } else {
                                                            message = "Перевір IP, SN, порт і Unit ID";
                                                        }
                                                        mainActivity4.K("error", message, c0000a, strOptString);
                                                        return;
                                                    }
                                                }
                                            }
                                            if (!zA) {
                                                mainActivity4.K("error", "Мережа змінилася. Повтори пошук", c0000aA, strOptString2);
                                                mainActivity4.v();
                                                return;
                                            }
                                        }
                                        if (str3.isEmpty() && mainActivity4.x != null && mainActivity4.M != null && !mainActivity4.o.a(mainActivity4.M).isEmpty() && mainActivity4.M.f37a.equals(c0000aA.f37a) && mainActivity4.M.e == c0000aA.e && mainActivity4.M.b().equals(c0000aA.b())) {
                                            if (!mainActivity4.k()) {
                                                mainActivity4.K("error", "Мережа змінилася. Повтори пошук", c0000aA, strOptString2);
                                                mainActivity4.h(true);
                                                return;
                                            }
                                            w0 = mainActivity4.x;
                                        }
                                        mainActivity4.i();
                                        mainActivity4.h(false);
                                        mainActivity4.o.b(strOptString2, c0000aA);
                                        mainActivity4.x = w0;
                                        mainActivity4.k = false;
                                        mainActivity4.e.j();
                                        I0 i0 = mainActivity4.g;
                                        i0.b = null;
                                        i0.c = new String[0];
                                        mainActivity4.M = c0000aA;
                                        mainActivity4.N = jSONObject.optBoolean("fromSaved", false) ? c0000aA : mainActivity4.G.f6a;
                                        mainActivity4.j = true;
                                        mainActivity4.f();
                                        return;
                                    } catch (Exception e3) {
                                        e = e3;
                                        obj = str2;
                                    }
                                } catch (Exception e4) {
                                    e = e4;
                                    z = zEquals;
                                    strOptString = strOptString2;
                                    c0000a = 0;
                                    if (e instanceof IllegalArgumentException) {
                                        message = e.getMessage();
                                    } else if (z) {
                                        message = "Перевір IP, порт і Unit ID";
                                    } else {
                                        message = "Перевір IP, SN, порт і Unit ID";
                                    }
                                    mainActivity4.K("error", message, c0000a, strOptString);
                                    return;
                                }
                            } catch (Exception e5) {
                                e = e5;
                                z = zEquals;
                            }
                        }
                    } catch (Exception e6) {
                        e = e6;
                        z = false;
                    }
                }
                throw new IllegalArgumentException("Некоректні параметри підключення");
            case 3:
                MainActivity mainActivity5 = this.b.f70a;
                if (mainActivity5.m.equals(this.c)) {
                    mainActivity5.h(false);
                    mainActivity5.p("cancelled", "Пошук зупинено", null, null);
                    return;
                }
                return;
            case 4:
                C0034r0 c0034r3 = this.b;
                String str6 = this.c;
                if (c0034r3.f70a.M != null && str6 != null) {
                    MainActivity mainActivity6 = c0034r3.f70a;
                    if (str6.equals(mainActivity6.o.a(mainActivity6.M)) && !c0034r3.f70a.k()) {
                        MainActivity mainActivity7 = c0034r3.f70a;
                        C0000a c0000a4 = mainActivity7.M;
                        mainActivity7.K("error", "Мережа змінилася. Повтори пошук", c0000a4, mainActivity7.o.a(c0000a4));
                        mainActivity7.h(true);
                        return;
                    }
                }
                C0002b c0002b = c0034r3.f70a.o;
                synchronized (c0002b) {
                    if (c0002b.f39a.isEmpty() || !c0002b.f39a.equals(str6) || (c0000a2 = c0002b.b) == null || !c0002b.c || c0002b.d) {
                        c0000a2 = null;
                    } else {
                        c0002b.d = true;
                    }
                }
                if (c0000a2 != null) {
                    D0 d0 = c0034r3.f70a.G;
                    d0.getClass();
                    ((LinkedHashMap) d0.b).put(c0000a2.b(), c0000a2);
                    d0.f6a = c0000a2;
                    c0034r3.f70a.N = c0000a2;
                    c0034r3.f70a.x = null;
                    MainActivity mainActivity8 = c0034r3.f70a;
                    mainActivity8.E(mainActivity8.G).apply();
                    MainActivity mainActivity9 = c0034r3.f70a;
                    mainActivity9.o("onSavedConnections", MainActivity.F(mainActivity9.G));
                    return;
                }
                return;
            default:
                C0034r0 c0034r4 = this.b;
                String str7 = this.c;
                MainActivity mainActivity10 = c0034r4.f70a;
                if (!mainActivity10.i || !mainActivity10.h || str7 == null || str7.length() > 2048) {
                    return;
                }
                try {
                    JSONObject jSONObject2 = new JSONObject(str7);
                    String string2 = jSONObject2.getString("id");
                    JSONArray jSONArray = jSONObject2.getJSONArray("members");
                    if (string2.matches("[0-9]{1,15}") && jSONArray.length() == 2) {
                        C0000a[] c0000aArr = new C0000a[2];
                        for (int i3 = 0; i3 < 2; i3++) {
                            JSONObject jSONObject3 = jSONArray.getJSONObject(i3);
                            C0000a c0000aA2 = mainActivity10.G.a(jSONObject3.getString("serial"), jSONObject3.getInt("unit"));
                            c0000aArr[i3] = c0000aA2;
                            if (c0000aA2 == null) {
                                return;
                            }
                        }
                        if (c0000aArr[0] != c0000aArr[1]) {
                            if (!mainActivity10.L() || MainActivity.r(c0000aArr[0], c0000aArr[1]).equals(mainActivity10.d.getString("simpleScope", ""))) {
                                x0 x0Var2 = mainActivity10.f;
                                if (x0Var2 != null && x0Var2.f81a.equals(string2)) {
                                    C0000a[] c0000aArr2 = mainActivity10.f.b;
                                    if (c0000aArr2[0] == c0000aArr[0] && c0000aArr2[1] == c0000aArr[1]) {
                                        return;
                                    }
                                }
                                mainActivity10.i();
                                mainActivity10.h(false);
                                mainActivity10.o.c();
                                mainActivity10.e.j();
                                mainActivity10.f = new x0(mainActivity10, string2, c0000aArr[0], c0000aArr[1], "sum".equals(jSONObject2.optString("mode", "")));
                                mainActivity10.x = null;
                                C0000a c0000a5 = c0000aArr[0];
                                mainActivity10.M = c0000a5;
                                mainActivity10.N = c0000a5;
                                mainActivity10.j = true;
                                mainActivity10.k = false;
                                mainActivity10.O = null;
                                mainActivity10.P = null;
                                mainActivity10.f();
                                return;
                            }
                            return;
                        }
                        return;
                    }
                    return;
                } catch (JSONException unused) {
                    return;
                }
        }
    }
}
