package a;

import java.util.LinkedHashMap;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: renamed from: a.o0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class RunnableC0029o0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f73a;
    public final /* synthetic */ C0048y0 b;
    public final /* synthetic */ String c;

    public /* synthetic */ RunnableC0029o0(C0048y0 c0048y0, String str, int i) {
        this.f73a = i;
        this.b = c0048y0;
        this.c = str;
    }

    /* JADX WARN: Code duplicated, block: B:132:0x02a4  */
    /* JADX WARN: Code duplicated, block: B:207:0x03f2  */
    /* JADX WARN: Code duplicated, block: B:208:0x03f7 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:209:0x03f9  */
    /* JADX WARN: Code duplicated, block: B:210:0x03fc  */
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
    public final void run() {
        boolean z;
        C0000a c0000a;
        String message;
        Object obj;
        C0000a c0000aE;
        String strOptString;
        String str;
        String str2;
        h1 h1Var;
        int i;
        boolean z2;
        C0000a c0000a2;
        Object obj2 = null;
        switch (this.f73a) {
            case 0:
                C0048y0 c0048y0 = this.b;
                c0048y0.getClass();
                int i2 = MainActivity.T;
                MainActivity mainActivity = c0048y0.f92a;
                mainActivity.getClass();
                mainActivity.p(Integer.toString(8899), this.c, true);
                return;
            case 1:
                C0048y0 c0048y1 = this.b;
                String str3 = this.c;
                if (str3 != null) {
                    MainActivity mainActivity2 = c0048y1.f92a;
                    int i3 = MainActivity.T;
                    F0 f0 = mainActivity2.f;
                    O0 o0 = f0 == null ? mainActivity2.e : f0.c[0];
                    synchronized (o0) {
                        if (o0.r != null && o0.r.c.equals(str3)) {
                            o0.r = null;
                        }
                        break;
                    }
                    return;
                }
                return;
            case 2:
                C0048y0 c0048y2 = this.b;
                String str4 = this.c;
                MainActivity mainActivity3 = c0048y2.f92a;
                if (!mainActivity3.h || mainActivity3.R()) {
                    return;
                }
                MainActivity mainActivity4 = c0048y2.f92a;
                String str5 = "";
                if (str4 != null) {
                    try {
                        if (str4.length() <= 2048) {
                            JSONObject jSONObject = new JSONObject(str4);
                            boolean zEquals = "modbus-tcp".equals(jSONObject.optString("transport"));
                            try {
                                String strOptString2 = jSONObject.optString("attempt", "");
                                try {
                                    try {
                                        if (jSONObject.optBoolean("fromSaved", false)) {
                                            try {
                                                c0000aE = mainActivity4.I.e(jSONObject.getString("serial"), jSONObject.getInt("unit"));
                                                if (c0000aE == null) {
                                                    throw new IllegalArgumentException("Цей інвертор уже не збережено");
                                                }
                                                if (jSONObject.has("profileChoice")) {
                                                    String string = jSONObject.getString("profileChoice");
                                                    if (!c0000aE.b.equals(string)) {
                                                        c0000aE = c0000aE.c ? new C0000a(c0000aE.f38a, null, c0000aE.e, c0000aE.f, string, true) : new C0000a(c0000aE.f38a, c0000aE.d(), c0000aE.e, c0000aE.f, string, false);
                                                    }
                                                }
                                                strOptString = "";
                                            } catch (Exception e) {
                                                e = e;
                                                z = zEquals;
                                                str5 = strOptString2;
                                                c0000a = obj2;
                                                if (e instanceof IllegalArgumentException) {
                                                    message = e.getMessage();
                                                } else if (z) {
                                                    message = "Перевір IP, порт і Unit ID";
                                                } else {
                                                    message = "Перевір IP, SN, порт і Unit ID";
                                                }
                                                mainActivity4.Q("error", message, c0000a, str5);
                                                return;
                                            }
                                        } else {
                                            c0000aE = MainActivity.D(str4);
                                            strOptString = jSONObject.optString("searchId", "");
                                        }
                                        if (strOptString.isEmpty()) {
                                            str = "Мережа змінилася. Повтори пошук";
                                            str2 = strOptString;
                                            h1Var = null;
                                        } else {
                                            i1 i1Var = mainActivity4.w;
                                            if (mainActivity4.z != null && mainActivity4.p.d(mainActivity4.F, strOptString) && mainActivity4.M()) {
                                                h1Var = mainActivity4.z.c(jSONObject.optString("route", ""), c0000aE);
                                                str = "Мережа змінилася. Повтори пошук";
                                                str2 = strOptString;
                                            } else if (mainActivity4.z == null && (z2 = c0000aE.c) == mainActivity4.H && (!z2 || c0000aE.f == 1)) {
                                                if (i1Var == null || !mainActivity4.M()) {
                                                    str = "Мережа змінилася. Повтори пошук";
                                                    str2 = strOptString;
                                                } else {
                                                    a1 a1Var = mainActivity4.p;
                                                    String str6 = i1Var.e;
                                                    E e2 = i1Var.c;
                                                    str = "Мережа змінилася. Повтори пошук";
                                                    boolean zA = a1Var.a(strOptString, str6, e2.f6a, e2.e, c0000aE.f38a, c0000aE.e);
                                                    str2 = strOptString;
                                                    if (!zA && mainActivity4.v != null && !mainActivity4.H) {
                                                        a1 a1Var2 = mainActivity4.p;
                                                        long j = mainActivity4.F;
                                                        String str7 = i1Var.e;
                                                        E e3 = i1Var.c;
                                                        C0000a c0000a3 = c0000aE;
                                                        try {
                                                            zA = a1Var2.b(j, str2, str7, e3.f6a, e3.e, c0000a3, mainActivity4.v.j());
                                                            c0000aE = c0000a3;
                                                        } catch (Exception e4) {
                                                            e = e4;
                                                            obj = c0000a3;
                                                            obj2 = obj;
                                                            z = zEquals;
                                                            str5 = strOptString2;
                                                            c0000a = obj2;
                                                            if (e instanceof IllegalArgumentException) {
                                                                message = e.getMessage();
                                                            } else if (z) {
                                                                message = "Перевір IP, порт і Unit ID";
                                                            } else {
                                                                message = "Перевір IP, SN, порт і Unit ID";
                                                            }
                                                            mainActivity4.Q("error", message, c0000a, str5);
                                                            return;
                                                        }
                                                    }
                                                    if (zA) {
                                                        h1Var = new h1(i1Var, c0000aE.f38a);
                                                    }
                                                }
                                                h1Var = null;
                                            } else {
                                                str = "Мережа змінилася. Повтори пошук";
                                                str2 = strOptString;
                                                h1Var = null;
                                            }
                                            if (h1Var == null) {
                                                mainActivity4.Q("error", str, c0000aE, strOptString2);
                                                mainActivity4.A();
                                                return;
                                            }
                                        }
                                        if (str2.isEmpty() && mainActivity4.x != null && mainActivity4.O != null && !mainActivity4.o.a(mainActivity4.O).isEmpty() && mainActivity4.O.f38a.equals(c0000aE.f38a) && mainActivity4.O.e == c0000aE.e && mainActivity4.O.b().equals(c0000aE.b())) {
                                            if (!mainActivity4.o()) {
                                                mainActivity4.Q("error", str, c0000aE, strOptString2);
                                                mainActivity4.k(true);
                                                return;
                                            }
                                            h1Var = mainActivity4.x;
                                        }
                                        mainActivity4.l();
                                        mainActivity4.k(false);
                                        mainActivity4.o.b(strOptString2, c0000aE, jSONObject.optBoolean("manualV5", false) && !jSONObject.optBoolean("fromSaved", false) && str2.isEmpty() && h1Var == null);
                                        I i4 = mainActivity4.K;
                                        if (jSONObject.optBoolean("fromSaved", false)) {
                                            i = 6;
                                        } else if (h1Var != null) {
                                            i = 8;
                                        } else {
                                            i = jSONObject.optBoolean("recoveryAttempt", false) ? 33 : 7;
                                        }
                                        i4.f(i);
                                        mainActivity4.x = h1Var;
                                        mainActivity4.k = false;
                                        mainActivity4.e.k();
                                        P0 p0 = mainActivity4.g;
                                        p0.c = null;
                                        p0.d = new String[0];
                                        mainActivity4.O = c0000aE;
                                        mainActivity4.P = jSONObject.optBoolean("fromSaved", false) ? c0000aE : (C0000a) mainActivity4.I.b;
                                        mainActivity4.j = true;
                                        mainActivity4.i();
                                        return;
                                    } catch (Exception e5) {
                                        e = e5;
                                        obj = str4;
                                    }
                                } catch (Exception e6) {
                                    e = e6;
                                    z = zEquals;
                                    str5 = strOptString2;
                                    c0000a = 0;
                                    if (e instanceof IllegalArgumentException) {
                                        message = e.getMessage();
                                    } else if (z) {
                                        message = "Перевір IP, порт і Unit ID";
                                    } else {
                                        message = "Перевір IP, SN, порт і Unit ID";
                                    }
                                    mainActivity4.Q("error", message, c0000a, str5);
                                    return;
                                }
                            } catch (Exception e7) {
                                e = e7;
                                z = zEquals;
                            }
                        }
                    } catch (Exception e8) {
                        e = e8;
                        z = false;
                    }
                }
                throw new IllegalArgumentException("Некоректні параметри підключення");
            case 3:
                MainActivity mainActivity5 = this.b.f92a;
                if (mainActivity5.m.equals(this.c)) {
                    mainActivity5.k(false);
                    mainActivity5.u("cancelled", "Пошук зупинено", null, null);
                    return;
                }
                return;
            case 4:
                C0048y0 c0048y3 = this.b;
                String str8 = this.c;
                if (c0048y3.f92a.O != null && str8 != null) {
                    MainActivity mainActivity6 = c0048y3.f92a;
                    if (str8.equals(mainActivity6.o.a(mainActivity6.O)) && !c0048y3.f92a.o()) {
                        MainActivity mainActivity7 = c0048y3.f92a;
                        C0000a c0000a4 = mainActivity7.O;
                        mainActivity7.K.f(20);
                        mainActivity7.Q("error", "Мережа змінилася. Повтори пошук", c0000a4, mainActivity7.o.a(c0000a4));
                        mainActivity7.k(true);
                        return;
                    }
                }
                C0002b c0002b = c0048y3.f92a.o;
                synchronized (c0002b) {
                    if (c0002b.f41a.isEmpty() || !c0002b.f41a.equals(str8) || (c0000a2 = c0002b.b) == null || !c0002b.c || c0002b.d) {
                        c0000a2 = null;
                    } else {
                        c0002b.d = true;
                    }
                }
                if (c0000a2 != null) {
                    I i5 = c0048y3.f92a.I;
                    i5.getClass();
                    ((LinkedHashMap) i5.f13a).put(c0000a2.b(), c0000a2);
                    i5.b = c0000a2;
                    c0048y3.f92a.P = c0000a2;
                    c0048y3.f92a.x = null;
                    MainActivity mainActivity8 = c0048y3.f92a;
                    mainActivity8.K(mainActivity8.I).apply();
                    MainActivity mainActivity9 = c0048y3.f92a;
                    mainActivity9.s("onSavedConnections", MainActivity.L(mainActivity9.I));
                    return;
                }
                return;
            default:
                C0048y0 c0048y4 = this.b;
                String str9 = this.c;
                MainActivity mainActivity10 = c0048y4.f92a;
                if (!mainActivity10.i || !mainActivity10.h || str9 == null || str9.length() > 2048) {
                    return;
                }
                try {
                    JSONObject jSONObject2 = new JSONObject(str9);
                    String string2 = jSONObject2.getString("id");
                    JSONArray jSONArray = jSONObject2.getJSONArray("members");
                    if (string2.matches("[0-9]{1,15}") && jSONArray.length() == 2) {
                        C0000a[] c0000aArr = new C0000a[2];
                        for (int i6 = 0; i6 < 2; i6++) {
                            JSONObject jSONObject3 = jSONArray.getJSONObject(i6);
                            C0000a c0000aE2 = mainActivity10.I.e(jSONObject3.getString("serial"), jSONObject3.getInt("unit"));
                            c0000aArr[i6] = c0000aE2;
                            if (c0000aE2 == null) {
                                return;
                            }
                        }
                        if (c0000aArr[0] != c0000aArr[1]) {
                            if (!mainActivity10.R() || MainActivity.w(c0000aArr[0], c0000aArr[1]).equals(mainActivity10.d.getString("simpleScope", ""))) {
                                F0 f1 = mainActivity10.f;
                                if (f1 != null && f1.f9a.equals(string2)) {
                                    C0000a[] c0000aArr2 = mainActivity10.f.b;
                                    if (c0000aArr2[0] == c0000aArr[0] && c0000aArr2[1] == c0000aArr[1]) {
                                        return;
                                    }
                                }
                                mainActivity10.l();
                                mainActivity10.k(false);
                                mainActivity10.o.c();
                                mainActivity10.e.k();
                                mainActivity10.K.f(9);
                                mainActivity10.f = new F0(mainActivity10, string2, c0000aArr[0], c0000aArr[1], "sum".equals(jSONObject2.optString("mode", "")));
                                mainActivity10.x = null;
                                C0000a c0000a5 = c0000aArr[0];
                                mainActivity10.O = c0000a5;
                                mainActivity10.P = c0000a5;
                                mainActivity10.j = true;
                                mainActivity10.k = false;
                                mainActivity10.Q = null;
                                mainActivity10.R = null;
                                mainActivity10.i();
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
