package a;

import android.content.SharedPreferences;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;
import org.json.JSONObject;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: renamed from: a.s0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class RunnableC0036s0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f81a = 1;
    public final /* synthetic */ C0048y0 b;
    public final /* synthetic */ int c;
    public final /* synthetic */ String d;

    public /* synthetic */ RunnableC0036s0(C0048y0 c0048y0, int i, String str) {
        this.b = c0048y0;
        this.c = i;
        this.d = str;
    }

    /* JADX WARN: Code duplicated, block: B:68:0x0179  */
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
        switch (this.f81a) {
            case 0:
                C0048y0 c0048y0 = this.b;
                String str = this.d;
                int i = this.c;
                MainActivity mainActivity = c0048y0.f92a;
                if (mainActivity.i && !mainActivity.R()) {
                    MainActivity mainActivity2 = c0048y0.f92a;
                    C0000a c0000aE = mainActivity2.I.e(str, i);
                    JSONObject jSONObject = new JSONObject();
                    MainActivity.H(jSONObject, "serial", str);
                    MainActivity.H(jSONObject, "unit", Integer.valueOf(i));
                    if (c0000aE == null) {
                        MainActivity.H(jSONObject, "removed", Boolean.FALSE);
                        MainActivity.H(jSONObject, "message", "Цей інвертор уже не збережено");
                        mainActivity2.s("onSavedConnectionDeleted", jSONObject);
                    } else {
                        I i2 = mainActivity2.I;
                        ?? r11 = 1;
                        char c = 0;
                        boolean z = ((C0000a) i2.b) == c0000aE;
                        I i3 = new I(i2.j(), (C0000a) mainActivity2.I.b);
                        C0000a c0000a = (C0000a) ((LinkedHashMap) i3.f13a).remove(String.valueOf(str) + ":" + i);
                        if (c0000a != null && c0000a == ((C0000a) i3.b)) {
                            i3.b = null;
                        }
                        String strX = MainActivity.x(c0000aE);
                        String string = mainActivity2.d.getString(strX, null);
                        HashMap map = new HashMap();
                        for (Map.Entry<String, ?> entry : mainActivity2.d.getAll().entrySet()) {
                            String key = entry.getKey();
                            if (key.equals("tiles." + c0000aE.b()) || (key.startsWith("poll.") && Arrays.asList(key.substring(5).split("\\|")).contains(c0000aE.b()))) {
                                map.put(key, (Integer) entry.getValue());
                            }
                            r11 = 1;
                            c = 0;
                        }
                        SharedPreferences.Editor editorRemove = mainActivity2.K(i3).remove(strX);
                        Iterator it = map.keySet().iterator();
                        while (it.hasNext()) {
                            editorRemove.remove((String) it.next());
                        }
                        if (editorRemove.commit()) {
                            mainActivity2.I = i3;
                            F0 f0 = mainActivity2.f;
                            if (f0 != null) {
                                C0000a[] c0000aArr = f0.b;
                                if (c0000aArr[c] == c0000aE || c0000aArr[r11] == c0000aE) {
                                    if (f0 != null) {
                                        mainActivity2.l();
                                        mainActivity2.k(r11);
                                    }
                                } else if (f0 == null && (z || (mainActivity2.O != null && mainActivity2.O.b().equals(c0000aE.b())))) {
                                    mainActivity2.k(r11);
                                }
                            } else if (f0 == null) {
                                mainActivity2.k(r11);
                            }
                            MainActivity.H(jSONObject, "removed", Boolean.TRUE);
                            MainActivity.H(jSONObject, "activeRemoved", Boolean.valueOf(z));
                            MainActivity.H(jSONObject, "connections", MainActivity.L(mainActivity2.I));
                            mainActivity2.s("onSavedConnectionDeleted", jSONObject);
                            mainActivity2.q("devices", "");
                        } else {
                            SharedPreferences.Editor editorK = mainActivity2.K(mainActivity2.I);
                            if (string != null) {
                                editorK.putString(strX, string);
                            }
                            for (Map.Entry entry2 : map.entrySet()) {
                                editorK.putInt((String) entry2.getKey(), ((Integer) entry2.getValue()).intValue());
                            }
                            editorK.apply();
                            MainActivity.H(jSONObject, "removed", Boolean.FALSE);
                            MainActivity.H(jSONObject, "message", "Не вдалося видалити інвертор. Спробуй ще раз");
                            mainActivity2.s("onSavedConnectionDeleted", jSONObject);
                        }
                    }
                    break;
                }
                break;
            default:
                C0048y0 c0048y1 = this.b;
                int i4 = this.c;
                String str2 = this.d;
                MainActivity mainActivity3 = c0048y1.f92a;
                C0000a c0000a2 = (C0000a) mainActivity3.I.b;
                if (mainActivity3.i && mainActivity3.h && mainActivity3.j && !mainActivity3.l && !mainActivity3.k && mainActivity3.f == null && c0000a2 != null && c0000a2 == mainActivity3.O && c0000a2.f == i4 && c0000a2.d().equals(str2) && c0048y1.f92a.v()) {
                    c0048y1.f92a.e.g(c0000a2);
                    break;
                }
                break;
        }
    }

    public /* synthetic */ RunnableC0036s0(C0048y0 c0048y0, String str, int i) {
        this.b = c0048y0;
        this.d = str;
        this.c = i;
    }
}
