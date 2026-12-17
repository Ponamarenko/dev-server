package a;

import android.content.SharedPreferences;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;
import org.json.JSONObject;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: renamed from: a.o0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class RunnableC0029o0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f70a = 1;
    public final /* synthetic */ C0040u0 b;
    public final /* synthetic */ int c;
    public final /* synthetic */ String d;

    public /* synthetic */ RunnableC0029o0(C0040u0 c0040u0, int i, String str) {
        this.b = c0040u0;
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
        switch (this.f70a) {
            case 0:
                C0040u0 c0040u0 = this.b;
                String str = this.d;
                int i = this.c;
                MainActivity mainActivity = c0040u0.f81a;
                if (mainActivity.i && !mainActivity.Q()) {
                    MainActivity mainActivity2 = c0040u0.f81a;
                    C0000a c0000aA = mainActivity2.I.a(str, i);
                    JSONObject jSONObject = new JSONObject();
                    MainActivity.G(jSONObject, "serial", str);
                    MainActivity.G(jSONObject, "unit", Integer.valueOf(i));
                    if (c0000aA == null) {
                        MainActivity.G(jSONObject, "removed", Boolean.FALSE);
                        MainActivity.G(jSONObject, "message", "Цей інвертор уже не збережено");
                        mainActivity2.r("onSavedConnectionDeleted", jSONObject);
                    } else {
                        H0 h0 = mainActivity2.I;
                        ?? r11 = 1;
                        char c = 0;
                        boolean z = h0.f11a == c0000aA;
                        H0 h1 = new H0(h0.b(), mainActivity2.I.f11a);
                        C0000a c0000a = (C0000a) ((LinkedHashMap) h1.b).remove(String.valueOf(str) + ":" + i);
                        if (c0000a != null && c0000a == h1.f11a) {
                            h1.f11a = null;
                        }
                        String strW = MainActivity.w(c0000aA);
                        String string = mainActivity2.d.getString(strW, null);
                        HashMap map = new HashMap();
                        for (Map.Entry<String, ?> entry : mainActivity2.d.getAll().entrySet()) {
                            String key = entry.getKey();
                            if (key.equals("tiles." + c0000aA.b()) || (key.startsWith("poll.") && Arrays.asList(key.substring(5).split("\\|")).contains(c0000aA.b()))) {
                                map.put(key, (Integer) entry.getValue());
                            }
                            r11 = 1;
                            c = 0;
                        }
                        SharedPreferences.Editor editorRemove = mainActivity2.J(h1).remove(strW);
                        Iterator it = map.keySet().iterator();
                        while (it.hasNext()) {
                            editorRemove.remove((String) it.next());
                        }
                        if (editorRemove.commit()) {
                            mainActivity2.I = h1;
                            B0 b0 = mainActivity2.f;
                            if (b0 != null) {
                                C0000a[] c0000aArr = b0.b;
                                if (c0000aArr[c] == c0000aA || c0000aArr[r11] == c0000aA) {
                                    if (b0 != null) {
                                        mainActivity2.k();
                                        mainActivity2.j(r11);
                                    }
                                } else if (b0 == null && (z || (mainActivity2.O != null && mainActivity2.O.b().equals(c0000aA.b())))) {
                                    mainActivity2.j(r11);
                                }
                            } else if (b0 == null) {
                                mainActivity2.j(r11);
                            }
                            MainActivity.G(jSONObject, "removed", Boolean.TRUE);
                            MainActivity.G(jSONObject, "activeRemoved", Boolean.valueOf(z));
                            MainActivity.G(jSONObject, "connections", MainActivity.K(mainActivity2.I));
                            mainActivity2.r("onSavedConnectionDeleted", jSONObject);
                            mainActivity2.p("devices", "");
                        } else {
                            SharedPreferences.Editor editorJ = mainActivity2.J(mainActivity2.I);
                            if (string != null) {
                                editorJ.putString(strW, string);
                            }
                            for (Map.Entry entry2 : map.entrySet()) {
                                editorJ.putInt((String) entry2.getKey(), ((Integer) entry2.getValue()).intValue());
                            }
                            editorJ.apply();
                            MainActivity.G(jSONObject, "removed", Boolean.FALSE);
                            MainActivity.G(jSONObject, "message", "Не вдалося видалити інвертор. Спробуй ще раз");
                            mainActivity2.r("onSavedConnectionDeleted", jSONObject);
                        }
                    }
                    break;
                }
                break;
            default:
                C0040u0 c0040u1 = this.b;
                int i2 = this.c;
                String str2 = this.d;
                MainActivity mainActivity3 = c0040u1.f81a;
                C0000a c0000a2 = mainActivity3.I.f11a;
                if (mainActivity3.i && mainActivity3.h && mainActivity3.j && !mainActivity3.l && !mainActivity3.k && mainActivity3.f == null && c0000a2 != null && c0000a2 == mainActivity3.O && c0000a2.f == i2 && c0000a2.d().equals(str2) && c0040u1.f81a.u()) {
                    c0040u1.f81a.e.f(c0000a2);
                    break;
                }
                break;
        }
    }

    public /* synthetic */ RunnableC0029o0(C0040u0 c0040u0, String str, int i) {
        this.b = c0040u0;
        this.d = str;
        this.c = i;
    }
}
