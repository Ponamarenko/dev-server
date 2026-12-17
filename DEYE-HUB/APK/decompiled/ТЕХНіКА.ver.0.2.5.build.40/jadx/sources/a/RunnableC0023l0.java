package a;

import android.content.SharedPreferences;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;
import org.json.JSONObject;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: renamed from: a.l0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class RunnableC0023l0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f58a = 1;
    public final /* synthetic */ C0034r0 b;
    public final /* synthetic */ int c;
    public final /* synthetic */ String d;

    public /* synthetic */ RunnableC0023l0(C0034r0 c0034r0, int i, String str) {
        this.b = c0034r0;
        this.c = i;
        this.d = str;
    }

    /* JADX WARN: Code duplicated, block: B:68:0x0171  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r11v0 */
    /* JADX WARN: Type inference failed for: r11v1, types: [boolean] */
    /* JADX WARN: Type inference failed for: r11v4 */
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
        switch (this.f58a) {
            case 0:
                C0034r0 c0034r0 = this.b;
                String str = this.d;
                int i = this.c;
                MainActivity mainActivity = c0034r0.f70a;
                if (mainActivity.i && !mainActivity.L()) {
                    MainActivity mainActivity2 = c0034r0.f70a;
                    C0000a c0000aA = mainActivity2.G.a(str, i);
                    JSONObject jSONObject = new JSONObject();
                    MainActivity.B(jSONObject, "serial", str);
                    MainActivity.B(jSONObject, "unit", Integer.valueOf(i));
                    if (c0000aA == null) {
                        MainActivity.B(jSONObject, "removed", Boolean.FALSE);
                        MainActivity.B(jSONObject, "message", "Цей інвертор уже не збережено");
                        mainActivity2.o("onSavedConnectionDeleted", jSONObject);
                    } else {
                        D0 d0 = mainActivity2.G;
                        ?? r11 = 1;
                        char c = 0;
                        boolean z = d0.f6a == c0000aA;
                        D0 d1 = new D0(d0.b(), mainActivity2.G.f6a);
                        C0000a c0000a = (C0000a) ((LinkedHashMap) d1.b).remove(String.valueOf(str) + ":" + i);
                        if (c0000a != null && c0000a == d1.f6a) {
                            d1.f6a = null;
                        }
                        String strS = MainActivity.s(c0000aA);
                        String string = mainActivity2.d.getString(strS, null);
                        HashMap map = new HashMap();
                        for (Map.Entry<String, ?> entry : mainActivity2.d.getAll().entrySet()) {
                            String key = entry.getKey();
                            if (key.equals("tiles." + c0000aA.b()) || (key.startsWith("poll.") && Arrays.asList(key.substring(5).split("\\|")).contains(c0000aA.b()))) {
                                map.put(key, (Integer) entry.getValue());
                            }
                            r11 = 1;
                            c = 0;
                        }
                        SharedPreferences.Editor editorRemove = mainActivity2.E(d1).remove(strS);
                        Iterator it = map.keySet().iterator();
                        while (it.hasNext()) {
                            editorRemove.remove((String) it.next());
                        }
                        if (editorRemove.commit()) {
                            mainActivity2.G = d1;
                            x0 x0Var = mainActivity2.f;
                            if (x0Var != null) {
                                C0000a[] c0000aArr = x0Var.b;
                                if (c0000aArr[c] == c0000aA || c0000aArr[r11] == c0000aA) {
                                    if (x0Var != null) {
                                        mainActivity2.i();
                                        mainActivity2.h(r11);
                                    }
                                } else if (x0Var == null && (z || (mainActivity2.M != null && mainActivity2.M.b().equals(c0000aA.b())))) {
                                    mainActivity2.h(r11);
                                }
                            } else if (x0Var == null) {
                                mainActivity2.h(r11);
                            }
                            MainActivity.B(jSONObject, "removed", Boolean.TRUE);
                            MainActivity.B(jSONObject, "activeRemoved", Boolean.valueOf(z));
                            MainActivity.B(jSONObject, "connections", MainActivity.F(mainActivity2.G));
                            mainActivity2.o("onSavedConnectionDeleted", jSONObject);
                            mainActivity2.m("devices", "");
                        } else {
                            SharedPreferences.Editor editorE = mainActivity2.E(mainActivity2.G);
                            if (string != null) {
                                editorE.putString(strS, string);
                            }
                            for (Map.Entry entry2 : map.entrySet()) {
                                editorE.putInt((String) entry2.getKey(), ((Integer) entry2.getValue()).intValue());
                            }
                            editorE.apply();
                            MainActivity.B(jSONObject, "removed", Boolean.FALSE);
                            MainActivity.B(jSONObject, "message", "Не вдалося видалити інвертор. Спробуй ще раз");
                            mainActivity2.o("onSavedConnectionDeleted", jSONObject);
                        }
                    }
                    break;
                }
                break;
            default:
                C0034r0 c0034r1 = this.b;
                int i2 = this.c;
                String str2 = this.d;
                MainActivity mainActivity3 = c0034r1.f70a;
                C0000a c0000a2 = mainActivity3.G.f6a;
                if (mainActivity3.i && mainActivity3.h && mainActivity3.j && !mainActivity3.l && !mainActivity3.k && mainActivity3.f == null && c0000a2 != null && c0000a2 == mainActivity3.M && c0000a2.f == i2 && c0000a2.d().equals(str2) && c0034r1.f70a.q()) {
                    c0034r1.f70a.e.f(c0000a2);
                    break;
                }
                break;
        }
    }

    public /* synthetic */ RunnableC0023l0(C0034r0 c0034r0, String str, int i) {
        this.b = c0034r0;
        this.d = str;
        this.c = i;
    }
}
