package a;

import java.util.LinkedHashMap;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: renamed from: a.k0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class RunnableC0021k0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f63a;
    public final /* synthetic */ C0040u0 b;
    public final /* synthetic */ String c;

    public /* synthetic */ RunnableC0021k0(C0040u0 c0040u0, String str, int i) {
        this.f63a = i;
        this.b = c0040u0;
        this.c = str;
    }

    /* JADX WARN: Code duplicated, block: B:132:0x0296  */
    /* JADX WARN: Code duplicated, block: B:198:0x03c4  */
    /* JADX WARN: Code duplicated, block: B:199:0x03c9 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:200:0x03cb  */
    /* JADX WARN: Code duplicated, block: B:201:0x03ce  */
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
        C0000a c0000aA;
        String strOptString;
        String str;
        String str2;
        e1 e1Var;
        boolean z2;
        C0000a c0000a2;
        Object obj2 = null;
        switch (this.f63a) {
            case 0:
                C0040u0 c0040u0 = this.b;
                c0040u0.getClass();
                int i = MainActivity.T;
                MainActivity mainActivity = c0040u0.f81a;
                mainActivity.getClass();
                mainActivity.o(Integer.toString(8899), this.c, true);
                return;
            case 1:
                C0040u0 c0040u1 = this.b;
                String str3 = this.c;
                if (str3 != null) {
                    MainActivity mainActivity2 = c0040u1.f81a;
                    int i2 = MainActivity.T;
                    B0 b0 = mainActivity2.f;
                    L0 l0 = b0 == null ? mainActivity2.e : b0.c[0];
                    synchronized (l0) {
                        if (l0.n != null && l0.n.c.equals(str3)) {
                            l0.n = null;
                        }
                        break;
                    }
                    return;
                }
                return;
            case 2:
                C0040u0 c0040u2 = this.b;
                String str4 = this.c;
                MainActivity mainActivity3 = c0040u2.f81a;
                if (!mainActivity3.h || mainActivity3.Q()) {
                    return;
                }
                MainActivity mainActivity4 = c0040u2.f81a;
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
                                                c0000aA = mainActivity4.I.a(jSONObject.getString("serial"), jSONObject.getInt("unit"));
                                                if (c0000aA == null) {
                                                    throw new IllegalArgumentException("Цей інвертор уже не збережено");
                                                }
                                                if (jSONObject.has("profileChoice")) {
                                                    String string = jSONObject.getString("profileChoice");
                                                    if (!c0000aA.b.equals(string)) {
                                                        c0000aA = c0000aA.c ? new C0000a(c0000aA.f38a, null, c0000aA.e, c0000aA.f, string, true) : new C0000a(c0000aA.f38a, c0000aA.d(), c0000aA.e, c0000aA.f, string, false);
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
                                                mainActivity4.P("error", message, c0000a, str5);
                                                return;
                                            }
                                        } else {
                                            c0000aA = MainActivity.C(str4);
                                            strOptString = jSONObject.optString("searchId", "");
                                        }
                                        if (strOptString.isEmpty()) {
                                            str = "Мережа змінилася. Повтори пошук";
                                            str2 = strOptString;
                                            e1Var = null;
                                        } else {
                                            f1 f1Var = mainActivity4.w;
                                            if (mainActivity4.z != null && mainActivity4.p.d(mainActivity4.F, strOptString) && mainActivity4.L()) {
                                                e1Var = mainActivity4.z.c(jSONObject.optString("route", ""), c0000aA);
                                                str = "Мережа змінилася. Повтори пошук";
                                                str2 = strOptString;
                                            } else if (mainActivity4.z == null && (z2 = c0000aA.c) == mainActivity4.H && (!z2 || c0000aA.f == 1)) {
                                                if (f1Var == null || !mainActivity4.L()) {
                                                    str = "Мережа змінилася. Повтори пошук";
                                                    str2 = strOptString;
                                                } else {
                                                    X0 x0 = mainActivity4.p;
                                                    String str6 = f1Var.e;
                                                    E e2 = f1Var.c;
                                                    str = "Мережа змінилася. Повтори пошук";
                                                    boolean zA = x0.a(strOptString, str6, e2.f5a, e2.e, c0000aA.f38a, c0000aA.e);
                                                    str2 = strOptString;
                                                    if (!zA && mainActivity4.v != null && !mainActivity4.H) {
                                                        X0 x1 = mainActivity4.p;
                                                        long j = mainActivity4.F;
                                                        String str7 = f1Var.e;
                                                        E e3 = f1Var.c;
                                                        C0000a c0000a3 = c0000aA;
                                                        try {
                                                            zA = x1.b(j, str2, str7, e3.f5a, e3.e, c0000a3, mainActivity4.v.j());
                                                            c0000aA = c0000a3;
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
                                                            mainActivity4.P("error", message, c0000a, str5);
                                                            return;
                                                        }
                                                    }
                                                    if (zA) {
                                                        e1Var = new e1(f1Var, c0000aA.f38a);
                                                    }
                                                }
                                                e1Var = null;
                                            } else {
                                                str = "Мережа змінилася. Повтори пошук";
                                                str2 = strOptString;
                                                e1Var = null;
                                            }
                                            if (e1Var == null) {
                                                mainActivity4.P("error", str, c0000aA, strOptString2);
                                                mainActivity4.z();
                                                return;
                                            }
                                        }
                                        if (str2.isEmpty() && mainActivity4.x != null && mainActivity4.O != null && !mainActivity4.o.a(mainActivity4.O).isEmpty() && mainActivity4.O.f38a.equals(c0000aA.f38a) && mainActivity4.O.e == c0000aA.e && mainActivity4.O.b().equals(c0000aA.b())) {
                                            if (!mainActivity4.n()) {
                                                mainActivity4.P("error", str, c0000aA, strOptString2);
                                                mainActivity4.j(true);
                                                return;
                                            }
                                            e1Var = mainActivity4.x;
                                        }
                                        mainActivity4.k();
                                        mainActivity4.j(false);
                                        mainActivity4.o.b(strOptString2, c0000aA, jSONObject.optBoolean("manualV5", false) && !jSONObject.optBoolean("fromSaved", false) && str2.isEmpty() && e1Var == null);
                                        mainActivity4.x = e1Var;
                                        mainActivity4.k = false;
                                        mainActivity4.e.j();
                                        M0 m0 = mainActivity4.g;
                                        m0.c = null;
                                        m0.d = new String[0];
                                        mainActivity4.O = c0000aA;
                                        mainActivity4.P = jSONObject.optBoolean("fromSaved", false) ? c0000aA : mainActivity4.I.f11a;
                                        mainActivity4.j = true;
                                        mainActivity4.h();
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
                                    mainActivity4.P("error", message, c0000a, str5);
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
                MainActivity mainActivity5 = this.b.f81a;
                if (mainActivity5.m.equals(this.c)) {
                    mainActivity5.j(false);
                    mainActivity5.t("cancelled", "Пошук зупинено", null, null);
                    return;
                }
                return;
            case 4:
                C0040u0 c0040u3 = this.b;
                String str8 = this.c;
                if (c0040u3.f81a.O != null && str8 != null) {
                    MainActivity mainActivity6 = c0040u3.f81a;
                    if (str8.equals(mainActivity6.o.a(mainActivity6.O)) && !c0040u3.f81a.n()) {
                        MainActivity mainActivity7 = c0040u3.f81a;
                        C0000a c0000a4 = mainActivity7.O;
                        mainActivity7.P("error", "Мережа змінилася. Повтори пошук", c0000a4, mainActivity7.o.a(c0000a4));
                        mainActivity7.j(true);
                        return;
                    }
                }
                C0002b c0002b = c0040u3.f81a.o;
                synchronized (c0002b) {
                    if (c0002b.f40a.isEmpty() || !c0002b.f40a.equals(str8) || (c0000a2 = c0002b.b) == null || !c0002b.c || c0002b.d) {
                        c0000a2 = null;
                    } else {
                        c0002b.d = true;
                    }
                }
                if (c0000a2 != null) {
                    H0 h0 = c0040u3.f81a.I;
                    h0.getClass();
                    ((LinkedHashMap) h0.b).put(c0000a2.b(), c0000a2);
                    h0.f11a = c0000a2;
                    c0040u3.f81a.P = c0000a2;
                    c0040u3.f81a.x = null;
                    MainActivity mainActivity8 = c0040u3.f81a;
                    mainActivity8.J(mainActivity8.I).apply();
                    MainActivity mainActivity9 = c0040u3.f81a;
                    mainActivity9.r("onSavedConnections", MainActivity.K(mainActivity9.I));
                    return;
                }
                return;
            default:
                C0040u0 c0040u4 = this.b;
                String str9 = this.c;
                MainActivity mainActivity10 = c0040u4.f81a;
                if (!mainActivity10.i || !mainActivity10.h || str9 == null || str9.length() > 2048) {
                    return;
                }
                try {
                    JSONObject jSONObject2 = new JSONObject(str9);
                    String string2 = jSONObject2.getString("id");
                    JSONArray jSONArray = jSONObject2.getJSONArray("members");
                    if (string2.matches("[0-9]{1,15}") && jSONArray.length() == 2) {
                        C0000a[] c0000aArr = new C0000a[2];
                        for (int i3 = 0; i3 < 2; i3++) {
                            JSONObject jSONObject3 = jSONArray.getJSONObject(i3);
                            C0000a c0000aA2 = mainActivity10.I.a(jSONObject3.getString("serial"), jSONObject3.getInt("unit"));
                            c0000aArr[i3] = c0000aA2;
                            if (c0000aA2 == null) {
                                return;
                            }
                        }
                        if (c0000aArr[0] != c0000aArr[1]) {
                            if (!mainActivity10.Q() || MainActivity.v(c0000aArr[0], c0000aArr[1]).equals(mainActivity10.d.getString("simpleScope", ""))) {
                                B0 b1 = mainActivity10.f;
                                if (b1 != null && b1.f2a.equals(string2)) {
                                    C0000a[] c0000aArr2 = mainActivity10.f.b;
                                    if (c0000aArr2[0] == c0000aArr[0] && c0000aArr2[1] == c0000aArr[1]) {
                                        return;
                                    }
                                }
                                mainActivity10.k();
                                mainActivity10.j(false);
                                mainActivity10.o.c();
                                mainActivity10.e.j();
                                mainActivity10.f = new B0(mainActivity10, string2, c0000aArr[0], c0000aArr[1], "sum".equals(jSONObject2.optString("mode", "")));
                                mainActivity10.x = null;
                                C0000a c0000a5 = c0000aArr[0];
                                mainActivity10.O = c0000a5;
                                mainActivity10.P = c0000a5;
                                mainActivity10.j = true;
                                mainActivity10.k = false;
                                mainActivity10.Q = null;
                                mainActivity10.R = null;
                                mainActivity10.h();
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
